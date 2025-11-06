#!/bin/bash

LOGFILE=/tmp/init_script.log
CONF=/etc/hb/HB_Config.json
MSGFILE=/etc/hb/MSG.json
IMAGEDIR=/swr/image
SWMState=/configs/SWMState
ModemSWMState=/configs/ModemSWMState

fct_debug()
{
	if [ "$DEBUG" = "1" ];then
    local date="$(date '+%Y-%m-%d %H:%M:%S')"
    local uptime="$(cat /proc/uptime | awk '{print $1}')"
    echo "$(basename $0)[${date} ${uptime}] : ${*}" 
  fi
}	
fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
#  [ ! -f /tmp/bt.log ] && touch /tmp/bt.log && chmod 600 /tmp/bt.log
#  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/bt.log
  echo "$(basename $0)[${date} ${uptime}] : ${*}" 
}
fct_get_json()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  #if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
  #  echo "Failure : Failed to get $2 from $1, exit!"
  #  exit 1
  #fi
  eval ${3}="\${value}"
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
    fct_echo "Warning: ${MSGFILE} does not exist!"
    return
  fi
  channel=$(cat ${MSGFILE}|jq .${1}.Channel|sed 's/"//g')
  persistence=$(cat ${MSGFILE}|jq .${1}.Persistence|sed 's/"//g')
  MessageSender=$3
  msg=$(cat ${MSGFILE}|jq .${1}.Messages.${2}|sed 's/"/\\"/g')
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
fct_set_bt()
{
  #P1:BT value
  fct_get_json $CONF .SysParams.MQTTListeningIPAddress MQTTIP
  fct_get_json $CONF .SysParams.MQTTListeningPort MQTTPORT

  # Pairing  
  if [ "$1" = "1" ];then
    :
  # Connected  
  elif  [ "$1" = "2" ];then
    fct_pub_customized_msg Display1Screen1Status DEVICE_PAIRING_END_STATUS BT
    fct_pub_customized_msg Display1Screen1Notification SuccessfulDeviceParing BT
#    fct_pub_customized_msg Display1Screen1BT Connected BT
  # Disconnected
  elif  [ "$1" = "3" ];then  
    :  
#    fct_pub_customized_msg Display1Screen1BT Disconnected BT
  fi
}

