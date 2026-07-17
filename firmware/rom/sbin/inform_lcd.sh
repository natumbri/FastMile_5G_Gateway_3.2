#!/bin/bash
fct_send_mqtt_msg()
{
    #P1: count
    #P2: Reboot or FactoryReset
    MQTTIP=127.0.0.1
    MQTTPORT=1883
    Channel=/Device/LCD/Display/1/Screen/1/ResetStatus
    cat >/tmp/$$msg <<EOF
{
  "MessageID": "Display1Screen1ResetStatus",
  "MessageSender": "Button",
  "MessageSequence": $1,
  "Content": {
     "Status"  : "ResetKeyPressed",
     "Information" : "$2",
     "Count" : $1
  }
}        
EOF
    mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${Channel}  -f /tmp/$$msg
    echo $1 >/tmp/msg2lcd
}
fct_send_mqtt_msg_to_led()
{
    #P1: 
#     1.	Reboot              
#     2.	Light factory reset 
#     3.	Normal factory reset
#     4.	Deep factory reset  
    
    MQTTIP=127.0.0.1
    MQTTPORT=1883
    Channel=/Device/Service/LogicalLED/FactoryReset
    cat >/tmp/$$msg <<EOF
{
  "MessageID": "ServiceLogicalLEDFactoryReset",
  "MessageSender": "Button",
  "MessageSequence": 1,
  "Content": {
     "LogicalLED"  : "FactoryReset",
     "Event" : $1
  }
}        
EOF
    mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${Channel} -r -f /tmp/$$msg
    
}
###############main##############
rm /tmp/factoryreset_ledmsgsent /tmp/deepfactoryreset_ledmsgsent /tmp/msg2lcd
i=0
factoryreset_ledmsgsent=0
deepfactoryreset_ledmsgsent=0
while true
do
  if [ $i -lt 5 ];then
    fct_send_mqtt_msg $i Reboot
  elif  [ $i -ge 5 ] && [ $i -lt 30 ];then
    fct_send_mqtt_msg $i FactoryReset
    if [ ${factoryreset_ledmsgsent} -eq 0 ];then
      fct_send_mqtt_msg_to_led 3
      factoryreset_ledmsgsent=1
      touch /tmp/factoryreset_ledmsgsent
    fi
  elif  [ $i -ge 30 ];then
  	fct_send_mqtt_msg $i FactoryReset
    if [ ${deepfactoryreset_ledmsgsent} -eq 0 ];then
      fct_send_mqtt_msg_to_led 4
      deepfactoryreset_ledmsgsent=1
      touch /tmp/deepfactoryreset_ledmsgsent
    fi
  fi
  i=$(( $i + 1 ))
  sleep 1
done