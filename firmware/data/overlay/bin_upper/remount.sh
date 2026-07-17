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

#fct_remount_controller_dirs()
#{
#  CONFIG=/etc/hb/HB_Config.json
# 
#  fct_echo Remount Files : Starting!
#  local remountdir list i file
##  fct_get_json ${CONFIG} ".SysParams.RemountTargetDirectory" RemountTargetDirectory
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
#    file=$(basename $i)
#    if [ ! -f ${remountdir}/${file} ];then
#      #No file in remount directory,move source file to it and create softlink.
#      if [ -f ${i} ]&&[ ! -h ${i} ];then
#        fct_echo "Info: Copy $i to ${remountdir} & create softlink"
#        cp ${i} ${remountdir}
#        rm -rf ${i}
#        ln -s ${remountdir}/${file} ${i}
#      fi 
#    else
#      #File exists in remount directory but source file is not softlink. Delete it & create softlink.
#      if [ -f ${i} ]&&[ ! -h ${i} ];then
#        fct_echo "Info: Delete file ($i)& Create softlink"
#        rm -rf ${i}
#        ln -s ${remountdir}/${file} ${i}
#      fi 
#      #File exists in remount directory but source file does not exists, create softlink.
#      if [ ! -f ${i} ] ;then
#        fct_echo "Info: Create softlink $i"
#        ln -s ${remountdir}/${file} ${i}
#      fi 
#      
#    fi
#    
#  done
# 
#  fct_echo Remount Files : Done!
#}

#fct_remount_controller_dirs()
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

