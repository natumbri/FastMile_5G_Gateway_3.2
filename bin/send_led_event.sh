#!/bin/bash
#Parameters: -n SeqNbr -e EventID -d AcionID -i Info -a AdditionalInfo
#SeqNbr : -n xxxxx , All events are queued and assigned by an increasing sequence number by AIC. (Start from 1 after reboot)
#EventID : -e xxxxx , Event ID
#	1~100: Reserved for non-Nokia application
#	>100: Used by Nokia application
#AcionID : -d xxxxx , Action ID mapped to the action executed by AIC.
#	1~100: Reserved for non-Nokia application
#	>100: Used by Nokia application
#Info:  -i ¡®xxxxxx¡¯, Information string provided by originator.
#AdditionalInfo:  -a ¡®xxxxxx¡¯, Additional information in json format provided by originator.
#Example:
#	/bin/action1 -n 140 -e 1 -d 1 -i "Pattern" -a "xxxxxx"


if [ -x /configs/nonpersistant/common_function.sh ];then
	. /configs/nonpersistant/common_function.sh
elif [ -x /bin/common_function.sh ];then	
	. /bin/common_function.sh
else
	echo "Failure: No common_function.sh found, exit"
	exit 1
fi	

KEY=send_led_event
LOG=/log/actions/${KEY}.log

fct_get_json()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
  	fct_echo "Error: $2 is missing in $1 "
    exit 1 
  fi
  eval "${3}=\${value}"
}

fct_send_AllTrafficBlock_event()
{
	cat >/tmp/mqtt_msg$$ <<EOF
{
  "MessageID": "ServiceLogicalLEDAllTrafficBlock",
  "MessageSender": "send_led_event",
  "MessageSequence": 1,
  "Content": {
    "LogicalLED": "AllTrafficBlock",
    "Event": 1
  }
}	
EOF

	fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningIPAddress" MQTTIP
	fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningPort" MQTTPORT
	
	mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t /Device/Service/LogicalLED/AllTrafficBlock  -r -f /tmp/mqtt_msg$$
	if [ $? -ne 0 ];then
		fct_echo "Error: Fail to send message to mqtt broker (${MQTTIP}:${MQTTPORT} /Device/Service/LogicalLED/AllTrafficBlock)"
	fi
	rm -f /tmp/mqtt_msg$$
}	
fct_send_EndUserTrafficBlock_event()
{
	cat >/tmp/mqtt_msg$$ <<EOF
{
  "MessageID": "ServiceLogicalLEDEndUserTrafficBlock",
  "MessageSender": "send_led_event",
  "MessageSequence": 1,
  "Content": {
    "LogicalLED": "EndUserTrafficBlock",
    "Event": 1
  }
}	
EOF

	fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningIPAddress" MQTTIP
	fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningPort" MQTTPORT
	
	mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t /Device/Service/LogicalLED/EndUserTrafficBlock  -r -f /tmp/mqtt_msg$$
	if [ $? -ne 0 ];then
		fct_echo "Error: Fail to send message to mqtt broker (${MQTTIP}:${MQTTPORT} /Device/Service/LogicalLED/EndUserTrafficBlock)"
	fi
	rm -f /tmp/mqtt_msg$$
}	
fct_clean_mqtt_channel()
{
	#P1: mqtt channel
	fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningIPAddress" MQTTIP
	fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningPort" MQTTPORT
	mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t $1 -r -n 
	if [ $? -ne 0 ];then
		fct_echo "Error: Fail to send empty message to mqtt broker (${MQTTIP}:${MQTTPORT} $1)"
	fi
		
	
}	
###############main##################
[ ! -d /log/actions ] && {
	mkdir -p /log/actions && chmod 700 /log/actions
}
fct_rotate_log ${LOG}
exec 1>>${LOG} 2>&1

fct_debug "Info: $0 $@ "

while getopts ":n:e:d:i:a:" opt
do
	case $opt in
	    n)
	    	SEQNBR=$OPTARG
	    	;;
	    e)
	    	EVENTID=$OPTARG
	    	;;
	    d)
	    	ACTIONID=$OPTARG
	    	;;
	    i)
	    	INFO="$OPTARG"
	    	;;
	    a)
	    	ADDINFO="$OPTARG"
	    	;;
        \? ) 
        	fct_print_action_usage
	esac
done

if [ "${EVENTID}" = "301" ];then
	#All traffic blocked event
	fct_send_AllTrafficBlock_event
elif [ "${EVENTID}" = "302" ];then
	#All traffic unblocked event
	fct_clean_mqtt_channel /Device/Service/LogicalLED/AllTrafficBlock
elif [ "${EVENTID}" = "1101" ];then
	#End user traffic blocked event
	fct_send_EndUserTrafficBlock_event
elif [ "${EVENTID}" = "1102" ];then
	#End user traffic unblocked event
	fct_clean_mqtt_channel /Device/Service/LogicalLED/EndUserTrafficBlock
else
	fct_echo "Error: Unknown event ID - ${EVENTID}"
fi			

