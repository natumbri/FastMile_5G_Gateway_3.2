#!/bin/bash
#This script is called by SWMgr to collect container log files in case of UPLOAD RPC

#P1: log directory
#P2: log tar file

LOGFILE=/tmp/init_script.log
FILESIZELIMIT=100000000

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}

fct_exit()
{
	#P1: exit code
	#P2: info string
	fct_echo "$2"
	exit $1
}	
###########main##########
exec 1>>${LOGFILE} 2>&1
fct_echo "Info: Input parameters - $@"
[ $# -ne 2 ] && fct_exit 1 "Warning: Wrong input parameters,exit"
[ ! -d $1  ] && fct_exit 1 "Warning: $1 does not exist,exit"
[ -f $2 ]  && rm -f $2 &>/dev/null
cd $1 && tar -czf $2 -C $1 . 2>/dev/null
cd $pwd
size=$(stat -c %s $2)
if [ ${size} -ge ${FILESIZELIMIT} ];then
	rm -f $2 &>/dev/null
	fct_exit 1 "Warning: File size (${size}) is greater than limit (${FILESIZELIMIT}),exit"
else
	fct_exit 0 "Info: File size (${size}) is less than limit (${FILESIZELIMIT}),exit"
fi

