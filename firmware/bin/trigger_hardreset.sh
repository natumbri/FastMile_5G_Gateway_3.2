#!/bin/bash
#Parameters: -n SeqNbr -e EventID -d AcionID -i Info -a AdditionalInfo
#SeqNbr : -n xxxxx , All events are queued and assigned by an increasing sequence number by AIC. (Start from 1 after reboot)
#EventID : -e xxxxx , Event ID
#	1~100: Reserved for non-Nokia application
#	>100: Used by Nokia application
#AcionID : -d xxxxx , Action ID mapped to the action executed by AIC.
#	1~100: Reserved for non-Nokia application
#	>100: Used by Nokia application
#Info:  -i ¡®xxxxxx¡¯, Information string provided by originator.
#AdditionalInfo:  -a ¡®xxxxxx¡¯, Additional information in json format provided by originator.
#Example:
#	/bin/action1 -n 140 -e 1 -d 1 -i "Pattern" -a "xxxxxx"


if [ -x /configs/nonpersistant/common_function.sh ];then
	. /configs/nonpersistant/common_function.sh
elif [ -x /bin/common_function.sh ];then	
	. /bin/common_function.sh
else
	echo "Failure: No common_function.sh found, exit"
	exit 1
fi	

KEY=trigger_hardreset
LOG=/log/actions/${KEY}.log


fct_process_701()
{
	[ ! -x /bin/HardReset ] && {
		fct_echo "Failure: /bin/HardReset is not executable! "	
		return
	}
	/sbin/start-stop-daemon -S -b -n "HardReset" -x /bin/bash -- -c "exec /bin/HardReset"
}	
fct_process_702()
{
	pidof HardReset &>/dev/null
	if [ $? -eq 0 ];then
		killall -9 HardReset
	fi
}	

###############main##################
[ ! -d /log/actions ] && {
	mkdir -p /log/actions && chmod 700 /log/actions
}
fct_rotate_log ${LOG}
exec 1>>${LOG} 2>&1

fct_debug "Info: $0 $@ "

while getopts ":n:e:d:i:a:" opt
do
	case $opt in
	    n)
	    	SEQNBR=$OPTARG
	    	;;
	    e)
	    	EVENTID=$OPTARG
	    	;;
	    d)
	    	ACTIONID=$OPTARG
	    	;;
	    i)
	    	INFO="$OPTARG"
	    	;;
	    a)
	    	ADDINFO="$OPTARG"
	    	;;
        \? ) 
        	fct_print_action_usage
	esac
done
[ "R${EVENTID}" = "R" ] && fct_print_action_usage

if [ "${EVENTID}" = "701" ];then
	#QC Modem PAPM alarm on
	fct_echo "Info: Receive - ${EVENTID}"
	logger -p 3 "AIC - Receive ubus event 701"
	fct_process_701
elif [ "${EVENTID}" = "702" ];then
	#QC Modem PAPM alarm off
	fct_echo "Info: Receive - ${EVENTID}"
	logger -p 3 "AIC - Receive ubus event 702"
	fct_process_702
else
	fct_echo "Error: Unknown event ID - ${EVENTID}"
fi	