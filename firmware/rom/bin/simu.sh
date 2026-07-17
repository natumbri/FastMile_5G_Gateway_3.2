#!/bin/bash
#This script is used fro MQTT msg test procedure
#P1: MSG file

CONF=/etc/hb/HB_Config.json
MSGFILE=/tmp/MSG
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
fct_sub_msg()
{
  #P1: Channel
  #P2: Path(option)
  if [ $# -eq 2 ];then
    mosquitto_sub -h ${MQTTIP} -p ${MQTTPORT} -C 1 -t $1 |jq $2
  else
    mosquitto_sub -h ${MQTTIP} -p ${MQTTPORT} -C 1 -t $1 |jq
  fi
}
###########################Main###########################
if [ $# -eq 1 ];then
  MSGFILE=$1
fi
if [ ! -f ${MSGFILE} ];then
  echo "Failure: ${MSGFILE} does not exist, exit!"
  exit 1
fi

fct_get_json $CONF .SysParams.MQTTListeningIPAddress MQTTIP
fct_get_json $CONF .SysParams.MQTTListeningPort MQTTPORT

fct_get_json ${MSGFILE} .TotalSteps steps
for (( i = 1; i <= ${steps} ; i ++ ))
do
  fct_get_json ${MSGFILE} .Step${i}.Action action
  fct_get_json ${MSGFILE} .Step${i}.Channel channel
  fct_get_json ${MSGFILE} .Step${i}.WaitTimer waittimer
  fct_get_json ${MSGFILE} .Step${i}.Description description
  echo "Step $i : ${description}"
  if [ "${waittimer}" != "null" ]&&[ "R${waittimer}" != "R" ];then
    echo "sleep ${waittimer}s......"
    sleep ${waittimer}
  fi
  
  if [ "$action" = "Pub" ];then
    fct_get_json ${MSGFILE} .Step${i}.Persistence persistence
    echo "Publish message to ${channel}"
    cat ${MSGFILE}|jq .Step${i}.Message >/tmp/msg$$
    cat /tmp/msg$$
    fct_pub_msg ${channel} /tmp/msg$$ ${persistence}
    
  elif [ "$action" = "Sub" ];then
    fct_get_json ${MSGFILE} .Step${i}.Filter filter
    echo "Subscribe message from ${channel}"
    if [ "$filter" != "null" ]&&[ "R${filter}" = "R" ];then
      echo -n "Filter(${filter}):"
      fct_sub_msg ${channel} ${filter}
    else
      fct_sub_msg ${channel} 
    fi
  fi
done

rm -rf /tmp/msg$$

