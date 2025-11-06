#!/bin/sh /etc/rc.common

START=12
STOP=12

WATCHDOG=/usr/sbin/watchdog

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  #echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>$LOGFILE
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}


start() {
    fct_echo  Start Service : Starting! 	
    ${WATCHDOG} &
    fct_echo  Start Service : Done! 	
}

stop() {
    fct_echo  Stop Service : Starting! 	
    fct_echo  Stop Service : Done! 	
}

restart(){
    stop
}
