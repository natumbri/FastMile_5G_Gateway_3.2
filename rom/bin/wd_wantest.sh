#!/bin/bash
#P1: PINGCNT
#P2: PINGTIMER
#P3: REBOOT_THRESHOLD
#P4: DEFAULT_APN_ITF
#P5: ip address
#P6: ip address - optional
#.....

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

CPSTATE=${WATCHDOGDIR}/cpstate
#OVERLAYFSDIR=/overlay/upper

PINGCNT=3
PINGTIMER=3
REBOOT_THRESHOLD=10
DEFAULT_APN_ITF=rmnet_data0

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
  #P1: PINGCNT
  #P2: PINGTIMER
  #P3: REBOOT_THRESHOLD
  #P4: DEFAULT_APN_ITF
  #P5: ip address
  #P6: ip address - optional
  #.....
  
  local rc i cnt ip4_flag ip6_flag ip4 ip6
  fct_debug "WAN Connection Test : Starting"
  PINGCNT=$1
  PINGTIMER=$2
  REBOOT_THRESHOLD=$3
  DEFAULT_APN_ITF=$4
  ip4_flag=0
  ip6_flag=0
  
  #Check CellularMgr process state
  pidof CellularMgr &>/dev/null
  if [ $? -ne 0 ];then
    fct_debug "Failure: CellularMgr is not running, exit!"
    fct_debug "WAN Connection Test : End"
    return 0
  fi
  
  #Check default APN itf state
  ifconfig ${DEFAULT_APN_ITF} |grep " UP " &>/dev/null
  if [ $? -ne 0 ];then
    fct_debug "Failure:  ${DEFAULT_APN_ITF} is not up, exit!"
    fct_debug "WAN Connection Test : End"
    return 0
  fi

  #Get IPv4 address
  ip4=$(ifconfig ${DEFAULT_APN_ITF}|grep "inet addr"|awk '{print $2}'|awk -F: '{print $2}')
  ip4=$(echo $ip4)
  if [ "R${ip4}" != "R" ];then
    local ip4_flag=1
  fi

  #Get IPv6 address
  ip6=$(ifconfig ${DEFAULT_APN_ITF}|grep "inet6 addr"|grep " fe80:"|head -n 1|awk '{print $3}'|sed 's:/.*::')
  ip6=$(echo $ip6)
  if [ "R${ip6}" != "R" ];then
    local ip6_flag=1
  fi
  
  for (( i = 0 ; i < 4 ; i ++ ))
  do
    shift
  done

  rc=0
  ping_executed=0
  if [ ${ip4_flag} -eq 1 ]||[ ${ip6_flag} -eq 1 ];then
      IPLIST=($@)
      for (( i = 0 ; i < ${#IPLIST[@]} ; i ++ ))
      do
          if [ ${ip4_flag} -eq 1 ];then
            ping_executed=1
            ping -4 -c ${PINGCNT}  -W ${PINGTIMER} ${IPLIST[i]} &>/dev/null
            rc=$?
            fct_debug "Info: (ping -4 -c ${PINGCNT}  -W ${PINGTIMER} ${IPLIST[i]}) result - $rc!"
            if [ $rc -ne 0 ];then
              if [ ${ip6_flag} -eq 1 ];then
                ping -6 -c ${PINGCNT}  -W ${PINGTIMER} ${IPLIST[i]} &>/dev/null
                rc=$?
                fct_debug "Info: (ping -6 -c ${PINGCNT}  -W ${PINGTIMER} ${IPLIST[i]}) result - $rc!"
                [ $rc -eq 0 ] && break
              fi
            else
              break
            fi
          else
              if [ ${ip6_flag} -eq 1 ];then
                ping_executed=1
                ping -6 -c ${PINGCNT}  -W ${PINGTIMER} $1 &>/dev/null
                rc=$?
                fct_debug "Info: (ping -6 -c ${PINGCNT}  -W ${PINGTIMER} ${IPLIST[i]}) result - $rc!"
                [ $rc -eq 0 ] && break
              fi
          fi
      done
  fi
  

  if [ ${ping_executed} -eq 1 ];then
      if [ $rc -eq 0 ];then
          [ ${WATCHDOGDIR}/failcnt ] && rm -rf ${WATCHDOGDIR}/failcnt
      else
          if [ ! -f ${WATCHDOGDIR}/failcnt ];then
              echo "FAILCNT=1" >${WATCHDOGDIR}/failcnt
          else
              cnt=$(grep "FAILCNT=" ${WATCHDOGDIR}/failcnt|awk -F= '{print $2}')
              cnt=$(( $cnt + 1 ))
              if [ $cnt -ge ${REBOOT_THRESHOLD} ];then
                  fct_debug "WAN Connection Test : End"
                  return 1
              else
                  echo "FAILCNT=${cnt}" >${WATCHDOGDIR}/failcnt
              fi
          fi
      fi
  else
      fct_debug "Info: No IP available, skip ping"
  fi
  fct_debug "WAN Connection Test : End"
  return 0
}

fct_repair()
{
  fct_debug "WAN Connection Test Repair : Starting" 
  fct_debug "WAN Connection Test Repair : End" 
  return 0
}


#######################main##############################
set +e
# [ ! -f ${DEBUG} ] && touch ${DEBUG}
[ ! -d ${WATCHDOGDIR} ] && mkdir -p ${WATCHDOGDIR}
#[ ! -f ${TMPCONFIG} ] &&  fct_create_config
#. ${TMPCONFIG}
if [ $# -lt 5 ];then
  fct_debug "Failure: Wrong input parameters,exit!"
  exit 0
fi

ret=0
fct_test $@
ret=$?
exit "$ret"