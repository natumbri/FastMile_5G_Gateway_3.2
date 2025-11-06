#!/bin/bash

LOGFILE=/tmp/init_script.log
CONFIG=/etc/hb/HB_Config.json

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}
fct_get_json_list()
{
  #P1: config file
  #P2: path of array
  #P3 (option): key in array element
	local nbr i
	nbr=$(cat $1 |jq ''$2'|length')
	if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
	  for (( i = 0 ; i < $nbr ; i ++ ))
	  do
	    if [ $# -eq 3 ];then
	      cat $1 |jq ''$2'['$i'].'$3''|sed 's/"//g'
	    else
	      cat $1 |jq ''$2'['$i']'|sed 's/"//g'
	    fi
	  done
	fi
}
fct_mount_copybind()
{
  # Perform a bind mount, copying existing files as we do so to ensure the
  # overlaid path has the necessary content.
  #P1: dst file/directory
  #P2: source file/directory
  local spec mountpoint file
  
  if [ ! -e "$2" ]; then
     echo >&2 "Warning: $2 does not exist"
     return 1
  fi
  
  spec=$1
  mountpoint=$2
  
  if [ -f "$mountpoint" ]; then
      if [ ! -f "$spec" ]; then
          mkdir -p $(dirname $spec)
          #cp -P --preserve=all "$mountpoint" "$spec"
          cp -P -p "$mountpoint" "$spec"
      fi
      mount -o "bind" "$spec" "$mountpoint"
  fi
  
  if [ -d "$mountpoint" ]; then
    mkdir -p $spec
    cd $mountpoint
    for file in *
    do
       if [ -f "$mountpoint/$file" ]; then
         if [ ! -f "$spec/$file" ]; then
             #cp --preserve=all "$file" "$spec/"
             cp -p  "$file" "$spec/"
         fi
         mount -o "bind" "$spec/$file" "$mountpoint/$file"
       fi
    done
  fi
}
fct_remount_file()
{
  #P1: source file
  #P2: dst directory
  grep " $1 " /proc/mounts &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo "Info : Re-mount $1 !"
    fct_mount_copybind $2/$(basename $1) $1
  fi
}

fct_remount_controller_files()
{
  fct_echo Remount Files : Starting!
  local remountdir list i file
#  fct_get_json ${CONFIG} ".SysParams.RemountTargetDirectory" RemountTargetDirectory
  remountdir=$(cat ${CONFIG}|jq .SysParams.RemountTargetDirectory|sed 's/"//g')
  if [ "R${remountdir}" = "R" ]||[ "${remountdir}" = "null" ];then
    fct_echo "Info : RemountTargetDirectory is not set,return!"
    fct_echo Remount Files : Done!
    return
  fi
  
  if [ ! -d ${remountdir} ];then
    fct_echo "Info : Create remount directory (${remountdir})!"
    mkdir -p ${remountdir}
    if [ $? -ne 0 ];then
      fct_echo "Failure : Failed to create remount directory (${remountdir}),return!"
      fct_echo Remount Files : Done!
      return
    fi
  fi
  
  list=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountFileList" )
  for i in $list
  do
    file=$(basename $i)
    if [ ! -f ${remountdir}/${file} ];then
      #No file in remount directory,move source file to it and create softlink.
      if [ -f ${i} ]&&[ ! -h ${i} ];then
        fct_echo "Info: Copy $i to ${remountdir} & create softlink"
        cp ${i} ${remountdir}
        rm -rf ${i}
        ln -s ${remountdir}/${file} ${i}
      else
        if [ -h ${i} ];then
        	fct_echo "Warning: Softlink (${i}) exists while file (${remountdir}/${file}) is missing, delete softlink"
        	rm -rf ${i}
        fi
      fi 
    else
      #File exists in remount directory but source file is not softlink. Delete it & create softlink.
      if [ -f ${i} ]&&[ ! -h ${i} ];then
        fct_echo "Info: Delete file ($i)& Create softlink"
        rm -rf ${i}
        ln -s ${remountdir}/${file} ${i}
      fi 
      #File exists in remount directory but source file does not exists, create softlink.
      if [ ! -f ${i} ] ;then
        fct_echo "Info: Create softlink $i"
        ln -s ${remountdir}/${file} ${i}
      fi 
      
    fi
    
  done
 
  fct_echo Remount Files : Done!
}

#fct_remount_controller_files()
#{
#
#  fct_echo Remount Files : Starting!
#  local remountdir list i file
#  remountdir=$(cat ${CONFIG}|jq .SysParams.RemountTargetDirectory|sed 's/"//g')
#  if [ "R${remountdir}" = "R" ]||[ "${remountdir}" = "null" ];then
#    fct_echo "Info : RemountTargetDirectory is not set,return!"
#    fct_echo Remount Files : Done!
#    return
#  fi
#  
#  if [ ! -d ${remountdir} ];then
#    fct_echo "Info : Create remount directory (${RemountTargetDirectory})!"
#    mkdir -p ${remountdir}
#    if [ $? -ne 0 ];then
#      fct_echo "Failure : Failed to create remount directory (${RemountTargetDirectory}),return!"
#      fct_echo Remount Files : Done!
#      return
#    fi
#  fi
#  
#  list=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountFileList" )
#  for i in $list
#  do
#    fct_remount_file $i ${remountdir}
#  done
# 
#  fct_echo Remount Files : Done!
#}

###fct_remount_controller_files()
###{
###
###  fct_echo Remount Files : Starting!
###  local srcdirlist targetdirlist nbr i filelist j
###  
###  srcdirlist=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountDirectoryList" "SourceDirectory")
###  targetdirlist=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountDirectoryList" "TargetDirectory")
###  srcdirlist=( ${srcdirlist} )
###  nbr=$(echo ${#srcdirlist[@]})
###  
###  for (( i = 0; i < $nbr ; i ++ ))
###  do
####    echo ${srcdirlist[i]}  ${targetdirlist[i]} 
###  
###    if [ -d ${srcdirlist[i]} ]&&[ ! -h ${srcdirlist[i]} ];then
###        if [ ! -d ${targetdirlist[i]} ];then
###          fct_echo "Info: Create ${targetdirlist[i]}!"
###          mkdir -p ${targetdirlist[i]}
###          fct_echo "Info: Copy files from ${srcdirlist[i]} to ${targetdirlist[i]}!"
###          cp -r -p -P ${srcdirlist[i]}/* ${targetdirlist[i]}/
###        else
###          filelist=$(ls ${srcdirlist[i]})
###          for j in ${filelist}
###          do
###            if [ ! -f ${targetdirlist[i]}/${j} ];then
###              fct_echo "Info: Copy file ${srcdirlist[i]}/${j} to ${targetdirlist[i]}!"
###              cp -r -p -P ${srcdirlist[i]}/${j} ${targetdirlist[i]}/
###            fi
###          done
###        fi
###        rm -rf ${srcdirlist[i]}_bak
###        fct_echo "Info: Create softlink ${srcdirlist[i]} to ${targetdirlist[i]}!"
###        mv ${srcdirlist[i]} ${srcdirlist[i]}_bak &&  ln -s ${targetdirlist[i]} ${srcdirlist[i]}
###        if [ $? -ne 0 ];then
###          fct_echo "Failure: Create softlink ${srcdirlist[i]} to ${targetdirlist[i]}!"
###        fi
###    else
###      if [ ! -h ${srcdirlist[i]} ];then
###        if [ ! -d ${targetdirlist[i]} ];then
###          fct_echo "Info: Create ${targetdirlist[i]}!"
###          mkdir -p ${targetdirlist[i]}
###          if [ $? -ne 0 ];then
###            fct_echo "Failure: Create directory ${targetdirlist[i]}!"
###            continue
###          fi
###        fi
###        fct_echo "Info: Create softlink ${srcdirlist[i]} to ${targetdirlist[i]}!"
###        ln -s ${targetdirlist[i]} ${srcdirlist[i]}
###        if [ $? -ne 0 ];then
###          fct_echo "Failure: Create softlink ${srcdirlist[i]} to ${targetdirlist[i]}!"
###        fi
###      else
###        fct_echo "Info: Softlink ${srcdirlist[i]} already exists, no need to create it again!"
###      fi
###    fi
###  done
### 
###  fct_echo Remount Files : Done!
###}
###
###
#############main##########
exec 1>>${LOGFILE} 2>&1
fct_remount_controller_files
