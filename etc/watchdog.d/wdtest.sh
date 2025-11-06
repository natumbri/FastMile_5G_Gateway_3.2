#!/bin/bash

CONFIG=/etc/hb/HB_Config.json
WATCHDOGDIR=/tmp/watchdog
TMPCONFIG=${WATCHDOGDIR}/config
FLASHALARM=${WATCHDOGDIR}/flashalarm
RFCALARM=${WATCHDOGDIR}/rfcalarm
RFCDIR=/mnt/vendor/nvdata/md/NVRAM/CALIBRAT
DEBUG=${WATCHDOGDIR}/debug
LOGFILE=/log/watchdog.log
LOGFILESIZE=100000
MSGFILE=/etc/hb/MSG.json
WATCHDOG_LOCK_FD=199
WATCHDOG_LOCK_FILE=/tmp/watchdog.lock
CONTROLLERCPINTERFACE=rmnet_mhi_sw0
MODEMCPIP=fe80::200:ff:fe00:1%${CONTROLLERCPINTERFACE}
MQTTListeningIPAddress=169.254.250.1
MQTTListeningPort=1883

CPSTATE=${WATCHDOGDIR}/cpstate
#OVERLAYFSDIR=/overlay/upper

REBOOTFILE=/configs/reboot_originator
REBOOTCOUNTER=/configs/wd_reset_counter
REBOOTHISTORY=/configs/wd_reset_history

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  [ ! -f ${LOGFILE} ] && {
  	touch ${LOGFILE}
  	chmod 600 ${LOGFILE}
  }
  echo -e "$(basename $0)[${date} ${uptime}] : ${*}" >>${LOGFILE}
  return 0
}
fct_debug()
{
  if [ -f ${DEBUG} ];then
    local date="$(date '+%Y-%m-%d %H:%M:%S')"
    local uptime="$(cat /proc/uptime | awk '{print $1}')"
    [ ! -f ${LOGFILE} ] && {
    	touch ${LOGFILE}
    	chmod 600 ${LOGFILE}
    }
    echo -e "$(basename $0)[${date} ${uptime}] : ${*}" >>${LOGFILE}
  fi
  return 0
}

fct_get_json()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
    fct_echo "Failure : Failed to get $2 from $1, set it to null!"
    eval ${3}=
  fi
  eval ${3}=${value}
}
fct_get_own_role()
{
  ROLE=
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
  fct_debug "fct_get_own_role - ${ROLE}!" 

}
fct_pub_msg()
{
  #P1: Channel
  #P2: msg File
  #P3: 0-Not persistence, 1-Persistence
  if [ $3 -eq 1 ];then
    mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t $1 -r -f $2
  else
    mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t $1 -f $2
  fi
}
fct_pub_customized_msg()
{
  #P1: MSG in MSGFILE
  #P2: Sub-MSG in MSGFILE
  #P3: MSG sender
  
  local channel persistence msg translatedmsg MessageSender
  if [ ! -f ${MSGFILE} ];then
    fct_debug "Warning: ${MSGFILE} does not exist!"
    return
  fi
  channel=$(cat ${MSGFILE}|jq .${1}.Channel|sed 's/"//g')
  persistence=$(cat ${MSGFILE}|jq .${1}.Persistence|sed 's/"//g')
  MessageSender=$3
  msg=$(cat ${MSGFILE}|jq .${1}.Messages.${2}|sed -e 's/"#/$/g' -e 's/#"//g'|sed 's/"/\\"/g')
  eval translatedmsg=\"$msg\"
  if [ "R${channel}" != "R" ]&&[ "R${persistence}" != "R" ]&&[ "R${translatedmsg}" != "R" ];then
        echo "$translatedmsg" >/tmp/$$msg
        if [ ${persistence} -eq 1 ];then
          #echo $translatedmsg|mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${channel} -r -l
          mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${channel} -r -f /tmp/$$msg
        else
          #echo $translatedmsg|mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${channel} -l
          mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${channel} -f /tmp/$$msg
        fi 
        rm -rf /tmp/$$msg
  else
    fct_echo "Warning: Failed to get MSG definition($1,$2)!"
  fi
}


