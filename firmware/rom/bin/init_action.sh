#!/bin/bash
#This script prepares environment for applicatons.

LOGFILE=/tmp/init_script.log
CONFIG=/etc/hb/HB_Config.json

REBOOTFILE=/configs/reboot_originator
REBOOTCOUNTER=/configs/wd_reset_counter
REBOOTHISTORY=/configs/wd_reset_history

RESETCOUNTER=/configs/reset_counter
REBOOTFILE=/configs/reboot_originator

CONFIG_BACKUP=/swr/configs_backup

SWMState=/configs/SWMState
ModemSWMState=/configs/ModemSWMState

MINIDUMP_DIR=/data/log/aee_exp

BOOTSEQ=/configs/BOOTSEQ

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}
fct_echo2syslog()
{
  local date="$(date '+%Y-%m-%dT%H:%M:%S.000000+00:00')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "${date} [notice] $(basename $0) - [${uptime}] : ${*}"  >>/log/lowSeverity
  echo "${date} [notice] $(basename $0) - [${uptime}] : ${*}"  >/dev/console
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

#  fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningIPAddress" MQTTListeningIPAddress
#  fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningPort" MQTTListeningPort
#  if [ "$ROLE" = "CONTROLLER" ];then
#     HOST=${MQTTListeningIPAddress}
#     PORT=${MQTTListeningPort}
#  elif  [ "$ROLE" = "MODEM" ];then
#     HOST=${MQTTListeningIPAddress}
#     PORT=${MQTTListeningPort}
#  elif  [ "$ROLE" = "ALLINONE" ];then
#     HOST=${MQTTListeningIPAddress}
#     PORT=${MQTTListeningPort}
#  else
#    echo "Failure: Unknow ROLE,exit!"
#    exit 1
#  fi
  
}
fct_increment_counter()
{
	#P1: Counter name
	if [ ! -f ${RESETCOUNTER} ];then
    echo "ResetByButton=0" >${RESETCOUNTER}
    echo "ResetByWebGUI=0" >>${RESETCOUNTER}
    echo "ResetByTr069=0" >>${RESETCOUNTER}
    echo "ResetByWatchDog=0" >>${RESETCOUNTER}
    echo "ResetByMobileApp=0" >>${RESETCOUNTER}
    echo "ResetByOther=0" >>${RESETCOUNTER}
    echo "ResetSum=1" >>${RESETCOUNTER}
    chmod 600 ${RESETCOUNTER}
  else
    local counter=$(cat ${RESETCOUNTER}|grep "$1"|awk -F= '{print $2}')
    counter=$(echo $counter)
    if [ "R${counter}" != "R" ];then
      counter=$(( ${counter}  + 1 ))
      sed -i "/$1/c\\$1=${counter}" ${RESETCOUNTER}
    else
      echo "$1=0" >>${RESETCOUNTER}
    fi
  fi
}	
fct_increment_originator_reboot_counter()
{
	 #P1: originator
  case "$1" in
  "Web" )
    fct_increment_counter ResetByWebGUI
  ;;
  "ResetButton" )
    fct_increment_counter ResetByButton
  ;;
  "MobileApp" )
    fct_increment_counter ResetByMobileApp
  ;;
  "MAPP_CGI" )
    fct_increment_counter ResetByMobileApp
  ;;
  "MAPP_WS" )
    fct_increment_counter ResetByMobileApp
  ;;
  "Watchdog" )
    fct_increment_counter ResetByWatchDog
  ;;
  "SWMgr" )
    fct_increment_counter ResetByTr069
  ;;
  "ACS" )
    fct_increment_counter ResetByTr069
  ;;
  * )
   	fct_increment_counter ResetByOther
  ;;
  esac  
	 
}	 

