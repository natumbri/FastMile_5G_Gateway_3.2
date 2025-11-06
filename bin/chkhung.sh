#!/bin/bash

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/init_script.log 
}
fct_exit()
{
  fct_echo "Info: $1"
  fct_echo "Info: Trigger reboot "
  fct_echo "Info: fct_handle_cfgmgr_hung ends "
  exit 1	
}	
fct_check_control_flag()
{
	local ImmediateRebootOnProcessHung 
  ImmediateRebootOnProcessHung=$(cat  ${CONFIG} |jq '.DiagMgntParams.ImmediateRebootOnProcessHung'|sed 's/"//g')
  if [ "R${ImmediateRebootOnProcessHung}" = "R" ] || [ "${ImmediateRebootOnProcessHung}" = "null" ];then
    fct_exit "No ImmediateRebootOnProcessHung is defined"
  elif  [ "${ImmediateRebootOnProcessHung}" = "true" ];then
  	fct_exit "ImmediateRebootOnProcessHung is set to true"
  fi
}	
fct_check_executable()
{
  type $1 &>/dev/null
  [ $? -ne 0 ] && fct_exit "$1 is not existing"
}	

fct_check_internet_apn()
{
	ifname=$(uci get network.ltewan.ifname 2>/dev/null)
	[ "R${ifname}" = "R" ] &&  fct_exit "ltewan is missing in network.ltewan.ifname"
	ifconfig ${ifname}|grep "UP " &>/dev/null
	[ $? -ne 0 ] && fct_exit "${ifname} is down"
}	
fct_check_reboot_time()
{
	local hour="$(date '+%H')"
	local min="$(date '+%M')"
	[ ${hour} -eq ${REBOOT_HOUR} ] && fct_exit "Reboot time is coming"
}	
fct_check_network_interface()
{
  #P1: itf name
	ifconfig $1|grep "UP " &>/dev/null
	[ $? -ne 0 ] && fct_exit "$1 is down"
}	
fct_handle_cfgmgr_hung()
{
	#P1: program name
	fct_echo "Info: fct_handle_cfgmgr_hung starts "
	local active_connection
	fct_check_control_flag
  fct_check_executable ecm_dump.sh
  while true
  do
  	active_connection=$(ecm_dump.sh |wc -l )
  	if [ ${active_connection} -eq 0 ];then
      fct_check_internet_apn
      fct_check_network_interface br-lan
      fct_check_network_interface 464-xlatltewan
    fi
    fct_check_reboot_time
    sleep ${SLEEP_INTERVAL}
  done
	
  fct_echo "Info: fct_handle_cfgmgr_hung ends "

}	

###############main##############
export PATH=/usr/sbin:/usr/bin:/sbin:/bin:/container/docker/bin/docker
CONFIG=/etc/hb/HB_Config.json
REBOOT_HOUR=2
REBOOT_MINUTE=0
SLEEP_INTERVAL=30
HUNG_PROGRAM=/tmp/hung_program
#PROGRAM=service_CfgMgr

# [ $# -ne 0 ] && PROGRAM=$1
#pidof ${PROGRAM} &>/dev/null
#if [ $? -ne 0 ];then
#	fct_echo "Info: ${PROGRAM} is down"
#  exit 1
#else
#	fct_echo "Info: ${PROGRAM} gets hung"
#fi

[ ! -f ${HUNG_PROGRAM} ] && {
	fct_echo  "Info: No application hung is detected"
  exit 1
}
hung_program=$(cat ${HUNG_PROGRAM})
fct_echo  "Info: ${hung_program} hung is detected"
rm -rf ${HUNG_PROGRAM}
[ "${hung_program}" = "service_CfgMgr" ] && fct_handle_cfgmgr_hung

#[ "${PROGRAM}" = "cfgmgr" ] &&  fct_handle_cfgmgr_hung

exit 1