fct_send_storage_alarm()
{
  #P1: on or clear
  #P2: Partition
  #P3: Usage percent
  #P4: Threshold
  #P5: partition index
  local AlarmIdentifier IsClear ManagedObjectInstance ProbableCause SpecificProblem  AdditionalText AdditionalInformation
  #ManagedObjectInstance="Partition(${2})"
  ManagedObjectInstance="Device.DeviceInfo."
  AffectedComponent=$5
  ProbableCause="Partition(${2}) - Existing large files or too many files"
  SpecificProblem="Storage over consumption"
  AdditionalText="Please check partition(${2})"
  AdditionalInformation="Partition($2), Usage($3), Threshold($4)"
  if [ "$ROLE" != "MODEM" ];then
    AlarmIdentifier=StorageOverload
  else
    AlarmIdentifier=ModemStorageOverload
  fi
  
  
  if [ "$1" = "on" ];then
    fct_pub_customized_msg AlarmReport AlarmOn Watchdog
  else
    fct_pub_customized_msg AlarmReport AlarmOff Watchdog
  fi
}
fct_clear_log()
{
	#P1: log partition name
	#P2: alarm on threshold
	#P2: alarm clear threshold
	local percent i file_deleted
	file_deleted=0
	for (( i = 6; i >= 0 ; i -- ))
	do
		percent=$(df -P $1 2>/dev/null|tail -n +2|awk '{print $5}'|sed 's/%//')
		[ "R${percent}" = "R" ] && break
		if [ ${percent} -ge $2 ];then
			if [ -f $1/history/$i.tar.gz ];then
				fct_echo "Delete $1/history/$i.tar.gz due to over usage threshold (${percent})"
				rm -f $1/history/$i.tar.gz
			fi
			file_deleted=1
		else
			if [ ${file_deleted} -eq 1 ];then
				if [ ${percent} -ge $3 ];then
					if [ -f $1/history/$i.tar.gz ];then
						fct_echo "Delete $1/history/$i.tar.gz due to over usage threshold (${percent})"
						rm -f $1/history/$i.tar.gz
					fi
					file_deleted=1
				else
					break
				fi
			else
				break
			fi
		fi
	done
	
	return 0
	
}	
fct_check_flash()
{
  local path nbr i Partition AlarmOnThreshold AlarmClearThreshold percent trans_partition
  [ ! -f ${FLASHALARM} ] && touch ${FLASHALARM}
  for (( i = 0; i < $PARTITIONNBR ; i ++ ))
  do
    #Partition=$(cat ${CONFIG}|jq ".DiagMgntParams.ResourceMonitoring.${path}.FlashPartitionList[$i].Partition"|sed 's/"//g')
    percent=$(df -P ${PARTITION[${i}]}  2>/dev/null|tail -n +2|awk '{print $5}'|sed 's/%//')
    if [ "R$percent" != "R" ];then
        #AlarmOnThreshold=$(cat ${CONFIG}|jq ".DiagMgntParams.ResourceMonitoring.${path}.FlashPartitionList[$i].AlarmOnThreshold")
        #AlarmClearThreshold=$(cat ${CONFIG}|jq ".DiagMgntParams.ResourceMonitoring.${path}.FlashPartitionList[$i].AlarmClearThreshold")
        if [ $percent -ge ${PARTITIONALARMONTHRESHOLD[${i}]} ];then
            if [ "${ROLE}" = "MODEM" ] && [ "${PARTITION[${i}]}" = "/log" ];then
            	fct_clear_log /log ${PARTITIONALARMONTHRESHOLD[${i}]} ${PARTITIONALARMCLEARTHRESHOLD[${i}]} 
            	percent=$(df -P ${PARTITION[${i}]}  2>/dev/null|tail -n +2|awk '{print $5}'|sed 's/%//')
            fi
            if [ "R$percent" != "R" ] && [ $percent -ge ${PARTITIONALARMONTHRESHOLD[${i}]} ];then
            	grep -E "^${PARTITION[${i}]} AlarmOn" ${FLASHALARM} &>/dev/null
            	if [ $? -ne 0 ];then
            	  fct_echo "Partition(${PARTITION[${i}]}),Usage(${percent}),Threshold(${PARTITIONALARMONTHRESHOLD[${i}]}) alarm on"
            	  echo "${PARTITION[${i}]} AlarmOn ${percent} ${PARTITIONALARMONTHRESHOLD[${i}]} ${i}" >> ${FLASHALARM}
            	  fct_send_storage_alarm on ${PARTITION[${i}]} ${percent} ${PARTITIONALARMONTHRESHOLD[${i}]} ${i}
            	fi 
            fi
        elif [ $percent -le ${PARTITIONALARMCLEARTHRESHOLD[${i}]} ];then
            grep -E "^${PARTITION[${i}]} AlarmOn" ${FLASHALARM} &>/dev/null
            if [ $? -eq 0 ];then
              fct_echo "Partition(${PARTITION[${i}]}),Usage(${percent}),Threshold(${PARTITIONALARMCLEARTHRESHOLD[${i}]}) alarm off"
              trans_partition=$(echo ${PARTITION[${i}]}|sed 's:/:\\/:g')
              sed -i "/^${trans_partition} AlarmOn/d"  ${FLASHALARM}
              fct_send_storage_alarm clear ${PARTITION[${i}]} ${percent} ${PARTITIONALARMCLEARTHRESHOLD[${i}]} ${i}
            fi
        fi
    fi
  done
  return 0
}
fct_rotate_log_file()
{
  #P1:  log file
  fct_debug "fct_rotate_log_file"
  [ ! -f $1 ] && touch $1
  local size=$(ls -l $1|awk '{print $5}')
  if [ ${size} -gt ${LOGFILESIZE} ];then
    [ -f ${1}.1 ]&& rm -rf ${1}.1
    mv ${1} ${1}.1
  fi
}
fct_check_process()
{
  #P1: binary
  local rc
  local process=$(basename $1)
  if [ "$ROLE" = "MODEM" ];then
    pidof -x ${process} &>/dev/null
    rc=$?
  else
    pidof ${process} &>/dev/null
    rc=$?
  fi
  
  if [ ${rc} -ne 0 ];then
    if [ -x $1 ];then
      fct_debug "Start process - $1"
      start-stop-daemon -S -b -x $1
    else
      fct_debug "Warning: $1 does not exist"
    fi
  fi

}
fct_get_watchdog_lock()
{
    fct_debug "fct_get_watchdog_lock"
	eval "exec ${WATCHDOG_LOCK_FD}>${WATCHDOG_LOCK_FILE}"
	flock -w 10 -x "${WATCHDOG_LOCK_FD}"
	if [ $? -ne 0 ];then
	  return 1
	else
	  return 0
	fi
}
fct_release_watchdog_lock()
{
  fct_debug "fct_release_watchdog_lock"
  flock -u "${WATCHDOG_LOCK_FD}"
  eval "exec ${WATCHDOG_LOCK_FD}>/dev/null"
}
fct_record_cause()
{
	#P1: info text
  echo "Watchdog"	 >${REBOOTFILE} && chmod 600 ${REBOOTFILE}
  if [ ! -f ${REBOOTCOUNTER} ];then
    echo 1 >${REBOOTCOUNTER}
  else
    local counter=$(cat ${REBOOTCOUNTER})
    counter=$(( ${counter}  + 1 ))
    echo ${counter} >${REBOOTCOUNTER}
  fi
  chmod 600 ${REBOOTCOUNTER}
  
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  echo "${date} $1 " >>${REBOOTHISTORY}
  tail -n 20 ${REBOOTHISTORY} >/tmp/history$$
  mv /tmp/history$$ ${REBOOTHISTORY}
  chmod 600 ${REBOOTHISTORY}
}	
fct_control_plane_connection_test()
{
  fct_debug "Control Plane Connection Test : Starting"
  local calltype callstatus
  
  #12V DC input or UPS input
  BrokenCtr=0
  [ -f ${CPSTATE} ] && . ${CPSTATE}
  ifconfig ${CONTROLLERCPINTERFACE} &>/dev/null
  if [ $? -ne 0 ];then
      #E911&Non idle state - No counter increasement, other cases - Increase counter.
      calltype=$(mosquitto_sub -h ${MQTTListeningIPAddress} -p ${MQTTListeningPort} -C 1 -W 1 -t "/Device/LCD/Display/1/Screen/1/Voice" |jq .Content.CallType)
      if [ ${calltype} -eq 1 ];then
          callstatus=$(mosquitto_sub -h ${MQTTListeningIPAddress} -p ${MQTTListeningPort} -C 1 -W 1 -t "/Device/LCD/Display/1/Screen/1/Voice" |jq .Content.CallStatus)
          if [ ${callstatus} -eq 0 ];then
              #E911 call & idle state
              BrokenCtr=$(( ${BrokenCtr} + 1 ))
          fi
      else
          BrokenCtr=$(( ${BrokenCtr} + 1 ))
      fi
  else
      ping ${MODEMCPIP} -c 1 &>/dev/null
      if [ $? -eq 0 ];then
          BrokenCtr=0
          [ -f ${CPSTATE} ] && rm -rf ${CPSTATE}
      else
          #E911&Non idle state - No counter increasement, other cases - Increase counter.
          calltype=$(mosquitto_sub -h ${MQTTListeningIPAddress} -p ${MQTTListeningPort} -C 1 -W 1 -t "/Device/LCD/Display/1/Screen/1/Voice" |jq .Content.CallType)
          if [ ${calltype} -eq 1 ];then
              callstatus=$(mosquitto_sub -h ${MQTTListeningIPAddress} -p ${MQTTListeningPort} -C 1 -W 1 -t "/Device/LCD/Display/1/Screen/1/Voice" |jq .Content.CallStatus)
              if [ ${callstatus} -eq 0 ];then
                  #E911 call & idle state
                  BrokenCtr=$(( ${BrokenCtr} + 1 ))
              fi
          else
              BrokenCtr=$(( ${BrokenCtr} + 1 ))
          fi
      fi
  fi
  
  if [ ${BrokenCtr} -le ${ConsecutiveCPConnectionBrokenTimes} ];then
    [ ${BrokenCtr} -ne 0 ] && echo "BrokenCtr=${BrokenCtr}" >${CPSTATE}
  else
    fct_echo "Control plane connection broken, reboot controller&modem to recover!"
    fct_record_cause "fct_control_plane_connection_test"
    ipqtest misc sys_reboot
    reboot -f
  fi
    
  fct_debug "Control Plane Connection Test : End"
}

