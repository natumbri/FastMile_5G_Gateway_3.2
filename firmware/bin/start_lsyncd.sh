#!/bin/bash

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/init_script.log 
}

fct_enter_sleep_state()
{
	fct_echo "Error: Failed to find lsyncd, enter sleep state"
  while true
  do
  	sleep 1000
  done
}	
fct_check_flash_space()
{
	#P1: source dir
	#P2: dest dir
	local srcusedspace destavailspace
	while true
	do
		srcusedspace=$(df $1 |tail -n 1 |awk '{print $3}')
		destavailspace=$(df $2 |tail -n 1 |awk '{print $4}')
		if [ ${srcusedspace} -ge ${destavailspace} ];then
			sleep 60
		else
			fct_echo "Info: Source used flash space ($1 - ${srcusedspace})"
			fct_echo "Info: Dest available flash space ($2 - ${destavailspace})"
			break
		fi
	done
}	
###############main##############
export PATH=/usr/sbin:/usr/bin:/sbin:/bin:/container/docker/bin/docker
CONFIG=/etc/hb/HB_Config.json

type lsyncd &>/dev/null
if [ $? -ne 0 ];then
	fct_enter_sleep_state
fi
fct_check_flash_space /configs /swr
killall -9 lsyncd &>/dev/null
exec lsyncd -nodaemon -direct /configs /swr/configs_backup