fct_pub_3rd_party_notification()
{
  #P1: MSG in MSGFILE
  #P2: Sub-MSG in MSGFILE
  #P3: MSG sender
  #P4: Notification ID
  
  local channel persistence msg translatedmsg MessageSender
  if [ ! -f ${MSGFILE} ];then
    fct_echo "Warning: ${MSGFILE} does not exist!"
    return
  fi
  channel=$(cat ${MSGFILE}|jq .${1}.Channel|sed 's/"//g')
  persistence=$(cat ${MSGFILE}|jq .${1}.Persistence|sed 's/"//g')
  MessageSender=$3
  msg=$(cat ${MSGFILE}|jq .${1}.Messages.${2}|sed 's/"/\\"/g')
  eval translatedmsg=\"$msg\"

  Content="\"Content\": { \"NotificationID\": $4"
  [ "R${DisplayDuration}" != "R" ] && Content="${Content},\"DisplayDuration\": ${DisplayDuration}"
  [ "R${EnableUserAcknowledge}" != "R" ] && Content="${Content},\"EnableUserAcknowledge\": ${EnableUserAcknowledge}"
#  [ "R${ImageURL}" != "R" ] && Content="${Content},\"ImageURL\": \"${ImageURL}\""
  [ "R${ImageURL}" != "R" ] && TranslatedImageURL=$(echo ${ImageURL} |sed 's/\//\\\//g')  && Content="${Content},\"ImageURL\": \"${TranslatedImageURL}\""
  [ "R${InformationText}" != "R" ] && Content="${Content},\"InformationText\": \"${InformationText}\""
  Content="${Content}}"

  translatedmsg=$(echo "${translatedmsg}"|sed "s/\"Content\": {}/${Content}/")
  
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
fct_set_thirdparty_notification()
{
  #P1:Information string
  local indication
  indication=$(echo "$1" |awk -F\; '{print $1}')
  indication=$(echo ${indication})
  if [ "${indication}" = "Disable" ];then
    return
  fi
  
  fct_get_json $CONF .SysParams.MQTTListeningIPAddress MQTTIP
  fct_get_json $CONF .SysParams.MQTTListeningPort MQTTPORT

  DisplayDuration=$(echo "$1" |awk -F\; '{print $2}'|awk -F= '{print $2}')
  DisplayDuration=$(echo ${DisplayDuration})
  
  EnableUserAcknowledge=$(echo "$1" |awk -F\; '{print $3}'|awk -F= '{print $2}')
  EnableUserAcknowledge=$(echo ${EnableUserAcknowledge})

  ImageURL=$(echo "$1" |awk -F\; '{print $4}'|awk -F= '{print $2}')
  ImageURL=$(echo ${ImageURL})
  if [ "R${ImageURL}" != "R" ] ;then
    local image=$(basename ${ImageURL})
    if [ "R${image}" != "R" ] ;then
      local md5sum=$(echo "${ImageURL}" |md5sum - |awk '{print $1}')
      if [ ! -f ${IMAGEDIR}/${md5sum}.png ];then
        [ ! -d ${IMAGEDIR} ] && mkdir -p ${IMAGEDIR}
        #wget -O ${IMAGEDIR}/${md5sum}.png  ${ImageURL}
        curl ${ImageURL} --output ${IMAGEDIR}/${md5sum}.png 
        if [ $? -eq 0 ];then
          ImageURL=file://${IMAGEDIR}/${md5sum}.png
        else
          ImageURL=""
        fi
      else
        ImageURL=file://${IMAGEDIR}/${md5sum}.png
      fi
    else
      ImageURL=""
    fi
  fi

  InformationText=$(echo "$1" |awk -F\; '{print $5}'|awk -F= '{print $2}')
  InformationText=$(echo ${InformationText})
  
  
  fct_pub_3rd_party_notification Display1Screen1Notification GeneralNotification Web 30

}
fct_pub_3rd_party_status()
{
  #P1: MSG in MSGFILE
  #P2: Sub-MSG in MSGFILE
  #P3: MSG sender
 
  local channel persistence msg translatedmsg MessageSender
  if [ ! -f ${MSGFILE} ];then
    fct_echo "Warning: ${MSGFILE} does not exist!"
    return
  fi
  channel=$(cat ${MSGFILE}|jq .${1}.Channel|sed 's/"//g')
  persistence=$(cat ${MSGFILE}|jq .${1}.Persistence|sed 's/"//g')
  MessageSender=$3
  msg=$(cat ${MSGFILE}|jq .${1}.Messages.${2}|sed 's/"/\\"/g')
  eval translatedmsg=\"$msg\"

  Content="\"Content\": { \"Status\": ${Status}"
  [ "R${ImageURL}" != "R" ] && TranslatedImageURL=$(echo ${ImageURL} |sed 's/\//\\\//g')  && Content="${Content},\"ImageURL\": \"${TranslatedImageURL}\""
  [ "R${InformationText}" != "R" ] && Content="${Content},\"InformationText\": \"${InformationText}\""
  Content="${Content}}"

  translatedmsg=$(echo "${translatedmsg}"|sed "s/\"Content\": {}/${Content}/")
  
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
fct_set_thirdparty_status()
{
  #P1:Information string
  Status=$(echo "$1" |awk -F\; '{print $1}'|awk -F= '{print $2}')
  Status=$(echo ${Status})
  if [ "R${Status}" = "R" ];then
    return
  fi
  
  fct_get_json $CONF .SysParams.MQTTListeningIPAddress MQTTIP
  fct_get_json $CONF .SysParams.MQTTListeningPort MQTTPORT

  ImageURL=$(echo "$1" |awk -F\; '{print $2}'|awk -F= '{print $2}')
  ImageURL=$(echo ${ImageURL})
  if [ "R${ImageURL}" != "R" ] ;then
    local image=$(basename ${ImageURL})
    if [ "R${image}" != "R" ] ;then
      local md5sum=$(echo "${ImageURL}" |md5sum - |awk '{print $1}')
      if [ ! -f ${IMAGEDIR}/${md5sum}.png ];then
        [ ! -d ${IMAGEDIR} ] && mkdir -p ${IMAGEDIR}
        #wget -O ${IMAGEDIR}/${md5sum}.png  ${ImageURL}
        curl ${ImageURL} --output ${IMAGEDIR}/${md5sum}.png 
        if [ $? -eq 0 ];then
          ImageURL=file://${IMAGEDIR}/${md5sum}.png
        else
          ImageURL=""
        fi
      else
        ImageURL=file://${IMAGEDIR}/${md5sum}.png
      fi
    else
      ImageURL=""
    fi
  fi
  
  InformationText=$(echo "$1" |awk -F\; '{print $3}'|awk -F= '{print $2}')
  InformationText=$(echo ${InformationText})
  
  
  fct_pub_3rd_party_status Display1Screen8ThirdParty MobileAppStatus Web

}

fct_set_wifi_onboarding()
{
  #P1:WiFiOnboarding value
  fct_get_json $CONF .SysParams.MQTTListeningIPAddress MQTTIP
  fct_get_json $CONF .SysParams.MQTTListeningPort MQTTPORT

  # Pairing  
  if [ "$1" = "1" ];then
    :
  # Connected  
  elif  [ "$1" = "2" ];then
    fct_pub_customized_msg Display1Screen1Status DEVICE_PAIRING_END_STATUS BT
  # Disconnected
  elif  [ "$1" = "3" ];then  
    :  
#    fct_pub_customized_msg Display1Screen1BT Disconnected BT
  fi
}
fct_pub_resetpswpin_notification()
{
  #P1: MSG in MSGFILE
  #P2: Sub-MSG in MSGFILE
  #P3: MSG sender
  #P4: Notification ID
  
  local channel persistence msg translatedmsg MessageSender
  if [ ! -f ${MSGFILE} ];then
    fct_echo "Warning: ${MSGFILE} does not exist!"
    return
  fi
  channel=$(cat ${MSGFILE}|jq .${1}.Channel|sed 's/"//g')
  persistence=$(cat ${MSGFILE}|jq .${1}.Persistence|sed 's/"//g')
  MessageSender=$3
  msg=$(cat ${MSGFILE}|jq .${1}.Messages.${2}|sed 's/"/\\"/g')
  eval translatedmsg=\"$msg\"

  Content="\"Content\": { \"NotificationID\": $4"
  [ "R${RESETPSWPIN}" != "R" ] && Content="${Content},\"PIN\": \"${RESETPSWPIN}\""
  Content="${Content},\"DisplayDuration\": 120000"
  Content="${Content}}"

  translatedmsg=$(echo "${translatedmsg}"|sed "s/\"Content\": {}/${Content}/")
  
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
fct_set_resetpswpin()
{
  #P1:PIN value
  if [ "$1" != "NULL" ];then
    fct_get_json $CONF .SysParams.MQTTListeningIPAddress MQTTIP
    fct_get_json $CONF .SysParams.MQTTListeningPort MQTTPORT
    RESETPSWPIN=$1
    fct_pub_resetpswpin_notification Display1Screen1Notification ResetPSWPIN SysEvent 24
  fi
}
fct_set_ethwan_state()
{
	local Enable MQTTEthWANItf ITF IP4 SERVERIP4
	#DEBUG=1
	if [ "$1" = "NULL" ];then
		 fct_debug "Debug: EthWANState is cleaned, return"
		 return
	fi

  Enable=$(cat $CONF|jq .MQTTClientParams.Enable|sed 's/"//g')
  if [ "R${Enable}" = "R" ]||[ "${Enable}" = "null" ]||[ "${Enable}" = "false" ];then
    fct_debug "Debug: .MQTTClientParams.Enable is missing or set to false, return!"
    exit 1
  fi
	
	MQTTEthWANItf=$(sysevent get MQTTEthWANItf)
	MQTTEthWANItf=$(echo $MQTTEthWANItf)
	if [ "R${MQTTEthWANItf}" = "R" ];then
		fct_debug "Debug: MQTTEthWANItf is not existing in sysevent DB, return"
	  return
	fi
	
	ITF=$(echo "$1" |awk -F\; '{print $1}'|awk -F= '{print $2}')
	ITF=$(echo ${ITF})
	if [ "R${ITF}" = "R" ] ;then
		fct_debug "Debug: ITF is not set in value of EthWANState, return"
	  return
	fi

	IP4=$(echo "$1" |awk -F\; '{print $2}'|awk -F= '{print $2}')
	IP4=$(echo ${IP4})
	if [ "R${IP4}" = "R" ] ;then
		fct_debug "Debug: IP4 is not set in value of EthWANState, return"
	  return
	fi
	
	SERVERIP4=$(echo "$1" |awk -F\; '{print $3}'|awk -F= '{print $2}')
	SERVERIP4=$(echo ${SERVERIP4})
	if [ "R${SERVERIP4}" = "R" ] ;then
		fct_debug "Debug: SERVERIP4 is not set in value of EthWANState, return"
	  return
	fi
	
	if [ "${ITF}" != "${MQTTEthWANItf}" ] ;then
		fct_debug "Debug: ITF(${ITF}) is not same as MQTTEthWANItf(${MQTTEthWANItf}), return"
	  return
	fi
	if [ ! -x /bin/pubwanstate.sh ];then
		fct_debug "Debug: /bin/pubwanstate.sh is not existing or not executable, return"
	  return
	fi
#	killall -9 pubwanstate.sh
	killall pubwanstate.sh
	start-stop-daemon -S -b -x /bin/pubwanstate.sh -- $ITF $IP4 $SERVERIP4 "$1"
}	
fct_clean_swm_uboot_env()
{
	#This variant is set by uboot
#	fw_setenv ActivePartitionGroup

	fw_setenv PartitionGroupAImageVersion
	fw_setenv PartitionGroupBImageVersion
  fw_setenv SWMState
	fw_setenv DownloadImage
	fw_setenv DownloadImagePartition
	fw_setenv DownloadImageModemPartition
	fw_setenv DownloadImageState
	fw_setenv ForceUpgradeModemImage
	fw_setenv TR069Ack
	fw_setenv SWMFailureCause
	fw_setenv CheckingFirmwareVersionInServer
	fw_setenv LatestFirmwareVersionInServer
	fw_setenv DelayActivation
	fw_setenv ActivationInAssignedTimeSlot
	fw_setenv OTATrigger
}	
fct_clean_modemswm_uboot_env()
{
	#This variant is set by uboot
#	fw_setenv ActiveModemPartitionGroup
	
	fw_setenv PartitionGroupAModemImageVersion
	fw_setenv PartitionGroupBModemImageVersion
	fw_setenv SWMAgentState
	fw_setenv OngoingOperation
	fw_setenv ModemSDKVersion
}	
fct_set_uboot_env()
{
	#P1: k/v pairs string 
	local kvs kv k v cv
	local kvs=$(echo "$1"  | sed  's/;/\n/g')
	while read kv
	do
		k=$(echo ${kv}|awk -F= '{print $1}')
		k=$(echo ${k})
		v=$(echo ${kv}|awk -F= '{print $2}')
		v=$(echo ${v})
		cv=$(fw_printenv ${k} 2>/dev/null  | awk -F= '{print $2}')
		cv=$(echo ${cv})
		if [ "R${cv}" != "R${v}" ];then
			fct_echo "Info : Set uboot env ${k} to ${v}" 
      fw_setenv ${k} ${v}
      while true
      do
      	cv=$(fw_printenv ${k} 2>/dev/null | awk -F= '{print $2}')
      	if [ "R${cv}" != "R${v}" ];then
      		sleep 1
      	else
      	  break
      	fi
      done
    fi
	done <<< "$kvs"
}	
fct_set_swm_state()
{
	#DEBUG=1
	if [ "$1" = "NULL" ];then
		 fct_echo "Info: SWMState is cleaned"
		 fct_clean_swm_uboot_env
		 echo >${SWMState}
	else
#	   fct_echo "Info: SWMState is set to $1"
	   fct_set_uboot_env "$1"
	   echo "$1"  | sed  's/;/\n/g' >${SWMState}
	fi
  fsync ${SWMState}
}	
fct_set_modemswm_state()
{
	#DEBUG=1
	if [ "$1" = "NULL" ];then
		 fct_echo "Info: ModemSWMState is cleaned"
		 fct_clean_modemswm_uboot_env
		 echo >${ModemSWMState}
	else
#	   fct_echo "Info: ModemSWMState is set to $1"
	   fct_set_uboot_env "$1"
	   echo "$1"  | sed  's/;/\n/g' >${ModemSWMState}
	fi
  fsync ${ModemSWMState}
}	
fct_check_mqtt()
{
  pidof mosquitto &>/dev/null
  [ $? -ne 0 ] && return

  GMQTTIP=$(cat /etc/hb/HB_Config.json |jq  ".SysParams.MQTTListeningIPAddress" |sed 's/"//g')
  GMQTTPORT=$(cat /etc/hb/HB_Config.json | jq ".SysParams.MQTTListeningPort" |sed 's/"//g')
  if [ "R${GMQTTIP}" = "R" ]||[ "${GMQTTIP}" = "null" ];then
    return
  fi
  if [ "R${GMQTTPORT}" = "R" ]||[ "${GMQTTPORT}" = "null" ];then
    return
  fi

  ifconfig -a |grep "${GMQTTIP}" &>/dev/null
  [ $? -ne 0 ] && return

  MQTT_AVAILABLE=1

}

fct_send_mqtt_msg()
{
    #P1: Action
#    MQTTIP=169.254.250.1
#    MQTTPORT=1883
	MQTT_AVAILABLE=0
	fct_check_mqtt
    [ ${MQTT_AVAILABLE} -eq 0 ] && return
    local Channel=/Device/Service/Event/OTAUpdate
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
    mosquitto_pub -h ${GMQTTIP} -p ${GMQTTPORT} -t ${Channel}  -f /tmp/$$msg
    rm -rf /tmp/$$msg
}


fct_set_otaupdatedone()
{
	if [ "$1" = "NULL" ];then
		 fct_echo "Info: OTAUpdateDone is cleaned"
	else
		fct_echo "Info: OTAUpdateDone is set to $1"
		fct_send_mqtt_msg  "$1"
	fi
}	
#######################main########################
exec 1>>${LOGFILE} 2>&1

#$2 is NULL for clean command - "sysevent set ResetPSWPIN"
fct_echo "Set $1 to $2"

if [ "$1" = "BT" ];then
  fct_set_bt "$2"

elif [ "$1" = "WiFiOnboarding" ];then
  fct_set_wifi_onboarding "$2"

#sysevent set ResetPSWPIN 123456
#sysevent set ResetPSWPIN -->$2 is NULL
elif [ "$1" = "ResetPSWPIN" ];then
  fct_set_resetpswpin "$2"
  
#sysevent set notification30 "Enable;DisplayDuration=;EnableUserAcknowledge=;ImageURL=;InformationText="
#sysevent set notification30 "Disable;"
elif  [ "$1" = "notification30" ];then
  fct_set_thirdparty_notification "$2"

#sysevent set MobileAppState "Status=MyState;ImageURL=;InformationText="
elif  [ "$1" = "MobileAppState" ];then
  fct_set_thirdparty_status "$2"

#sysevent set EthWANState "ITF=XXXX;IP4=YYYY;SERVERIP4=ZZZZ"  
elif  [ "$1" = "EthWANState" ];then
  fct_set_ethwan_state "$2"

#sysevent set SWMState "ActivePartitionGroup=XXXX;PartitionGroupAImageVersion=YYYY; ....."  
elif  [ "$1" = "SWMState" ];then
  fct_set_swm_state "$2"

#sysevent set ModemSWMState "ActiveModemPartitionGroup=XXXX;PartitionGroupAModemImageVersion=YYYY;......"  
elif  [ "$1" = "ModemSWMState" ];then
  fct_set_modemswm_state "$2"

#sysevent set OTAUpdateDone "1"  
	#0:OTA_RECONNECTBUE (Download Failure)
	#1:OTA_CRC_CHECKFAILED
	#2:OTA_ACTIVATION_COMPLETE
	#3:OTA_ACTIVATION_FAILED
	#4:OTA_FLASH_WRITE_FAILED
	#5:OTA_COMMIT_FAILED
	#6:OTA_COMMIT_SUCCESS
elif  [ "$1" = "OTAUpdateDone" ];then
  fct_set_otaupdatedone "$2"

fi
