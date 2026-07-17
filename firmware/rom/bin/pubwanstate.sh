#!/bin/bash
#This script publishes WAN state to  RGW via MQTT
#P1:ITF 
#P2:IP4 
#P3:SERVERIP4
#P4: Value of EthWANState, sample-"ITF=XXXX;IP4=YYYY;SERVERIP4=ZZZZ;APNInstance=XXXX;APNName=YYYY;APNState=ZZZZ"

#DEBUG=1
LOGFILE=/tmp/init_script.log
CONF=/etc/hb/HB_Config.json
APN_STATE_FILE=/tmp/ethwanstate.txt

Default_APNNamePatternMatch=false
Default_MQTT_Client_ConnectRetryTime=5
Default_MQTT_Client_ConnectRetryIntervalMultiplier=2000
Default_MQTT_Client_ConnectRetryMaxInterval=30720
MQTTPORT=1883

#ID_FMR=$(ri_host get MACAddress | awk -F' ' '{print $2}')
HOSTMAC=$(ri_host get MACAddress | awk -F' ' '{print $2}')
if [ -f /proc/sys/kernel/hostname ];then
  HOSTNAME=$(cat /proc/sys/kernel/hostname)
else
  HOSTNAME=$(hostname)
fi
ID_FMR="${HOSTNAME}/from/${HOSTMAC}"

OAMTOPIC=${ID_FMR}/MobileConnection/OAM/Status
SERVICETOPIC=${ID_FMR}/MobileConnection/Service/Status
TOPIC_OAM_APN_DOMAIN=${ID_FMR}/MobileConnection/OAM/APN/Domain
TOPIC_ACCESS_TECH=${ID_FMR}/MobileConnection/AccessTechnology
TOPIC_4G_MOBILE_BAR_NUM=${ID_FMR}/MobileConnection/NumberOfMobileBars/4G
TOPIC_5G_MOBILE_BAR_NUM=${ID_FMR}/MobileConnection/NumberOfMobileBars/5G
TOPIC_SERVICE_APN_DOMAIN=${ID_FMR}/MobileConnection/Service/APN/Domain
TOPIC_SERVICE_APN_USERNAME=${ID_FMR}/MobileConnection/Service/APN/Username

UseCertificate=0
TransportProtocol=$(cfgcli -g InternetGatewayDevice.MQTT.Client.1.TransportProtocol   --no-stl --no-sec 2>/dev/null |grep "TransportProtocol=" | awk -F = '{print $NF}')
[ "${TransportProtocol}" = "TLS" ] && UseCertificate=1


fct_set_default_value()
{
	MOSQUITTO_PUB=mosquitto_pub
	MOSQUITTO_SUB=mosquitto_sub
	APPEND=
}	
fct_get_append_info()
{
	type get_intsecurity &>/dev/null
	[ $? -ne 0 ] &&	return 1

	ExternalMQTTBrokerCACertificate=$(get_intsecurity ExternalMQTTBrokerCACertificate)
	ExternalMQTTBrokerCACertificate=$(echo ${ExternalMQTTBrokerCACertificate})
	[ "R${ExternalMQTTBrokerCACertificate}" = "R" ] &&	return 1
	[ ! -f ${ExternalMQTTBrokerCACertificate} ] &&	return 1
	
	DeviceCertificateWithCertChains=$(get_intsecurity DeviceCertificateWithCertChains)
	DeviceCertificateWithCertChains=$(echo ${DeviceCertificateWithCertChains})
	[ "R${DeviceCertificateWithCertChains}" = "R" ] && return 1
	[ ! -f ${DeviceCertificateWithCertChains} ] &&	return 1
		
	DeviceCertificatePrivateKey=$(get_intsecurity DeviceCertificatePrivateKey)
	DeviceCertificatePrivateKey=$(echo ${DeviceCertificatePrivateKey})
	[ "R${DeviceCertificatePrivateKey}" = "R" ] && return 1
	[ ! -f ${DeviceCertificatePrivateKey} ] &&	return 1
		
	return 0
}	

if [ ${UseCertificate} -eq 1 ];then
	fct_get_append_info
	if [ $? -eq 0 ];then
		MOSQUITTO_PUB=moq_pub
		MOSQUITTO_SUB=moq_sub
		APPEND="--cafile ${ExternalMQTTBrokerCACertificate} --cert ${DeviceCertificateWithCertChains}  --key ${DeviceCertificatePrivateKey} --insecure -d"
	else
		fct_set_default_value
	fi
