#!/bin/sh                                                                                                 
#                                                                                                         
                                                                                                          
#This script is only for TMO Extender, should run in bridge mode.
#The purpose is to update br-lan IP intime regarding uplink changes.
#It will monitor the LAN ports up/down state, restarting udhcpc to update br-lan IP if necessary.

CHECK_INTERVAL=2
WORKMODE_CONF=/etc/workmode

#
# main
#

#make sure running in right mode
if [ -f $WORKMODE_CONF ]; then
    mode=`cat $WORKMODE_CONF`
    [ "$mode" != "bridge" ] && exit 0
else
   exit 0
fi

#init each port stat to up
ETH_PORTS=`brctl show | awk '/eth*/ {if(NR > 1) print $NF}'`
for p in $ETH_PORTS
do
    eval $p=up
done

#main loop
while true; do
	i=0
	for PORT in $ETH_PORTS
	do
		status=`ifconfig $PORT | grep RUNNING`
		eval last_state="\$$PORT"
		if [ "$status" != "" ]; then
			if [ $last_state == "down" ]; then
				eval echo "$PORT link up" >/dev/console
				killall udhcpc odhcp6c   #openwrt will restart udhcpc
			fi
			eval $PORT="up"                          
		else         
			eval $PORT="down"
		fi                                                                 
		i=`expr $i + 1`                                                            
	done                                                     
															 
	sleep $CHECK_INTERVAL                                    
done                                                             
