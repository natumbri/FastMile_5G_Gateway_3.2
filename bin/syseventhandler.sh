#!/bin/bash
#This script sets SYSEVENT handlers

LOGFILE=/tmp/init_script.log
MAXRETRY=3
CONFIG=/etc/hb/HB_Config.json

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}

fct_set_sysevent_handler()
{
  #P1: Key name
  #P2: handler
  #sysevent show /tmp/sysevent.db
  #grep "< BT " /tmp/sysevent.db &>/dev/null
  #if [ $? -ne 0 ];then
  #  echo "sysevent handler: Set BT handler!"
  #  HANDLER="/bin/bt.sh"
  #  sysevent async BT $HANDLER
  #fi  
  local i=0
  while true
  do
    sysevent async $1 $2
    if [ $? -ne 0 ];then
      echo "Failure: Set sysevent handler of $1 to $2!"
      if [ $i -gt $MAXRETRY ];then
        echo "Failure: Reach MAX retry to set sysevent handler,exit!"
        exit 1
      else
        i=$(( $i + 1))
        sleep 1
      fi
    else
      break
    fi
  done
  fct_echo "Info: Set handler of $1 to $2"
}
fct_get_customized_keys()
{
  local nbr i Key Handler
  nbr=$(cat  ${CONFIG} |jq '.SWMParams.RecordKeyList|length')
  if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
    fct_echo "Info: No RecordKeyList is defined"
    return
  fi
	for (( i = 0 ; i < $nbr ; i ++ ))
	do
	    Key=$(cat ${CONFIG} |jq ".SWMParams.RecordKeyList[$i].Key"|sed 's/"//g')
	    Key=$(echo ${Key})
	    if [ "R$Key" = "R" ] || [ "$Key" = "null" ];then
	    	continue
	    fi
	    Handler=$(cat ${CONFIG} |jq ".SWMParams.RecordKeyList[$i].Handler"|sed 's/"//g')
	    Handler=$(echo ${Handler})
	    if [ "R$Handler" = "R" ] || [ "$Handler" = "null" ];then
	    	continue
	    fi
	    fct_set_sysevent_handler ${Key} ${Handler}
	done
}	
fct_set_internal_web_access_token()
{
	local token
	#Generate 12 base64 chars (3 Bytes -> 4 Bytes translation)
	#token=$(openssl rand -base64 9)
	#Generate 10 chars
	token=$(openssl rand -hex 5)
	sysevent set InternalWebAccessToken "${token}"
}	
##############################Main##############################
exec 1>>${LOGFILE} 2>&1
fct_set_sysevent_handler BT /bin/bt.sh

#Third Party Notification
#sysevent set notification30 "Enable;DisplayDuration=;EnableUserAcknowledge=;ImageURL=;InformationText="
#sysevent set notification30 "Disable;"
fct_set_sysevent_handler notification30 /bin/bt.sh


#sysevent set notification50 "Enable;DisplayDuration=;EnableUserAcknowledge=;ImageURL=;InformationText="
#sysevent set notification50 "Disable;"
#fct_set_sysevent_handler notification50 /bin/bt.sh

#sysevent set MobileAppState "State=MyState;ImageURL=;InformationText="
fct_set_sysevent_handler MobileAppState /bin/bt.sh

fct_set_sysevent_handler WiFiOnboarding /bin/bt.sh

fct_set_sysevent_handler ResetPSWPIN /bin/bt.sh

fct_set_sysevent_handler EthWANState /bin/bt.sh

fct_set_sysevent_handler SWMgrState                       /bin/swm.sh
fct_set_sysevent_handler ModemSWMState                    /bin/swm.sh

fct_set_sysevent_handler PartitionGroupAImageVersion      /bin/swm.sh      
fct_set_sysevent_handler PartitionGroupBImageVersion      /bin/swm.sh   
fct_set_sysevent_handler SWMState                         /bin/swm.sh                   
fct_set_sysevent_handler DownloadImage                    /bin/swm.sh              
fct_set_sysevent_handler DownloadImagePartition           /bin/swm.sh        
fct_set_sysevent_handler DownloadImageModemPartition      /bin/swm.sh   
fct_set_sysevent_handler DownloadImageState               /bin/swm.sh      
fct_set_sysevent_handler ForceUpgradeModemImage           /bin/swm.sh     
fct_set_sysevent_handler TR069Ack                         /bin/swm.sh         
fct_set_sysevent_handler SWMFailureCause                  /bin/swm.sh          
fct_set_sysevent_handler CheckingFirmwareVersionInServer  /bin/swm.sh 
fct_set_sysevent_handler LatestFirmwareVersionInServer    /bin/swm.sh 
fct_set_sysevent_handler DelayActivation                  /bin/swm.sh   
fct_set_sysevent_handler ActivationInAssignedTimeSlot     /bin/swm.sh 
fct_set_sysevent_handler OTATrigger                       /bin/swm.sh 
fct_set_sysevent_handler PartitionGroupAModemImageVersion /bin/swm.sh 
fct_set_sysevent_handler PartitionGroupBModemImageVersion /bin/swm.sh 
fct_set_sysevent_handler SWMAgentState                    /bin/swm.sh 
fct_set_sysevent_handler OngoingOperation                 /bin/swm.sh 
fct_set_sysevent_handler ModemSDKVersion                  /bin/swm.sh 

fct_set_sysevent_handler ActivateNewLicenseFile           /bin/swm.sh
fct_set_sysevent_handler CleanFlag                        /bin/swm.sh
fct_set_sysevent_handler LastUpdateFWTime                 /bin/swm.sh
fct_set_sysevent_handler Commandkey                       /bin/swm.sh
fct_set_sysevent_handler StartTime                        /bin/swm.sh
fct_set_sysevent_handler TriggerByRebootRPC               /bin/swm.sh
fct_set_sysevent_handler LastState                        /bin/swm.sh

fct_get_customized_keys

fct_set_sysevent_handler OTAUpdateDone /bin/bt.sh

fct_set_internal_web_access_token

[ -f /var/run/syseventd_fork_helper.pid ] && chmod 600 /var/run/syseventd_fork_helper.pid

exit 0