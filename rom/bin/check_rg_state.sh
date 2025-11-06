#!/bin/bash
#This script is used by 5G ODU.
#This script monitors RG state and re-publishes APN states to RG if RG reboot happens
#P1: rg server ip
#P2: port

LOGFILE=/tmp/init_script.log
CONF=/etc/hb/HB_Config.json

Default_APNNamePatternMatch=false
Default_MQTT_Client_ConnectRetryTime=5
Default_MQTT_Client_ConnectRetryIntervalMultiplier=2000
Default_MQTT_Client_ConnectRetryMaxInterval=30720
MQTTPORT=1883

WATCHDOG_LOCK_FD=198
WATCHDOG_LOCK_FILE=/tmp/pubapnstate.lock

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

HOSTMAC=$(ri_host get MACAddress | awk -F' ' '{print $2}')
if [ -f /proc/sys/kernel/hostname ];then
  HOSTNAME=$(cat /proc/sys/kernel/hostname)
else
  HOSTNAME=$(hostname)
fi
ID_FMR="${HOSTNAME}/from/${HOSTMAC}"
OAMTOPIC=${ID_FMR}/MobileConnection/OAM/Status
SERVICETOPIC=${ID_FMR}/MobileConnection/Service/Status
RGWSTATUSTOPIC=/RGW/Status
TOPIC_OAM_APN_DOMAIN=${ID_FMR}/MobileConnection/OAM/APN/Domain
TOPIC_ACCESS_TECH=${ID_FMR}/MobileConnection/AccessTechnology
TOPIC_4G_MOBILE_BAR_NUM=${ID_FMR}/MobileConnection/NumberOfMobileBars/4G
TOPIC_5G_MOBILE_BAR_NUM=${ID_FMR}/MobileConnection/NumberOfMobileBars/5G
TOPIC_SERVICE_APN_DOMAIN=${ID_FMR}/MobileConnection/Service/APN/Domain
TOPIC_SERVICE_APN_USERNAME=${ID_FMR}/MobileConnection/Service/APN/Username

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}" 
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
fct_debug()
{
	if [ "$DEBUG" = "1" ];then
		local date="$(date '+%Y-%m-%d %H:%M:%S')"
		local uptime="$(cat /proc/uptime | awk '{print $1}')"
		echo "$(basename $0)[${date} ${uptime}] : ${*}" 
	fi
}
fct_get_flock()
{
    fct_debug "fct_get_watchdog_lock"
	eval "exec ${WATCHDOG_LOCK_FD}>${WATCHDOG_LOCK_FILE}"
	#flock -w 10 -x "${WATCHDOG_LOCK_FD}"
	while true
	do
		flock -x "${WATCHDOG_LOCK_FD}"
		if [ $? -eq 0 ];then
		  break
		fi
	done
}
fct_release_flock()
{
  fct_debug "fct_release_watchdog_lock"
  flock -u "${WATCHDOG_LOCK_FD}"
  eval "exec ${WATCHDOG_LOCK_FD}>/dev/null"
}
fct_get_info()
{
	local line
	while read -t 10 line 
	do
	  	#echo `date` $line
	  	:
	done
	
	exit 1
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
		  fct_echo "Info: Succeed to publish msg to $1"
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
fct_publish_rgw_state_mqtt_msg()
{
	#p1: TOPIC
	#p2: TOPIC content
	local nbr n
	nbr=0
	n=0
	
	echo "state=1" >/tmp/mqttclientmsg$$

	while true
	do
		if [ $nbr -gt 10 ];then
			n=10
		else
		  n=$(( $nbr + 1 ))
		fi
		fct_pub_msg $1 /tmp/mqttclientmsg$$ 1
		if [ $? -eq 0 ];then
		  fct_echo "Info: Succeed to publish msg to $1"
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
fct_wait_for_rg_down()
{
	#P1: child process id
	local spid
	fct_echo "Info: Wait for RG down"
	while true
	do
		ps -p $1 &>/dev/null
		if [ $? -eq 0 ];then
			sleep 1
		else
			fct_echo "Info: Detect RG down"
			spid=$(pidof script)
			if [ "R${spid}" != "R" ];then
				#echo "kill ${spid}"
				kill -9 ${spid} &>/dev/null
			fi
			break
		fi
	done			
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

fct_wait_for_rg_up()
{
	local rc
	fct_echo "Info: Wait for RG up"
	while true
	do
		if [ ${UseCertificate} -eq 1 ];then
			${MOSQUITTO_SUB} -h $1 -p $2 -t '/' -W 1 ${APPEND}
			rc=$?
		else
			${MOSQUITTO_SUB} -h $1 -p $2 -t '/' -W 1 ${APPEND} &>/dev/null
			rc=$?
		fi
		if [ ${rc} -eq 0 ];then
			fct_echo "Info: Detect RG up"
			break
		else
			sleep 1
		fi
	done
}	
fct_check_oam_apn()
{
	#P1: APN name
	#OAM APN: Return 0

	local nbr i apn
	nbr=$(cat  ${CONF} |jq '.MQTTClientParams.OAMAPNList|length')
	if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ] || [ "$nbr" = "0" ];then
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
	local cnt=0;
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
fct_pub_all_apn_states()
{
	fct_echo "Info: Pub all APN states to RG"
	while true
	do
		pidof cfgmgr &>/dev/null
		if [ $? -eq 0 ];then
			break
	  	else
	  	  sleep 1
	  	fi
	done
	APNIDS=$(cfgcli -G  InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular. -f -S  |grep "\[AccessPoint"|awk -F. '{print $2}')
	if [ "R${APNIDS}" = "R" ];then
		fct_echo "Info: No APN found in DB"
		return
	fi
	fct_check_all_apns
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
fct_get_rg_state()
{
	${MOSQUITTO_SUB} -h $1 -p $2 -t "${RGWSTATUSTOPIC}"  -C 1 -W 2 ${APPEND} | grep "state=1" &>/dev/null
	if [ $? -eq 0 ];then
		fct_echo "Info: RG state in RGW is present"
		return 0
	else
		fct_echo "Info: RG state in RGW is lost"
		fct_publish_rgw_state_mqtt_msg ${RGWSTATUSTOPIC}
		return 1
	fi
}	
fct_kill_udhcpc()
{
	fct_echo "Info: Kill all udhcpc clients to trigger DHCP discovery procedure and exit"
	#killall -9 pubwanstate.sh &>/dev/null
	killall pubwanstate.sh &>/dev/null
	killall -9 udhcpc &>/dev/null
	exit 
	while true
	do
		fct_get_udhcpc_pid ${MQTTEthWANItf} newpid
		if [ "$newpid" != "$NEWPID" ];then
		   break
		else
		   sleep 1
		fi
	done
	fct_wait_for_rg_up $1 $2
}	
fct_get_udhcpc_pid()
{
	#P1: Interface name
	#P2: Variant name
local pid
while true
do
	pid=$(ps -efH|grep "udhcpc" |grep -F " -i $1" |grep -v grep|awk '{print $2}')
	if [ "R$pid" = "R" ];then
            sleep 1
        else
		break
	fi
done	
eval ${2}="\${pid}"
}
####################MAIN#####################
exec 1>>${LOGFILE} 2>&1
if [ $# -ne 2 ];then
	fct_echo "Failure: Wrong input - $@"
	exit 1
else
	SERVERIP4=$1
	MQTTPORT=$2
fi
type script &>/dev/null
if [ $? -ne 0 ];then
	fct_echo "Failure: script is missing"
	exit 1
fi

fct_get_global_config
MQTTEthWANItf=$(sysevent get MQTTEthWANItf)
MQTTEthWANItf=$(echo $MQTTEthWANItf)

	
while true
do	
	if [ ${UseCertificate} -eq 1 ];then
		script -q -c "${MOSQUITTO_SUB} -h $1 -p $2 -t '/'  -k 5 ${APPEND}"   </dev/null | fct_get_info &
		cid=$!
	else
		script -q -c "${MOSQUITTO_SUB} -h $1 -p $2 -t '/'  -k 5 -d"   </dev/null | fct_get_info &
		cid=$!
	fi

	fct_get_udhcpc_pid ${MQTTEthWANItf} OLDPID
	fct_echo "Info: Old udhcpc - ${OLDPID} "

	fct_wait_for_rg_down $cid

	fct_wait_for_rg_up $1 $2
	fct_get_udhcpc_pid ${MQTTEthWANItf} NEWPID
	fct_echo "Info: New udhcpc - ${NEWPID} "

	fct_get_rg_state $1 $2
	if [ $? -ne 0 ];then
		#RGW reboot or factory reset
		fct_echo "Info: RGW reboot or factory reset happened"
		if [ "${NEWPID}" = "${OLDPID}" ];then
			#No udhcpc restart, still use old allocated ip to communicate to RG
			fct_echo "Info: udhcpc has not been restarted, trigger DHCP discovery procedure again"
			fct_kill_udhcpc $1 $2
		else
			#udhcpc has been restarted due to APN state change, DHCP discovery procedure has been executed by new udhcpc 
			fct_echo "Info: udhcpc has been restarted due to APN state change, DHCP discovery procedure has been executed by new udhcpc"
		fi
		#pidof pubwanstate.sh &>/dev/null
		#if [ $? -ne 0 ];then
		#	#fct_get_flock
		#	#fct_pub_all_apn_states
		#	#fct_release_flock
		#	fct_kill_udhcpc
		#else
		#	if [ -f /tmp/mqtt_failed ];then
		#		fct_kill_udhcpc
		#	else
		#		fct_echo "Info: pubwanstate.sh is already running, no need to trigger DHCP discovery procedure again"
		#	fi
		#fi
	else
		#Cable disconnection/reconnection or udhcpc is restarted due to apn state change
		if [ "${NEWPID}" = "${OLDPID}" ];then
			#Cable disconnection/reconnection
			#No udhcpc restart, still use old allocated ip to communicate to RG
			fct_echo "Info: Cable disconnection/reconnection and no udhcpc restart happened, trigger DHCP discovery procedure again"
			fct_kill_udhcpc $1 $2
		else
			#udhcpc has been restarted due to APN state change, DHCP discovery procedure has been executed by new udhcpc 
			fct_echo "Info: APN state change happened and udhcpc has been restarted, DHCP discovery procedure has been executed by new udhcpc"
		fi

	fi
done