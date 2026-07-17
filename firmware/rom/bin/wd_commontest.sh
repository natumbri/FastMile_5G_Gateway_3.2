#!/bin/bash


fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo -e "$(basename $0)[${date} ${uptime}] : ${*}" 
  return 0
}

fct_clear_log()
{
	#P1: partition name
	#P2: alarm on threshold
	#P2: alarm clear threshold
	local percent i file_deleted
	file_deleted=0
	for (( i = 6; i >= 0 ; i -- ))
	do
		percent=$(df -P $1 2>/dev/null|tail -n +2|awk '{print $5}'|sed 's/%//')
		[ "R${percent}" = "R" ] && break
		if [ ${percent} -ge $2 ];then
			fct_echo "Delete $1/history/$i.tar.gz due to clear alarm (${percent})"
			rm -f $1/history/$i.tar.gz
			file_deleted=1
		else
			if [ ${file_deleted} -eq 1 ];then
				if [ ${percent} -ge $3 ];then
					fct_echo "Delete $1/history/$i.tar.gz due to clear alarm (${percent})"
					rm -f $1/history/$i.tar.gz
					file_deleted=1
				else
					break
				fi
			else
				break
			fi
		fi
	done
	
	return 0
	
}	


fct_clear_log $@
