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

KEY=dump_info
LOG=/log/actions/${KEY}.log
LOGFILESIZE=10000

fct_dump_temperature()
{
	type ipqtest &>/dev/null
	if [ $? -eq 0 ];then
		ipqtest misc temperature &>>${LOG}
		return
	fi
	
	type mtktest &>/dev/null
	if [ $? -eq 0 ];then
		mtktest temperature &>>${LOG}
	fi
}	
fct_dump_modem_temperature()
{
	ssh fe80::200:ff:fe00:1%rmnet_mhi_sw0 'sdx55test temperature' &>>${LOG}
}	
fct_dump_pcie_info()
{
    local board=$(grep -w  "IPQ807x" /proc/device-tree/model | awk -F: '{print $1}')
    if [ "R$board" != "R" ];then
		lspci >>${LOG}
		ifconfig rmnet_mhi_sw0 &>>${LOG}
		echo "----------/sys/kernel/debug/mhi/0306_00:01.00/chan----------" &>>${LOG}
		cat /sys/kernel/debug/mhi/0306_00:01.00/chan  &>>${LOG}
		echo "$(date -u '+%Y-%m-%d %H:%M:%S') ModemChipDown Info:" >>/log/lowSeverity
		ssh fe80::200:ff:fe00:1%rmnet_mhi_sw0 'echo "----------/sys/kernel/debug/ipc_logging/ep-pcie-short/log----------";\
											   cat /sys/kernel/debug/ipc_logging/ep-pcie-short/log ; \
											   echo "----------/sys/kernel/debug/ipc_logging/mhi-net/log----------";\
											   cat /sys/kernel/debug/ipc_logging/mhi-net/log' &>>/log/lowSeverity
		ssh fe80::200:ff:fe00:1%rmnet_mhi_sw0 'ps -efH|grep "SyncAgent"|grep -v "grep" ; ifconfig mhi_swip0 ;free ' &>>${LOG}
	fi
}	
fct_dump_battery_info()
{
	echo "----------/sys/class/power_supply/bms/uevent----------" &>>${LOG}
	ssh fe80::200:ff:fe00:1%rmnet_mhi_sw0 'cat /sys/class/power_supply/bms/uevent' &>>${LOG}
	echo "----------/sys/class/power_supply/battery/uevent----------" &>>${LOG}
	ssh fe80::200:ff:fe00:1%rmnet_mhi_sw0 'cat /sys/class/power_supply/battery/uevent' &>>${LOG}
}	
fct_check_alarm_presence()
{
	#P1: event id
	local value=$(sysevent get alarm_$1 )
	if [ "R${value}" != "R" ];then
		exit
	fi
}	
fct_dump_file_info()
{
	echo "----------/etc/fw_env.config----------" &>>${LOG}
	cat  /etc/fw_env.config &>>${LOG}
	echo "----------fw_printenv----------" &>>${LOG}
	fw_printenv &>>${LOG}
	ssh fe80::200:ff:fe00:1%rmnet_mhi_sw0 'echo "----------dual swm read----------"; \
										   dual swm read 2>/dev/null ; \
										   echo "----------/configs/ModemSWMState----------" ; \
										   cat /configs/ModemSWMState ;\
										   echo "----------/swr/modem----------" ; \
										   ls -lR /swr/modem ' &>>${LOG}
#	echo "/configs/ModemSWMState:" &>>${LOG}
#	ssh fe80::200:ff:fe00:1%rmnet_mhi_sw0 'cat /configs/ModemSWMState' &>>${LOG}
#	echo "/swr/modem" &>>${LOG}
#	ssh fe80::200:ff:fe00:1%rmnet_mhi_sw0 'ls -lR /swr/modem' &>>${LOG}
	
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
case "${EVENTID}" in 
	"505" )
		fct_check_alarm_presence ${EVENTID}
		fct_echo "Info: Receive - ${EVENTID} InternalBatteryLowPower alarm on"
		fct_dump_battery_info
	;;
	"513" )
		fct_check_alarm_presence ${EVENTID}
		fct_echo "Info: Receive - ${EVENTID} ModemChipDown alarm on"
		fct_dump_pcie_info
	;;
	"525" )
		fct_check_alarm_presence ${EVENTID}
		fct_echo "Info: Receive - ${EVENTID} HighCPUTemperature alarm on"
		fct_dump_temperature
	;;
	"527" )
		fct_check_alarm_presence ${EVENTID}
		fct_echo "Info: Receive - ${EVENTID} LowCPUTemperature alarm on"
		fct_dump_temperature
	;;
	"535" )
		fct_check_alarm_presence ${EVENTID}
		fct_echo "Info: Receive - ${EVENTID} ModemHighCPUTemperature alarm on"
		fct_dump_modem_temperature
	;;
	"537" )
		fct_check_alarm_presence ${EVENTID}
		fct_echo "Info: Receive - ${EVENTID} ModemLowCPUTemperature alarm on"
		fct_dump_modem_temperature
  ;;
	"551" )
		fct_check_alarm_presence ${EVENTID}
		fct_echo "Info: Receive - ${EVENTID} ModemFlashingFailure alarm on"
		fct_dump_file_info
  ;;
  esac  

		

