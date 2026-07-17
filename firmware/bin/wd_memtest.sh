#!/bin/bash
#Note: This script periodically runs syscfg commit and it shall be firstly executed by watchdog 
#      to assure syscfg commit done before successive reboot.

CONFIG=/etc/hb/HB_Config.json
WATCHDOGDIR=/tmp/watchdog
TMPCONFIG=${WATCHDOGDIR}/config
DEBUG=${WATCHDOGDIR}/debug
LOGFILE=/log/watchdog.log
LOGFILESIZE=100000
WATCHDOG_LOCK_FD=199
WATCHDOG_LOCK_FILE=/tmp/watchdog.lock

PCDSTARTEDFLAG=/tmp/pcd_started
PCDSTOPFLAG=/tmp/pcd_stop
SYSCONFIG_SHM=/tmp/syscfg.shmid

PROCESSLIST=(lsyncd)
#KB
THRESHOLDLIST=(20000)

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo -e "$(basename $0)[${date} ${uptime}] : ${*}" >>${LOGFILE}
  return 0
}
fct_debug()
{
  if [ -f ${DEBUG} ];then
    local date="$(date '+%Y-%m-%d %H:%M:%S')"
    local uptime="$(cat /proc/uptime | awk '{print $1}')"
    echo -e "$(basename $0)[${date} ${uptime}] : ${*}" >>${LOGFILE}
  fi
  return 0
}


fct_test()
{
  
  fct_debug "Memory Leak Test : Starting"
  local nbr i process threshold pid sum
  
  #commit syscfg if needed
  if [ -f ${SYSCONFIG_SHM} ];then
  	if [ ! -f /tmp/syscfg.md5 ];then
  	  syscfg commit &>/dev/null
  	  syscfg show | md5sum >/tmp/syscfg.md5
  	else
  	  local oldmd5=$(cat /tmp/syscfg.md5)
  	  local md5=$(syscfg show | md5sum)
  	  if [ "R${md5}" != "R${oldmd5}" ];then
  	  	syscfg commit &>/dev/null
  	  	echo "${md5}" >/tmp/syscfg.md5
  	  fi
  	fi
  fi
  
  nbr=`echo ${#PROCESSLIST[@]}`
	for (( i = 0; i < $nbr ; i ++ ))
	do
	    process=$(echo "${PROCESSLIST[i]}")
	    threshold=$(echo "${THRESHOLDLIST[i]}")
	    
	    pid=$(pidof ${process} |awk '{print $1}')
	    [ "R${pid}" = "R" ]&& continue
	    sum=$(grep VmRSS /proc/${pid}/status | awk '{print $2}')
	    if [ $sum -ge ${threshold} ];then
	    	fct_echo "Info: Process memory (${process}),${sum}) > Threshold(${threshold}), kill it now"
	    	kill -9 ${pid}
	    fi
	done
  
  #Check ubus interface status
#  if [ -x  /etc/init.d/rpcd ];then
#  	pidof rpcd &>/dev/null
#  	if [ $? -eq 0 ];then
#  		if [ -x /usr/libexec/rpcd/Nokia.GenericService ];then
#  			ubus list Nokia.GenericService &>/dev/null
#  			if [ $? -ne 0 ];then
#  				fct_echo "Info:Restart rpcd to re-init Nokia.GenericService"
#  				/etc/init.d/rpcd restart
#  			fi
#  		fi
#  	fi
#  fi
  fct_debug "Memory Leak Test : End"
  return 0
}

fct_repair()
{
  fct_debug "Memory Leak Test Repair : Starting" 
  fct_debug "Memory Leak Test Repair : End" 
  return 0
}


#######################main##############################
set +e
# [ ! -f ${DEBUG} ] && touch ${DEBUG}
[ ! -d ${WATCHDOGDIR} ] && mkdir -p ${WATCHDOGDIR}
#[ ! -f ${TMPCONFIG} ] &&  fct_create_config
#. ${TMPCONFIG}
#if [ $# -lt 5 ];then
#  fct_debug "Failure: Wrong input parameters,exit!"
#  exit 0
#fi

ret=0
fct_test $@
ret=$?
exit "$ret"