#!/bin/bash
#P1: SWUpgradeResult
# Event to OTA server
# * 0:OTA_RECONNECTBUE (Download Failure)
#   1:OTA_CRC_CHECKFAILED
# * 2:OTA_ACTIVATION_COMPLETE
#   3:OTA_ACTIVATION_FAILED
#   4:OTA_FLASH_WRITE_FAILED
# * 5:OTA_COMMIT_FAILED
# * 6:OTA_COMMIT_SUCCESS

CONF=/etc/hb/HB_Config.json
LOGFILE=/tmp/init_script.log

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}" 
}
fct_inform_otaagent()
{
	#P1: SWUpgradeResult
	local rc
	type notifySwmgntEvent &>/dev/null
	if [ $? -ne 0 ];then
		fct_echo "Failure: notifySwmgntEvent is not found"
		exit 1
	fi

	while true
	do
		pidof swmgnt &>/dev/null
		if [ $? -eq 0 ];then
			fct_echo "Info: Calling notifySwmgntEvent"
			notifySwmgntEvent $1
			rc=$?
			fct_echo "Info: Return code of notifySwmgntEvent is $rc"
			break
		else
			sleep 5
		fi
	done		
}	

fct_run_command()
{
	#P1: SWUpgradeResult
	local rc
	type update_ota_info &>/dev/null
	if [ $? -eq 0 ];then
		fct_echo "Info: Calling update_ota_info"
		update_ota_info $1
		rc=$?
		fct_echo "Info: Return code of update_ota_info is $rc"
	else
		fct_echo "Failure: update_ota_info is not found"
		exit 1
	fi
}	
#######################main########################
exec 1>>${LOGFILE} 2>&1

if [ $# -ne 1 ];then
	fct_echo "Failure: Input parameter missing"
	exit 1
else
	fct_echo "Info: Input parameter - $@ "
fi	

QueryOTAServer=$(cat ${CONF} |jq ".SWMParams.QueryOTAServer"|sed 's/"//g')

if [ "${QueryOTAServer}" = "false" ];then
	fct_inform_otaagent $1
elif [ "${QueryOTAServer}" = "true" ];then
	fct_run_command $1
fi
