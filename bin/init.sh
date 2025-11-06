#!/bin/bash
#This script is entry to action script.

LOGFILE=/tmp/init_script.log
fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}

####################main##################
exec 1>>${LOGFILE} 2>&1
[ ! -f ${LOGFILE} ] && touch ${LOGFILE}
chmod 600 ${LOGFILE}

if [ -x /configs/init_action.sh ];then
	/configs/init_action.sh
elif [ -x /bin/init_action.sh ];then
	/bin/init_action.sh
else
	fct_echo "Warning: /bin/init_action.sh is missing"
fi
