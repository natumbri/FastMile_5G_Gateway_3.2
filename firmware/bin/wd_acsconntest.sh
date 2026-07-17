#!/bin/bash
#P1: timer (minute)
CONFIG=/etc/hb/HB_Config.json
WATCHDOGDIR=/tmp/watchdog
TMPCONFIG=${WATCHDOGDIR}/config
DEBUG=${WATCHDOGDIR}/debug
LOGFILE=/log/watchdog.log
LOGFILESIZE=100000
WATCHDOG_LOCK_FD=199
WATCHDOG_LOCK_FILE=/tmp/watchdog.lock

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
  
  fct_debug "ACS Connection Test : Starting"
  fct_debug "ACS Connection Test : End"
  return 0
}

fct_repair()
{
  fct_debug "ACS Connection Test Repair : Starting" 
  fct_debug "ACS Connection Test Repair : End" 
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