else
	fct_set_default_value
fi	

fct_debug()
{
	if [ -f /tmp/mqtt2rgw_debug ];then
		local date="$(date '+%Y-%m-%d %H:%M:%S')"
		local uptime="$(cat /proc/uptime | awk '{print $1}')"
		echo "$(basename $0)[${date} ${uptime}] : ${*}" 
	fi
}

log_warn()
{
	local date="$(date '+%Y-%m-%d %H:%M:%S')"
	local uptime="$(cat /proc/uptime | awk '{print $1}')"
	echo "$(basename $0)[${date} ${uptime}] Warn: ${*}"
}

log_error()
{
	local date="$(date '+%Y-%m-%d %H:%M:%S')"
	local uptime="$(cat /proc/uptime | awk '{print $1}')"
	echo "$(basename $0)[${date} ${uptime}] Error: ${*}"
}

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
#  [ ! -f /tmp/bt.log ] && touch /tmp/bt.log && chmod 600 /tmp/bt.log
#  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/bt.log
  echo "$(basename $0)[${date} ${uptime}] : ${*}" 
}


fct_get_all_apns()
{
	while true
	do
		pidof cfgmgr &>/dev/null
		if [ $? -eq 0 ];then
			fct_debug "Debug: cfgmgr is running"
			break
	  else
	    sleep 1
	  fi
	done
	APNIDS=$(cfgcli -G  InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular. -f -S  |grep "\[AccessPoint"|awk -F. '{print $2}')
	if [ "R${APNIDS}" = "R" ];then
		log_error "Debug: No APNs is provisioned in database, exit"
	  exit 
	fi
}

fct_check_oam_apn()
{
	#P1: APN name
	#OAM APN: Return 0

	local nbr i apn
	nbr=$(cat  ${CONF} |jq '.MQTTClientParams.OAMAPNList|length')
	if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ] || [ "$nbr" = "0" ];then
	  log_error "No .MQTTClientParams.OAMAPNList is defined"
	  return 1
	fi
	
	for (( i = 0 ; i < $nbr ; i ++ ))
	do
	    apn=$(cat  ${CONF} |jq ".MQTTClientParams.OAMAPNList[$i]"|sed 's/"//g')
	    apn=$(echo ${apn})
	    if [ "R$apn" = "R" ] || [ "$apn" = "null" ];then
	    	continue
	    fi
	    if [ "${APNNamePatternMatch}" = "true" ];then
	      echo "$1" | grep -E "${apn}" &>/dev/null
	      [ $? -eq 0 ] && return 0
	    else
	      apn=$(echo $apn | sed 's/\./\\./g')
	      echo "$1" | grep "^${apn}$"  &>/dev/null
	      [ $? -eq 0 ] && return 0
	    fi
	done
  
	return 1
}
	
fct_check_service_apn()
{
	#P1: APN name
	#SERVICE APN: Return 0

	local nbr i apn
  nbr=$(cat  ${CONF} |jq '.MQTTClientParams.ServiceAPNList|length')
  if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
	fct_debug "Debug: No .MQTTClientParams.ServiceAPNList is defined"
	return 1
  fi
	for (( i = 0 ; i < $nbr ; i ++ ))
	do
	    apn=$(cat  ${CONF} |jq ".MQTTClientParams.ServiceAPNList[$i]"|sed 's/"//g')
	    apn=$(echo ${apn})
	    if [ "R$apn" = "R" ] || [ "$apn" = "null" ];then
	    	continue
	    fi
	    if [ "${APNNamePatternMatch}" = "true" ];then
	      echo "$1" | grep -E "${apn}" &>/dev/null
	      [ $? -eq 0 ] && return 0
	    else
	      apn=$(echo $apn | sed 's/\./\\./g')
	      echo "$1" | grep "^${apn}$"  &>/dev/null
	      [ $? -eq 0 ] && return 0
	    fi
	done
  
  return 1
}
	
fct_pub_msg()
{
  #P1: Channel
  #P2: msg File
  #P3: 0-Not persistence, 1-Persistence
  if [ $3 -eq 1 ];then
	${MOSQUITTO_PUB} -h ${SERVERIP4} -p ${MQTTPORT} -t $1 -r -f $2 ${APPEND}
	return $?
  else
	${MOSQUITTO_PUB} -h ${SERVERIP4} -p ${MQTTPORT} -t $1 -f $2 ${APPEND}
	return $?
  fi
}

