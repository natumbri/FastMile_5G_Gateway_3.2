#!/bin/bash
DEBUG=1
LOGFILE=/tmp/init_script.log
LOGFILESIZE=50000
WAITTIMER=5

WATCHDOG_LOCK_FD=197
WATCHDOG_LOCK_FILE=/tmp/RequestCellularService.lock
QUEUE_FILE=/tmp/RequestCellularService.queue

fct_rotate_log_file()
{
  local size=$( cat ${LOGFILE} | wc -l )
  if [ ${size} -gt ${LOGFILESIZE} ];then
  	mv ${LOGFILE} ${LOGFILE}.1
  	touch ${LOGFILE}
  fi
}

fct_debug()
{
  [ $DEBUG -eq 0 ] && return
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>$LOGFILE
}	
fct_exit()
{
	#P1: return code
	#P2: info
	fct_debug "$2"
	fct_debug "End"
	exit $1
}	
fct_get_json()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
  	fct_exit 1 "Failed to get $2 from $1"
  fi
  eval "${3}=\${value}"
}

fct_get_flock()
{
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
  flock -u "${WATCHDOG_LOCK_FD}"
  eval "exec ${WATCHDOG_LOCK_FD}>/dev/null"
}
fct_check_attach_status()
{
	#P1: true or false
	fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningIPAddress" MQTTIP
	fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningPort" MQTTPORT
	local status=$(mosquitto_sub -h ${MQTTIP} -p ${MQTTPORT} -t  /Device/Modem/State/Cellular/interface/1 -W 1 |jq .Content.Status)
	if [ "$status" = "$1" ];then
		return 0
	else
		return 1
	fi
}

fct_pub_msg()
{
	#P1: MessageID
	#P2: MessageSequence
	#P3: Action
#  cat >/tmp/methods_msg$$ <<EOF
#{  "MessageID": "$1",  "MessageSender": "RequestCellularService",  "MessageSequence": $2,  "Content": {    "Action": $3  }}	
#EOF
	
  cat >/tmp/methods_msg$$ <<EOF
{
  "MessageID": "$1",
  "MessageSender": "RequestCellularService",
  "MessageSequence": $2,
  "Content": {
    "Action": $3
  }
}	
EOF
  mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t /Device/Service/Cellular/Request  -f /tmp/methods_msg$$
  local rc=$?
  rm -rf /tmp/methods_msg$$
  return $rc

}	
fct_start_response_waiting_task()
{
	mosquitto_sub -h ${MQTTIP} -p ${MQTTPORT} -t  /Device/Service/Cellular/Response >/tmp/requestcellservice$$ &
	CHILD=$!
}	
fct_wait_for_response()
{
	#P1: Action
	#P2: Originator
	#P3: RequestMSGSequence
	local line Action Originator RequestMSGSequence ActionResult pid
	while read line
	do
		Action=$(echo $line |jq .Content.Action)
		[ "${Action}" != "$1" ] && continue
		Originator=$(echo $line |jq .Content.Originator|sed 's/"//g')
		[ "${Originator}" != "$2" ] && continue
		RequestMSGSequence=$(echo $line |jq .Content.RequestMSGSequence)
		[ "${RequestMSGSequence}" != "$3" ] && continue
		ActionResult=$(echo $line |jq .Content.ActionResult)
 		pid=$(ps -efH|grep "tail -f /tmp/requestcellservice$$" |grep -v grep |awk '{print $2}')
 		kill -9 $pid
		exit ${ActionResult}
	done
}	
fct_process_attach_request()
{
  local i
  i=0
  fct_debug "Process Attach Request : Start"
  
  while true
  do
  	i=$(( $i + 1 ))
  	fct_start_response_waiting_task
  	fct_pub_msg ServiceCellularRequest $i 1
  	(tail -f /tmp/requestcellservice$$ | fct_wait_for_response 1 RequestCellularService $i )
  	if [ $? -eq 0 ];then
  		kill -9 ${CHILD} &>/dev/null
  		wait ${CHILD} 2>/dev/null
  		rm -f /tmp/requestcellservice$$
  		break
  	else
  		sleep ${WAITTIMER}
  	fi
  done
  fct_debug "Process Attach Request : Done"
}
fct_process_detach_request()
{
  local i
  i=0
  fct_debug "Process Detach Request : Start"

  while true
  do
  	i=$(( $i + 1 ))
  	fct_start_response_waiting_task
  	fct_pub_msg ServiceCellularRequest $i 2
  	tail -f /tmp/requestcellservice$$ | fct_wait_for_response 2 RequestCellularService $i 
  	if [ $? -eq 0 ];then
  		kill -9 ${CHILD} &>/dev/null
  		wait ${CHILD} 2>/dev/null
  		rm -f /tmp/requestcellservice$$
  		break
  	else
  		sleep ${WAITTIMER}
  	fi
  done
  fct_debug "Process Detach Request : Done"
}
main()
{
	local action lines

	[ -f ${LOGFILE} ] && fct_rotate_log_file 
	fct_debug "Started"
	CHILD=
	
	while true
	do
		[ ! -f ${QUEUE_FILE} ] && fct_exit 1 "Warning: ${QUEUE_FILE} is not found"
		fct_get_flock
		action=$(cat ${QUEUE_FILE} | tail -n 1 )
		if [ "R${action}" = "R" ];then
			fct_release_flock
			fct_exit 1 "Warning: No request found in queue"
		fi
		if [ "${action}" != "detach" ]&&[ "${action}" != "attach" ];then
			fct_release_flock
			fct_exit 1 "Warning: Unknown request found in queue - ${action}"
		else
			fct_debug "Info: Get request from queue file - ${action}"
		fi
		
		echo ${action} >${QUEUE_FILE}
		fsync ${QUEUE_FILE}
		fct_release_flock
		
		if [ "$action" = "attach" ];then
			fct_check_attach_status false
			if [ $? -eq 0 ];then
				fct_process_attach_request
			else
				fct_debug "Info: Already attached, no need to attach again"
			fi
		elif [ "$action" = "detach" ];then
			fct_check_attach_status true
			if [ $? -eq 0 ];then
				fct_process_detach_request
			else
				fct_debug "Info: Already detached, no need to detach again"
			fi
		fi
		
		fct_get_flock
		lines=$(cat ${QUEUE_FILE} |wc -l )
		if [ ${lines} -eq 1 ];then
			rm -f ${QUEUE_FILE} 
			fct_release_flock
			fct_exit 0 "Info: No more request in queue"
		else
			fct_release_flock
		fi
	done
	
	fct_debug "End"
}

###########
main