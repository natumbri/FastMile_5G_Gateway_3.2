#!/bin/sh /etc/rc.common

START=99
STOP=10

LOGGER=/usr/sbin/svlogd
PROGRAM=pcd
LAUNCHER_PIPE=/tmp/${PROGRAM}.p
OAM_PIPE=/tmp/oam.p
APPLI_LAUNCHER_CMD="/usr/bin/pcd -v -f /etc/hb/all.pcd "
PCDFILE=/etc/hb/all.pcd
ORIG_PCDFILE=/etc/hb/orig_all.pcd
PCD_EXCEPTION_FILE=/tmp/pcd_except
PCD_SOCKET_FILE1=/tmp/pcd-server.ctl
PCD_SOCKET_FILE2=/var/tmp/pcd-server.ctl
CONFIG=/etc/hb/HB_Config.json
#export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:/lib:/usr/lib
#Enable UTC timestamp for rsyslogd
#Note: This variant has impact on localtime() & time() as well.
#export TZ="UTC"
LOGFILE=/tmp/${PROGRAM}_service.log
CONFDIR=/configs
PCDLOGFILE=/tmp/pcd.log
STACKTRACEDIR=/tmp/stack
PCDSTARTEDFLAG=/tmp/pcd_started
PCDSTOPFLAG=/tmp/pcd_stop
SYSCONFIG_SHM=/tmp/syscfg.shmid

#if [ -f ${CONFDIR}/HB_Config.json ];then
#  CONFIG=${CONFDIR}/HB_Config.json
#else
#  CONFIG=/etc/hb/HB_Config.json
#fi

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  #echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>$LOGFILE
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  |tee -a $PCDLOGFILE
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
  eval ${3}=${value}
#  export ${3}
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


fct_delete_file_defined_in_json()
{
 local list i
  list=$(fct_get_json_list  ${CONFIG} ".SysParams.PCDDeleteFileListOnStop" )
  for i in $list
  do
    echo "Delete $i ..."
    rm -rf $i
  done
}

fct_kill_process_defined_in_json()
{
  local list i
  list=$(fct_get_json_list  ${CONFIG} ".SysParams.PCDKillProcessListOnStop" )
  for i in $list
  do
    echo "Kill $i ..."
    killall -9 $i 2>/dev/null
  done
}
fct_list_descendants()
{
  local children=$(ps -o pid= --ppid "$1")

  for pid in $children
  do
    fct_list_descendants "$pid"
  done

  [ "R${children}" != "R" ] && 	echo " $children"
}
fct_kill_pcd_processes()
{
	#P1: detector binary
	local pid=$(pidof pcd)
	[ "R${pid}" = "R" ] && return 1
	kill -9 $(fct_list_descendants ${pid}) ${pid} &>/dev/null
	return 0
}

