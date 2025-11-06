#!/bin/bash
MQTTIP=169.254.250.1
MQTTPORT=1883

fct_Reboot()
{
	#P1: originator
	#P2: input json
  cat >/tmp/methods_msg <<EOF
{
  "MessageID": "MaintenanceActionRequest",
  "MessageSender": "Nokia.GenericService",
  "MessageSequence": 1,
  "Content": {
    "Action": "RebootSystem",
    "Originator": "$1",
    "RootCause": "Request By End User"
  }
}	
EOF
  mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t /MaintenanceAction/Request  -f /tmp/methods_msg
  if [ $? -ne 0 ];then
  	reboot -f
  fi
#  rm -rf /tmp/methods_msg
	
	fct_exit 0
}
fct_RebootExtender()
{
	#P1: originator
	#P2: input json
	local nbr value output
  type UA_Command &>/dev/null
  [ $? -ne 0 ] && fct_exit -1 "UA_Command does not exist"
	nbr=$(echo "$2" |jq '.paralist|length')
	if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]||[ "$nbr" = "0" ];then
		fct_exit -1 "No MAC is assigned in paralist parameter"
	fi
	value=$(echo "$2" |jq '.paralist[0]'|sed 's/"//g')

	output=$(UA_Command '{"method"="RebootExtender","paralist": ["'$value'"]}' 2>/dev/null)
  echo $output
	#fct_exit 0
}