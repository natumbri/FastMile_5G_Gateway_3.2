#!/bin/bash
CONFIG=/etc/hb/detector_conf.json
LOG=/log/detectors/${KEY}_detector.log
LOGFILESIZE=3000
[ -f /tmp/aic.debug ] && DEBUG=1

fct_echo()
{
  local date="$(date -u '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>${LOG}
}
fct_debug()
{
	if [ "${DEBUG}" = "1" ];then
		local date="$(date -u '+%Y-%m-%d %H:%M:%S')"
		local uptime="$(cat /proc/uptime | awk '{print $1}')"
		echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>${LOG}
	fi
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
fct_print_usage()
{
	fct_echo "Usage: ${KEY}_detector -c config"
	exit 1
}	
fct_print_action_usage()
{
	fct_echo "Usage: ${KEY} -n SeqNbr -e EventID -d AcionID -i Info -a AdditionalInfo"
	exit 1
}	

fct_enter_sleep()
{
	while true
	do
		sleep infinity &
		wait $!
	done
}	
fct_list_descendants()
{
  local children=$(ps -o pid= --ppid "$1")

  for pid in $children
  do
    fct_list_descendants "$pid"
  done

  [ "R${children}" != "R" ] && 	echo " $children"
}
fct_stop_processes()
{
	fct_echo "Info: ${KEY}_detector is stopped"
#	pkill -9 -P $$ 
	kill $(fct_list_descendants $$) &>/dev/null
	exit 0
}
fct_rotate_log()
{
  #P1:  log file
  [ ! -f $1 ] && touch $1
  local lines=$(cat $1|wc -l)
  if [ ${lines} -gt ${LOGFILESIZE} ];then
    [ -f ${1}.1 ]&& rm -rf ${1}.1
    mv ${1} ${1}.1
  fi
	
}	
fct_get_ri_item()
{
	#P1: item name
	local value
	ri_host get $1 &>/dev/null
	if [ $? -eq 0 ];then
	  value=$(ri_host get $1|awk '{print $2}')
	  eval $1=${value}
	else
	  fct_echo "Failure: Fail to get $1 from RI"
	  exit 1
	fi
}



