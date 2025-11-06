#!/bin/bash
fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/init_script.log 
}
fct_get_part_info()
{
	[ ! -f /configs/SWMState ] && return 1
	SWMSTATE=$(grep "SWMState" /configs/SWMState |awk -F= '{print $2}')
	SWMSTATE=$(echo ${SWMSTATE})
	[ "${SWMSTATE}" != "Activated" ]&& return 1
	
	ActivePartitionGroup=$(fw_printenv ActivePartitionGroup 2>/dev/null|awk -F= '{print $2}')
	if [ "${ActivePartitionGroup}" = "0" ]||[ "${ActivePartitionGroup}" = "A" ];then
		RUNNINGPART=A
		ALTERNATIVEPART=B
	elif [ "${ActivePartitionGroup}" = "1" ]||[ "${ActivePartitionGroup}" = "B" ];then
		RUNNINGPART=B
		ALTERNATIVEPART=A
	else
		fct_echo "Failure: Fail to get ActivePartitionGroup"
		return 1
	fi
	if [ -f  /etc/SWVersion ];then
		RUNNINGVERSION=$(cat /etc/SWVersion)
	else
		if [ -f /configs/SWMState ];then
		  RUNNINGVERSION=$(grep "PartitionGroup${RUNNINGPART}ImageVersion" /configs/SWMState |awk -F= '{print $2}')
		  RUNNINGVERSION=$(echo ${RUNNINGVERSION})
		fi
	fi
	RUNNING_RELEASE=$(echo ${RUNNINGVERSION}|awk -F_ '{print $2}'|cut -c 2-7)
	[ "R${RUNNING_RELEASE}" = "R" ] && return 1

	ALTERNATIVEVERSION=$(grep "PartitionGroup${ALTERNATIVEPART}ImageVersion" /configs/SWMState |awk -F= '{print $2}')
	ALTERNATIVEVERSION=$(echo ${ALTERNATIVEVERSION})
	ALTERNATIVE_RELEASE=$(echo ${ALTERNATIVEVERSION}|awk -F_ '{print $2}'|cut -c 2-7)
	[ "R${ALTERNATIVE_RELEASE}" = "R" ] && return 1
	return 0
}
###############main###############	
if [ ! -f /tmp/SWMgr_started ];then
	type dbmigration.sh &>/dev/null
	if [ $? -eq 0 ];then
		fct_get_part_info
		if [ $? -eq 0 ];then
			fct_echo "Info: SWMSTATE(${SWMSTATE}),RUNNING_RELEASE(${RUNNING_RELEASE}),ALTERNATIVE_RELEASE(${ALTERNATIVE_RELEASE}) "
			fct_echo "Info: Run dbmigration.sh"
			dbmigration.sh ${ALTERNATIVE_RELEASE} ${RUNNING_RELEASE}
		else
			fct_echo "Info: SWMSTATE(${SWMSTATE}),RUNNING_RELEASE(${RUNNING_RELEASE}),ALTERNATIVE_RELEASE(${ALTERNATIVE_RELEASE}) "
		fi
	fi
	touch /tmp/SWMgr_started
fi
exec /usr/bin/SWMgr