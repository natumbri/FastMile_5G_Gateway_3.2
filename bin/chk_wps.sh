#!/bin/bash
#WPS State:
#  0=WPS INITIAL
#  1=WPS START
#  2=WPS SUCCESS
#  3=WPS ERROR
#  4=WPS TIMEOUT
#  5=WPS SENDM2
#  6=WPS SENDM7
#  7=WPS MSGDONE
#  8=WPS OVERLAP

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/init_script.log
}

fct_send_mqtt_msg()
{
    #P1: Event
    Channel=/Device/Service/LogicalLED/WPS
    cat >/tmp/$$msg <<EOF
{
  "MessageID": "ServiceLogicalLEDWPS",
  "MessageSender": "Button",
  "MessageSequence": 1,
  "Content": {
     "LogicalLED"  : "WPS",
     "Event" : $1
  }
}        
EOF
    mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${Channel}  -f /tmp/$$msg
}

fct_clean_mqtt_channel()
{
    #P1: Action
    Channel=/Device/Service/LogicalLED/WPS
    mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${Channel}  -n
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

############main############
MQTT_AVAILABLE=0
type wlancli &>/dev/null
if [ $? -ne 0 ];then
  fct_echo "Failure : wlancli is missing"
  exit
fi
fct_check_mqtt
if [ ${MQTT_AVAILABLE} -ne 1 ];then
	fct_echo "Failure : MQTT is unavailable"
exit
fi

oldwps2g=$(wlancli get2GWpsStatus 2>/dev/null)
oldwps5g=$(wlancli get5GWpsStatus 2>/dev/null)

fct_echo "Info : WPS start (2.4G-${oldwps2g},5G-${oldwps5g})"
fct_send_mqtt_msg 1
while true
do
  wps2g=$(wlancli get2GWpsStatus 2>/dev/null)
  wps5g=$(wlancli get5GWpsStatus 2>/dev/null)
  if [ "${wps2g}" != "${oldwps2g}" ];then
  	fct_echo "Info : WPS 2.4G-${wps2g}"
  	oldwps2g=${wps2g}
  fi
  if [ "${wps5g}" != "${oldwps5g}" ];then
  	fct_echo "Info : WPS 5G-${wps5g}"
  	oldwps5g=${wps5g}
  fi
  if [ "${wps2g}" = "2" ] || [ "${wps5g}" = "2" ] ;then
  	   fct_send_mqtt_msg 2
  	   fct_echo "Info : WPS End(2.4G-${wps2g},5G-${wps5g})"
  	   break
  fi
  
  if [ "${wps2g}" = "0" ] || [ "${wps2g}" = "3" ]||[ "${wps2g}" = "4" ]||[ "${wps2g}" = "8" ];then
  	if [ "${wps5g}" = "0" ] || [ "${wps5g}" = "3" ]||[ "${wps5g}" = "4" ]||[ "${wps5g}" = "8" ];then
  	   fct_clean_mqtt_channel
  	   fct_echo "Info : WPS End(2.4G-${wps2g},5G-${wps5g})"
  	   break
  	fi
  fi
#  if [ "${wps5g}" = "0" ] || [ "${wps5g}" = "3" ]||[ "${wps5g}" = "4" ]||[ "${wps5g}" = "8" ];then
#    fct_clean_mqtt_channel
#    fct_echo "Info : WPS End(2.4G-${wps2g},5G-${wps5g})"
#    break
#  fi
  sleep 3
done