fct_rand()
{
	min=$1
	max=$(($2-$min+1))
	#RANDOM generates a nbr of [0, 32767]
	num=$(($RANDOM+1000000000))
	echo $(($num%$max+$min))
}

fct_calculate_sleep_time()
{
  #P1: n
  local start end
  start=$(( (${MQTT_Client_ConnectRetryIntervalMultiplier} / 1000) ** ($1 -1)  ))
  start=$(( ${MQTT_Client_ConnectRetryTime} * ${start} ))
  end=$(( (${MQTT_Client_ConnectRetryIntervalMultiplier} / 1000) ** $1  ))
  end=$(( ${MQTT_Client_ConnectRetryTime} * ${end} ))
  
  SLEEPTIME=$(fct_rand ${start} ${end})
  if [ ${SLEEPTIME} -gt ${MQTT_Client_ConnectRetryMaxInterval} ];then
	SLEEPTIME=${MQTT_Client_ConnectRetryMaxInterval}
  fi
  fct_debug "Debug: SLEEPTIME is set to ${SLEEPTIME}"
}
	
fct_publish_mqtt_msg()
{
	#p1: TOPIC
	#p2: TOPIC content
	local nbr n
	nbr=0
	n=0
	
	echo "$2" >/tmp/mqttclientmsg$$

	while true
  do
	if [ $nbr -gt 10 ];then
		n=10
	else
	  n=$(( $nbr + 1 ))
	fi
	  fct_pub_msg $1 /tmp/mqttclientmsg$$ 0
	  if [ $? -eq 0 ];then
	    fct_debug "Debug: Succeed to publish msg to $1"
	    break
	  else
	    fct_calculate_sleep_time $n
	    log_warn "pub $1 failed, wait for ${SLEEPTIME} to try again"
	    sleep ${SLEEPTIME}
	  fi
	  nbr=$(( $nbr + 1 ))
  done
  
	rm -f /tmp/mqttclientmsg$$
}

fct_publish_mqtt_msg_in_parallel()
{
	#p1: TOPIC
	#p2: TOPIC content
	#p3: string appended to msg file
	local nbr n
	nbr=0
	n=0
	
	echo "$2" >/tmp/mqttclientmsg$$_$3

	while true
  do
	if [ $nbr -gt 10 ];then
		n=10
	else
	  n=$(( $nbr + 1 ))
	fi
	  fct_pub_msg $1 /tmp/mqttclientmsg$$_$3 0
	  if [ $? -eq 0 ];then
	    fct_debug "Debug: Succeed to publish msg to $1"
	    break
	  else
	    fct_calculate_sleep_time $n
	    log_warn "pub $1 failed, wait for ${SLEEPTIME} to try again"
	    sleep ${SLEEPTIME}
	  fi
	  nbr=$(( $nbr + 1 ))
  done
  
	rm -f /tmp/mqttclientmsg$$_$3
}

