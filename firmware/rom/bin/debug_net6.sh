#!/bin/bash
#P1: ACS URL
#P2: seconds to capture packet by tcpdump

LOGFILE=/log/rmem/network6.log

WATCHDOG_LOCK_FD=197
WATCHDOG_LOCK_FILE=/tmp/networkstate.lock
LOGFILESIZE=512000

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"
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
fct_collect_network_info()
{
  #P1: ACS URL
  set -x
  #ip route show
  ip -6 route show
  netstat -anp|grep tr_agent
  ifconfig -a
  #ping 8.8.8.8 -c 3
  ping -6 2001:4860:4860::8888 -c 3
  ifconfig
  ping -6 $1 -c 3
  #ping $1 -c 3
  ifconfig
  set +x
}
fct_rotate_log_file()
{
  #P1:  log file
  local size=$(ls -l $1|awk '{print $5}')
  if [ ${size} -gt ${LOGFILESIZE} ];then
    [ -f ${1}.1 ]&& rm -rf ${1}.1
    cp ${1} ${1}.1
    echo >$1
  fi
}
fct_rand()
{
  min=$1
  max=$(($2-$min+1))
  #RANDOM generates a nbr of [0, 32767]
  num=$(($RANDOM+1000000000))
  echo $(($num%$max+$min))
}
fct_wait_to_kill_tcpdump()
{
  #P1: seconds
  sleep $1
  killall -9 tcpdump
}
##################main###############
exec 1>>${LOGFILE} 2>&1
if [ $# -ne 2 ];then
  fct_echo "Failure: Wong parameters - $@"
  exit 1
fi
RANDOM_NBR=$(fct_rand 1 10000)
#fct_get_flock
if [ ! -f /tmp/networkstate6.seq ];then
  echo 1 >/tmp/networkstate6.seq
  SEQ=1
else
  SEQ=$(cat /tmp/networkstate6.seq)
  SEQ=$(( ${SEQ} + 1 ))
  echo ${SEQ} >/tmp/networkstate6.seq
fi
fct_rotate_log_file ${LOGFILE}
fct_echo "-------------------------------------Script Called ($@), Seq: ${SEQ} ,RANDOM_NBR: ${RANDOM_NBR}-------------------------------------"

fct_collect_network_info $1

fct_echo "-------------------------------------collect network info end-------------------------------------"
#pidof tcpdump &>/dev/null
#if [ $? -eq 0 ];then
#	fct_echo "Info: Another tcpdump is already running, no need to start it again,exit! "
#	exit 0
#else
#	fct_echo "Info : Start tcpdump now"
#	#tcpdump -i rment_data0 port 7003 -w /tmp/acs.pcap; tcpdump -i rmnet_data0 port 5222 -w /tmp/xmpp.pcap
#	start-stop-daemon -S -b -n abc -x /usr/sbin/tcpdump -- -i rment_data0 port 7003 -w /user_data/acs_${SEQ}_${RANDOM_NBR}.pcap
#	start-stop-daemon -S -b -n abc -x /usr/sbin/tcpdump -- -i rment_data0 port 5222 -w /user_data/xmpp_${SEQ}_${RANDOM_NBR}.pcap
#	sleep 3
#	pidof tcpdump &>/dev/null
#	if [ $? -eq 0 ];then
#		fct_release_flock
#		waittimer=$(( $2 + 180 ))
#		fct_wait_to_kill_tcpdump ${waittimer}
#	else
#		fct_echo "Failure: Fail to start tcpdump"
#		set -x
#		/usr/sbin/tcpdump -i rment_data0 port 7003 -w /user_data/acs_${SEQ}_${RANDOM_NBR}.pcap
#		/usr/sbin/tcpdump -i rment_data0 port 5222 -w /user_data/xmpp_${SEQ}_${RANDOM_NBR}.pcap
#		set +x
#	fi
#fi

