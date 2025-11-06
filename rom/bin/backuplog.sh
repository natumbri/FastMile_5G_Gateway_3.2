#!/bin/bash
CONFIG=/etc/hb/HB_Config.json
WAITTIMER=30
fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/init_script.log 
}

fct_enter_sleep_state()
{
  while true
  do
  	sleep 10000
  done
}	
fct_check_all_apns()
{
	local apnid APNSeq APNAckSeq
	while read apnid
	do
	 	APNSeq=$(sysevent get APN_${apnid}_Action)
	 	APNSeq=$(echo ${APNSeq})
	 	[ "R${APNSeq}" = "R" ] && {
	 		eval APNSEQS[${apnid}]=-1
	 		continue
	 	}
	 	APNAckSeq=$(sysevent get APN_${apnid}_ActionAck)
	 	APNAckSeq=$(echo ${APNAckSeq})
	 	if [ "R${APNAckSeq}" = "R" ]||[ "${APNAckSeq}" != "${APNSeq}" ];then
	 		if  [ "R${APNSEQS[${apnid}]}" != "R" ] && [ "${APNSEQS[${apnid}]}" != "-1" ];then
	 			fct_echo "Info: Set APN_${apnid}_ActionAck ${APNSeq}"
	 			sysevent set APN_${apnid}_ActionAck ${APNSeq}
	 			eval APNSEQS[${apnid}]=-1
	 		else
	 			eval APNSEQS[${apnid}]=${APNSeq}
	 		fi
	 	else
	 		eval APNSEQS[${apnid}]=-1
	 	fi
		
	done <<< "$APNIDS"
	
}	
fct_apn_state_audit()
{
	declare -A APNSEQS
	while true
	do
		sleep ${WAITTIMER}
		pidof cfgmgr &>/dev/null
		[ $? -ne 0 ] && continue
		pidof CellularMgr &>/dev/null
		[ $? -ne 0 ] && continue
		pidof rgwd &>/dev/null
		[ $? -ne 0 ] && continue
		pidof syseventd &>/dev/null
		[ $? -ne 0 ] && continue
		APNIDS=$(cfgcli -G  InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular. -f -S --no-stl |grep "\[AccessPoint"|awk -F. '{print $2}')
		[ "R${APNIDS}" = "R" ] && continue
		fct_check_all_apns

		
	done		
}	
fct_get_json()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
    echo "Failure : Failed to get $2 from $1, exit!"
	return 1
  fi
  eval "${3}=\${value}"
}
fct_get_own_role()
{
  ROLE=
  fct_get_json ${CONFIG} ".SysParams.AllInOne" AllInOne
  if [ "${AllInOne}" = "false" ];then
    local board=$(grep -w  "IPQ807x" /proc/device-tree/model | awk -F: '{print $1}')
    if [ "R$board" = "R" ];then
      ROLE=MODEM
    else
      ROLE=CONTROLLER
    fi
  else
    ROLE=ALLINONE
  fi
}
fct_buddy_wifimac_audit()
{
	local SLEEPTME DMAORDER6 ATH0LOOPCNT BK7M BK6M
	SLEEPTME=5
	ATH0LOOPCNT=0
	while [ 1 ]; do
	            SLEEPTME=5
	            DMAORDER6=$((`cat /proc/buddyinfo |awk -F ' ' '{print $11}'`))
	            if [ $DMAORDER6 -le 1 ]; then
	                        SLEEPTME=10
	                        echo 1 > /proc/sys/vm/drop_caches
	                        echo 2 > /proc/sys/vm/drop_caches
	                        echo 3 > /proc/sys/vm/drop_caches
	                        echo 4 > /proc/sys/vm/drop_caches
	                        logger "backuplog.sh: Drop caches now"
	            fi
	            BK7M=`wlanconfig ath04 list |grep ' 7M ' |awk -F ' ' '{print $1}'`
	            BK6M=`wlanconfig ath04 list |grep ' 6M ' |awk -F ' ' '{print $1}'`
	            if [ -n "$BK7M" ] || [ -n "$BK6M" ]; then
	                ATH0LOOPCNT=$((ATH0LOOPCNT + 1))
	                if [ $ATH0LOOPCNT -gt  9 ]; then
	                    /usr/sbin/wifitool ath04 setUnitTestCmd 0x48 2 1 6
	                    logger "backuplog.sh: ath04 mac reset"
	                    ATH0LOOPCNT=0
	                fi
	            else
	                ATH0LOOPCNT=0
	            fi
	            sleep $SLEEPTME
	done
}
###############main##############
export PATH=/usr/sbin:/usr/bin:/sbin:/bin:/container/docker/bin/docker
PeriodBackupLogFile=$(cat ${CONFIG}|jq .DiagMgntParams.PeriodBackupLogFile|sed 's/"//g')
fct_get_own_role
fct_apn_state_audit &
if [ "${ROLE}" = "CONTROLLER" ];then
	fct_buddy_wifimac_audit &
fi
if [ "R${PeriodBackupLogFile}" = "R" ]||[ "${PeriodBackupLogFile}" = "null" ]||[ "${PeriodBackupLogFile}" = "0" ];then
	fct_echo "Info : PeriodBackupLogFile is missing or set to 0, enter sleeping state! "
	fct_enter_sleep_state
fi
PeriodBackupLogFile=$(( ${PeriodBackupLogFile} * 60 ))
while true
do
  sleep ${PeriodBackupLogFile}
  PERIODIC_BACKUP=1 collect_info.sh CONTROLLER
done	