fct_get_db_value()
{
	if [ $# -lt 1 ]; then
		log_error "No Key"
		echo ""
		return
	fi
	
	local val=$(cfgcli -g $1)
	local err=$(echo "$val"|grep failed)
	if [ -n "$err" ]; then
		echo "";
		return
	fi
	
	val=$(echo ${val} | awk -F= '{print $2}')
	
	echo "$val"
}

fct_pub_oam_apn_state()
{
	#MobileConnection/AccessTechnology : LTE / NR5GNSA / NR5GSA / NR5GSAOnly
	local acc_teck=$(fct_get_db_value InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.CurrentAccessTechnology)
	local cnt=0;
	while [ "${APNState}" == "1" -a "$acc_teck" == "" -a $cnt -le 50 ]
	do
		usleep 200000
		acc_teck=$(fct_get_db_value InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.CurrentAccessTechnology);
		let cnt++;
	done
	fct_publish_mqtt_msg "${TOPIC_ACCESS_TECH}" "${acc_teck}"
	
	#MobileConnection/OAM/APN/Domain : OAM APN domain name
	local domain_name=$(fct_get_db_value InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.AccessPoint.1.APN)
	fct_publish_mqtt_msg "${TOPIC_OAM_APN_DOMAIN}" "${domain_name}"
	
	#MobileConnection/NumberOfMobileBars/4G : 0~5
	local nmb_4g=$(fct_get_db_value InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.X_ALU-COM_AttachedLteCellStat.RSRPStrengthIndexCurrent)
	fct_publish_mqtt_msg "${TOPIC_4G_MOBILE_BAR_NUM}" "${nmb_4g}"
	
	#MobileConnection/NumberOfMobileBars/5G : 0~5
	local nmb_5g=$(fct_get_db_value InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.X_ALU-COM_Attached5GCellStat.RSRPStrengthIndexCurrent)
	fct_publish_mqtt_msg "${TOPIC_5G_MOBILE_BAR_NUM}" "${nmb_5g}"
}

fct_pub_service_apn_state()
{
	local i=$1
	if [ -z "$i" ]; then
		log_error "apnid is null"
		return
	fi
	
	#MobileConnection/AccessTechnology : LTE / NR5GNSA / NR5GSA / NR5GSAOnly
	local cur_tech=$(fct_get_db_value InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.CurrentAccessTechnology)
	local cnt=0
	while [ "${APNState}" == "1" -a "$cur_tech" == "" -a $cnt -le 50 ]
	do
		usleep 200000
		cur_tech=$(fct_get_db_value InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.CurrentAccessTechnology)
		let cnt++
	done
	fct_publish_mqtt_msg "${TOPIC_ACCESS_TECH}" "${cur_tech}"
	
	#MobileConnection/Service/APN/Domain : Service APN domain name
	local apn_domain=$(fct_get_db_value InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.AccessPoint.${i}.APN)
	fct_publish_mqtt_msg "${TOPIC_SERVICE_APN_DOMAIN}" "${apn_domain}"
	
	#MobileConnection/Service/APN/Username : User name to access service APN
	local apn_username=$(fct_get_db_value InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.AccessPoint.${i}.Username)
	fct_publish_mqtt_msg "${TOPIC_SERVICE_APN_USERNAME}" "${apn_username}"
	
	#MobileConnection/NumberOfMobileBars/4G : 0~5
	local nmb_4g=$(fct_get_db_value InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.X_ALU-COM_AttachedLteCellStat.RSRPStrengthIndexCurrent)
	fct_publish_mqtt_msg "${TOPIC_4G_MOBILE_BAR_NUM}" "${nmb_4g}"
	
	#MobileConnection/NumberOfMobileBars/5G : 0~5
	local nmb_5g=$(fct_get_db_value InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.X_ALU-COM_Attached5GCellStat.RSRPStrengthIndexCurrent)
	fct_publish_mqtt_msg "${TOPIC_5G_MOBILE_BAR_NUM}" "${nmb_5g}"
}

fct_check_all_apns()
{
	local apnid APNState APNName
	while read apnid
	do
			
#	  APNState=$(sysevent get APNState_${apnid})
	  APNState=$(cfgcli -g InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.AccessPoint.${apnid}.X_ALU-COM_ConnectionState 2>/dev/null |awk -F= '{print $2}')
	  APNState=$(echo $APNState)
	  if [ "R${APNState}" = "R" ];then
#	  	log_error "APNState_${apnid} is not existing in sysevent DB, continue"
		log_error "APNState_${apnid} is not existing in system DB, continue"
	    continue
	  fi
	  
#	  if [ "${APNState}" = "UP" ];then
	  if [ "${APNState}" = "true" ];then
			APNState=1
	  elif [ "${APNState}" = "false" ];then			
#	  elif [ "${APNState}" = "DOWN" ];then			
		    APNState=0
	  else
#			log_error "State of APNState_${apnid} is not UP/DOWN (${APNState}), continue"
			log_error "State of APNState_${apnid} is not true/false (${APNState}), continue"
			continue
	  fi
		
#	  APNName=$(sysevent get APNName_${apnid})
	  APNName=$(cfgcli -g InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.AccessPoint.${apnid}.APN 2>/dev/null |awk -F= '{print $2}')
	  APNName=$(echo $APNName)
	  if [ "R${APNName}" = "R" ];then
#	  	log_error "APNName_${apnid} is not existing in sysevent DB, continue"
	  	log_error "APNName_${apnid} is not existing in system DB, continue"
	    continue
	  fi
	  	
	  fct_check_oam_apn ${APNName}
	  if [ "$?" -ne 0 ];then
		fct_check_service_apn ${APNName}
		if [ "$?" -eq 0 ];then
			fct_publish_mqtt_msg ${SERVICETOPIC} ${APNState}
			fct_pub_service_apn_state ${apnid}
		else
			log_error "Wrong APNName: ${APNName}"
		fi
	  else
		fct_publish_mqtt_msg ${OAMTOPIC} ${APNState}
		fct_pub_oam_apn_state
	  fi
	done <<< "$APNIDS"
}
	
fct_get_global_config()
{
  APNNamePatternMatch=$(cat $CONF|jq .MQTTClientParams.APNNamePatternMatch|sed 's/"//g')
  if [ "R${APNNamePatternMatch}" = "R" ]||[ "${APNNamePatternMatch}" = "null" ]||[ "${APNNamePatternMatch}" = "false" ];then
	fct_debug "Debug: .MQTTClientParams.APNNamePatternMatch is missing or set to false, set to default value (${Default_APNNamePatternMatch})!"
	APNNamePatternMatch=${Default_APNNamePatternMatch}
  fi

	 MQTT_Client_ConnectRetryTime=$(sysevent get MQTT_Client_ConnectRetryTime)
	 MQTT_Client_ConnectRetryTime=$(echo ${MQTT_Client_ConnectRetryTime})
	 if [ "R${MQTT_Client_ConnectRetryTime}" = "R" ];then
	 	 fct_debug "Debug: MQTT_Client_ConnectRetryTime is not existing in sysevent DB, set to default value (${Default_MQTT_Client_ConnectRetryTime})!"
	   MQTT_Client_ConnectRetryTime=${Default_MQTT_Client_ConnectRetryTime}
	 fi

	 MQTT_Client_ConnectRetryIntervalMultiplier=$(sysevent get MQTT_Client_ConnectRetryIntervalMultiplier)
	 MQTT_Client_ConnectRetryIntervalMultiplier=$(echo ${MQTT_Client_ConnectRetryIntervalMultiplier})
	 if [ "R${MQTT_Client_ConnectRetryIntervalMultiplier}" = "R" ];then
	 	 fct_debug "Debug: MQTT_Client_ConnectRetryIntervalMultiplier is not existing in sysevent DB, set to default value (${Default_MQTT_Client_ConnectRetryIntervalMultiplier})!"
	   MQTT_Client_ConnectRetryIntervalMultiplier=${Default_MQTT_Client_ConnectRetryIntervalMultiplier}
	 fi

	 MQTT_Client_ConnectRetryMaxInterval=$(sysevent get MQTT_Client_ConnectRetryMaxInterval)
	 MQTT_Client_ConnectRetryMaxInterval=$(echo ${MQTT_Client_ConnectRetryMaxInterval})
	 if [ "R${MQTT_Client_ConnectRetryMaxInterval}" = "R" ];then
	 	 fct_debug "Debug: MQTT_Client_ConnectRetryMaxInterval is not existing in sysevent DB, set to default value (${Default_MQTT_Client_ConnectRetryMaxInterval})!"
	   MQTT_Client_ConnectRetryMaxInterval=${Default_MQTT_Client_ConnectRetryMaxInterval}
	 fi	   
}	
fct_check_input_parameter()
{
	#P1: ITF=XXXX;IP4=YYYY;SERVERIP4=ZZZZ;APNInstance=XXXX;APNName=YYYY;APNState=ZZZZ
	fct_debug "Debug: Input parameter - $1"
	echo "$1" | grep "APNInstance" &>/dev/null
  [ $? -ne 0 ] && return
	echo "$1" | grep "APNName" &>/dev/null
  [ $? -ne 0 ] && return
	echo "$1" | grep "APNState" &>/dev/null
  [ $? -ne 0 ] && return
  
	APNInstance=$(echo "$1" |awk -F\; '{print $4}'|awk -F= '{print $2}')
	APNInstance=$(echo ${APNInstance})
	if [ "R${APNInstance}" = "R" ] ;then
		fct_debug "Debug: APNInstance is not set in value of EthWANState, return"
	  return
	fi
	
	APNName=$(echo "$1" |awk -F\; '{print $5}'|awk -F= '{print $2}')
	APNName=$(echo ${APNName})
	if [ "R${APNName}" = "R" ] ;then
		fct_debug "Debug: APNName is not set in value of EthWANState, return"
	  return
	fi

	APNState=$(echo "$1" |awk -F\; '{print $6}'|awk -F= '{print $2}')
	APNState=$(echo ${APNState})
	if [ "R${APNState}" = "R" ] ;then
		fct_debug "Debug: APNState is not set in value of EthWANState, return"
	  return
	fi
	LOOP_ALLAPN=0
}	

fct_check_one_apn()
{
	if [ "${APNState}" = "UP" ];then
			APNState=1
    elif [ "${APNState}" = "DOWN" ];then			
    	APNState=0
    else
      fct_debug "Debug: APNState is not UP/DOWN (${APNState}), return"
      return
    fi
		
    fct_check_oam_apn ${APNName}
    if [ "$?" -ne 0 ];then
    	fct_check_service_apn ${APNName}
    	if [ "$?" -eq 0 ];then
    		fct_publish_mqtt_msg ${SERVICETOPIC} ${APNState}
    		fct_pub_service_apn_state ${APNInstance}
    	fi
    else
      fct_publish_mqtt_msg ${OAMTOPIC} ${APNState}
      fct_pub_oam_apn_state
    fi
}	
fct_check_daemon()
{
	#P1: RG server ip
	#P2: mqtt port
	killall -9 check_rg_state.sh
	pidof check_rg_state.sh	 &>/dev/null
	if [ $? -ne 0 ];then
		if [ -x /bin/check_rg_state.sh ];then
			fct_echo "Info: Start check_rg_state.sh now"
			start-stop-daemon -S -b -x /bin/check_rg_state.sh -- $1 $2
		else
			fct_echo "Warning: check_rg_state.sh is unvailable"
		fi
	fi
}

fct_pub_one_state()
{
	APNInstance=$(echo $1|awk '{print $1}')
	APNName=$(echo $1|awk '{print $2}')
	APNState=$(echo $1|awk '{print $3}')
	(
		flock -x 111
		sed -i '1 d' $APN_STATE_FILE
	)111>>$APN_STATE_FILE
	
	fct_check_one_apn
	
}

fct_check_apn_status()
{
	while read line
	do
		fct_pub_one_state "$line"
	done <$APN_STATE_FILE
}
fct_run_cmd()
{
	#P1: mqtt topic
	while true
	do
		while true
		do
			pidof mosquitto &>/dev/null
			if [ $? -ne 0 ];then
				sleep 2
			else
				break
			fi
		done
		#mosquitto_sub -h $INTERNALMQTTIP -p $INTERNALMQTTPORT -t "$1" -v |awk 'sub($1,"")'
		mosquitto_sub -h $INTERNALMQTTIP -p $INTERNALMQTTPORT -R -t "$1" -v |awk 'sub($1,"")'
		sleep 1
	done
}	
fct_get_json()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
    fct_echo "Failure: Failed to get $2 from $1,exit"
	exit 1
  fi
  eval "${3}=\${value}"
}
fct_process_4g_info()
{
	#P1: MQTTTopic
	local line level lastmsg
	lastmsg=
	while read line
	do
		if [ "$line" != "(null)" ];then
			#Receive non-empty message
			level=$(echo "$line" | jq '.Content."4GSignalStrengthIdx"')
			level=$(echo ${level} )
			if [ "R${level}" != "R" ];then
				if [ "${lastmsg}" != "${level}" ];then
					fct_debug "Info: Publish 4G signal strength level (${level}) to $1"
					fct_publish_mqtt_msg_in_parallel "$1" "${level}" "4g"
					lastmsg="${level}"
				fi
			fi
		else
			#Receive empty message
			if [ "${lastmsg}" != "empty" ];then
				fct_debug "Info: Publish empty 4G signal strength level to $1"
				fct_publish_mqtt_msg_in_parallel "$1" "" "4g"
				lastmsg="empty"
			fi
		fi
	done
}	
fct_process_5g_info()
{
	#P1: MQTTTopic
	local line level lastmsg
	lastmsg=
	while read line
	do
		if [ "$line" != "(null)" ];then
			#Receive non-empty message
			level=$(echo "$line" | jq '.Content."5GSignalStrengthIdx"')
			level=$(echo ${level} )
			if [ "R${level}" != "R" ];then
				if [ "${lastmsg}" != "${level}" ];then
					fct_debug "Info: Publish 5G signal strength level (${level}) to $1"
					fct_publish_mqtt_msg_in_parallel "$1" "${level}" "5g"
					lastmsg="${level}"
				fi
			fi
		else
			#Receive empty message
			if [ "${lastmsg}" != "empty" ];then
				fct_debug "Info: Publish empty 5G signal strength level to $1"
				fct_publish_mqtt_msg_in_parallel "$1" "" "5g"
				lastmsg="empty"
			fi
		fi
	done
}	

