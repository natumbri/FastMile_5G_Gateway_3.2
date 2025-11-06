#!/bin/sh

throw() {
  echo "$*" >&2
  exit 1
}

. /lib/functions.sh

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
  eval ${3}=${value}
}

fct_recover_opid()
{
  local riopid nbr i file
  nbr=$(cat /etc/hb/HB_Config.json |jq '.FactoryResetParams.DisableRIOPIDRecoveryFileList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ]&& [ "$nbr" != "0" ];then
    i=0
    while [ $i -lt $nbr ]
    do
      file=$(cat /etc/hb/HB_Config.json |jq ".FactoryResetParams.DisableRIOPIDRecoveryFileList[$i]"|sed 's/"//g')
      [ -f $file ] && return
      i=$(( $i + 1))
    done
  fi
  
  if [ -f /configs/factory/opid ];then
    DefaultOPID=$(cat /configs/factory/opid)
    DefaultOPID=$(echo ${DefaultOPID})
    if [ "R${DefaultOPID}" = "R" ];then
      fct_get_json /etc/hb/HB_Config.json ".SysParams.DefaultOPID" DefaultOPID
    fi
  else
    fct_get_json /etc/hb/HB_Config.json ".SysParams.DefaultOPID" DefaultOPID
  fi
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    riopid=$(ri_host get OperatorID|awk '{print $2}')
    if [ "${DefaultOPID}" != "${riopid}" ];then
      ri_host set OperatorID ${DefaultOPID}
    fi
  fi
}
fct_recover_opid
