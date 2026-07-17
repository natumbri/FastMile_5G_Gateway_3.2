#!/bin/bash
#This script is called by pcd to delete the temp private key

LOGFILE=/tmp/init_script.log
CONFIG=/etc/hb/HB_Config.json
WEBCONF=/webs/config/lighttpd.conf
LIGHTTPDREADYFLAG=/tmp/lighttpd_ready

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}

fct_check_private_key()
{
  DecryptedWebKey=$(cat ${CONFIG}|jq .CertParams.DecryptedWebKey|sed 's/"//g')
  DecryptedWebKey=$(echo ${DecryptedWebKey})
  if [ "R${DecryptedWebKey}" = "R" ] || [ "${DecryptedWebKey}" = "null" ];then
    fct_echo "Failure: DecryptedWebKey is not defined, no deletion is needed"
    return
  fi  
	
	if [ -f ${DecryptedWebKey} ];then
		fct_echo "Info: Delete ${DecryptedWebKey}"
		rm -rf ${DecryptedWebKey}
	fi
}
################main##################
exec 1>>${LOGFILE} 2>&1
fct_check_private_key
rm -rf ${LIGHTTPDREADYFLAG}
exit 1