fct_process_cellular_network_info()
{
	#P1: MQTTTopic
	local line event lastmsg eventinfo cnt
	lastmsg=
	while read line
	do
		if [ "$line" != "(null)" ];then
			#Receive non-empty message
			event=$(echo "$line" | jq '.Content.Event')
			event=$(echo ${event} )
			if [ "R${event}" != "R" ];then
				if [ "${lastmsg}" != "${event}" ];then
					eventinfo=
					if [ "${event}" = "1" ];then
						eventinfo=LTE
					elif [ "${event}" = "2" ];then
						#cnt=0
						#while [ "$eventinfo" == "" -a $cnt -le 50 ]
						#do
						#	eventinfo=$(cfgcli -g InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.CurrentAccessTechnology 2>/dev/null |awk -F= '{print $2}')
						#	[ "R${eventinfo}" != "R" ] && break
						#	usleep 200000
						#	cnt=$(( ${cnt} + 1 ))
						#done
						eventinfo=NR5GSA
					elif [ "${event}" = "3" ];then
						eventinfo=NR5GNSA
					fi
					if [ "R${event}" != "R" ];then
						fct_debug "Info: Publish cellular network event (${eventinfo}) to $1"
						fct_publish_mqtt_msg_in_parallel "$1" "${eventinfo}" "cellular_network"
					fi
					lastmsg="${event}"
				fi
			fi
#		else
#			#Receive empty message
#			if [ "${lastmsg}" != "empty" ];then
#				fct_debug "Info: Publish empty 5G signal strength event to $1"
#				fct_publish_mqtt_msg_in_parallel "$1" "" "cellular_network"
#				lastmsg="empty"
#			fi
		fi
	done
}	