fct_large_file_test()
{
  fct_debug "Large File Test : Starting"
  local filelist line overlaydir
  overlaydir=$(cat /proc/mounts |grep overlayfs|awk -F"upperdir=" '{print $2}' |awk -F, '{print $1}')
  #filelist=$(find /overlay/upper -type f -size +${LargeFileDeletedByWatchdog}k|sed 's/\/overlay\/upper//')
  #filelist=$(find ${overlaydir} -type f -size +${LargeFileDeletedByWatchdog}k|sed 's/\/overlay\/upper//')
  filelist=$(find ${overlaydir} -type f -size +${LargeFileDeletedByWatchdog}k|sed "s:${overlaydir}::")
  #filelist=$(echo $filelist)
  if [ "R${filelist}" != "R" ];then
      while read line
      do
        #echo $line
        fct_echo "Delete large file - ${line}!"
        rm -rf $line
      done <<< "$filelist"
  fi
  fct_debug "Large File Test : End"
}
fct_modem_log_file_nbr_test()
{
  fct_debug "Modem Log File Nbr Test : Starting"
  local filenbr deletenbr files file
  [ -z ${ControllerModemLogDirectory} ] || [ -z ${MaxModemLogFileNbr} ] && return 0
  [ ! -d ${ControllerModemLogDirectory} ] && return 0
  filenbr=$(ls -lt ${ControllerModemLogDirectory}/*.qmdl  2>/dev/null|wc -l)
  if [ ${filenbr} -gt ${MaxModemLogFileNbr} ];then
    deletenbr=$(( ${filenbr} - ${MaxModemLogFileNbr} ))
    files=$(ls -1t ${ControllerModemLogDirectory}/*.qmdl 2>/dev/null|tail -n ${deletenbr})
    while read file 
    do
      fct_debug "Info: Delete file - ${file}"
      rm -rf ${file}
    done <<<  "${files}"
  fi
  
  fct_debug "Modem Log File Nbr Test : End"
}
fct_process_monitoring_test()
{
  #p1: CONTROLLER or MODEM
  fct_debug "Process Monitoring Test : Starting"
  local i processnbr processname processcmd AfterPrepareDone
  processnbr=0
  if [ "$1" = "CONTROLLER" ];then
      processnbr=$(cat ${CONFIG}|jq ".DiagMgntParams.ControllerProcessMonitoringList|length")
      for (( i = 0; i < $processnbr ; i ++ ))
      do
        processname=$(cat ${CONFIG}|jq ".DiagMgntParams.ControllerProcessMonitoringList[$i].ProcessName"|sed 's/"//g')
        if [ "R${processname}" != "R" ] && [ "${processname}" != "null" ];then
            pidof ${processname} &>/dev/null
            if [ $? -ne 0 ];then
            	  AfterPrepareDone=$(cat ${CONFIG}|jq ".DiagMgntParams.ControllerProcessMonitoringList[$i].AfterPrepareDone"|sed 's/"//g')
            	  if [ "${AfterPrepareDone}" = "false" ];then
                    processcmd=$(cat ${CONFIG}|jq ".DiagMgntParams.ControllerProcessMonitoringList[$i].ProcessStartCommand"|sed 's/"//g')
                    if [ "R${processcmd}" != "R" ] && [ "${processcmd}" != "null" ];then
                      fct_debug "Info: Start process - ${processcmd}"
                      [ "${processcmd}" = "reboot" ] && fct_record_cause "fct_process_monitoring_test ${processname}"
                      ${processcmd}
                    fi
                else
                    if [ -f /tmp/prepare_done ];then
                        processcmd=$(cat ${CONFIG}|jq ".DiagMgntParams.ControllerProcessMonitoringList[$i].ProcessStartCommand"|sed 's/"//g')
                        if [ "R${processcmd}" != "R" ] && [ "${processcmd}" != "null" ];then
                          fct_debug "Info: Start process - ${processcmd}"
                          [ "${processcmd}" = "reboot" ] && fct_record_cause "fct_process_monitoring_test ${processname}"
                          ${processcmd}
                        fi
                    else
                        continue
                    fi
                fi
            fi
        fi
      done
  elif [ "$1" = "MODEM" ];then
      processnbr=$(cat ${CONFIG}|jq ".DiagMgntParams.ModemProcessMonitoringList|length")
      for (( i = 0; i < $processnbr ; i ++ ))
      do
        processname=$(cat ${CONFIG}|jq ".DiagMgntParams.ModemProcessMonitoringList[$i].ProcessName"|sed 's/"//g')
        if [ "R${processname}" != "R" ] && [ "${processname}" != "null" ];then
            pidof ${processname} &>/dev/null
            if [ $? -ne 0 ];then
            	  AfterPrepareDone=$(cat ${CONFIG}|jq ".DiagMgntParams.ModemProcessMonitoringList[$i].AfterPrepareDone"|sed 's/"//g')
            	  if [ "${AfterPrepareDone}" = "false" ];then
                    processcmd=$(cat ${CONFIG}|jq ".DiagMgntParams.ModemProcessMonitoringList[$i].ProcessStartCommand"|sed 's/"//g')
                    if [ "R${processcmd}" != "R" ] && [ "${processcmd}" != "null" ];then
                      fct_debug "Info: Start process - ${processcmd}"
                      [ "${processcmd}" = "reboot" ] && fct_record_cause "fct_process_monitoring_test ${processname}"
                      ${processcmd}
                    fi
                else
                    if [ -f /tmp/prepare_done ];then
                        processcmd=$(cat ${CONFIG}|jq ".DiagMgntParams.ModemProcessMonitoringList[$i].ProcessStartCommand"|sed 's/"//g')
                        if [ "R${processcmd}" != "R" ] && [ "${processcmd}" != "null" ];then
                          fct_debug "Info: Start process - ${processcmd}"
                          [ "${processcmd}" = "reboot" ] && fct_record_cause "fct_process_monitoring_test ${processname}"
                          ${processcmd}
                        fi
                    else
                        continue
                    fi
                fi
            fi
        fi
      done
  fi
  
  fct_debug "Process Monitoring Test : End"

}
fct_run_addon_test()
{
  fct_debug "Run Addon Test : Starting"
  local nbr i TestName Enable TestCommand rc RecoveryAction testfile
  nbr=$(cat $CONFIG |jq '.DiagMgntParams.WatchdogTestList|length')
  if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ];then
    return
  fi
  for (( i = 0 ; i < $nbr ; i ++ ))
  do
    Enable=$(cat $CONFIG |jq '.DiagMgntParams.WatchdogTestList['$i'].Enable'|sed 's/"//g')
    [ "${Enable}" = "false" ] && continue
    TestCommand=$(cat $CONFIG |jq '.DiagMgntParams.WatchdogTestList['$i'].TestCommand'|sed 's/"//g')
    [ "R${TestCommand}" = "R" ] && continue
    testfile=$(echo ${TestCommand}|awk '{print $1}')
    [ ! -x ${testfile} ] && continue
    TestName=$(cat $CONFIG |jq '.DiagMgntParams.WatchdogTestList['$i'].TestName'|sed 's/"//g')
    RecoveryAction=$(cat $CONFIG |jq '.DiagMgntParams.WatchdogTestList['$i'].RecoveryAction'|sed 's/"//g')    
    fct_debug "Run Addon Test - ${TestName} : Test Starting"
    ${TestCommand} 
    rc=$?
    if [ $rc -ne 0 ];then
      if [ "R${RecoveryAction}" != "R" ];then
        fct_debug "Info: Take recovery action (${RecoveryAction}) due to ${TestName} test failure!"
        logger -p local3.info "wdtesh.sh: Take recovery action (${RecoveryAction}) due to ${TestName} test failure"
        [ "${RecoveryAction}" = "reboot" ] && fct_record_cause "fct_run_addon_test ${TestCommand} "
        ${RecoveryAction} 
      fi
      
#      if [ "${RecoveryAction}" = "Reboot" ];then
#        fct_debug "Info: Reboot device due to ${TestName} test failure!"
#        logger -p local3.info 'wdtesh.sh: Reboot device due to  ${TestName} test failure'
#        reboot
#      elif [ "${RecoveryAction}" = "Detach" ];then
#        fct_echo "Info: Detach due to ${TestName} test failure!"
#        logger -p local3.info 'wdtesh.sh: Detach due to  ${TestName} test failure'
#        [ -x /bin/cell_cmd ] && /bin/cell_cmd detach 
#      fi
    fi
    fct_debug "Run Addon Test - ${TestName} : Test End(${rc})"
#    if [ ${rc} -ne 0 ];then
#      fct_echo "Run Addon Test - ${TestName} : Repair Starting"
#      ${TestCommand} repair
#      fct_echo "Run Addon Test - ${TestName} : Repair End"
#    fi
  done
  
  fct_debug "Run Addon Test : End"
}

fct_run_modem_addon_test()
{
  fct_debug "Run Modem Addon Test : Starting"
  local nbr i TestName Enable TestCommand rc RecoveryAction testfile
  nbr=$(cat $CONFIG |jq '.DiagMgntParams.ModemWatchdogTestList|length')
  if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ];then
    return
  fi
  for (( i = 0 ; i < $nbr ; i ++ ))
  do
    Enable=$(cat $CONFIG |jq '.DiagMgntParams.ModemWatchdogTestList['$i'].Enable'|sed 's/"//g')
    [ "${Enable}" = "false" ] && continue
    TestCommand=$(cat $CONFIG |jq '.DiagMgntParams.ModemWatchdogTestList['$i'].TestCommand'|sed 's/"//g')
    [ "R${TestCommand}" = "R" ] && continue
    testfile=$(echo ${TestCommand}|awk '{print $1}')
    [ ! -x ${testfile} ] && continue
    TestName=$(cat $CONFIG |jq '.DiagMgntParams.ModemWatchdogTestList['$i'].TestName'|sed 's/"//g')
    RecoveryAction=$(cat $CONFIG |jq '.DiagMgntParams.ModemWatchdogTestList['$i'].RecoveryAction'|sed 's/"//g')    
    fct_debug "Run Addon Test - ${TestName} : Test Starting"
    ${TestCommand} 
    rc=$?
    if [ $rc -ne 0 ];then
      if [ "R${RecoveryAction}" != "R" ];then
        fct_debug "Info: Take recovery action (${RecoveryAction}) due to ${TestName} test failure!"
        logger -p local3.info "wdtesh.sh: Take recovery action (${RecoveryAction}) due to ${TestName} test failure"
        [ "${RecoveryAction}" = "reboot" ] && fct_record_cause "fct_run_modem_addon_test ${TestCommand} "
        ${RecoveryAction} 
      fi

#      if [ "${RecoveryAction}" = "Reboot" ];then
#        fct_debug "Info: Reboot device due to ${TestName} test failure!"
#        logger -p local3.info 'wdtesh.sh: Reboot device due to  ${TestName} test failure'
#        reboot
#      elif [ "${RecoveryAction}" = "Detach" ];then
#        fct_echo "Info: Detach due to ${TestName} test failure!"
#        logger -p local3.info 'wdtesh.sh: Detach due to  ${TestName} test failure'
#        [ -x /bin/cell_cmd ] && /bin/cell_cmd detach 
#      fi
    fi
    fct_debug "Run Addon Test - ${TestName} : Test End(${rc})"
#    if [ ${rc} -ne 0 ];then
#      fct_echo "Run Addon Test - ${TestName} : Repair Starting"
#      ${TestCommand} repair
#      fct_echo "Run Addon Test - ${TestName} : Repair End"
#    fi
  done
  
  fct_debug "Run Modem Addon Test : End"
}
fct_send_rfc_alarm()
{
  #P1: on or clear
  local AlarmIdentifier IsClear ManagedObjectInstance ProbableCause SpecificProblem  AdditionalText AdditionalInformation
  ManagedObjectInstance="Device.DeviceInfo."
  AffectedComponent=0
  ProbableCause="Modem RFC Calibration Files Are Missing"
  SpecificProblem="Modem RFC Calibration Files Are Missing"
  AdditionalText="Please write RFC calibration files into modem"
  AdditionalInformation="Please write RFC calibration files into modem"
  AlarmIdentifier=ModemRFHWFailure
  
  
  if [ "$1" = "on" ];then
    fct_pub_customized_msg AlarmReport AlarmOn Watchdog
  else
    fct_pub_customized_msg AlarmReport AlarmOff Watchdog
  fi
}
fct_check_rfc_calibration_file()
{
	fct_debug "Check RFC Calibration File : Starting"
	local nbr i alarm file list RFCCalibrationList
	[ -f ${RFCALARM} ] && return

	alarm=0

    type hwcap &>/dev/null
    if [ $? -eq 0 ];then
		list=$(hwcap RFCCalibrationList |sed 's/,/ /g'|sed 's/"//g')
		RFCCalibrationList=(${list})
		nbr=`echo ${#RFCCalibrationList[@]}`
		if [ "R$nbr" = "R" ] || [ "$nbr" = "0" ] || [ "$nbr" = "null" ];then
		  return
		fi
		
		if [ ! -d ${RFCDIR} ];then
			alarm=1
		else
			for (( i = 0 ; i < $nbr ; i ++ ))
			do
			  file=$(echo ${RFCCalibrationList[i]})
			  ls ${RFCDIR}/${file}_* &>/dev/null
			  if [ $? -ne 0 ];then
			  	alarm=1
			  	break
			  fi
			done
		fi

	else
		nbr=$(cat $CONFIG |jq '.CellularParams.RFCCalibrationList|length')
		if [ "R$nbr" = "R" ] || [ "$nbr" = "0" ] || [ "$nbr" = "null" ];then
		  return
		fi
		
		if [ ! -d ${RFCDIR} ];then
			alarm=1
		else
			for (( i = 0 ; i < $nbr ; i ++ ))
			do
			  file=$(cat $CONFIG |jq '.CellularParams.RFCCalibrationList['$i']'|sed 's/"//g')
			  ls ${RFCDIR}/${file}_* &>/dev/null
			  if [ $? -ne 0 ];then
			  	alarm=1
			  	break
			  fi
			done
		fi
	fi
	
	if [ ${alarm} -eq 1 ];then
    	fct_echo "RFC calibration file alarm on - ${RFCDIR}/${file}_*"
		touch ${RFCALARM}
    	#fct_send_rfc_alarm on "${RFCDIR}/${file}_*"
    	fct_send_rfc_alarm on
	else
		if [ -f ${RFCALARM} ];then
			rm -f ${RFCALARM}
			fct_echo "RFC calibration file alarm off"
			fct_send_rfc_alarm clear
		fi
	fi
	
	fct_debug "Check RFC Calibration File : End"
}	

fct_record_partition_and_uptime()
{
  #Record running partition & uptime
  local ActivePartitionGroup partition md5
  [ ! -f /configs/uptime ] && touch /configs/uptime
  if [ ! -f /tmp/uptime_counter ];then
  	 echo 1 >/tmp/uptime_counter
 	 return
  else
     local cnt=$(cat /tmp/uptime_counter)
     cnt=$(( ${cnt} + 1 ))
     echo ${cnt} >/tmp/uptime_counter
     if [ ${cnt} -lt 20 ];then
     	return
     else
        echo 1 >/tmp/uptime_counter
     fi
  fi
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
}

fct_test()
{
  fct_debug "Watchdog Test : Starting"
  if [ "${ROLE}" = "CONTROLLER" ]||[ "${ROLE}" = "ALLINONE" ];then
  	fct_record_partition_and_uptime
  fi
  
  fct_get_watchdog_lock
  if [ $? -eq 0 ];then
  	fct_check_rfc_calibration_file
    fct_check_flash
    fct_release_watchdog_lock
  else
    fct_debug "Fail to get Watchdog lock"
  fi
  
  if [ "$ROLE" = "CONTROLLER" ];then
      [ "${CPConnectionTest}" = "true" ] && fct_control_plane_connection_test
  fi  
  
  if [ "$ROLE" = "CONTROLLER" ]||[ "$ROLE" = "ALLINONE" ];then
      [ "${LargeFileTest}" = "true" ] && fct_large_file_test
      [ "${ModemLogFileNbrTest}" = "true" ] && fct_modem_log_file_nbr_test
      [ "${ControllerProcessMonitoringTest}" = "true" ] && [ ${CONTROLLERPROCESSNBR} -ne 0 ] && fct_process_monitoring_test CONTROLLER
      fct_run_addon_test
  elif [ "$ROLE" = "MODEM" ];then
      [ "${ModemProcessMonitoringTest}" = "true" ] && [ ${MODEMPROCESSNBR} -ne 0 ] && fct_process_monitoring_test MODEM
      fct_run_modem_addon_test
  fi
  
  fct_debug "Watchdog Test : End"
   
  fct_rotate_log_file ${LOGFILE}
  return 0
}

fct_repair()
{
  fct_debug "Watchdog Repair : Starting" 
  fct_debug "Watchdog Repair : End" 
  return 0
}
fct_create_config()
{
  local i partition
  fct_get_json ${CONFIG} ".DiagMgntParams.WatchdogTest" WatchdogTest
  echo "WatchdogTest=${WatchdogTest}" >${TMPCONFIG}

  fct_get_json ${CONFIG} ".DiagMgntParams.LargeFileTest" LargeFileTest
  echo "LargeFileTest=${LargeFileTest}" >>${TMPCONFIG}
  fct_get_json ${CONFIG} ".DiagMgntParams.LargeFileDeletedByWatchdog" LargeFileDeletedByWatchdog
  echo "LargeFileDeletedByWatchdog=${LargeFileDeletedByWatchdog}" >>${TMPCONFIG}

  fct_get_json ${CONFIG} ".DiagMgntParams.CPConnectionTest" CPConnectionTest
  echo "CPConnectionTest=${CPConnectionTest}" >>${TMPCONFIG}
  fct_get_json ${CONFIG} ".DiagMgntParams.ConsecutiveCPConnectionBrokenTimes" ConsecutiveCPConnectionBrokenTimes
  echo "ConsecutiveCPConnectionBrokenTimes=${ConsecutiveCPConnectionBrokenTimes}" >>${TMPCONFIG}

  fct_get_json ${CONFIG} ".DiagMgntParams.ModemLogFileNbrTest" ModemLogFileNbrTest
  echo "ModemLogFileNbrTest=${ModemLogFileNbrTest}" >>${TMPCONFIG}
  fct_get_json ${CONFIG} ".DiagMgntParams.MaxModemLogFileNbr" MaxModemLogFileNbr
  echo "MaxModemLogFileNbr=${MaxModemLogFileNbr}" >>${TMPCONFIG}
  fct_get_json ${CONFIG} ".DiagMgntParams.ControllerModemLogDirectory" ControllerModemLogDirectory
  echo "ControllerModemLogDirectory=${ControllerModemLogDirectory}" >>${TMPCONFIG}

  fct_get_json ${CONFIG} ".DiagMgntParams.ControllerProcessMonitoringTest" ControllerProcessMonitoringTest
  echo "ControllerProcessMonitoringTest=${ControllerProcessMonitoringTest}" >>${TMPCONFIG}
  CONTROLLERPROCESSNBR=$(cat ${CONFIG}|jq ".DiagMgntParams.ControllerProcessMonitoringList|length")
  echo "CONTROLLERPROCESSNBR=${CONTROLLERPROCESSNBR}" >>${TMPCONFIG}

  fct_get_json ${CONFIG} ".DiagMgntParams.ModemProcessMonitoringTest" ModemProcessMonitoringTest
  echo "ModemProcessMonitoringTest=${ModemProcessMonitoringTest}" >>${TMPCONFIG}
  MODEMPROCESSNBR=$(cat ${CONFIG}|jq ".DiagMgntParams.ModemProcessMonitoringList|length")
  echo "MODEMPROCESSNBR=${MODEMPROCESSNBR}" >>${TMPCONFIG}

  fct_get_json /etc/hb/HB_Config.json ".SysParams.AllInOne" AllInOne
  echo "AllInOne=${AllInOne}" >>${TMPCONFIG}
#  fct_get_json $CONFIG .SysParams.MQTTListeningIPAddress MQTTIP
#  echo "MQTTIP=${MQTTIP}" >>${TMPCONFIG}
  
  fct_get_own_role
  echo "ROLE=${ROLE}" >>${TMPCONFIG}
  
  if [ "$ROLE" != "MODEM" ];then
    fct_get_json $CONFIG .CPParams.ControllerLoopbackIP MQTTIP
    echo "MQTTIP=${MQTTIP}" >>${TMPCONFIG}
  else
    fct_get_json $CONFIG .CPParams.ModemLoopbackIP MQTTIP
    echo "MQTTIP=${MQTTIP}" >>${TMPCONFIG}
  fi
  fct_get_json $CONFIG .SysParams.MQTTListeningPort MQTTPORT
  echo "MQTTPORT=${MQTTPORT}" >>${TMPCONFIG}

  if [ "$ROLE" != "MODEM" ];then
    #Get controller partition list
    PARTITIONNBR=$(cat ${CONFIG}|jq ".DiagMgntParams.ResourceMonitoring.MainChipResource.FlashPartitionList|length")
    echo "PARTITIONNBR=${PARTITIONNBR}" >>${TMPCONFIG}
    
    for (( i = 0; i < $PARTITIONNBR ; i ++ ))
    do
      partition=$(cat ${CONFIG}|jq ".DiagMgntParams.ResourceMonitoring.MainChipResource.FlashPartitionList[$i].Partition"|sed 's/"//g')
      AlarmOnThreshold=$(cat ${CONFIG}|jq ".DiagMgntParams.ResourceMonitoring.MainChipResource.FlashPartitionList[$i].AlarmOnThreshold")
      AlarmClearThreshold=$(cat ${CONFIG}|jq ".DiagMgntParams.ResourceMonitoring.MainChipResource.FlashPartitionList[$i].AlarmClearThreshold")
    
      echo "PARTITION[${i}]=${partition}" >>${TMPCONFIG}
      echo "PARTITIONALARMONTHRESHOLD[${i}]=${AlarmOnThreshold}" >>${TMPCONFIG}
      echo "PARTITIONALARMCLEARTHRESHOLD[${i}]=${AlarmClearThreshold}" >>${TMPCONFIG}
    done  
  else
    #Get modem partition list
    PARTITIONNBR=$(cat ${CONFIG}|jq ".DiagMgntParams.ResourceMonitoring.ModemChipResource.FlashPartitionList|length")
    echo "PARTITIONNBR=${PARTITIONNBR}" >>${TMPCONFIG}
  
    for (( i = 0; i < $PARTITIONNBR ; i ++ ))
    do
      partition=$(cat ${CONFIG}|jq ".DiagMgntParams.ResourceMonitoring.ModemChipResource.FlashPartitionList[$i].Partition"|sed 's/"//g')
      AlarmOnThreshold=$(cat ${CONFIG}|jq ".DiagMgntParams.ResourceMonitoring.ModemChipResource.FlashPartitionList[$i].AlarmOnThreshold")
      AlarmClearThreshold=$(cat ${CONFIG}|jq ".DiagMgntParams.ResourceMonitoring.ModemChipResource.FlashPartitionList[$i].AlarmClearThreshold")
    
      echo "PARTITION[${i}]=${partition}" >>${TMPCONFIG}
      echo "PARTITIONALARMONTHRESHOLD[${i}]=${AlarmOnThreshold}" >>${TMPCONFIG}
      echo "PARTITIONALARMCLEARTHRESHOLD[${i}]=${AlarmClearThreshold}" >>${TMPCONFIG}
    done  
  fi

}

#######################main##############################
set +e
# [ ! -f ${DEBUG} ] && touch ${DEBUG}
[ ! -d ${WATCHDOGDIR} ] && mkdir -p ${WATCHDOGDIR}
[ ! -f ${TMPCONFIG} ] &&  fct_create_config
. ${TMPCONFIG}

ret=0
if [ "${WatchdogTest}" = "false" ]||[ "R${WatchdogTest}" = "R" ];then
  fct_debug "Watchdog test - Skip!" 
  exit 0
fi


if [ "x$1" = "xtest" ]; then
    fct_check_process /bin/wd_monitor
	fct_test
	ret=$?
elif [ "x$1" = "xrepair" ]; then
	fct_repair
	ret=$?
fi

exit "$ret"