fct_remount_controller_dirs()
{

  fct_echo Remount Files : Starting!
  local srcdirlist targetdirlist oldsrcdirlist nbr i filelist j ExcludeFileList filenbr 
  
  srcdirlist=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountDirectoryList" "SourceDirectory")
  targetdirlist=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountDirectoryList" "TargetDirectory")
  oldsrcdirlist=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountDirectoryList" "OldSourceDirectory")
  srcdirlist=( ${srcdirlist} )
  oldsrcdirlist=( ${oldsrcdirlist} )
  nbr=$(echo ${#srcdirlist[@]})
  
  for (( i = 0; i < $nbr ; i ++ ))
  do
#    echo ${srcdirlist[i]}  ${targetdirlist[i]} 
  
    #Source is normal directory 
    if [ -d ${srcdirlist[i]} ]&&[ ! -h ${srcdirlist[i]} ];then
    
        #target directory doesn't exist, 
        #  if old source dir exists, 
        #      copy all files from old source dir to target 
        #      copy missing files from source to target 
        #      copy exclude files from source to target 
        #  if old source dir does not exist, copy all files from source to target 
        if [ ! -d ${targetdirlist[i]} ];then
            fct_echo "Info: Create ${targetdirlist[i]}!"
            mkdir -p ${targetdirlist[i]}
        	  if  [ "R${oldsrcdirlist[i]}" != "R" ] && [ -d ${oldsrcdirlist[i]} ];then
                fct_echo "Info: Copy files from ${oldsrcdirlist[i]} to ${targetdirlist[i]}!"
                cp -r -p -P ${oldsrcdirlist[i]}/* ${targetdirlist[i]}/

                #Copy missing files
                filelist=$(ls ${srcdirlist[i]})
                for j in ${filelist}
                do
                  if [ ! -f ${targetdirlist[i]}/${j} ];then
                    fct_echo "Info: Copy file ${srcdirlist[i]}/${j} to ${targetdirlist[i]}!"
                    cp -r -p -P ${srcdirlist[i]}/${j} ${targetdirlist[i]}/
                  fi
                done
                
                #Copy exclude files
                ExcludeFileList=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountDirectoryList[$i].ExcludeFileList")
                ExcludeFileList=$(echo ${ExcludeFileList})
                if [ "R${ExcludeFileList}" != "R" ];then
                    ExcludeFileList=( ${ExcludeFileList} )
                    filenbr=$(echo ${#ExcludeFileList[@]})
                    for (( j = 0; j < $filenbr ; j ++ ))
                    do
                        fct_echo "Info: Copy exclude file ${ExcludeFileList[j]} to ${targetdirlist[i]}!"
                        cp -r -p -P ${ExcludeFileList[j]} ${targetdirlist[i]}/
                    done
                fi

        	  else
                fct_echo "Info: Copy files from ${srcdirlist[i]} to ${targetdirlist[i]}!"
                cp -r -p -P ${srcdirlist[i]}/* ${targetdirlist[i]}/
        	  fi
        else
            #target directory exists, only copy missing files & exclude files to target.
            #Copy missing files
            filelist=$(ls ${srcdirlist[i]})
            for j in ${filelist}
            do
              if [ ! -f ${targetdirlist[i]}/${j} ];then
                fct_echo "Info: Copy file ${srcdirlist[i]}/${j} to ${targetdirlist[i]}!"
                cp -r -p -P ${srcdirlist[i]}/${j} ${targetdirlist[i]}/
              fi
            done
            
            #Copy exclude files
            ExcludeFileList=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountDirectoryList[$i].ExcludeFileList")
            ExcludeFileList=$(echo ${ExcludeFileList})
            if [ "R${ExcludeFileList}" != "R" ];then
                ExcludeFileList=( ${ExcludeFileList} )
                filenbr=$(echo ${#ExcludeFileList[@]})
                for (( j = 0; j < $filenbr ; j ++ ))
                do
                    fct_echo "Info: Copy exclude file ${ExcludeFileList[j]} to ${targetdirlist[i]}!"
                    cp -r -p -P ${ExcludeFileList[j]} ${targetdirlist[i]}/
                done
            fi
        fi
        rm -rf ${srcdirlist[i]}_bak
        fct_echo "Info: Create softlink ${srcdirlist[i]} to ${targetdirlist[i]}!"
        mv ${srcdirlist[i]} ${srcdirlist[i]}_bak &&  ln -s ${targetdirlist[i]} ${srcdirlist[i]}
        if [ $? -ne 0 ];then
            fct_echo "Failure: Create softlink ${srcdirlist[i]} to ${targetdirlist[i]}!"
        fi
    else
        #No Source exists at all
        if [ ! -h ${srcdirlist[i]} ];then
            if [ ! -d ${targetdirlist[i]} ];then
              fct_echo "Info: Create ${targetdirlist[i]}!"
              mkdir -p ${targetdirlist[i]}
              if [ $? -ne 0 ];then
                fct_echo "Failure: Create directory ${targetdirlist[i]}!"
                continue
              fi
            fi
            fct_echo "Info: Create softlink ${srcdirlist[i]} to ${targetdirlist[i]}!"
            ln -s ${targetdirlist[i]} ${srcdirlist[i]}
            if [ $? -ne 0 ];then
              fct_echo "Failure: Create softlink ${srcdirlist[i]} to ${targetdirlist[i]}!"
            fi
        else
            #source is softlink
            fct_echo "Info: Softlink ${srcdirlist[i]} already exists, no need to create it again!"
            if [ -d ${targetdirlist[i]} ];then
            	#Target dir exists
              fct_echo "Info: Target directory (${targetdirlist[i]}) already exists!"
            else
              #Taret dir does not exist
              fct_echo "Warning: Target directory (${targetdirlist[i]}) does not exist, create it!"
              mkdir -p ${targetdirlist[i]}
              if [ -d /rom${srcdirlist[i]} ];then
                fct_echo "Info: Copy files from /rom${srcdirlist[i]} to ${targetdirlist[i]} !"
                cp /rom${srcdirlist[i]}/* ${targetdirlist[i]}
              else
                fct_echo "Error: /rom${srcdirlist[i]} does not exist!"
              fi
            fi
        fi
    fi
  done
 
  fct_echo Remount Files : Done!
}

fct_remount_uci_dir()
{

  fct_echo Remount UCI Directory : Starting!
  local srcdir targetdir oldsrcdir nbr i filelist j ExcludeFileList filenbr excfile
  
  srcdir=/etc/config_std
  targetdir=/configs/uci_${RUNNINGVERSION}_${RUNNINGPART}
  oldsrcdir=${UCIDIR}
  #if [ -d /configs/uci_${ALTERNATIVEVERSION}_${ALTERNATIVEPART} ];then
  #  oldsrcdir=/configs/uci_${ALTERNATIVEVERSION}_${ALTERNATIVEPART}
  #else
  #  oldsrcdir=/configs/remount
  #fi
  
  
    #Source is normal directory 
    if [ -d ${srcdir} ]&&[ ! -h ${srcdir} ];then
    
        #target directory doesn't exist 
        #  if old source dir exists, (activate by SW upgrade / burn), 
        #      copy all files from old source dir to target 
        #      copy missing files from source to target 
        #      copy exclude files from source to target 
        #      copy mesh files from source to target if running release is R210103/R210200 and alternative release >=R2103
        #      Update dhcp UCI if running release is < R220100 and alternative release >=R220100
        #  if old source dir does not exist, (Factory reset)
        #      copy all files from source to target  
        if [ ! -d ${targetdir} ];then
              fct_echo "Info: Create ${targetdir}!"
              mkdir -p ${targetdir}
        	  if  [ "R${oldsrcdir}" != "R" ] && [ -d ${oldsrcdir} ];then
                fct_echo "Info: Copy files from ${oldsrcdir} to ${targetdir}!"
                cp -r -p -P ${oldsrcdir}/* ${targetdir}/

                #Copy missing files
                filelist=$(ls ${srcdir})
                for j in ${filelist}
                do
                  if [ ! -f ${targetdir}/${j} ];then
                    fct_echo "Info: Copy file ${srcdir}/${j} to ${targetdir}!"
                    cp -r -p -P ${srcdir}/${j} ${targetdir}/
                  fi
                done
                
                #Copy exclude files
                ExcludeFileList=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountDirectoryExcludeFileList")
                ExcludeFileList=$(echo ${ExcludeFileList})
                if [ "R${ExcludeFileList}" != "R" ];then
                    ExcludeFileList=( ${ExcludeFileList} )
                    filenbr=$(echo ${#ExcludeFileList[@]})
                    for (( j = 0; j < $filenbr ; j ++ ))
                    do
                        if [ -f ${ExcludeFileList[j]} ];then
                          fct_echo "Info: Copy exclude file ${ExcludeFileList[j]} to ${targetdir}!"
                          cp -r -p -P ${ExcludeFileList[j]} ${targetdir}/
                        else
                          excfile=$(basename ${ExcludeFileList[j]})
                          if [ -f ${targetdir}/${excfile} ];then
                            fct_echo "Info: Exclude file ${ExcludeFileList[j]} is missing, delete ${targetdir}/${excfile}!"
                            rm -f ${targetdir}/${excfile}
                          fi
                        fi
                    done
                fi
                
				#copy mesh files from source to target if running release is R210103/R210200 and alternative release >=R210300
				#if [ ${RUNNING_RELEASE} -ge 210103 ] && [ ${RUNNING_RELEASE} -lt 210300 ];then
				if [ ${RUNNING_RELEASE} -lt 210300 ];then
					if [ "R${ALTERNATIVE_RELEASE}" != "R" ];then
						if [ ${ALTERNATIVE_RELEASE} -ge 210300 ];then
							fct_echo "Info: Copy mesh files from ${srcdir} to ${targetdir}!"
							[ -f ${srcdir}/wireless ] && cp -f -p -P ${srcdir}/wireless ${targetdir}/
							[ -f ${srcdir}/hyd ] && cp -f -p -P ${srcdir}/hyd ${targetdir}/
							[ -f ${srcdir}/lbd ] && cp -f -p -P ${srcdir}/lbd ${targetdir}/
							[ -f ${srcdir}/repacd ] && cp -f -p -P ${srcdir}/repacd ${targetdir}/
							[ -f ${srcdir}/wsplcd ] && cp -f -p -P ${srcdir}/wsplcd ${targetdir}/
						fi
					fi
				fi
				
				#Update dhcp UCI if running release is < R220100 and alternative release >=R220100
				if [ ${RUNNING_RELEASE} -lt 220100 ];then
					if [ "R${ALTERNATIVE_RELEASE}" != "R" ];then
						if [ ${ALTERNATIVE_RELEASE} -ge 220100 ];then
							fct_echo "Info: Update dhcp UCI file in ${targetdir}!"
							uci commit dhcp
							uci -c ${targetdir} set dhcp.lan.dhcpv6="server"
							uci -c ${targetdir} set dhcp.lan.dhcpv6_pd="0"
							uci -c ${targetdir} set dhcp.wan.ignore="1"
							uci -c ${targetdir} set dhcp.wan.dhcpv6="disabled"
							uci -c ${targetdir} set dhcp.wan.master="0"
							uci -c ${targetdir} commit dhcp							
						fi
					fi
				fi
				
        	  else
                fct_echo "Info: Copy files from ${srcdir} to ${targetdir}!"
                cp -r -p -P ${srcdir}/* ${targetdir}/
        	  fi
        else
            #target directory exists, (Reboot, rollback)
            #    Copy missing files to target.
            
            #Copy missing files
            filelist=$(ls ${srcdir})
            for j in ${filelist}
            do
              if [ ! -f ${targetdir}/${j} ];then
                fct_echo "Info: Copy file ${srcdir}/${j} to ${targetdir}!"
                cp -r -p -P ${srcdir}/${j} ${targetdir}/
              fi
            done
            
            #Copy exclude files
            #ExcludeFileList=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountDirectoryList[$i].ExcludeFileList")
            #ExcludeFileList=$(echo ${ExcludeFileList})
            #if [ "R${ExcludeFileList}" != "R" ];then
            #    ExcludeFileList=( ${ExcludeFileList} )
            #    filenbr=$(echo ${#ExcludeFileList[@]})
            #    for (( j = 0; j < $filenbr ; j ++ ))
            #    do
            #        fct_echo "Info: Copy exclude file ${ExcludeFileList[j]} to ${targetdirlist[i]}!"
            #        cp -r -p -P ${ExcludeFileList[j]} ${targetdirlist[i]}/
            #    done
            #fi
        fi
        rm -rf ${srcdir}_bak
        fct_echo "Info: Create softlink ${srcdir} to ${targetdir}!"
        mv ${srcdir} ${srcdir}_bak &&  ln -s ${targetdir} ${srcdir}
        if [ $? -ne 0 ];then
            fct_echo "Failure: Create softlink ${srcdir} to ${target}!"
        fi
    else
        if [ ! -h ${srcdir} ];then
        	#No Source exists at all
        	#   Just create softlink to source dir
            if [ ! -d ${targetdir} ];then
              fct_echo "Info: Create ${targetdir}!"
              mkdir -p ${targetdir}
              if [ $? -ne 0 ];then
                fct_echo "Failure: Create directory ${targetdir}!"
              fi
            fi
            fct_echo "Info: Create softlink ${srcdir} to ${targetdir}!"
            ln -s ${targetdir} ${srcdir}
            if [ $? -ne 0 ];then
              fct_echo "Failure: Create softlink ${srcdir} to ${targetdir}!"
            fi
        else
            #source is softlink
            #   Create target dir if it is missing & copy files from rom to it
            fct_echo "Info: Softlink ${srcdir} already exists, no need to create it again!"
            if [ -d ${targetdir} ];then
            	#Target dir exists
              fct_echo "Info: Target directory (${targetdir}) already exists!"
            else
              #Taret dir does not exist
              fct_echo "Warning: Target directory (${targetdir}) does not exist, create it!"
              mkdir -p ${targetdir}
              if [ -d /rom${srcdir} ];then
                fct_echo "Info: Copy files from /rom${srcdir} to ${targetdir} !"
                cp /rom${srcdir}/* ${targetdir}
                fct_echo "Info: Create softlink ${srcdir} to ${targetdir}!"
                ln -s ${targetdir} ${srcdir}
                if [ $? -ne 0 ];then
                  fct_echo "Failure: Create softlink ${srcdir} to ${targetdir}!"
                fi
              else
                fct_echo "Error: /rom${srcdir} does not exist!"
              fi
            fi
        fi
    fi

 
  fct_echo Remount UCI Directory : Done!
}
fct_get_part_info()
{
  ActivePartitionGroup=$(fw_printenv ActivePartitionGroup 2>/dev/null|awk -F= '{print $2}')
  if [ "${ActivePartitionGroup}" = "0" ]||[ "${ActivePartitionGroup}" = "A" ];then
    RUNNINGPART=A
    ALTERNATIVEPART=B
  elif [ "${ActivePartitionGroup}" = "1" ]||[ "${ActivePartitionGroup}" = "B" ];then
    RUNNINGPART=B
    ALTERNATIVEPART=A
  else
    fct_echo "Failure: Fail to get ActivePartitionGroup"
    exit 1
  fi
  if [ -f  /etc/SWVersion ];then
    RUNNINGVERSION=$(cat /etc/SWVersion)
  else
    if [ -f /configs/SWMState ];then
      RUNNINGVERSION=$(grep "PartitionGroup${RUNNINGPART}ImageVersion" /configs/SWMState |awk -F= '{print $2}')
      RUNNINGVERSION=$(echo ${RUNNINGVERSION})
    fi
  fi
  RUNNING_RELEASE=$(echo ${RUNNINGVERSION}|awk -F_ '{print $2}'|cut -c 2-7)

  ALTERNATIVE_RELEASE=
  ALTERNATIVEVERSION=
  UCIDIR=
  if [ -f /configs/SWMState ];then
    ALTERNATIVEVERSION=$(grep "PartitionGroup${ALTERNATIVEPART}ImageVersion" /configs/SWMState |awk -F= '{print $2}')
    ALTERNATIVEVERSION=$(echo ${ALTERNATIVEVERSION})
  
    if [ "R${ALTERNATIVEVERSION}" != "R" ];then
      ALTERNATIVE_RELEASE=$(echo ${ALTERNATIVEVERSION}|awk -F_ '{print $2}'|cut -c 2-7)
      if [ ${ALTERNATIVE_RELEASE} -ge 210103 ];then
      	UCIDIR=/configs/uci_${ALTERNATIVEVERSION}_${ALTERNATIVEPART}
      else
      	UCIDIR=/configs/remount
      fi
    fi
  fi
  
  fct_echo "Info: ActivePartitionGroup (${RUNNINGPART}), Version(${RUNNINGVERSION})"
  fct_echo "Info: AlternativePartitionGroup (${ALTERNATIVEPART}), Version(${ALTERNATIVEVERSION})"
  fct_echo "Info: AlternativePartitionGroup UCI directory(${UCIDIR})"
}
fct_delete_unused_uci_dir()
{
  local dirlist i
  dirlist=$(ls -d /configs/uci_*)
  for i in ${dirlist}
  do
    if [ "${i}" != "/configs/uci_${RUNNINGVERSION}_${RUNNINGPART}" ];then
    	if [ "${i}" != "/configs/uci_${ALTERNATIVEVERSION}_${ALTERNATIVEPART}" ];then
        	fct_echo "Info: Delete unused UCI directory - ${i} !"
        	rm -rf  ${i}
    	fi
    fi
  done
}	
fct_delete_file()
{
	#P1: file
  if [ -f $1 ] || [ -h $1 ];then
  	fct_echo "Info: Delete $1"
  	rm -f $1		
  fi
}
fct_delete_mesh_files()
{
	#Delete mesh files in case of SW upgrade from R2101/R2102 to R2103&onwards.
    if [ ${RUNNING_RELEASE} -ge 210300 ];then
		if [ "R${ALTERNATIVE_RELEASE}" != "R" ] && [ ${ALTERNATIVE_RELEASE} -lt 210300 ];then
			if [ -f /configs/SWMState ];then
      			SWMState=$(grep "SWMState" /configs/SWMState |awk -F= '{print $2}')
      			SWMState=$(echo ${SWMState})
      			if [ "R${SWMState}" != "R" ] && [ "${SWMState}" = "Activated" ];then
    				fct_delete_file /configs/map_role
    				fct_delete_file /configs/easymesh/onboarding_sync_info
      			fi
      		fi
      	fi
    fi
}	
fct_get_json()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
    echo "Failure : Failed to get $2 from $1, exit!"
    exit 1
  fi
  eval "${3}=\${value}"
}

fct_get_own_role()
{
  ROLE=
  fct_get_json ${CONFIG} ".SysParams.AllInOne" AllInOne
  if [ "${AllInOne}" = "false" ];then
    local board=$(grep -w  "IPQ807x" /proc/device-tree/model | awk -F: '{print $1}')
    if [ "R$board" = "R" ];then
      ROLE=MODEM
    else
      ROLE=CONTROLLER
    fi
  else
    ROLE=ALLINONE
  fi
}
#################main################
exec 1>>${LOGFILE} 2>&1
fct_get_own_role
if [ "${ROLE}" = "CONTROLLER" ]||[ "${ROLE}" = "ALLINONE" ];then
	[ -x "/bin/cert.sh" ] && /bin/cert.sh CheckCert
fi	
#fct_remount_controller_dirs
fct_get_part_info
fct_delete_unused_uci_dir
fct_remount_uci_dir

fct_delete_mesh_files

type remount_file.sh &>/dev/null
[ $? -eq 0 ] && remount_file.sh