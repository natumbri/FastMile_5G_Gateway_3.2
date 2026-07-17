#!/bin/bash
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
  
  fct_debug "SSHD Test : Starting"
  pidof sshd &>/dev/null
  [ $? -eq 0 ] && return 0

  [ -f ${PCDSTOPFLAG} ] && return 0
  [ -f ${PCDSTARTEDFLAG} ] && return 0
  pidof pcd &>/dev/null
  [ $? -eq 0 ] && return 0

  local uptime=$(cat /proc/uptime |awk '{print $1}'| sed 's/\..*$//g')
  [ ${uptime} -le 180 ] && return 0

  [ ! -x  /usr/sbin/sshd ] && return 0
  [ ! -f  /etc/ssh/sshd_config_ext ] && return 0
  fct_echo "Start sshd for debug purpose"
  start-stop-daemon -S -b -x /usr/sbin/sshd -- -p 22 -f /etc/ssh/sshd_config_ext
  
  fct_debug "SSHD Test : End"
  return 0
}

fct_repair()
{
  fct_debug "PCD Process Test Repair : Starting" 
  fct_debug "PCD Process Test Repair : End" 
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