fct_init_reset_counter()
{
	#P1: CONTROLLER , MODEM or ALLINONE
	local counter timestamp originator flag factoryreset_type
	fct_echo Init Reset Counter : Starting!
	
	fct_increment_counter ResetSum
  
  touch /configs/reboot_history && chmod 600 /configs/reboot_history
  
  [ -f /configs/processed_reboot_originator ] && rm -f /configs/processed_reboot_originator
  if [ -f /configs/reboot_originator ];then
     timestamp=$(stat /configs/reboot_originator |grep Change|sed 's/Modify: //g')
     originator=$(cat /configs/reboot_originator)
     mv /configs/reboot_originator /configs/processed_reboot_originator
     chmod 600 /configs/processed_reboot_originator
     echo "Reboot ${originator} ${timestamp}  ${BOOTTIME} TIMESOURCE=${TIMESOURCE} Seq=${RANDOM_NBR}" >>/configs/reboot_history
     fct_increment_originator_reboot_counter ${originator}
  fi

  [ -f /configs/processed_factoryreset_originator  ] && {
  	mv -f /configs/processed_factoryreset_originator /configs/last_processed_factoryreset_originator 
  	fsync /configs/last_processed_factoryreset_originator
  }
  factoryreset_type=
  if [ "$1" = "CONTROLLER" ]||[ "$1" = "ALLINONE" ];then
    flag=$(fw_printenv -n factory_reset_flag 2>/dev/null)
  else
    if [ -x /usr/bin/dual ];then
    	flag=$(/usr/bin/dual swm read factory_reset_flag  2>/dev/null | awk '{print $2}')
    fi
  fi
	if [ "${flag}" = "1" ]; then
	  #Default factory reset
	  factoryreset_type="NormalFactoryReset"
	elif [ "${flag}" = "2" ]; then
	    #Light factory reset(level 2 factory reset)
	    factoryreset_type="LightFactoryReset"
	elif [ "${flag}" = "3" ]; then
	    #Deep factory reset
	    factoryreset_type="DeepFactoryReset"
  fi
  
  if [ "R${factoryreset_type}" != "R" ];then
     if [ -f /configs/factoryreset_originator  ];then
       timestamp=$(stat /configs/factoryreset_originator |grep Change|sed 's/Modify: //g')
       originator=$(cat /configs/factoryreset_originator)
       mv /configs/factoryreset_originator /configs/processed_factoryreset_originator && rm -f /configs/last_processed_factoryreset_originator &>/dev/null
       chmod 600 /configs/processed_factoryreset_originator
       echo "${factoryreset_type} ${originator} ${timestamp}  ${BOOTTIME}  TIMESOURCE=${TIMESOURCE} Seq=${RANDOM_NBR}" >>/configs/reboot_history
       fct_increment_originator_reboot_counter ${originator}
  	 else
       echo "${factoryreset_type} Unknown Unknown  ${BOOTTIME}  TIMESOURCE=${TIMESOURCE} Seq=${RANDOM_NBR}" >>/configs/reboot_history
       fct_increment_originator_reboot_counter Unknown
  	 fi
  fi
  if [ ! -f /configs/processed_factoryreset_originator ] && [ ! -f /configs/processed_reboot_originator ]&&[ "R${factoryreset_type}" = "R" ];then
		fct_check_kernel_panic
		if [ $? -eq 0 ];then
       		echo "Unknown Unknown Unknown  ${BOOTTIME}  TIMESOURCE=${TIMESOURCE} Seq=${RANDOM_NBR}" >>/configs/reboot_history
       		fct_increment_originator_reboot_counter Unknown
       	else
       		echo "Panic Kernel Unknown  ${BOOTTIME}  TIMESOURCE=${TIMESOURCE} Seq=${RANDOM_NBR}" >>/configs/reboot_history
       		fct_increment_originator_reboot_counter Panic
		fi
  fi

  tail -n 100 /configs/reboot_history >/tmp/history$$
  mv /tmp/history$$ /configs/reboot_history
  chmod 600 /configs/reboot_history
  
  fsync ${RESETCOUNTER}
  fsync /configs/reboot_history
  [ -f /configs/processed_reboot_originator ] && fsync /configs/processed_reboot_originator
  [ -f /configs/processed_factoryreset_originator ] && fsync /configs/processed_factoryreset_originator
  
  fct_echo Init Reset Counter : Done!
}
fct_recover_time()
{
	fct_echo Recover Time : Starting!
	local current record cfgtime final set conf
	current=$(date +%s)
	if [ -f /configs/pcd_time ];then
  	record=$(cat /configs/pcd_time)
  	record=$(echo ${record})
  else 
    record=
  fi
#  if [ -f /configs/config_encryption.cfg ];then
#    cfgtime=$(stat -c %X /configs/config_encryption.cfg 2>/dev/null)
#  else
#    cfgtime= 
#  fi
  conf=$(ls -tc1rd /configs/* 2>/dev/null |tail -n 1 )
  if [ "R${conf}" != "R" ];then
  	cfgtime=$(stat -c %Z ${conf} 2>/dev/null)
  else
    cfgtime= 
  fi
  
  fct_echo "Info : Current Time (${current})"
  date -d @${current}
  fct_echo "Info : Record Time (${record})"
  [ "R${record}" != "R" ] && date -d @${record}
  fct_echo "Info : Config file (${conf}) - Time (${cfgtime})"
  [ "R${cfgtime}" != "R" ] && date -d @${cfgtime}
  
  TIMESOURCE=Platform
  final=${current}
  set=0
  if [ "R${record}" != "R" ];then
  	if [ ${record} -gt ${final} ];then
  		final=${record}
  		set=1
  		TIMESOURCE="/configs/pcd_time"
  	fi
  fi
  if [ "R${cfgtime}" != "R" ];then
  	if [ ${cfgtime} -gt ${final} ];then
  		final=${cfgtime}
  		set=1
  		TIMESOURCE="${conf} "
  	fi
  fi
  
  if [ ${set} -eq 1 ];then
  	fct_echo "Info : Set time to ${final}"
    date -s @${final}
  fi
  
  BOOTTIME="$(date '+%Y-%m-%d %H:%M:%S')"
	fct_echo Recover Time : Done!
}
#fct_reset_psw()
#{
#  local value loadtype flag
#  [ -f /rom/etc/debug_load ] && return
#  [ ! -f /rom/etc/SWVersion ] && return
#
#  loadtype=$(cat /rom/etc/SWVersion |awk -F_ '{print $2}'|cut -c 1)
#  [ "R${loadtype}" = "RD" ] && return
#
#  if [ -f /etc/psw_restored ];then
#    return 0
#  fi
#
#  flag=$(fw_printenv -n factory_reset_flag 2>/dev/null)
#	if [ "${flag}" = "1" ]||[ "${flag}" = "2" ]||[ "${flag}" = "3" ]; then
#      ri_host get RootPassword &>/dev/null
#      if [ $? -eq 0 ];then
#        value=$(ri_host get RootPassword |awk '{print $2}')
#        if [ "R${value}" != "R" ];then
#          echo -e "${value}\n${value}"| passwd -a sha256 root &> /dev/null
#          touch /etc/psw_restored
#        fi
#      else
#        return 1
#      fi
#  fi
#}
fct_reset_psw()
{
  local value loadtype flag
  [ -f /rom/etc/debug_load ] && return
  [ ! -f /rom/etc/SWVersion ] && return

  loadtype=$(cat /rom/etc/SWVersion |awk -F_ '{print $2}'|cut -c 1)
  [ "R${loadtype}" = "RD" ] && return

  ri_host get RootPassword &>/dev/null
  if [ $? -eq 0 ];then
    value=$(ri_host get RootPassword |awk '{print $2}')
    if [ "R${value}" != "R" ];then
      echo -e "${value}\n${value}"| passwd -a sha256 root &> /dev/null
    fi
  else
    return 1
  fi
}
fct_update_sshd_config_for_debug_load()
{
  #P1: cp ip
  #P2: cp itf
  #P3: 4/6 of IP version

  fct_echo Update SSHD Config For Debug Load : Starting!
  local SSHDCONFIG
  
  if [ "${ROLE}" = "CONTROLLER" ] ;then
    SSHDCONFIG=/etc/ssh/sshd_config
  elif [ "${ROLE}" = "ALLINONE" ];then
    SSHDCONFIG=/etc/ssh/sshd_config_ext
  else
    fct_echo "Info : Role is ${Role}, return!"
    return
  fi
  if [ ! -f ${SSHDCONFIG} ];then
    fct_echo "Warning : ${SSHDCONFIG} does not exist, return!"
    return
  fi
  
  if [ -f /rom/etc/debug_load ];then
        #Debug load
        #      1.Remove AllowUsers definition 
        #      2.Enable ssh 
        #      3.Allow remote root login 
        grep -E "^[[:space:]]*AllowUsers " ${SSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Remove AllowUsers!"
          sed -i '/^[[:space:]]*AllowUsers /d' ${SSHDCONFIG}
        fi

        grep -E "^[[:space:]]*ListenAddress " ${SSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Enable SSH login again!"
          sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
          need_restart_sshd=1
        fi

        #grep -E "^[[:space:]]*PermitRootLogin no" ${SSHDCONFIG} &>/dev/null
        grep -E "^PermitRootLogin no" ${SSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Enable remote root login again!"
          sed -i 's/^PermitRootLogin no/PermitRootLogin yes/' ${SSHDCONFIG}
        fi

        grep -E "^PermitRootLogin yes" ${SSHDCONFIG} &>/dev/null
        if [ $? -ne 0 ];then
          fct_echo "Info: Enable remote root login again!"
          grep -E "^PermitRootLogin " ${SSHDCONFIG} &>/dev/null
          if [ $? -eq 0 ];then
            sed -i 's/^PermitRootLogin.*/PermitRootLogin yes/' ${SSHDCONFIG}
          else
            echo "PermitRootLogin yes" >>${SSHDCONFIG}
          fi
        fi
  fi
  fct_echo Update SSHD Config For Debug Load : Done!
}  
fct_recover_file()
{
	#P1: src file
	#P2: dst file
	[ -f $1 ] && {
		fct_echo "Info : Copy $1 to $2"
		cp -f $1 $2 && fsync $2
	}
}

fct_recover_files_from_image()
{
	[ "${ROLE}" = "CONTROLLER" ] && fct_recover_file /rom/etc/ssh/sshd_config /etc/ssh/sshd_config
  [ "${ROLE}" = "ALLINONE" ] && fct_recover_file /rom/etc/ssh/sshd_config_ext /etc/ssh/sshd_config_ext
  [ -f /rom/etc/debug_load ]  && fct_update_sshd_config_for_debug_load
  fct_recover_file /rom/webs/config/lighttpd.conf /webs/config/lighttpd.conf
  fct_recover_file /rom/etc/mosquitto/mosquitto.conf /etc/mosquitto/mosquitto.conf
  fct_recover_file /rom/etc/log4crc /etc/log4crc
  
}
fct_rotate_log_files()
{
	fct_get_json ${CONFIG} ".DiagMgntParams.CrashCollectionDirectory" CrashCollectionDirectory
	local i 
	
	[ ! -f ${CrashCollectionDirectory}/0.tar.gz ] && return
  
  fct_echo "Convert periodic backup to official archive "
  
  fct_get_json ${CONFIG} ".DiagMgntParams.CrashCollectionNbr" CrashCollectionNbr
  
#	[ -f ${CrashCollectionDirectory}/${CrashCollectionNbr}.tar.gz ] && rm -rf ${CrashCollectionDirectory}/${CrashCollectionNbr}.tar.gz
  i=${CrashCollectionNbr}
  while  [ $i -ge 0 ]
  do
    [ -f ${CrashCollectionDirectory}/${i}.tar.gz ] && mv -f ${CrashCollectionDirectory}/${i}.tar.gz ${CrashCollectionDirectory}/$(( ${i} +1 )).tar.gz
    i=$(( $i - 1 ))
  done
  
  fct_echo "Convert periodic backup to official archive (Seq=${RANDOM_NBR})" >>${CrashCollectionDirectory}/log_hist
}
fct_get_one_parameter()
{
	#P1: parameter path
	local i line key value dboutput cpid
  TMPFILE=/tmp/collect_info
  WAITTIMER=50
	
  echo >${TMPFILE}$$
  chmod 600 ${TMPFILE}$$

  #cfgcli -g $1 2>/dev/null  |grep -v " failed" | awk -F = '{print $NF}' >${TMPFILE}$$ &
  cfgcli -g $1 2>/dev/null  >${TMPFILE}$$ &
  cpid=$!
  for (( i = 0; i < ${WAITTIMER} ; i ++ ))
  do
    ps -p ${cpid} &>/dev/null
    if [ $? -eq 0 ];then
    	usleep 100000
    else
    	break
    fi
  done
  ps -p ${cpid} &>/dev/null
  if [ $? -eq 0 ];then
  	kill -9 ${cpid} &>/dev/null
  	wait ${cpid} 2>/dev/null
  fi
  cat ${TMPFILE}$$ |grep -v " failed" | awk -F = '{print $NF}'
  rm -rf ${TMPFILE}$$
}
fct_prepare_file_prefix()
{
	local msisdn identifer
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    opid=$(ri_host get OperatorID|awk '{print $2}')
  else
    opid=
  fi

  ri_host get Product &>/dev/null
  if [ $? -eq 0 ];then
    product=$(ri_host get Product|awk '{print $2}')
  else
    product=
  fi
  
  ri_host get SN &>/dev/null
  if [ $? -eq 0 ];then
    sn=$(ri_host get SN|awk '{print $2}')
  else
    sn=
  fi

  msisdn=
  identifer=
  pidof cfgmgr &>/dev/null
  if [ $? -eq 0 ];then
  	pidof CellularMgr &>/dev/null
  	if [ $? -eq 0 ];then
      msisdn=$(fct_get_one_parameter InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.USIM.MSISDN)
      msisdn=$(echo $msisdn)
      identifer=$(echo $msisdn)
    fi
  fi
  if [ "R${identifer}" = "R" ]||[ "${identifer}" = "NA" ];then
      ri_host get IMEI &>/dev/null
      if [ $? -eq 0 ];then
        identifer=$(ri_host get IMEI|awk '{print $2}')
      else
        identifer=
      fi
  fi

#  DATE="$(date '+%Y-%m-%d_%H-%M-%S%z')"  
   DATE="$(date '+%Y%m%dT%H%M%SZ')"   
  PREFIX=  
#  [ "R${opid}" != "R" ] && PREFIX=${opid}-
  [ "R${product}" != "R" ] && PREFIX=${PREFIX}${product}_
  [ "R${sn}" != "R" ] && PREFIX=${PREFIX}${sn}_
  [ "R${identifer}" != "R" ] && PREFIX=${PREFIX}${identifer}
  
  #PREFIX=${opid}-${product}_${sn}_${identifer}
}
fct_add_prefix_to_file()
{
  #P1: File
  #P2: log type
  if [ ! -f $1 ];then
      return
  else
      local filename=$(basename $1)
      local dirname=$(dirname $1)
      mv $1 ${dirname}/${PREFIX}_$2_${DATE}_${filename}
  fi
}

fct_collect_log_files()
{
	local i 
	local pwd=$PWD
  local originator=$(tail -n 1 /configs/reboot_history	|awk '{print $1}')
  [ "${originator}" != "Unknown" ] && [ "${originator}" != "Panic" ] && return
	
  fct_echo "Collect log for unplanned CPE outage "
  fct_prepare_file_prefix
	fct_get_json ${CONFIG} ".DiagMgntParams.CrashCollectionDirectory" CrashCollectionDirectory
  fct_get_json ${CONFIG} ".DiagMgntParams.CrashCollectionNbr" CrashCollectionNbr
  
  i=${CrashCollectionNbr}
  while  [ $i -ge 1 ]
  do
    [ -f ${CrashCollectionDirectory}/${i}.tar.gz ] && mv -f ${CrashCollectionDirectory}/${i}.tar.gz ${CrashCollectionDirectory}/$(( ${i} +1 )).tar.gz
    i=$(( $i - 1 ))
  done
  
  if [ ! -d ${CrashCollectionDirectory}/1 ];then
  	mkdir -p ${CrashCollectionDirectory}/1
  else
    rm -rf ${CrashCollectionDirectory}/1/*
  fi
  cp /log/lowSeverity ${CrashCollectionDirectory}/1/lowSeverity 2>/dev/null && fct_add_prefix_to_file ${CrashCollectionDirectory}/1/lowSeverity  PLTLog
  cp /log/lowSeverity.1 ${CrashCollectionDirectory}/1/lowSeverity.1 2>/dev/null  && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/lowSeverity.1 PLTLog
  cp /log/watchdog ${CrashCollectionDirectory}/1/watchdog  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/watchdog PLTLog
  cp /configs/uptime  ${CrashCollectionDirectory}/1/uptime  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/uptime PLTLog
  cp /configs/date.conf  ${CrashCollectionDirectory}/1/date.conf  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/date.conf PLTLog
  cp /configs/reset_counter  ${CrashCollectionDirectory}/1/reset_counter  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/reset_counter PLTLog
  cp /configs/reboot_history  ${CrashCollectionDirectory}/1/reboot_history  2>/dev/null && fct_add_prefix_to_file   ${CrashCollectionDirectory}/1/reboot_history PLTLog
  cp /configs/wd_reset_counter  ${CrashCollectionDirectory}/1/wd_reset_counter  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/wd_reset_counter PLTLog
  cp /configs/wd_reset_history  ${CrashCollectionDirectory}/1/wd_reset_history  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/wd_reset_history PLTLog
  [ -f /tmp/RebootCounter ] && {
  	cp /tmp/RebootCounter  ${CrashCollectionDirectory}/1/RebootCounter  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/RebootCounter PLTLog
  }
  [ -f ${BOOTSEQ} ] && {
  	cp ${BOOTSEQ}  ${CrashCollectionDirectory}/1/BOOTSEQ  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/BOOTSEQ PLTLog
  }
  [ -f /log/local6 ] && {
  	cp /log/local6  ${CrashCollectionDirectory}/1/local6  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/local6 AppLog
  }
  [ -f /log/local6.1 ] && {
  	cp /log/local6.1  ${CrashCollectionDirectory}/1/local6.1  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/local6.1 AppLog
  }
  [ -f /proc/pl_lk ] && {
  	cp /proc/pl_lk  ${CrashCollectionDirectory}/1/pl_lk  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/pl_lk PLTLog
  }
  [ -f /sys/fs/pstore/console-ramoops-0 ] && {
  	cp /sys/fs/pstore/console-ramoops-0  ${CrashCollectionDirectory}/1/console_ramoops_0  2>/dev/null && fct_add_prefix_to_file  ${CrashCollectionDirectory}/1/console_ramoops_0 PLTLog
  }
 
  rm -rf /tmp/1.tar.gz
  cd ${CrashCollectionDirectory}/1 && tar -czf /tmp/1.tar.gz -C ${CrashCollectionDirectory}/1 . 2>/dev/null
  cd $pwd
  mv /tmp/1.tar.gz ${CrashCollectionDirectory}
  chmod 600 ${CrashCollectionDirectory}/*
  rm -rf ${CrashCollectionDirectory}/1
  
  fct_echo "Collect log for unplanned CPE outage (Seq=${RANDOM_NBR})" >>${CrashCollectionDirectory}/log_hist
}
fct_delete_one_empty_file()
{
  #P1: file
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

fct_delete_empty_files()
{
  #P1: Dest directory
  #P2: file type
#  fct_echo "fct_delete_empty_files : Starting"
  local file
  if [ $# -eq 2 ];then
    for file in `ls -d $1/*.$2 2>/dev/null`
    do
    	[ -d $file ] && continue
      if [ ! -s $file ];then
        fct_echo "Info : Delete empty file - $file"
        rm -f $file
      fi
    done
  else
    for file in `ls -d $1/* 2>/dev/null`
    do
    	[ -d $file ] && continue
      if [ ! -s $file ];then
        fct_echo "Info : Delete empty file - $file"
        rm -f $file
      fi
    done
  fi
#  fct_echo "fct_delete_empty_files : Done"
}
fct_delete_zero_files()
{
  #P1: Dest directory
  #P2: file type
#  fct_echo "fct_delete_zero_files : Starting"
  local file content
  if [ $# -eq 2 ];then
    for file in `ls -d $1/*.$2 2>/dev/null`
    do
    	[ -d $file ] && continue
    	content=$(strings $file)
      if [ "R${content}" = "R" ];then
        fct_echo "Info : Delete zero file - $file"
        rm -f $file
      fi
    done
  else
    for file in `ls -d $1/* 2>/dev/null`
    do
    	[ -d $file ] && continue
    	content=$(strings $file)
      if [ "R${content}" = "R" ];then
        fct_echo "Info : Delete zero file - $file"
        rm -f $file
      fi
    done
  fi
#  fct_echo "fct_delete_zero_files : Done"
}
fct_delete_wrong_cert()
{
  #P1: Dest directory
  #P2: file type
#  fct_echo "fct_delete_wrong_cert : Starting"
  local file content
  for file in `ls -d $1/*.$2 2>/dev/null`
  do
  	[ -d $file ] && continue
  	echo $file |grep -E "key|internalkey|webkey|webdhparam|key\.pem" &>/dev/null
  	[ $? -eq 0 ] && continue
  	openssl x509 -noout -text -in $file &>/dev/null
    if [ $? -ne 0 ];then
      fct_echo "Error : Delete invalid Cert file - $file"
      rm -f $file
    fi
  done
#  fct_echo "fct_delete_wrong_cert : Done"
}
fct_delete_corrupt_uci_files()
{
	#P1: UCI file directory
  local file
	for file in `ls -d $1/* 2>/dev/null`
	do
		[ -d $file ] && continue
  	echo $file |grep -E "id_rsa|\.txt" &>/dev/null
  	[ $? -eq 0 ] && continue
		uci show $file &>/dev/null
		if [ $? -ne 0 ]; then
			fct_echo "Error : Delete Corrupted UCI file - $file"
			rm -f $file
		fi
	done
}	
fct_delete_corrupt_json()
{
	#P1: json file
	if [ -f $1 ];then
	  cat $1 |jq . &>/dev/null
	  if [ $? -ne 0 ];then
	  	fct_echo "Info : Delete corrupt json - $1"
	  	rm -f $1
	  fi
  fi
}	
fct_check_db_file()
{
	#P1:db file
	[ ! -f $1 ] && return
	
	type dbcheck &>/dev/null
	[ $? -ne 0 ] && return
	fct_echo "Info : Check DB file integrity - $1"
	dbcheck $1
	if [ $? -ne 0 ];then
		fct_echo "Info : $1 is corrupted, delete it now"
		rm -f $1
	fi
}
	
fct_delete_corrupt_files()
{
  #P1: directory
	fct_echo "Delete Corrupt Files ($1) : Starting"
	rm -rf $1/lost\+found
  fct_delete_empty_files $1/factory 
  fct_delete_zero_files $1/factory pem
  fct_delete_wrong_cert $1/factory pem

  fct_delete_empty_files $1/cert 
  fct_delete_zero_files $1/cert pem
  fct_delete_wrong_cert $1/cert pem

  fct_delete_empty_files $1/remount 
  fct_delete_zero_files $1/remount
  fct_delete_corrupt_uci_files $1/remount

  fct_delete_empty_files $1/uci_${RUNNINGVERSION}_${RUNNINGPART} 
  fct_delete_zero_files $1/uci_${RUNNINGVERSION}_${RUNNINGPART} 
  fct_delete_corrupt_uci_files $1/uci_${RUNNINGVERSION}_${RUNNINGPART} 

  fct_delete_empty_files $1/uci_${ALTERNATIVEVERSION}_${ALTERNATIVEPART} 
  fct_delete_zero_files $1/uci_${ALTERNATIVEVERSION}_${ALTERNATIVEPART}
  fct_delete_corrupt_uci_files $1/uci_${ALTERNATIVEVERSION}_${ALTERNATIVEPART}


  fct_delete_empty_files $1/uci 
  fct_delete_zero_files $1/uci
  fct_delete_corrupt_uci_files $1/uci

  [ -d $1/lib64 ] && {
  	fct_delete_empty_files $1/lib64
  	fct_delete_zero_files $1/lib64 version 
  }

  [ -d $1/lib32 ] && {
  	fct_delete_empty_files $1/lib32
  	fct_delete_zero_files $1/lib32 version 
  }
  
  fct_delete_empty_files $1/download 
  fct_delete_empty_files $1/remountfile
  
  fct_delete_one_empty_file $1/config_encryption.cfg
  fct_delete_one_empty_file $1/config_encryption.cfg.bak 
  fct_check_db_file $1/config_encryption.cfg
  fct_check_db_file $1/config_encryption.cfg.bak 
  
  fct_delete_one_empty_file $1/DataMigration.json
  
  fct_delete_corrupt_json $1/DataMigration.json
  fct_delete_corrupt_json $1/easymesh/ecd_dbg_db.json
  fct_delete_corrupt_json $1/easymesh/ecd_node_info_db.json
  fct_delete_corrupt_json $1/easymesh/ecd_config_db.json

  fct_delete_empty_files $1/ssh 
  fct_delete_zero_files $1/ssh
  
  fct_echo "Delete Corrupt Files ($1) : Done"
}	

fct_recover_files_from_backup_to_configs()
{
	 #P1: backup directory
	 #P2: restore directory
	 fct_echo "Recover Config Files From Backup : Starting"
	 local filelist backupfile file 
   filelist=$(find $1 -type f -name "*")
   while read backupfile
   do
     file=$(echo $backupfile | sed "s#^$1/#$2/#")
     if [ ! -f $file ];then
       if [ "$file" != "/configs/processed_reboot_originator" ] &&\
          [ "$file" != "/configs/reboot_originator" ] &&\
          [ "$file" != "/configs/processed_factoryreset_originator" ] &&\
          [ "$file" != "/configs/factoryreset_originator" ] &&\
          [ "$file" != "/configs/last_processed_factoryreset_originator" ] &&\
          [ "$file" != "/configs/swm_syncenv" ];then     	
     	     fct_echo "Info: Copy $backupfile to $file"
     	     cp $backupfile $file
     	 fi
     fi
   done <<< "$filelist"	 
	 fct_echo "Recover Config Files From Backup : Done"
}	
fct_recover_files_from_backup()
{
	if [ "R${SWMSTATE}" != "R" ]&&[ "${SWMSTATE}" = "Activated" ];then
			if [ "R${ALTERNATIVE_RELEASE}" != "R" ];then
		  	if [ ${ALTERNATIVE_RELEASE} -le 210103 ];then
  				fct_echo "Info: SW upgrade from SW(${ALTERNATIVEVERSION}), delete ${CONFIG_BACKUP}"
  				rm -rf ${CONFIG_BACKUP}
  				return
  			fi
  		fi
	fi
  fct_delete_corrupt_files ${CONFIG_BACKUP}
  fct_delete_corrupt_files /configs
  fct_recover_files_from_backup_to_configs  ${CONFIG_BACKUP}  /configs
  
}		
fct_resolve_init_conf()
{
	#P1: conf file
	fct_echo "Resolv init Conf : Starting"
	local line type source target mode command script
	while read line
	do
			type=$(echo "$line" | awk '{print $1}')
			if [ "$type" = "file" ];then
			  source=$(echo "$line" | awk '{print $2}')	
			  target=$(echo "$line" | awk '{print $3}')	
			  mode=$(echo "$line" | awk '{print $4}')	
			  [ ! -f ${source} ] && continue
			  [ "R${target}" = "R" ] && continue
			  fct_echo "Info : Copy ${source} to ${target}"
			  cp -f ${source} ${target}
			  [ "R${mode}" = "R" ] && continue
			  fct_echo "Info : chmod ${target} to ${mode}"
			  chmod ${mode} ${target}
			elif [ "$type" = "command" ];then
				command=$(echo "$line" |sed 's/^command //')
				if [ "R${command}" != "R" ];then
					fct_echo "Info : Run command ${command}"
					$command 
				fi
			elif [ "$type" = "script" ];then
				script=$(echo "$line" |sed 's/^script //')
				if [ "R${script}" != "R" ];then
					fct_echo "Info : Run script ${script}"
					bash ${script} 
				fi
			fi
	done <$1
	fct_echo "Resolv init Conf : Done"
}	
fct_sync_uboot_env()
{
	#P1: file
	#P2: fromfile or tofile
	#P3: key
	local cv v
	cv=$(fw_printenv $3 2>/dev/null  | awk -F= '{print $2}')
	cv=$(echo ${cv})
	v=$(cat $1 2>/dev/null |grep -E "^$3=" |awk -F= '{print $2}')
	v=$(echo $v)
	if [ "$2" = "tofile" ];then
	  [ "R${cv}" = "R" ] && return
	  if [ "R${cv}" != "R${v}" ];then
	  	fct_echo "Info : Sync uboot env $3 (${cv}) to $1 (${v})" 
	  	sed -i "/^$3=/d" $1
	  	echo "$3=${cv}" >>$1  
	  fi
	elif  [ "$2" = "fromfile" ];then
	  [ "R${v}" = "R" ] && return
	  if [ "R${cv}" != "R${v}" ];then
	  	fct_echo "Info : Sync env $3 from $1 (${v}) to uboot (${cv})" 
	  	fw_setenv $3 ${v}
	  fi
	fi
}	
fct_sync_sbl_env()
{
	#P1: file
	#P2: fromfile or tofile
	#P3: key
	local cv v
	#cv=$(dual swm read $3 2>/dev/null  | awk '{print $2}')
	cv=$(dual swm read $3 2>/dev/null  | sed 's/^Read //')
	cv=$(echo ${cv})
	v=$(cat $1 |grep -E "^$3=" |awk -F= '{print $2}')
	v=$(echo $v)
	if [ "$2" = "tofile" ];then
	  [ "R${cv}" = "R" ] && return
	  if [ "R${cv}" != "R${v}" ];then
	  	fct_echo "Info : Sync uboot env $3 (${cv}) to $1 (${v})" 
	  	sed -i "/^$3=/d" $1
	  	echo "$3=${cv}" >>$1  
	  fi
	elif  [ "$2" = "fromfile" ];then
	  [ "R${v}" = "R" ] && return
	  if [ "R${cv}" != "R${v}" ];then
	  	fct_echo "Info : Sync env $3 from $1 (${v}) to uboot (${cv})" 
	  	dual swm write  $3 "${v}" 2>/dev/null
	  fi
	fi

}	
fct_sync_swm_env()
{
	fct_echo "Sync SWM Env To File : Starting"
	local value direction need_sync
	[ ! -f ${SWMState} ]  && touch ${SWMState}
	[ ! -f ${ModemSWMState} ]  && touch ${ModemSWMState}
	chmod 600 ${SWMState}
	chmod 600 ${ModemSWMState}
	
	direction=tofile
	[ -f /configs/swm_syncenv ] && direction=fromfile 
	
	need_sync=1
	value=$(cat ${CONFIG}|jq .SWMParams.DisableEnvSync |sed 's/"//g')	
	[ "${value}" = "true" ] && need_sync=0
  
	if [ "${ROLE}" = "CONTROLLER" ]||[ "${ROLE}" = "ALLINONE" ];then
		#Always from uboot to file
		fct_sync_uboot_env ${SWMState} tofile ActivePartitionGroup
		fct_sync_uboot_env ${SWMState} tofile ActivatingAlternativePartition
		
		#To be disabld from r2105
		if [ "${need_sync}" = "1" ];then
	    	fct_sync_uboot_env ${SWMState} ${direction} PartitionGroupAImageVersion
	    	fct_sync_uboot_env ${SWMState} ${direction} PartitionGroupBImageVersion
        	fct_sync_uboot_env ${SWMState} ${direction} SWMState
	    	fct_sync_uboot_env ${SWMState} ${direction} DownloadImage
	    	fct_sync_uboot_env ${SWMState} ${direction} DownloadImagePartition
	    	fct_sync_uboot_env ${SWMState} ${direction} DownloadImageModemPartition
	    	fct_sync_uboot_env ${SWMState} ${direction} DownloadImageState
	    	fct_sync_uboot_env ${SWMState} ${direction} ForceUpgradeModemImage
	    	fct_sync_uboot_env ${SWMState} ${direction} TR069Ack
	    	fct_sync_uboot_env ${SWMState} ${direction} SWMFailureCause
	    	fct_sync_uboot_env ${SWMState} ${direction} CheckingFirmwareVersionInServer
	    	fct_sync_uboot_env ${SWMState} ${direction} LatestFirmwareVersionInServer
	    	fct_sync_uboot_env ${SWMState} ${direction} DelayActivation
	    	fct_sync_uboot_env ${SWMState} ${direction} ActivationInAssignedTimeSlot
	    	fct_sync_uboot_env ${SWMState} ${direction} OTATrigger  
        	
	    	fct_sync_uboot_env ${SWMState} ${direction} ActivateNewLicenseFile
	    	fct_sync_uboot_env ${SWMState} ${direction} CleanFlag             
	    	fct_sync_uboot_env ${SWMState} ${direction} LastUpdateFWTime      
	    	fct_sync_uboot_env ${SWMState} ${direction} Commandkey            
	    	fct_sync_uboot_env ${SWMState} ${direction} StartTime             
	    	fct_sync_uboot_env ${SWMState} ${direction} TriggerByRebootRPC    
	    	fct_sync_uboot_env ${SWMState} ${direction} LastState    
        	[ -f /configs/swm_syncenv ] &&  	rm -f /configs/swm_syncenv
    	fi
    
		fsync ${SWMState}
	fi
	if [ "${ROLE}" = "ALLINONE" ];then
		#Always from uboot to file
#	  fct_sync_uboot_env ${ModemSWMState} tofile ActiveModemPartitionGroup
	  fct_sync_uboot_env ${ModemSWMState} tofile ActivePartitionGroup
	  	  
	  #To be disabld from r2105
	  if [ "${need_sync}" = "1" ];then
	    fct_sync_uboot_env ${ModemSWMState} ${direction} PartitionGroupAModemImageVersion
	    fct_sync_uboot_env ${ModemSWMState} ${direction} PartitionGroupBModemImageVersion
	    fct_sync_uboot_env ${ModemSWMState} ${direction} SWMAgentState
	    fct_sync_uboot_env ${ModemSWMState} ${direction} OngoingOperation
	    fct_sync_uboot_env ${ModemSWMState} ${direction} ModemSDKVersion
      [ -f /configs/swm_syncenv ] &&  	rm -f /configs/swm_syncenv
	  fi
	  
	  fsync ${ModemSWMState} 
	elif [ "${ROLE}" = "MODEM" ];then
		#Always from uboot to file
#	  fct_sync_sbl_env ${ModemSWMState} tofile ActiveModemPartitionGroup
	  fct_sync_uboot_env ${ModemSWMState} tofile ActivePartitionGroup
	  fct_sync_sbl_env ${ModemSWMState} tofile ActivatingAlternativePartition
	  
	  #To be disabld from r2105
	  if [ "${need_sync}" = "1" ];then
	    fct_sync_sbl_env ${ModemSWMState} ${direction} PartitionGroupAModemImageVersion
	    fct_sync_sbl_env ${ModemSWMState} ${direction} PartitionGroupBModemImageVersion
	    fct_sync_sbl_env ${ModemSWMState} ${direction} SWMAgentState
	    fct_sync_sbl_env ${ModemSWMState} ${direction} OngoingOperation
	    fct_sync_sbl_env ${ModemSWMState} ${direction} ModemSDKVersion
	    fct_sync_sbl_env ${ModemSWMState} ${direction} CleanFlag
      [ -f /configs/swm_syncenv ] &&	rm -f /configs/swm_syncenv
	  fi
	  
	  fsync ${ModemSWMState} 
  fi

  value=$(cat ${CONFIG}|jq .SWMParams.GenerateSyncFlagFile |sed 's/"//g')	
  if [ "${value}" = "true" ];then
  	[ ! -f /configs/swm_syncenv ] &&	{
  		echo "Important:" >/configs/swm_syncenv
  		echo "  Please never delete this file!" >>/configs/swm_syncenv
  		echo "  This file indicates R2102&R2103&2104 to sync env from file to uboot" >>/configs/swm_syncenv
  		chmod 600 /configs/swm_syncenv
  	}
  fi
	
	fct_echo "Sync SWM Env To File : Done"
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
  SWMSTATE=
  if [ -f /configs/SWMState ];then
    ALTERNATIVEVERSION=$(grep "PartitionGroup${ALTERNATIVEPART}ImageVersion" /configs/SWMState |awk -F= '{print $2}')
    ALTERNATIVEVERSION=$(echo ${ALTERNATIVEVERSION})
    ALTERNATIVE_RELEASE=$(echo ${ALTERNATIVEVERSION}|awk -F_ '{print $2}'|cut -c 2-7)
    
    SWMSTATE=$(grep "SWMState" /configs/SWMState |awk -F= '{print $2}')
    SWMSTATE=$(echo ${SWMSTATE})
  fi
  fct_echo "Info: ActivePartitionGroup (${RUNNINGPART}), Version(${RUNNINGVERSION})"
  fct_echo "Info: AlternativePartitionGroup (${ALTERNATIVEPART}), Version(${ALTERNATIVEVERSION})"
  fct_echo "Info: SWMSTATE (${SWMSTATE})"
}
fct_check_remote_preconfig()
{
	if [ "R${SWMSTATE}" != "R" ]&&[ "${SWMSTATE}" = "Activated" ];then
		if [ -f /configs/precfg_remote_encryption.xml ]&&[ ! -f /configs/precfg_version ];then
			if [ "R${ALTERNATIVE_RELEASE}" != "R" ];then
		  		if [ ${ALTERNATIVE_RELEASE} -le 210103 ];then
  					fct_echo "Info: Genreate /configs/precfg_version (${ALTERNATIVEVERSION})"
  					echo "${ALTERNATIVEVERSION}" >/configs/precfg_version
  				fi
  			else
  				fct_echo "Warning: /configs/precfg_version is missing and no ALTERNATIVEVERSION found)"
  			fi
		fi
	fi
  	
}	
fct_check_remote_preconfig_bak()
{
	[ ! -f /configs/precfg_remote_encryption.xml ] && {
		[ -f /configs/precfg_version ] && rm -f /configs/precfg_version
		return
	}
  
  	if [ ! -f /configs/precfg_version ];then
  		fct_echo "Info: Generate /configs/precfg_version"
  		cat /etc/SWVersion > /configs/precfg_version 
  		return
  	fi
  	
  	PRECONFIG_RELEASE=$(cat /configs/precfg_version |awk -F_ '{print $2}'|cut -c 2-7)
  	if [ "${RUNNING_RELEASE}" != "${PRECONFIG_RELEASE}" ];then
  		fct_echo "Info: RUNNING_RELEASE(${RUNNING_RELEASE}) is not same as PRECONFIG_RELEASE(${PRECONFIG_RELEASE}), delete downloaded remote preconfig"
  		rm -f /configs/precfg_version /configs/precfg_remote_encryption.xml /configs/download/plmnmappingtable.fo &>/dev/null
  	fi
}	

fct_clean_mini_dump()
{
	#P1: core nbr to be persisted
	#Delete mini dump files
	local  NBR i j k list line dirs dirlist dir nbr
	NBR=$1
	
	#Delete files in root dir
	i=0
	list=$(ls -lt ${MINIDUMP_DIR}|grep -E "^-"|awk '{print $9}')
	if [ "R${list}" != "R" ];then
		while read line
		do
			i=$(( $i + 1 ))
			[ $i -le $NBR ] && continue
			fct_echo "Info: Delete mini dump file - ${line}"
			rm -f ${line}
		done <<< "${list}"
	fi
	
	#Delete subdirs 
	dirs=$(ls -lt ${MINIDUMP_DIR}|grep -E "^d"|awk '{print $9}')
	if [ "R${dirs}" != "R" ];then
		while read line
		do
		  dir=$(echo "${line}" |grep -F "." |sed 's/^.*\.//g')
			if [ "R${dir}" != "R" ];then
			  #dirlist="$dirlist $dir"
			  echo $dir >>/tmp/dir$$
			fi
		done <<< "${dirs}"
		dirlist=$(cat /tmp/dir$$ |sort |uniq)
		rm -f /tmp/dir$$
		dirlist=( $dirlist )
		
		nbr=`echo ${#dirlist[@]}`
		for (( i = 0; i < $nbr ; i ++ ))
		do
			j=0
			list=$(ls -ldt ${MINIDUMP_DIR}/*.${dirlist[i]} |grep -E "^d"|awk '{print $9}')
			while read line
			do
			  j=$(( $j + 1 ))
				[ $j -le $NBR ] && continue
				fct_echo "Info: Delete mini dump file - ${line}"
				rm -rf ${line}
			done <<< "${list}"
		done
	fi
}

fct_clean_mini_dumps()
{
	local COREDUMP_NBR REQUIRED i avail
	COREDUMP_NBR=5
	REQUIRED=10000
	for (( i = ${COREDUMP_NBR}; i > 0 ; i -- ))
	do
		fct_clean_mini_dump ${i}
		avail=$(df -P ${MINIDUMP_DIR} |tail -n 1|awk '{print $4}')
		if [ ${avail} -gt ${REQUIRED} ];then
			break
		fi
	done
	
}	
fct_get_rebootcounter()
{
	fw_printenv RebootCounter &>/tmp/RebootCounter 
}	

fct_recover_opid()
{
  local riopid nbr i file
  nbr=$(cat /etc/hb/HB_Config.json |jq '.FactoryResetParams.DisableRIOPIDRecoveryFileList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ]&& [ "$nbr" != "0" ];then
    i=0
    while [ $i -lt $nbr ]
    do
      file=$(cat /etc/hb/HB_Config.json |jq ".FactoryResetParams.DisableRIOPIDRecoveryFileList[$i]"|sed 's/"//g')
      [ -f $file ] && return
      i=$(( $i + 1))
    done
  fi
  
  if [ -f /configs/factory/opid ];then
    DefaultOPID=$(cat /configs/factory/opid)
    DefaultOPID=$(echo ${DefaultOPID})
    if [ "R${DefaultOPID}" = "R" ];then
      fct_get_json /etc/hb/HB_Config.json ".SysParams.DefaultOPID" DefaultOPID
    fi
  else
    fct_get_json /etc/hb/HB_Config.json ".SysParams.DefaultOPID" DefaultOPID
  fi
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    riopid=$(ri_host get OperatorID|awk '{print $2}')
    if [ "${DefaultOPID}" != "${riopid}" ];then
    	fct_echo "Info: Recover RI OperatorID to ${DefaultOPID}"
    	ri_host set OperatorID ${DefaultOPID}
    fi
  fi
}
fct_reset_sbl_env()
{
	local nbr i Key
	nbr=$(cat  ${CONFIG} |jq '.FactoryResetParams.DeepFactoryResetModemEnvList|length')
	if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
	  fct_echo "Info: No DeepFactoryResetModemEnvList is defined"
	else
		for (( i = 0 ; i < $nbr ; i ++ ))
		do
		    Key=$(cat ${CONFIG} |jq ".FactoryResetParams.DeepFactoryResetModemEnvList[$i]"|sed 's/"//g')
		    Key=$(echo ${Key})
		    if [ "R$Key" != "R" ] && [ "$Key" != "null" ];then
		    	fct_echo "Info: Delete sbl env - ${Key}"
		    	dual swm write  $Key 2>/dev/null
		    fi
		done
	fi
	
}
fct_reset_uboot_env()
{
	local nbr i Key
	nbr=$(cat  ${CONFIG} |jq '.SWMParams.RecordKeyList|length')
	if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
	  fct_echo "Info: No RecordKeyList is defined"
	else
		for (( i = 0 ; i < $nbr ; i ++ ))
		do
		    Key=$(cat ${CONFIG} |jq ".SWMParams.RecordKeyList[$i].Key"|sed 's/"//g')
		    Key=$(echo ${Key})
		    if [ "R$Key" != "R" ] && [ "$Key" != "null" ];then
		    	fct_echo "Info: Delete uboot env - ${Key}"
		    	fw_setenv $Key
		    fi
		done
	fi

	nbr=$(cat  ${CONFIG} |jq '.FactoryResetParams.DeepFactoryResetEnvList|length')
	if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
	  fct_echo "Info: No DeepFactoryResetEnvList is defined"
	else
		for (( i = 0 ; i < $nbr ; i ++ ))
		do
		    Key=$(cat ${CONFIG} |jq ".FactoryResetParams.DeepFactoryResetEnvList[$i]"|sed 's/"//g')
		    Key=$(echo ${Key})
		    if [ "R$Key" != "R" ] && [ "$Key" != "null" ];then
		    	fct_echo "Info: Delete uboot env - ${Key}"
		    	fw_setenv $Key
		    fi
		done
	fi
}	
fct_delete_directory()
{
	#P1: directory
	if [ -d $1 ];then
		fct_echo "Info: Delete all files in $1"
		rm -rf $1/*
	fi
}	
fct_reset_configs_directory()
{
	local filelist file 
	filelist=$(ls -1 /configs)
   while read file
   do
     if [ "${file}" != "factory" ] && [ "${file}" != "cert" ] && [ "${file}" != "permanent" ];then
     	fct_echo "Info: Delete /configs/${file}"
     	rm -rf /configs/${file}
     fi
	done <<< "$filelist"	 	
	
}
fct_reset_container_directory()
{
	local filelist file 
	filelist=$(ls -1 /container)
   while read file
   do
     if [ "${file}" != "docker" ];then
     	fct_echo "Info: Delete /container/${file}"
     	rm -rf /container/${file}
     fi
	done <<< "$filelist"	 	

	filelist=$(ls -1 /container/docker)
   while read file
   do
     if [ "${file}" != "tar" ];then
     	fct_echo "Info: Delete /container/docker/${file}"
     	rm -rf /container/docker/${file}
     fi
	done <<< "$filelist"	 	
}	
fct_check_deep_factory_reset()
{
	#P1: ROLE	 
	local flag originator
	originator=
	DEEPFACTORYRESET=0
	
	if [ "$1" = "CONTROLLER" ]||[ "$1" = "ALLINONE" ];then
		flag=$(fw_printenv -n factory_reset_flag 2>/dev/null)
	else
		if [ -x /usr/bin/dual ];then
			flag=$(/usr/bin/dual swm read factory_reset_flag   2>/dev/null | awk '{print $2}')
		fi
	fi
	if [ "${flag}" = "3" ]; then
	    #Deep factory reset
	    DEEPFACTORYRESET=1
	    if [ -f /configs/factoryreset_originator  ];then
        	originator=$(cat /configs/factoryreset_originator)
        fi
        fct_echo "Info: Deep factory reset is triggered - ${originator} !"
        
        #Delete files
        fct_delete_directory /log
		if [ "$1" = "CONTROLLER" ]||[ "$1" = "ALLINONE" ];then
			fct_delete_directory /swr
			[ -d /container ] && fct_reset_container_directory
			fct_reset_configs_directory
			fct_reset_uboot_env
			fct_recover_opid
		else
			fct_reset_configs_directory
			fct_reset_sbl_env
		fi
		
    fi

}	
fct_record_partition_and_uptime()
{
  #Record running partition & uptime
  local ActivePartitionGroup partition md5
  [ ! -f /configs/uptime ] && touch /configs/uptime
  if [ "${ROLE}" = "CONTROLLER" ]||[ "${ROLE}" = "ALLINONE" ];then
	ActivePartitionGroup=$(fw_printenv ActivePartitionGroup 2>/dev/null|awk -F= '{print $2}')
	if [ ${ActivePartitionGroup} -eq 0 ];then
		partition=1
	elif [ ${ActivePartitionGroup} -eq 1 ];then
		partition=2
	else
		return
	fi
  elif [ "${ROLE}" = "MODEM" ];then  	
  	ActivePartitionGroup=$(dual swm read ActivePartitionGroup 2>/dev/null|awk '{print $2}')
  	if [ "${ActivePartitionGroup}" = "A" ];then
		partition=1
	elif [ "${ActivePartitionGroup}" = "B" ];then
		partition=2
	else
		return
	fi
  fi
  md5=$(md5sum /configs/uptime |awk '{print $1}')
  (echo -n "${md5} ${partition}:" && cat /proc/uptime|awk  '{print $1}') >/configs/tmp_uptime
  chmod 600 /configs/tmp_uptime
}
fct_check_kernel_panic()
{
	#return 0: no panic 
	#return 1: panic
	if [ "${ROLE}" = "CONTROLLER" ] || [ "${ROLE}" = "MODEM" ];then
		if [ -f /tmp/crash_dump_log ];then
			return 1
		else
			return 0
		fi
	elif [ "${ROLE}" = "ALLINONE" ];then
		if [ -f /tmp/crash_dump_log ];then
			return 1
		else
			return 0
		fi
	else
		return 0
	fi	
}	
fct_update_uptime()
{
	local info md5 tmpmd5
	[ ! -f /configs/tmp_uptime ] && return
	if [ -f /configs/uptime ];then
		md5=$(md5sum /configs/uptime |awk '{print $1}')
		tmpmd5=$(cat /configs/tmp_uptime |awk '{print $1}')
		if [ "${md5}" = "${tmpmd5}" ];then
			fct_check_kernel_panic
			[ $? -eq 0 ] && {
				fct_echo "Info: No kernel panic happened. Perhaps power cycle happened, skip uptime update"
				return
			}
			info=$(cat /configs/tmp_uptime |awk '{print $2}')
			fct_echo "Info: Add uptime (${info}) to /configs/uptime"
			echo "$info" >>/configs/uptime
		fi
	else
		info=$(cat /configs/tmp_uptime |awk '{print $2}')
		fct_echo "Info: Store uptime (${info}) to /configs/uptime"
		echo "$info" >>/configs/uptime
		chmod 600 /configs/uptime
	fi
	rm /configs/tmp_uptime
}	
fct_enter_sleep()
{
	while true
	do	
		sleep 60
	done
}	
fct_enable_root_login()
{
	#P1: sshd config file
    grep -E "^PermitRootLogin no" $1 &>/dev/null
    if [ $? -eq 0 ];then
      fct_echo "Info: Enable remote root login again!"
      sed -i 's/^PermitRootLogin no/PermitRootLogin yes/' $1
    fi

    grep -E "^PermitRootLogin yes" $1 &>/dev/null
    if [ $? -ne 0 ];then
      fct_echo "Info: Enable remote root login again!"
      grep -E "^PermitRootLogin " $1 &>/dev/null
      if [ $? -eq 0 ];then
        sed -i 's/^PermitRootLogin.*/PermitRootLogin yes/' $1
      else
        echo "PermitRootLogin yes" >>$1
      fi
    fi
    
    grep -E "^AllowUsers" $1 &>/dev/null
    if [ $? -eq 0 ];then
      sed -i '/^AllowUsers/d' $1
    fi
}
fct_enable_debug_sshd()
{
	[ ! -x  /usr/sbin/sshd ] && return 0
	[ ! -f  /etc/ssh/sshd_config_ext ] && return 0

	if [ "${ROLE}" = "CONTROLLER" ];then
		/etc/rc.d/S09qca-iot start
		/etc/rc.d/S10boot boot
	fi
	ifconfig br-lan &>/dev/null
	if [ $? -ne 0 ];then
		brctl addbr br-lan
	fi
	brctl addif br-lan eth0
	brctl addif br-lan eth1
	brctl addif br-lan eth2
	ifconfig eth0 up 
	ifconfig eth1 up 
	ifconfig eth2 up 
	ifconfig br-lan up 
	ifconfig br-lan 192.168.1.1 

	fct_echo "Start sshd for debug purpose"
	mkdir -p /var/run
	mkdir -p /var/log
	mkdir -p /var/lock
	mkdir -p /var/state
	mkdir -p /var/tmp
	mkdir -p /var/log
	touch /var/log/wtmp
	touch /var/log/lastlog     
	touch /var/log/btmp	
	if [ -f /rom/etc/debug_load ];then
		cp -p /etc/ssh/sshd_config_ext /tmp
		fct_enable_root_login /tmp/sshd_config_ext
		start-stop-daemon -S -b -x /usr/sbin/sshd -- -p 22 -f /tmp/sshd_config_ext
	else
		start-stop-daemon -S -b -x /usr/sbin/sshd -- -p 22 -f /etc/ssh/sshd_config_ext
	fi
	
	
	if [ "${ROLE}" = "ALLINONE" ];then
		fct_echo "Start adb shell for debug purpose"
		/etc/init.d/usb.init start
		modem_usb_control 1
	fi
}
	
fct_check_restart_info()
{
  #/tmp/disable_pcie_check indicates platform not to reboot device in case of pcie failure
  local lines line total_seconds need_stop uptime sshd_started
  CONFDIR=/configs
  sshd_started=0
  fct_echo "Checking Restart Info : Starting!"
  if [ ! -f ${CONFDIR}/uptime ];then
  	fct_echo "Checking Restart Info : Done!"
    return 0
  fi

  fct_get_json ${CONFIG} ".DiagMgntParams.ConsecutiveRestartTimes" ConsecutiveRestartTimes
  fct_get_json ${CONFIG} ".DiagMgntParams.ConsecutiveRestartPeriod" ConsecutiveRestartPeriod
  fct_get_json ${CONFIG} ".DiagMgntParams.ConsecutiveRestartStopTimer" ConsecutiveRestartStopTimer
  fct_get_json ${CONFIG} ".DiagMgntParams.ConsecutiveRestartEnableSSHD" ConsecutiveRestartEnableSSHD
  
  sed -i '/^[[:space:]]*$/d' ${CONFDIR}/uptime

  #Make sure the recorded restart times >= threshold
  lines=$(cat ${CONFDIR}/uptime |wc -l )
  if [ "${lines}" -lt ${ConsecutiveRestartTimes:-"5"} ];then
    fct_echo "Info: Lines of ${CONFDIR}/uptime (${lines}) < ${ConsecutiveRestartTimes:-"5"}, return!"
    fct_echo "Checking Restart Info : Done!"
    return 0
  fi 
  
  #Compare the sum of time for last 5 restarts to threshold  
  tail -n ${ConsecutiveRestartTimes:-"5"} ${CONFDIR}/uptime >/tmp/uptime$$
  cat /tmp/uptime$$
  total_seconds=0
  need_stop=1
  while read line
  do
    uptime=$(echo $line|awk -F: '{print $2}'|awk -F. '{print $1}'|sed 's/^0*//g')
    total_seconds=$(( ${total_seconds} + ${uptime} ))
    if [ ${total_seconds} -gt ${ConsecutiveRestartPeriod} ];then
      fct_echo "The total running period (${total_seconds}) > ${ConsecutiveRestartPeriod}s, return!"
      need_stop=0
      break
    fi
  done </tmp/uptime$$
  
  rm -rf /tmp/uptime$$
  if [ ${need_stop} -eq 1 ];then
    echo "0:${ConsecutiveRestartPeriod}" >>${CONFDIR}/uptime
    fct_echo "Info: The total running period (${total_seconds}) < ${ConsecutiveRestartPeriod}s,wait ${ConsecutiveRestartStopTimer}s to start!"
    if [ "${ROLE}" != "MODEM" ];then 
    	if [ -f /rom/etc/debug_load ];then
    		fct_echo "Info: Enable debug sshd"
    		fct_enable_debug_sshd
    		sshd_started=1
    	else
    		if [ "${ConsecutiveRestartEnableSSHD}" = "true" ];then
    			fct_echo "Info: Enable debug sshd"
	    		fct_enable_debug_sshd
	    		sshd_started=1
    		fi
    	fi
    fi
    cat ${LOGFILE} >>/log/lowSeverity
    sleep ${ConsecutiveRestartStopTimer}
    if [ ${sshd_started} -eq 1 ];then 
    	fct_echo "Info: Disable debug sshd"
		brctl delif br-lan eth0 
		brctl delif br-lan eth1 
		brctl delif br-lan eth2 
		ifconfig br-lan down
		brctl delbr br-lan    	
		killall -9 sshd
		rm -f /tmp/sshd_config_ext &>/dev/null
    fi
  fi
  fct_echo "Checking Restart Info : Done!"
}
fct_get_swm_key()
{
	#P1: file
	#P2: key
	#P3: variant
	v=$(cat $1 2>/dev/null |grep -E "^$2=" |awk -F= '{print $2}')
	v=$(echo $v)
	eval "${3}=\${v}"
}	
fct_clean_customized_swm_env()
{
	fct_echo "Clean Customized SWM Env : Starting!"
	local nbr i Key Release 
	local Key_SWMState Key_DownloadImage  Key_DownloadImagePartition DownloadRelease OldRelease OldPartition OldImage
	
	#Must be activated state.
	fct_get_swm_key  ${SWMState} SWMState Key_SWMState 
	if [ "R${Key_SWMState}" = "R" ]||[ "${Key_SWMState}" != "Activated" ];then
		return
	fi
	
	#Activated partition must be the one flashed with downloaded image
	fct_get_swm_key  ${SWMState} DownloadImagePartition Key_DownloadImagePartition
	if [ "R${Key_DownloadImagePartition}" = "R" ]||[ "${Key_DownloadImagePartition}" = "NULL" ];then
		return
	fi
	ActivePartitionGroup=$(fw_printenv ActivePartitionGroup 2>/dev/null|awk -F= '{print $2}')
	if [ $ActivePartitionGroup -eq 0 ]&&[ "${Key_DownloadImagePartition}" = "A" ] ;then
		OldPartition=B
		fct_get_swm_key  ${SWMState} PartitionGroup${OldPartition}ImageVersion OldImage
	elif [ $ActivePartitionGroup -eq 1 ]&&[ "${Key_DownloadImagePartition}" = "B" ] ;then
		OldPartition=A
		fct_get_swm_key  ${SWMState} PartitionGroup${OldPartition}ImageVersion OldImage
	else
		return
	fi
	
	#Downloaded image version must be greater than old image version
	fct_get_swm_key  ${SWMState} DownloadImage Key_DownloadImage
	if [ "R${Key_DownloadImage}" = "R" ]||[ "${Key_DownloadImage}" = "NULL" ];then
		return
	fi
	DownloadRelease=$( echo ${Key_DownloadImage} |awk -F_ '{print $2}'|cut -c 2-5 )
	OldRelease=$(echo ${OldImage}  |awk -F_ '{print $2}'|cut -c 2-5)
	if [ ${OldRelease} -ge ${DownloadRelease} ] ;then
		return
	fi
	
	fct_echo "Info: SWMState(${Key_SWMState}), DownloadImage(${Key_DownloadImage}),DownloadImagePartition(${Key_DownloadImagePartition}),OldImage(${OldImage})"
	
	nbr=$(cat ${CONFIG} |jq '.SWMParams.DeleteKeyListOnSWUpgrade|length')
	if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
	  fct_echo "Info: No DeleteKeyListOnSWUpgrade is defined"
	  return
	fi
	for (( i = 0 ; i < $nbr ; i ++ ))
	do
	    Key=$(cat ${CONFIG} |jq ".SWMParams.DeleteKeyListOnSWUpgrade[$i].Key"|sed 's/"//g')
	    Key=$(echo ${Key})
	    if [ "R$Key" = "R" ] || [ "$Key" = "null" ];then
	    	continue
	    fi
	    Release=$(cat ${CONFIG} |jq ".SWMParams.DeleteKeyListOnSWUpgrade[$i].Release"|sed 's/"//g')
	    Release=$(echo ${Release})
	    if [ "R$Release" = "R" ] || [ "$Release" = "null" ];then
	    	continue
	    fi
	    if [ ${DownloadRelease} -ge $Release  ] &&[ ${OldRelease} -lt $Release  ] ;then
		    fct_echo "Info: Delete ${Key}"
			sed -i "/^${Key}=/d" ${SWMState}
			fw_setenv $Key
	    fi
	done
	
	fct_echo "Clean Customized SWM Env : Done!"
}

fct_rand()
{
	min=$1
	max=$(($2-$min+1))
	#RANDOM generates a nbr of [0, 32767]
	num=$(($RANDOM+1000000000))
	echo $(($num%$max+$min))
}	
fct_check_key_pair()
{
	#P1: private key
	#P2: public key
	local private_md5=$(ssh-keygen -y -f $1 |md5sum)
	local public_md5=$(cat $2 |md5sum)
	if [ "${private_md5}" = "${public_md5}" ];then
		return 0
	else
		return 1
	fi
}	
fct_check_host_key()
{
	local type key
	type ssh-keygen &>/dev/null
	[ $? -ne 0 ] && {
		fct_echo "Info: ssh-keygen is missing"
		return
	}
	if [ ! -d /configs/ssh ];then
		fct_echo "Info: Create /configs/ssh"
		mkdir -m 0700 -p /configs/ssh
	fi
    for type in rsa ed25519
    do
        key=/configs/ssh/ssh_host_${type}_key
        if [ ! -f $key ]||[ ! -f ${key}.pub ];then
           	fct_echo "Info: Generate $key"
           	rm -f $key ${key}.pub &>/dev/null
            ssh-keygen -N '' -t $type -f $key 
        else
        	fct_echo "Info: Validate key pair($key ${key}.pub)"
        	fct_check_key_pair $key ${key}.pub
        	if [ $? -ne 0 ];then
        		rm -f $key ${key}.pub &>/dev/null
           		fct_echo "Info: Key pair corruption ($key,${key}.pub), re-generate again"
            	ssh-keygen -N '' -t $type -f $key 
        	else
        		fct_echo "Info: Succeed to validate key pair ($key,${key}.pub)"
        	fi
        fi
        fct_echo "Info: Copy $key & ${key}.pub to /etc/ssh"
        cp -f $key /etc/ssh
        cp -f ${key}.pub /etc/ssh
    done
    mkdir -m 0700 -p /var/empty
}  
fct_check_rngd()
{
	#P1: rngd program name
	if [ -f /etc/init.d/$1 ];then
		pidof $1 &>/dev/null
		if [ $? -ne 0 ];then
			fct_echo "Info: Start $1 now"
			/etc/init.d/$1 start
		else
			fct_echo "Info: $1 is already started"
		fi
	fi
}	
fct_prepare_mtk_wifi_cal_file()
{
	local nbr
	nbr=$(find /lib/modules -name mt_wifi.ko |wc -l )
	if [ "${nbr}" != "0" ];then
		type check_wifi_calfile.sh &>/dev/null && check_wifi_calfile.sh
	fi
}
fct_check_container_log()
{
	#src link
	#dest dir
	[ -h $1 ] && return
	if [ -d $1 ];then
		fct_echo "Info: Delete the directory - $1"
		rm -rf $1
	fi
	if [ ! -d $2 ];then
		fct_echo "Info: Create the directory - $2"
		mkdir -p $2
		chmod 600 $2
	fi
	
	fct_echo "Info: Generate softlink $1 to $2"
	ln -s $2 $1
}
fct_backup_factory_files()
{
	#P1:src dir
	#P2:backup dir
	#P3: dir mode
	[ ! -d $1 ] && return
	rsync -av --delete $1 $2
#	[ ! -d $2 ] && {
#		fct_echo "Info: Backup $1 to $2"
#		mkdir -m $3 -p $2
#		cp -p $1/* $2
#		return
#	}
#	#Only copy newer files to backup dir
#	cp -pu $1/* $2
}

fct_recover_factory_files()
{
	#P1:src dir
	#P2:backup dir
	#P3:src dir + sub dir
	[ ! -d $2 ] && return
	[ ! -d $3 ] && {
		fct_echo "Info: Recover $3 from $2"
		#rsync -av --delete $2 $1
		rsync -av $2 $1
		#mkdir -m $3 -p $1
		#cp -p $2/* $1
	}
}	
fct_check_backup_files()
{
	[ ! -d /backup ] && return
	[ ! -d /configs ] && return
	type rsync &>/dev/null
	if [ $? -ne 0 ];then
		fct_echo "Warning: No rsync found"
		return 1
	fi
	
	fct_backup_factory_files /configs/factory /backup 750
	fsync /backup/factory/*
	fct_recover_factory_files /configs /backup/factory /configs/factory
	fsync /configs/factory/*
	
	fct_backup_factory_files /configs/cert /backup  750
	fsync /backup/cert/*
	fct_recover_factory_files /configs /backup/cert /configs/cert
	fsync /configs/cert/*

	[ ! -d /container ] && return
	[ ! -d /container/docker ] && mkdir -p /container/docker
	fct_backup_factory_files /container/docker/tar /backup 750
	fsync /backup/tar/*
	fct_recover_factory_files /container/docker /backup/tar /container/docker/tar
	fsync /container/docker/tar/*
}	
fct_set_uboot_env()
{
	#P1: env name
	#P2: env value	
	local value 
	value=$(fw_printenv $1  2>/dev/null |awk -F= '{print $2}')
	if [ "$2" != "${value}" ];then
		fct_echo "Info: Set uboot env $1 to $2"
		fw_setenv $1 $2
	fi
}	
fct_check_controller_swm_state()
{
	local value
	value=$(cat /configs/SWMState 2>/dev/null |grep "SWMState="|awk -F= '{print $2}')
	[ "R${value}" = "R" ] && return
	if [ "${value}" = "Committed" ];then
		fct_set_uboot_env SWUpgradeOngoing 0
	else
		fct_set_uboot_env SWUpgradeOngoing 1
	fi
}	
fct_set_sbl_env()
{
	#P1: env name
	#P2: env value	
	local value 
	value=$(dual swm read $1  2>/dev/null |awk '{print $2}')
	if [ "$2" != "${value}" ];then
		fct_echo "Info: Set sbl env $1 to $2"
		dual swm write  $1 "$2" 2>/dev/null
	fi
}	
fct_check_partition_status()
{
  #Record running partition & uptime
  local ActivePartitionGroup partition value
  if [ "${ROLE}" = "CONTROLLER" ];then
	ActivePartitionGroup=$(fw_printenv ActivePartitionGroup 2>/dev/null|awk -F= '{print $2}')
	if [ ${ActivePartitionGroup} -eq 0 ];then
		partition=PartitionAStatus
	elif [ ${ActivePartitionGroup} -eq 1 ];then
		partition=PartitionBStatus
	else
		return
	fi
	fct_set_uboot_env ${partition} 1
	
  elif [ "${ROLE}" = "MODEM" ];then  	
  	ActivePartitionGroup=$(dual swm read ActivePartitionGroup 2>/dev/null|awk '{print $2}')
  	if [ "${ActivePartitionGroup}" = "A" ];then
		partition=ModemPartitionAStatus
	elif [ "${ActivePartitionGroup}" = "B" ];then
		partition=ModemPartitionBStatus
	else
		return
	fi
	fct_set_sbl_env ${partition} 1
  fi
}
fct_update_kernel_parameters()
{
	#Update message queue parameters for voip
	sysctl -w kernel.msgmax=131070
	sysctl -w kernel.msgmnb=300000
}	
####################main##################
exec 1>>${LOGFILE} 2>&1
[ ! -f ${LOGFILE} ] && touch ${LOGFILE}
chmod 600 ${LOGFILE}


#if [ $# -eq 1 ];then
#	ROLE=$1
#else
#  ROLE=CONTROLLER
#fi
if [ ! -f ${BOOTSEQ} ];then
	RANDOM_NBR=$(fct_rand 1 10000)
else
	RANDOM_NBR=$(cat ${BOOTSEQ} )	
	RANDOM_NBR=$(echo ${RANDOM_NBR} )
	if [ "R${RANDOM_NBR}" = "R" ];then
		RANDOM_NBR=$(fct_rand 1 10000)
	else
		RANDOM_NBR=$(( ${RANDOM_NBR} + 1 ))
	fi
fi
echo ${RANDOM_NBR} >${BOOTSEQ}
fsync ${BOOTSEQ}
fct_echo2syslog "Boot Sequence Number (${RANDOM_NBR})"
fct_echo "Boot Sequence Number (${RANDOM_NBR})"

if [ ! -f /tmp/init_reset_counter ];then
  fct_get_own_role
  fct_check_deep_factory_reset $ROLE
  
  if [ -f /configs/pre_firstreboot.sh ];then
  	. /configs/pre_firstreboot.sh
  	fct_pre_firstreboot
  	rm -f /configs/pre_firstreboot.sh
  fi
	
  if [ "${ROLE}" = "CONTROLLER" ]||[ "${ROLE}" = "ALLINONE" ];then
  	  fct_check_rngd rngd
  	  fct_check_rngd urngd
	  if [ -f /configs/HB_Config.json ];then
	  	fct_recover_file /configs/HB_Config.json /etc/hb/HB_Config.json
	  else
	    fct_recover_file /rom/etc/hb/HB_Config.json /etc/hb/HB_Config.json
	  fi
	  fct_get_json ${CONFIG} ".DiagMgntParams.LoadPatchOnStart" LoadPatchOnStart
	  if [ "${LoadPatchOnStart}" = "true" ];then
	    [ -f /configs/init.conf ] && fct_resolve_init_conf /configs/init.conf
	  fi
  	  fct_get_rebootcounter
  fi
  fct_recover_time
  fct_init_reset_counter $ROLE
  fct_rotate_log_files
  fct_collect_log_files
  fct_sync_swm_env
  if [ "${ROLE}" = "CONTROLLER" ]||[ "${ROLE}" = "ALLINONE" ];then
    fct_clean_customized_swm_env
  	fct_reset_psw
  	fct_recover_files_from_image 
 	fct_get_part_info
  	fct_check_remote_preconfig
  	[ -d ${CONFIG_BACKUP} ] && {
  		fct_recover_files_from_backup
  	}
  	
  fi
  if [ "${ROLE}" = "ALLINONE" ];then
  	[ ${DEEPFACTORYRESET} -eq 0 ] && fct_clean_mini_dumps
  fi
  
  if [ "${ROLE}" = "CONTROLLER" ]||[ "${ROLE}" = "ALLINONE" ];then
  	fct_update_uptime
  	fct_record_partition_and_uptime
  	fct_get_json ${CONFIG} ".DiagMgntParams.CheckConsecutiveRestartsByPlatform" CheckConsecutiveRestartsByPlatform
  	fct_check_host_key
  	[ "${CheckConsecutiveRestartsByPlatform}" = "true" ] && fct_check_restart_info
  fi
  if [ "${ROLE}" = "ALLINONE" ];then
  	fct_prepare_mtk_wifi_cal_file
  	fct_update_kernel_parameters
  fi
  if [ "${ROLE}" = "CONTROLLER" ];then
  	fct_check_container_log /log/containers /container/containers
  	fct_check_backup_files
  	fct_check_controller_swm_state
  fi
  if [ "${ROLE}" = "CONTROLLER" ]||[ "${ROLE}" = "MODEM" ];then
  	fct_check_partition_status
  fi
  
  [ ! -d /configs/nonpersistant ] && mkdir -m 700 -p /configs/nonpersistant
  [ ! -d /configs/permanent ] && mkdir -m 700 -p /configs/permanent

  touch /tmp/init_reset_counter &&  chmod 600 /tmp/init_reset_counter 
else
  fct_echo "Info: Already executed, no need to run again!"
fi

if [ -f /configs/firstreboot.sh ];then
	. /configs/firstreboot.sh
	fct_firstreboot
	rm -f /configs/firstreboot.sh
fi


