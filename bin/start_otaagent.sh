#!/bin/bash

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/init_script.log 
}

fct_enter_sleep_state()
{
	fct_echo "Error: Failed to find swmgnt, enter sleep state"
  while true
  do
  	sleep 1000
  done
}	

###############main##############
export PATH=/usr/sbin:/usr/bin:/sbin:/bin:/container/docker/bin/docker
CONFIG=/etc/hb/HB_Config.json

fct_echo "Info: Arguments - $@"

type swmgnt &>/dev/null
if [ $? -ne 0 ];then
	fct_enter_sleep_state
fi

START=0
while true
do
    pidof cfgmgr &>/dev/null
    if [ $? -eq 0 ];then
    	cfgcli -g InternetGatewayDevice.X_ALU-COM_Wifi.X_ALU-COM_SwMgnt.X_ALU-COM_Enable 
    	Enable=$(cfgcli -g InternetGatewayDevice.X_ALU-COM_Wifi.X_ALU-COM_SwMgnt.X_ALU-COM_Enable 2>/dev/null|awk -F= '{print $2}')
  		Enable=$(echo $Enable)
 		if [ "R${Enable}" = "R" ] ;then
 			sleep 3
 		else
 			[ "${Enable}" = "true" ] && START=1
 			break
 		fi
    else
    	sleep 3
    fi
done		
	
killall -9 swmgnt &>/dev/null
if [ $START -eq 1 ];then
	exec /usr/bin/swmgnt $@
else
	fct_enter_sleep_state
fi