fct_wait_for_signal_change()
{
	fct_run_cmd /Device/LCD/Display/1/Screen/3/4GSignal |fct_process_4g_info "${TOPIC_4G_MOBILE_BAR_NUM}" &
	fct_run_cmd /Device/LCD/Display/1/Screen/3/5GSignal |fct_process_5g_info "${TOPIC_5G_MOBILE_BAR_NUM}" &
}	
fct_wait_for_cellular_network_change()
{
	fct_run_cmd /Device/Service/LogicalLED/CellularNetwork |fct_process_cellular_network_info "${TOPIC_ACCESS_TECH}" &
}	

fct_list_descendants()
{
  local children pid
  children=$(ps -o pid= --ppid "$1")

  for pid in $children
  do
    fct_list_descendants "$pid"
  done

  [ "R${children}" != "R" ] && 	echo " $children"
}
fct_stop_processes()
{
	kill -9 $(fct_list_descendants $$) &>/dev/null
	exit 0
}
fct_enter_sleep()
{
	while true
	do
		sleep infinity &
		wait $!
	done
}	

####################MAIN#####################
exec 1>>${LOGFILE} 2>&1
if [ $# -ge 3 ];then
  ITF=$1
  IP4=$2
  SERVERIP4=$3
else
  fct_echo "Failure: Wong parameters - $@"
  exit 1
fi


fct_get_global_config

fct_check_daemon ${SERVERIP4} ${MQTTPORT}

LOOP_ALLAPN=1
#[ $# -ge 4 ] && fct_check_input_parameter $4

if [ ${LOOP_ALLAPN} -eq 1 ];then
  fct_get_all_apns
  fct_check_all_apns
elif [ -f "$APN_STATE_FILE" ];then
	fct_check_apn_status
else
	fct_check_one_apn
fi

fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningIPAddress" INTERNALMQTTIP
fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningPort" INTERNALMQTTPORT
trap '' TERM
fct_wait_for_signal_change
fct_wait_for_cellular_network_change
trap 'fct_stop_processes' TERM
trap 'fct_stop_processes' INT
fct_enter_sleep

