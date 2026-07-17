#!/bin/bash

LOGFILE=/tmp/init_script.log
CONF=/etc/hb/HB_Config.json
SWMState=/configs/SWMState
ModemSWMState=/configs/ModemSWMState

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}" 
}

fct_set_state()
{
	#P1: key
	#P2: value
	#P3: file
#  fw_setenv $1 $2
  [ ! -f $3 ] && touch $3
  grep -E "^$1=" $3 &>/dev/null
  if [ $? -eq 0 ];then
  	sed -i "/^$1=/d" $3
  fi
  echo "$1=$2" >>$3
  fsync $3
}	

fct_check_mqtt()
{
  pidof mosquitto &>/dev/null
  [ $? -ne 0 ] && return

  MQTTIP=$(cat /etc/hb/HB_Config.json |jq  ".SysParams.MQTTListeningIPAddress" |sed 's/"//g')
  MQTTPORT=$(cat /etc/hb/HB_Config.json | jq ".SysParams.MQTTListeningPort" |sed 's/"//g')
  if [ "R${MQTTIP}" = "R" ]||[ "${MQTTIP}" = "null" ];then
    return
  fi
  if [ "R${MQTTPORT}" = "R" ]||[ "${MQTTPORT}" = "null" ];then
    return
  fi

  ifconfig -a |grep "${MQTTIP}" &>/dev/null
  [ $? -ne 0 ] && return

  MQTT_AVAILABLE=1

}


fct_send_mqtt_msg()
{
    #P1: SWR status
    MQTT_AVAILABLE=0
	fct_check_mqtt
	[ ${MQTT_AVAILABLE} -eq 0 ] && {
		fct_echo "Warning: Fail to send message due to unavailable MQTT"
		return
	}
    Channel=/Device/Service/Event/OTAUpdate
    cat >/tmp/$$msg <<EOF
{
  "MessageID": "ServiceOTAUpdate",
  "MessageSender": "OTAAgent",
  "MessageSequence": 1,
  "Content": {
     "UpdatedOTAStatus" : $1
  }
}        
EOF
    mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${Channel}  -f /tmp/$$msg
    fct_echo "Info: Succeed to send message - ServiceOTAUpdate"
    rm -f /tmp/$$msg
}

fct_set_customized_state()
{
	#P1: key
	#P2: value
  local nbr i Key RecordFile
  nbr=$(cat  ${CONF} |jq '.SWMParams.RecordKeyList|length')
  if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
    fct_echo "Info: No RecordKeyList is defined"
    return
  fi
	for (( i = 0 ; i < $nbr ; i ++ ))
	do
	    Key=$(cat ${CONF} |jq ".SWMParams.RecordKeyList[$i].Key"|sed 's/"//g')
	    Key=$(echo ${Key})
	    if [ "R$Key" = "R" ] || [ "$Key" = "null" ];then
	    	continue
	    fi
	    if  [ "$Key" = "$1" ];then
	    	RecordFile=$(cat ${CONF} |jq ".SWMParams.RecordKeyList[$i].RecordFile"|sed 's/"//g')
	    	RecordFile=$(echo ${RecordFile})
	    	if [ "R$RecordFile" = "R" ] || [ "$RecordFile" = "null" ];then
	    		break
	    	fi
        	
        	fct_echo "Info: Save $1=$2 to ${RecordFile} "
        	[ ! -f ${RecordFile} ] && touch ${RecordFile}
        	grep -E "^$1=" ${RecordFile} &>/dev/null
        	if [ $? -eq 0 ];then
        		sed -i "/^$1=/d" ${RecordFile}
        	fi
        	echo "$1=$2" >>${RecordFile}
        	fsync ${RecordFile}
        	if  [ "$1" = "SWUpgradeResult" ];then
        		if  [ "R$2" != "R" ]&&[ "$2" != "NULL" ];then
        			if [ -x /bin/update_ota_info.sh ];then
        				start-stop-daemon -S -b -x /bin/update_ota_info.sh -- $2
        			fi
        		fi	
        	elif  [ "$1" = "OTAUpdateDone" ];then	
        		fct_send_mqtt_msg $2
        	fi
        	break
	    fi
	done
}	
fct_unset_syscfg()
{
	#P1: key
	local value
	value=$(syscfg getencrypt $1|grep -v entering)
	if [ "R${value}" != "R" ];then
		fct_echo "Info: Unset $1 in syscfg DB"
		syscfg unset $1
		NEED_COMMIT=1
	fi
}
fct_clean_wap()
{
	#P1: SWMState value
	local SavePasswordInSysCfgDB
	[ "R$1" = "R" ] && return
	[ "$1" != "Committed" ] && return
	type get_intsecurity &>/dev/null
	[ $? -ne 0 ] && return
	SavePasswordInSysCfgDB=$(get_intsecurity SavePasswordInSysCfgDB)
	SavePasswordInSysCfgDB=$(echo ${SavePasswordInSysCfgDB})
	[ "${SavePasswordInSysCfgDB}" != "false" ] && return
	NEED_COMMIT=0
	fct_unset_syscfg DWAP
	fct_unset_syscfg CWAP
	fct_unset_syscfg CWAPHash
	[ ${NEED_COMMIT} -eq 1 ] && syscfg commit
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
fct_check_uboot_env()
{
	#P1: SWMState value
	[ "R$1" = "R" ] && return
	if [ "$1" = "Committed" ];then
		fct_set_uboot_env SWUpgradeOngoing 0
	else
		fct_set_uboot_env SWUpgradeOngoing 1
	fi
}	
#######################main########################
exec 1>>${LOGFILE} 2>&1

#$2 is NULL for clean command
fct_echo "Set $1 to $2"

#sysevent set SWMState "ActivePartitionGroup=XXXX;PartitionGroupAImageVersion=YYYY; ....."  
#sysevent set ModemSWMState "ActiveModemPartitionGroup=XXXX;PartitionGroupAModemImageVersion=YYYY;......"  
case "$1" in 
"SWMgrState"|"ModemSWMState" )
  :
;;
"SWMState" )
  fct_set_state  "$1" "$2" ${SWMState}
  fct_clean_wap "$2"
  fct_check_uboot_env "$2"
;;
"PartitionGroupAImageVersion"|"PartitionGroupBImageVersion"|"DownloadImage"|"DownloadImagePartition"|"DownloadImageModemPartition"|"DownloadImageState" )
  fct_set_state  "$1" "$2" ${SWMState}
;;
"ForceUpgradeModemImage"|"TR069Ack"|"SWMFailureCause"|"CheckingFirmwareVersionInServer"|"LatestFirmwareVersionInServer" )
  fct_set_state  "$1" "$2" ${SWMState}
;;
"DelayActivation"|"ActivationInAssignedTimeSlot"|"OTATrigger" )
  fct_set_state  "$1" "$2" ${SWMState}
;;
"PartitionGroupAModemImageVersion"|"PartitionGroupBModemImageVersion"|"SWMAgentState"|"OngoingOperation"|"ModemSDKVersion" )
  fct_set_state  "$1" "$2" ${ModemSWMState}
;;
"ActivateNewLicenseFile"|"CleanFlag"|"LastUpdateFWTime"|"Commandkey"|"StartTime"|"TriggerByRebootRPC"|"LastState" )
  fct_set_state  "$1" "$2" ${SWMState}
;;
* )
  fct_set_customized_state  "$1" "$2"
;;
esac  
fct_echo "exit"
  