fct_kill_processes()
{
  fct_kill_pcd_processes
  fct_kill_process_defined_in_json
#  echo "Kill ${PROGRAM} ..."
#  killall -9 ${PROGRAM} 2>/dev/null
#  echo "Kill svlogd ..."
#  killall -9 svlogd 2>/dev/null
#  echo "Kill syseventd_fork_helper ..."
#  killall -9 syseventd_fork_helper 2>/dev/null
#  echo "Kill diag_mdlog ..."
#  killall -9 diag_mdlog 2>/dev/null

#  echo "Kill nva ..."
#  killall -9 nva 2>/dev/null
#  echo "Kill ecd ..."
#  killall -9 ecd 2>/dev/null
#  echo "Kill pcFilter ..."         
#  killall -9 pcFilterd 2>/dev/null 
#  echo "Kill parentCtld ..."       
#  killall -9 parentCtld 2>/dev/null


  [ -x /usr/exe/HomeAgent.sh ]&& {
      echo "Kill HomeAgent Processes ..."
      /usr/exe/HomeAgent.sh -o Stop_All
  }
  
 
#  if [ ! -f ${PCDFILE} ];then
#    return
#  fi
#
#  while read line 
#  do
#    #skip comment line
#    echo "$line" |grep -E "^[[:space:]]*#" &>/dev/null
#    if [ $? -eq 0 ];then
#      continue
#    fi
#    
#    #skip blank line
#    echo "$line" |grep -E "^[[:space:]]*$" &>/dev/null
#    if [ $? -eq 0 ];then
#      continue
#    fi
#    
#    processpcd=$(echo $line |awk '{print $3}')
#    if [ -f ${processpcd} ];then
#      process=$(cat ${processpcd}|grep -E "^[[:space:]]*COMMAND ="|awk '{print $3}')
#      process=$(basename ${process})
#      if [ "${process}" = "stackusage" ];then
#        process=$(cat ${processpcd}|grep -E "^[[:space:]]*COMMAND ="|awk '{print $10}')
#        process=$(basename ${process})
#      fi
#      if [ "R${process}" != "R" ];then
#        echo "Kill ${process} ..."
#        killall -9 ${process} 2>/dev/null
#      fi
#    fi
#    
#  done < ${PCDFILE}

}
fct_create_memorydisk()
{	
	local realdir
	[ -z ${AppTraceMemoryDiskSize} ] && AppTraceMemoryDiskSize=20
	if [ ! -d ${AppTraceDirectory} ];then
	  echo  "Create Memory Disk ..."  
	  mkdir -p ${AppTraceDirectory}
 	  chmod 600 ${AppTraceDirectory}
	  if [ "${AppTraceInFlash}" = "false" ];then
	    mount  -t tmpfs -o size=${AppTraceMemoryDiskSize}M  tmpfs ${AppTraceDirectory}
	    if [ $? -ne 0 ];then
	      echo " Failure: Mount tmpfs failure, exit!"
	      exit 1
	    fi
   	  chmod 600 ${AppTraceDirectory}
	  fi
	else
	  if [ "${AppTraceInFlash}" = "false" ];then
	  	  realdir=$(readlink -f ${AppTraceDirectory})
		  grep -s "tmpfs ${realdir} tmpfs" /proc/mounts > /dev/null  
		  if [ $? -ne 0 ];then
  		    rm -rf ${AppTraceDirectory}/*
		    echo  "Create Memory Disk ..."
		  	mount  -t tmpfs -o size=${AppTraceMemoryDiskSize}M  tmpfs ${AppTraceDirectory}
		    if [ $? -ne 0 ];then
		      echo " Failure: Mount tmpfs failure, exit!"
		      exit 1
		    fi
    	  chmod 600 ${AppTraceDirectory}
		  fi
    fi
	fi
}	

fct_check_restart_info()
{
  #/tmp/disable_pcie_check indicates platform not to reboot device in case of pcie failure
  local lines line total_seconds need_stop uptime
  echo "Info: Checking Restart Info!"
  if [ ! -f ${CONFDIR}/uptime ];then
    echo "Warning: ${CONFDIR}/uptime does not exist, return!"
    [ -f /tmp/disable_pcie_check ] && rm -rf /tmp/disable_pcie_check
    return 0
  fi

  fct_get_json ${CONFIG} ".DiagMgntParams.ConsecutiveRestartTimes" ConsecutiveRestartTimes
  fct_get_json ${CONFIG} ".DiagMgntParams.ConsecutiveRestartPeriod" ConsecutiveRestartPeriod
  fct_get_json ${CONFIG} ".DiagMgntParams.ConsecutiveRestartStopTimer" ConsecutiveRestartStopTimer

  sed -i '/^[[:space:]]*$/d' ${CONFDIR}/uptime

  #Make sure the recorded restart times >= threshold
  lines=$(cat ${CONFDIR}/uptime |wc -l )
  if [ "${lines}" -lt ${ConsecutiveRestartTimes:-"5"} ];then
    echo "Info: Lines of ${CONFDIR}/uptime (${lines}) < ${ConsecutiveRestartTimes:-"5"}, return!"
    [ -f /tmp/disable_pcie_check ] && rm -rf /tmp/disable_pcie_check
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
      echo "The total running period (${total_seconds}) > ${ConsecutiveRestartPeriod}s, return!"
      need_stop=0
      break
    fi
  done </tmp/uptime$$
  
  rm -rf /tmp/uptime$$
  if [ ${need_stop} -eq 1 ];then
    echo "Info: The total running period (${total_seconds}) < ${ConsecutiveRestartPeriod}s,stop applications!"
    echo "0:${ConsecutiveRestartPeriod}" >>${CONFDIR}/uptime
    touch /tmp/disable_pcie_check
    exit 1
  else
    [ -f /tmp/disable_pcie_check ] && rm -rf /tmp/disable_pcie_check
  fi
}
fct_prepare_env()
{
  fct_get_json ${CONFIG} ".DiagMgntParams.ModemLogDirectory" ModemLogDirectory
  fct_get_json ${CONFIG} ".DiagMgntParams.ModemLogFileSize" ModemLogFileSize
  fct_get_json ${CONFIG} ".DiagMgntParams.ModemLogFileNbr" ModemLogFileNbr
  fct_get_json ${CONFIG} ".CellularParams.ModemLogOutputType" ModemLogOutputType
  export ModemLogDirectory ModemLogFileSize ModemLogFileNbr ModemLogOutputType
}
fct_show_ri()
{
  local value 
  ri_host get $1 &>/dev/null
  if [ $? -eq 0 ];then
    value=$(ri_host get $1|awk '{print $2}')
    eval ${1}=${value}
  fi
}

fct_prepare_pcd_config()
{
  local pcdconfig HWIndex
  [ -f ${PCDFILE} ] && return
  if [ ! -f ${ORIG_PCDFILE} ];then
      echo "Failure: ${ORIG_PCDFILE} does not exist,exit!"
      exit 1
  fi
  HWVersion=
  fct_show_ri HWVersion
  HWIndex=$(echo ${HWVersion}|cut -c 1-10)
  
  if [ "R${HWIndex}" = "R" ];then
      echo "Failure: HWIndex in RI is not provisioned,exit!"
      exit 1
  fi
  pcdconfig=$(cat ${ORIG_PCDFILE} |jq '."'${HWIndex}'".PCDConfig[]' 2>/dev/null|sed 's/"//g')
  if [ "R${pcdconfig}" != "R" ];then
    echo "Info: Generate ${PCDFILE} from ${ORIG_PCDFILE} (HWIndex=${HWIndex})"
    echo "${pcdconfig}" >${PCDFILE} 
  else
    echo "Info: Generate ${PCDFILE} from ${ORIG_PCDFILE} (Default config})"
    cat ${ORIG_PCDFILE} |jq .Default.PCDConfig[]|sed 's/"//g' >${PCDFILE}
  fi
}
fct_update_rebootcounter()
{
	local RebootCounter
	RebootCounter=$(fw_printenv RebootCounter 2>/dev/null |awk -F= '{print $2}')
	if [ "R${RebootCounter}" = "R" ]||[ "${RebootCounter}" != "0" ];then
	  fw_setenv RebootCounter 0
  fi
	
}	
fct_check_stat_cmd()
{
	stat -c '%i'  /proc/version &>/dev/null
	if [ $? -ne 0 ];then
		echo "Failure: Command stat is busybox version, please update it first"
	  exit 
	fi
}	
fct_check_ri_item()
{
  #P1: ri item
  local value
  type ri_host &>/dev/null
  if [ $? -ne 0 ];then
  	echo "Info: ri_host is not found"
  	return 0
  fi
  ri_host get $1 &>/dev/null
  if [ $? -eq 0 ];then
    value=$(ri_host get $1|awk '{print $2}')
    value=$(echo $value)
    if [ "R${value}" = "R" ];then
      echo "Failure: $1 value in RI is null"
  	  return 1
    else
      return 0
    fi
  else
    echo "Failure: No $1 is defined in RI"
    return 1
  fi
}
fct_start()
{
  fct_update_rebootcounter
  fct_prepare_pcd_config
  fct_check_ri_item Product
  if [ $? -ne 0 ];then
  	fct_get_json ${CONFIG}  ".SysParams.AllInOne" AllInOne
  	[ "${AllInOne}" = "true" ] && modem_usb_control 1
	exit 1
  fi

#  fct_check_stat_cmd
  
  [ ! -d ${STACKTRACEDIR} ]&& mkdir -p ${STACKTRACEDIR}
  rm -rf ${STACKTRACEDIR}/*
  
  #Check pcd presence
  pidof ${PROGRAM} &>/dev/null
  if [ $? -eq 0 ];then
    echo "Warning: ${PROGRAM} is already running now,no need to start it again!"
    exit 1
  fi

  #Check consecutive restart times
  if [ ! -f /tmp/first_boot ];then
    touch /tmp/first_boot
    export FIRST_BOOT=1
    fct_get_json ${CONFIG} ".DiagMgntParams.CheckConsecutiveRestarts" CheckConsecutiveRestarts
    [ "${CheckConsecutiveRestarts}" = "true" ] && fct_check_restart_info
  else
    export FIRST_BOOT=0
  fi

  #Check application startup or not
  fct_get_json ${CONFIG} ".DiagMgntParams.StartApplications" StartApplications
  if [ "${StartApplications}" = "false" ];then
    echo "Warning: StartApplications is set to false, disable PCIE check, return!"
    [ ! -f /tmp/disable_pcie_check ] && touch /tmp/disable_pcie_check
    return 0
  else
    [ -f /tmp/disable_pcie_check ] && rm -rf /tmp/disable_pcie_check
  fi

  #Get memory disk settings
  rm -f ${LAUNCHER_PIPE} && mknod ${LAUNCHER_PIPE} p 2>/dev/null
  rm -f ${OAM_PIPE} && mknod ${OAM_PIPE} p 2>/dev/null
  fct_get_json ${CONFIG} ".DiagMgntParams.AppTraceMemoryDiskSize" AppTraceMemoryDiskSize
  fct_get_json ${CONFIG} ".DiagMgntParams.AppTraceFileSize" AppTraceFileSize
  fct_get_json ${CONFIG} ".DiagMgntParams.AppTraceFileNbr" AppTraceFileNbr
  fct_get_json ${CONFIG} ".DiagMgntParams.AppTraceDirectory" AppTraceDirectory
  fct_get_json ${CONFIG} ".DiagMgntParams.AppTraceInFlash" AppTraceInFlash
  [ -f ${CONFDIR}/AppTraceInFlash ] && AppTraceInFlash=true
  
  fct_create_memorydisk
  
  fct_prepare_env

  #Start logger and pcd
  if [ ! -f ${AppTraceDirectory}/config ];then
     [ -z ${AppTraceFileSize} ] && AppTraceFileSize=1000000
     [ -z ${AppTraceFileNbr} ] && AppTraceFileNbr=3
     echo "s${AppTraceFileSize}" >${AppTraceDirectory}/config
     echo "n${AppTraceFileNbr}" >>${AppTraceDirectory}/config
	 echo "-*CFGDBG cfg_base_api.c cfg_getObj:*" >>${AppTraceDirectory}/config
	 echo "-*CFGDBG cfg_base_api.c cfg_getNextObjInSubTree:*" >>${AppTraceDirectory}/config
	 echo "-*cmd[uci show*" >>${AppTraceDirectory}/config
	 echo "-*APP name:*StatMgr*" >>${AppTraceDirectory}/config
     
     [ ! -d ${AppTraceDirectory}/oam ] && mkdir -p ${AppTraceDirectory}/oam
     echo "s${AppTraceFileSize}" >${AppTraceDirectory}/oam/config
     echo "n1" >>${AppTraceDirectory}/oam/config
  fi
  if [ -x ${LOGGER} ];then
    ${LOGGER} -ttt ${AppTraceDirectory} < ${LAUNCHER_PIPE} >/dev/null 2>&1 &
    ${LOGGER} -ttt ${AppTraceDirectory}/oam < ${OAM_PIPE} >/dev/null 2>&1 &
    
    ${APPLI_LAUNCHER_CMD} < /dev/null > ${LAUNCHER_PIPE} 2>&1 
    if [ $? -ne 0 ];then
      echo "Failure: Failed to run ${APPLI_LAUNCHER_CMD}, exit!"
      exit 1
    else
      touch ${PCDSTARTEDFLAG}
      [ -f ${PCDSTOPFLAG} ] && rm -f ${PCDSTOPFLAG}
    fi
  else
    fct_echo "Failure: ${LOGGER} does not exist,exit!"
    exit 1
  fi
}


fct_clean_info()
{
   #clean tr069agent pid file & pcd files  & dh rgwd process pid file
   local shmkey
   fct_delete_file_defined_in_json
   
   #rm -rf /tmp/tr_pid ${PCD_EXCEPTION_FILE}  ${PCD_SOCKET_FILE1} ${PCD_SOCKET_FILE2} /tmp/rgwd_pid /tmp/pcDns_pid
#   rm -rf /tmp/tr_pid ${PCD_EXCEPTION_FILE}  ${PCD_SOCKET_FILE1} ${PCD_SOCKET_FILE2} /tmp/rgwd_pid /tmp/parentalCtl_pid
#   rm -rf /tmp/cfgmgr_longsocket /tmp/cfgmgr_socket
   #clean PCD shared memory
   type ipcrm &>/dev/null
   if [ $? -eq 0 ];then
       if [ -x /bin/ftok.sh ];then
           shmkey=$(/bin/ftok.sh /proc/version 124)
           if [ "R${shmkey}" != "R" ];then
               ipcs -m|grep -E "^0x${shmkey} " &>/dev/null
               if [ $? -eq 0 ];then
                 fct_echo "Info: Delete PCD shared memory - ${shmkey}"
                 ipcrm -M 0x${shmkey}
               fi
           fi
       fi
   fi
}

start() {
    if [ ! -f ${PCDLOGFILE} ];then
      exec 1>>${PCDLOGFILE} 2>&1
    fi
    trap "" TSTP
#    set -x
    fct_echo  Start Service : Starting! 	
    date +%s >/configs/pcd_time
    chmod 600 /configs/pcd_time
    fsync /configs/pcd_time
    fct_start
    fct_echo  Start Service : Done! 	
}

stop() {
    if [ ! -f ${PCDLOGFILE} ];then
      exec 1>>${PCDLOGFILE} 2>&1
    fi
    trap "" TSTP
    fct_echo  Stop Service : Starting! 	
    if [ ! -f ${PCDSTOPFLAG} ];then
    	touch ${PCDSTOPFLAG}
    	fsync ${PCDSTOPFLAG}
    fi
    [ -f ${PCDSTARTEDFLAG} ] && rm -rf  ${PCDSTARTEDFLAG}	
    
    #commit syscfg
    if [ -f ${SYSCONFIG_SHM} ];then
    	syscfg commit &>/dev/null
    fi
    
    local availmem=$(cat /proc/meminfo |grep MemAvailable |awk '{print $2}')
    if [ ${availmem} -le 75000 ];then
    	d 4 >>/tmp/init_script.log
      fct_kill_processes
      collect_info.sh CONTROLLER
    else
      collect_info.sh CONTROLLER
      fct_kill_processes
    fi
    fct_clean_info
    date +%s >/configs/pcd_time
    chmod 600 /configs/pcd_time
    fsync /configs/pcd_time
    fct_echo  Stop Service : Done! 	
}

restart(){
    if [ ! -f ${PCDLOGFILE} ];then
      exec 1>>${PCDLOGFILE} 2>&1
    fi
    stop
    #sleep 2
    start
}
