#!/bin/bash

fct_list_descendants()
{
  local children=$(ps -o pid= --ppid "$1")

  for pid in $children
  do
    fct_list_descendants "$pid"
  done

  [ "R${children}" != "R" ] && 	echo " $children"
}


fct_kill_processes()
{
	#P1: detector binary
	local pid=$(ps -efH|grep "$1"|grep -v "grep" |head -n 1|awk '{print $2}')
	[ "R${pid}" = "R" ] && return 1
	kill -9 $(fct_list_descendants ${pid}) ${pid} &>/dev/null
	return 0
}
fct_kill_old_processes()
{
	#P1: detector directory
	local detector
	local detectors=$(ls $1/*_detector 2>/dev/null)
	[ "R${detectors}" = "R" ] && return
	for detector in ${detectors}
	do
		while true
		do
			fct_kill_processes "${detector}"
			[ $? -eq 1 ] && break
		done
	done
}	
fct_kill_old_processes /bin
fct_kill_old_processes /configs/nonpersistant

