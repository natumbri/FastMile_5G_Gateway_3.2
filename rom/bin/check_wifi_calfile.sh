#!/bin/bash
#This script checks and recovers wifi calibaration file in working directory.
#5GGW3-OMNI-1:
#	Recovery Priority-2G
#		/configs/factory/e2p-2g
#		/etc/wireless/mediatek/e2p-2g or /etc/wireless/mediatek/e2p-2g-Inpa
#	Recovery Priority-5G
#		/configs/factory/e2p-5g
#		/etc/wireless/mediatek/e2p-5g 
#5GGW2-OMNI-2:
#	Recovery Priority
#		/configs/factory/e2p
#		/etc/wireless/mediatek/e2p


LOGFILE=/tmp/init_script.log
WORKDIR=/mnt/vendor/nvcfg
FACTORYDIR=/configs/factory
DEFAULTDIR=/etc/wireless/mediatek
CONFIG=/etc/hb/HB_Config.json

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}

fct_check_md5sum()
{
	#P1: source file
	#P2: md5 file
	local src_md5 file_md5
	[ ! -f $1 ] && return 1
	[ ! -f $2 ] && return 1
	src_md5=$(md5sum $1|awk '{print $1}')
	file_md5=$(cat $2|awk '{print $1}')
	if [ "${src_md5}" != "${file_md5}" ];then
		return 1
	else
		return 0
	fi
}
fct_compare_md5()
{
	#P1: md5 file 1
	#P2: md5 file 2
	local src_md5 target_md5
	[ ! -f $1 ] && return 1
	[ ! -f $2 ] && return 1
	src_md5=$(cat $1|awk '{print $1}')
	target_md5=$(cat $2|awk '{print $1}')
	if [ "${src_md5}" != "${target_md5}" ];then
		return 1
	else
		return 0
	fi
}	
fct_check_wifipa()
{
	local ema ExternalWiFiPA
	ema=$(ri_host get HWVersion 2>/dev/null |awk '{print $2}'  |cut -c 1-10)
	if [ "${ema}" = "3TG01797AC" ] || [ "${ema}" = "3TG01797AK" ];then
		echo "e2p-2g"
	else
		type hwcap &>/dev/null
		if [ $? -ne 0 ];then
			echo "e2p-2g-Inpa"
		else
			ExternalWiFiPA=$(hwcap ExternalWiFiPA)
			if [ "R${ExternalWiFiPA}" = "R" ]||[ "${ExternalWiFiPA}" = "false" ];then
				echo "e2p-2g-Inpa"
			elif [ "${ExternalWiFiPA}" = "true" ];then
				echo "e2p-2g"
			fi
		fi
	fi
}	
fct_check_empty_file()
{
	[ ! -f $1 ] && return
	if [ ! -s $1 ];then
	  fct_echo "Info : Delete empty file - $1"
	  rm -f $1
	fi
}
fct_delete_one_zero_file()
{
  #P1: file
  local content
  [ ! -f $1 ] && return
  content=$(strings $1)
  if [ "R${content}" = "R" ];then
    fct_echo "Info : Delete zero file - $1"
    rm -f $1
  fi
}
fct_init_md5()
{
	#P1: source calibaration file	
	fct_check_empty_file $1
	fct_check_empty_file $1.md5
	fct_delete_one_zero_file $1
	fct_delete_one_zero_file $1.md5
		
	if [ -f $1 ]&&[ ! -f  $1.md5 ];then
		fct_echo "Info: Generate md5 file ($1.md5)"
		md5sum $1 >$1.md5
		fsync $1.md5
	fi
	if [ ! -f $1 ]&&[ -f  $1.md5 ];then
		fct_echo "Info: Delete orphan md5 file ($1.md5)"
		rm -f $1.md5
	fi
}	
fct_check_image_file()
{
	#P1: e2p-2g / e2p-5g / e2p
	if [ "$1" = "e2p-2g" ];then
		IMAGECAFILE=$(fct_check_wifipa)
	else
		IMAGECAFILE=$1
	fi
	if [ -f ${DEFAULTDIR}/${IMAGECAFILE} ];then
		return 0
	else
		return 1
	fi
}	
fct_recover_file()
{
	#P1: source file
	#P2: target file
	fct_echo "Info: Recover $2 from $1"
	cp -f $1 $2
	fsync $2
}	
fct_check_calibaration_file()
{
	#p1: e2p-2g/ e2p-5g/ e2p
	
	#Generate or delete md5 file if needed for further processing
	fct_init_md5 ${WORKDIR}/$1
	fct_init_md5 ${FACTORYDIR}/$1

	WORKINGFILEERROR=0
	fct_check_md5sum ${WORKDIR}/$1 ${WORKDIR}/$1.md5
	if [ $? -ne 0 ];then
		fct_echo "Warning: Calibaration File Error (${WORKDIR}/$1)"
		WORKINGFILEERROR=1
	else
		fct_echo "Info: Calibaration File Ok (${WORKDIR}/$1)"
	fi
	
	FACTORYFILEERROR=0
	fct_check_md5sum ${FACTORYDIR}/$1 ${FACTORYDIR}/$1.md5
	if [ $? -ne 0 ] ;then
		fct_echo "Warning: Calibaration File Error (${FACTORYDIR}/$1)"
		FACTORYFILEERROR=1
	else
		fct_echo "Info: Calibaration File Ok (${FACTORYDIR}/$1)"
	fi
	
	IMAGEFILEERROR=0
	fct_check_image_file $1
	if [ $? -ne 0 ];then
		fct_echo "Warning: Calibaration File Error (${DEFAULTDIR}/${IMAGECAFILE})"
		IMAGEFILEERROR=1
	else
		fct_echo "Info: Calibaration File Ok (${DEFAULTDIR}/${IMAGECAFILE})"
	fi
	
	if [ ${WORKINGFILEERROR} -eq 1 ];then
		if [ ${FACTORYFILEERROR} -eq 0 ];then
			fct_recover_file ${FACTORYDIR}/$1 ${WORKDIR}/$1 
			fct_recover_file ${FACTORYDIR}/$1.md5 ${WORKDIR}/$1.md5
		elif [ ${IMAGEFILEERROR} -eq 0 ];then
			fct_recover_file ${DEFAULTDIR}/${IMAGECAFILE} ${WORKDIR}/$1 
			rm -f ${WORKDIR}/$1.md5
			fct_init_md5 ${WORKDIR}/$1
		else
			fct_echo "Warning: Fail to recover calibaration File(${WORKDIR}/$1)"
			return 1
		fi
	else
		if [ ${FACTORYFILEERROR} -eq 0 ];then
			fct_compare_md5 ${WORKDIR}/$1.md5 ${FACTORYDIR}/$1.md5
			if [ $? -eq 0 ];then
				fct_echo "Info: ${WORKDIR}/$1.md5 matches ${FACTORYDIR}/$1.md5, return"
				return 0
			else
				fct_echo "Warning: Mismatch of ${WORKDIR}/$1.md5 & ${FACTORYDIR}/$1.md5"
				fct_recover_file ${FACTORYDIR}/$1 ${WORKDIR}/$1 
				fct_recover_file ${FACTORYDIR}/$1.md5 ${WORKDIR}/$1.md5
			fi
#		else
#			if [ ${IMAGEFILEERROR} -eq 0 ];then
#				md5sum ${DEFAULTDIR}/${IMAGECAFILE} >/tmp/${IMAGECAFILE}.md5
#				fct_compare_md5 ${WORKDIR}/$1.md5 /tmp/${IMAGECAFILE}.md5
#				if [ $? -eq 0 ];then
#					fct_echo "Info: ${WORKDIR}/$1.md5 matches ${DEFAULTDIR}/${IMAGECAFILE}.md5, return"
#				else
#					fct_echo "Warning: Mismatch of ${WORKDIR}/$1.md5 & ${DEFAULTDIR}/${IMAGECAFILE}.md5"
#					fct_recover_file ${DEFAULTDIR}/${IMAGECAFILE} ${WORKDIR}/$1 
#					rm -f ${WORKDIR}/$1.md5
#					fct_init_md5 ${WORKDIR}/$1
#				fi
#				rm -f /tmp/${IMAGECAFILE}.md5
#			fi
		fi
	fi
}
fct_get_json_list()
{
  #P1: config file
  #P2: path of array
  #P3 (option): key in array element
       local nbr i
       nbr=$(cat $1 |jq ''$2'|length')
       if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
         i=0
         while [ $i -lt $nbr ]
         do
           if [ $# -eq 3 ];then
             cat $1 |jq ''$2'['$i'].'$3''|sed 's/"//g'
           else
             cat $1 |jq ''$2'['$i']'|sed 's/"//g'
           fi
           i=$(( $i + 1))
         done
       fi
}
fct_main()
{
	local list i
	if [ ! -d ${WORKDIR} ];then
		fct_echo "Warning: ${WORKDIR} is not mounted, exit!"
		exit 1
	fi
	
	list=$(fct_get_json_list  ${CONFIG} ".SysParams.WiFiCalibrationFileList" )
	for i in $list
	do
		fct_echo "Info: Check $i"
		fct_check_calibaration_file $i
	done
}	
#############main###########
exec 1>>${LOGFILE} 2>&1
fct_main


