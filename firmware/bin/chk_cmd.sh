#!/bin/bash
#This script is used to check available commands in linux distribution
fct_get_json()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
    echo "Failure : Failed to get $2 from $1, exit!"
    exit 1
  fi
  eval "${3}=\${value}"
}

fct_get_own_role()
{
  ROLE=
  fct_get_json /etc/hb/HB_Config.json ".SysParams.AllInOne" AllInOne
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

  fct_get_json /etc/hb/HB_Config.json ".SysParams.WiFiAvailable" WiFiAvailable
  
  fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningIPAddress" MQTTListeningIPAddress
  fct_get_json /etc/hb/HB_Config.json ".SysParams.MQTTListeningPort" MQTTListeningPort
  if [ "$ROLE" = "CONTROLLER" ];then
     HOST=${MQTTListeningIPAddress}
     PORT=${MQTTListeningPort}
  elif  [ "$ROLE" = "MODEM" ];then
     HOST=${MQTTListeningIPAddress}
     PORT=${MQTTListeningPort}
  elif  [ "$ROLE" = "ALLINONE" ];then
     HOST=${MQTTListeningIPAddress}
     PORT=${MQTTListeningPort}
  else
    echo "Failure: Unknow ROLE,exit!"
    exit 1
  fi
}
fct_display()
{
	#P1:OK|FAIL
	#P2:String
	if [ "$1" = "OK" ];then
	  if [ "R$COLOR" = "R" ];then
		  echo -e  "\033[1;32m$2\033[0m"
		else
		  echo -e  "$2"
		fi
  elif  [ "$1" = "FAIL" ];then
    if [ "R$COLOR" = "R" ];then
      echo -e  "\033[1;31m$2\033[0m"
    else
      echo -e  "$2"
    fi
	else
	  if [ "R$COLOR" = "R" ];then
		  echo -e  "\033[1;34m$2\033[0m"
		else
		  echo -e  "$2"
		fi
	fi
}
fct_check_commands()
{
	#p1: Command category
	local nbr i Command Validation
  nbr=$(cat  ${CMDCONFIG} |jq ".$1|length")
  if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
    echo "Info: No $1 is defined"
    return
  fi
	for (( i = 0 ; i < $nbr ; i ++ ))
	do
	    Command=$(cat  ${CMDCONFIG} |jq ".$1[$i].Command"|sed 's/"//g')
	    Command=$(echo ${Command})
	    if [ "R$Command" = "R" ] || [ "$Command" = "null" ];then
	    	continue
	    fi
    	printf "%-20s:" "$1"
    	printf "%-30s" "$Command"
	    
	    type ${Command} &>/dev/null
	    if [ $? -ne 0 ];then
	    	fct_display FAIL FAIL 
	    	continue
	    fi
      Validation=$(cat  ${CMDCONFIG} |jq ".$1[$i].Validation"|sed 's/"//g')
	    if [ "R$Command" = "R" ] || [ "$Command" = "null" ];then
	    	fct_display OK OK 
	    	continue
	    fi
	    ${Validation} &>/dev/null
	    if [ $? -ne 0 ];then
	    	fct_display FAIL FAIL 
	    else
	    	fct_display OK OK
	    fi
	done
	
}	

fct_check_available_commands()
{
	local nbr
	fct_check_commands COMMON
  if [ "$ROLE" = "CONTROLLER" ];then
     fct_check_commands CONTROLLER_COMMON
     fct_check_commands CONTROLLER_SPECIFIC
  elif  [ "$ROLE" = "MODEM" ];then
  	 fct_check_commands MODEM
  elif  [ "$ROLE" = "ALLINONE" ];then
     fct_check_commands CONTROLLER_COMMON
     fct_check_commands ALLINONE_SPECIFIC
     if [ "${WiFiAvailable}" = "true" ];then
     	  fct_check_commands ALLINONE_WIFI
     fi
  fi
}	

#####################main####################
CMDCONFIG=/etc/hb/command.json
if [ ! -f ${CMDCONFIG} ];then
	echo "Failure: ${CMDCONFIG} does not exist, exit!"
  exit 1
fi

fct_get_own_role
fct_check_available_commands
