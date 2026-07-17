#!/bin/bash
CONFIG=/etc/hb/HB_Config.json
WATCHDOGDIR=/tmp/watchdog
TMPCONFIG=${WATCHDOGDIR}/config
FLASHALARM=${WATCHDOGDIR}/flashalarm
DEBUG=${WATCHDOGDIR}/debug
LOGFILE=/log/watchdog.log
LOGFILESIZE=100000
MSGFILE=/etc/hb/MSG.json
WATCHDOG_LOCK_FD=199
WATCHDOG_LOCK_FILE=/tmp/watchdog.lock
CONTROLLERCPINTERFACE=rmnet_mhi_sw0
MODEMCPIP=fe80::200:ff:fe00:1%${CONTROLLERCPINTERFACE}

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

fct_get_json()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
    fct_echo "Failure : Failed to get $2 from $1, set it to null!"
    eval ${3}=
  fi
  eval ${3}=${value}
}

fct_test()
{
  
  fct_debug "PCD Process Test : Starting"
  [ -f ${PCDSTOPFLAG} ] && return 0
  [ ! -f ${PCDSTARTEDFLAG} ] && return 0

  
  #Check pcd process state
  pidof pcd &>/dev/null
  if [ $? -ne 0 ];then
  	if [ ! -f ${PCDSTOPFLAG} ] && [ -f ${PCDSTARTEDFLAG} ];then
        fct_debug "Failure: pcd is not running, exit!"
        fct_debug "PCD Process Test : End"
        return 1
    fi
  fi
  fct_debug "PCD Process Test : End"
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