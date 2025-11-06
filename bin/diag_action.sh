#!/bin/bash
#MQTTIP=169.254.250.1
#MQTTPORT=1883
TESTLOG=/tmp/diag_test.log
FAILEDTCLOGDIR=/tmp/diag_test
DMCLI=/bin/dmcli
DBBACKUPDIR=/tmp
RCVMSG=/tmp/diag_msg
WEBURL=http://127.0.0.1
CONFIG=/etc/hb/HB_Config.json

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

fct_check_json_file()
{
  #P1: json file
  if [ ! -f $1 ];then
    fct_echo_log "Failure : $1 does not exist,exit!"
    #echo "Failure : $1 does not exist,exit!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  cat $1 |jq . &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log  "Failure : $1 format is wrong!"
    #echo "Failure : $1 format is wrong!"
    cat $1 |jq . 1>/dev/null 2>>${TESTLOG}
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_echo_log()
{
  #P1: debug (option)
  [ -z $DISABLELOG ] && DISABLELOG=0
  [ $DISABLELOG -eq 1 ] && return
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  [ -z $LOG2STDOUT ] && LOG2STDOUT=0
  if [ $LOG2STDOUT -eq 1 ];then
    echo "$(basename $0)[${date} ${uptime}] : ${*}"  
  else
    echo "$(basename $0)[${date} ${uptime}] : ${*}" >>${TESTLOG} 
  fi
}




fct_CheckFilePresence_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1:FileType
  #P2:File
      if [ "$1" = "File" ];then
        if [ ! -f $2 ];then
          fct_echo_log "Failure: File($2) is not existing"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        else
          [ "R${DEBUG}" = "R1" ] && set +x ; return 0
        fi  
      elif [ "$1" = "Directory" ];then
        if [ ! -d $2 ];then
          fct_echo_log "Failure: File($2) is not existing"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        else
          [ "R${DEBUG}" = "R1" ] && set +x ; return 0
        fi  
      
      elif [ "$1" = "SoftLink" ];then
        if [ ! -h $2 ];then
          fct_echo_log "Failure: File($2) is not existing"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        else
          [ "R${DEBUG}" = "R1" ] && set +x ; return 0
        fi  
      
      else
        fct_echo_log "Failure: Unknow FileType ($1)"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
}      

fct_CheckFilePresence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local File FileType 
  local WaitTimer immediate_action i rc
  
  File=$(echo "$1" |jq '.File'|sed 's/"//g')
  if [ "R$File" = "R" ] || [ "$File" = "null" ];then
    fct_echo_log "Failure: File is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  FileType=$(echo "$1" |jq '.FileType'|sed 's/"//g')
  if [ "R$FileType" = "R" ] || [ "$FileType" = "null" ];then
    fct_echo_log "Failure: FileType is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      fct_CheckFilePresence_SubFunc "${FileType}" "${File}"
      [ "R${DEBUG}" = "R1" ] && set +x ; return $?
  else
      rc=1
      DISABLELOG=1
      for (( i = 0; i < $WaitTimer ; i ++ ))
      do
        [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
        fct_CheckFilePresence_SubFunc "${FileType}" "${File}"
        if [ $? -ne 0 ];then
          sleep 1
        else
          rc=0
          DISABLELOG=0
          break
        fi
      done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}
fct_CheckFileNotPresence_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1:FileType
  #P2:File
  if [ "$1" = "File" ];then
    if [ -f $2 ];then
      fct_echo_log "Failure: File($2) is existing"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    else
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    fi  
  elif [ "$1" = "Directory" ];then
    if [ -d $2 ];then
      fct_echo_log "Failure: File($2) is existing"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    else
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    fi  
  
  elif [ "$1" = "SoftLink" ];then
    if [ -h $2 ];then
      fct_echo_log "Failure: File($2) is existing"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    else
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    fi  
  
  else
    fct_echo_log "Failure: Unknow FileType ($1)"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
}
fct_CheckFileNotPresence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local File FileType 
  local WaitTimer immediate_action i rc
  File=$(echo "$1" |jq '.File'|sed 's/"//g')
  if [ "R$File" = "R" ] || [ "$File" = "null" ];then
    fct_echo_log "Failure: File is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  FileType=$(echo "$1" |jq '.FileType'|sed 's/"//g')
  if [ "R$FileType" = "R" ] || [ "$FileType" = "null" ];then
    fct_echo_log "Failure: FileType is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      fct_CheckFileNotPresence_SubFunc "${FileType}" "${File}"
      [ "R${DEBUG}" = "R1" ] && set +x ; return $?
  else
      rc=1
      DISABLELOG=1
      for (( i = 0; i < $WaitTimer ; i ++ ))
      do
        [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
        fct_CheckFileNotPresence_SubFunc "${FileType}" "${File}"
        if [ $? -ne 0 ];then
          sleep 1
        else
          rc=0
          DISABLELOG=0
          break
        fi
      done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}
fct_CheckProcessPresence_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: ProcessName
  pidof $1 &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: ProcessName($1) is not running"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}
fct_CheckProcessPresence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local ProcessName
  local WaitTimer immediate_action i rc
  ProcessName=$(echo "$1" |jq '.ProcessName'|sed 's/"//g')
  if [ "R$ProcessName" = "R" ] || [ "$ProcessName" = "null" ];then
    fct_echo_log "Failure: ProcessName is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      fct_CheckProcessPresence_SubFunc ${ProcessName}  
      [ "R${DEBUG}" = "R1" ] && set +x ; return $?
  else
      rc=1
      DISABLELOG=1
      for (( i = 0; i < $WaitTimer ; i ++ ))
      do
        [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
        fct_CheckProcessPresence_SubFunc ${ProcessName} 
        if [ $? -ne 0 ];then
          sleep 1
        else
          rc=0
          DISABLELOG=0
          break
        fi
      done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}
fct_CheckProcessNotPresence_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: ProcessName
  pidof $1 &>/dev/null
  if [ $? -eq 0 ];then
    fct_echo_log "Failure: ProcessName($1) is running"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}
fct_CheckProcessNotPresence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local ProcessName
  local WaitTimer immediate_action i rc
  ProcessName=$(echo "$1" |jq '.ProcessName'|sed 's/"//g')
  if [ "R$ProcessName" = "R" ] || [ "$ProcessName" = "null" ];then
    fct_echo_log "Failure: ProcessName is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      fct_CheckProcessNotPresence_SubFunc ${ProcessName}  
      [ "R${DEBUG}" = "R1" ] && set +x ; return $?
  else
      rc=1
      DISABLELOG=1
      for (( i = 0; i < $WaitTimer ; i ++ ))
      do
        [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
        fct_CheckProcessNotPresence_SubFunc ${ProcessName} 
        if [ $? -ne 0 ];then
          sleep 1
        else
          rc=0
          DISABLELOG=0
          break
        fi
      done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}
fct_CheckDBValue_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: cmd
  #P2: DataPath
  #P3: Condition
  #P4: DBValue
  #P5: EncryptedDBValue
  
  local value
#  eval value=$($1 -g $2 2>/dev/null | awk -F= '{print $2}')
  if [ $5 -eq 0 ];then
    value=$($1 -g $2 2>/dev/null | awk -F= '{print $2}')
  else
    value=$($1 --no-sec -g $2 2>/dev/null | awk -F= '{print $2}')
  fi
  if [ "$3" = "Equal" ];then
      if [ "${value}" != "$4" ];then
        fct_echo_log "Failure: Incorrect DB value(${value}),expected value($4)"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        [ "R${DEBUG}" = "R1" ] && set +x ; return 0
      fi
  elif [ "$3" = "NotEqual" ];then
      if [ "${value}" = "$4" ];then
        fct_echo_log "Failure: Incorrect DB value(${value})"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        [ "R${DEBUG}" = "R1" ] && set +x ; return 0
      fi
  elif [ "$3" = "Contain" ];then
      echo "${value}" | grep "$4" &>/dev/null
      if [ $? -ne 0 ];then
        fct_echo_log "Failure: DB value(${value}) does not contain value($4)"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        [ "R${DEBUG}" = "R1" ] && set +x ; return 0
      fi
      
  else
      echo "Failure: Unknown Condition($3)"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
}
fct_CheckDBValue()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local Condition DataModel DataPath DBValue cmd  EncryptedDBValue
  local WaitTimer immediate_action i rc
  Condition=$(echo "$1" |jq '.Condition'|sed 's/"//g')
  if [ "R$Condition" = "R" ] || [ "$Condition" = "null" ];then
    fct_echo_log "Failure: Condition is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataModel=$(echo "$1" |jq '.DataModel'|sed 's/"//g')
  if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
    fct_echo_log "Failure: DataModel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataPath=$(echo "$1" |jq '.DataPath'|sed 's/"//g')
  if [ "R$DataPath" = "R" ] || [ "$DataPath" = "null" ];then
    fct_echo_log "Failure: DataPath is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   

  EncryptedDBValue=$(echo "$1" |jq '.EncryptedDBValue'|sed 's/"//g')
  if [ "R$EncryptedDBValue" = "R" ] || [ "$EncryptedDBValue" = "null" ]||[ "$EncryptedDBValue" = "false" ];then
    fct_echo_log "Info: EncryptedDBValue is set to false"
    EncryptedDBValue=0
  elif [ "$EncryptedDBValue" = "true" ];then
    EncryptedDBValue=1
  else
    EncryptedDBValue=0
  fi   

  DBValue=$(echo "$1" |jq '.DBValue'|sed 's/"//g')
 
 
  if [ "${DataModel}" = "TR098" ];then
    cmd=cfgcli
  elif [ "${DataModel}" = "TR181" ];then
    cmd=tr181
  else
    echo "Failure: Unknown DataModel(${DataModel})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      fct_CheckDBValue_SubFunc ${cmd} ${DataPath} ${Condition} ${DBValue} ${EncryptedDBValue}
      [ "R${DEBUG}" = "R1" ] && set +x ; return $?
  else
      rc=1
      DISABLELOG=1
      for (( i = 0; i < $WaitTimer ; i ++ ))
      do
        [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
        fct_CheckDBValue_SubFunc ${cmd} ${DataPath} ${Condition} ${DBValue}
        if [ $? -ne 0 ];then
          sleep 1
        else
          rc=0
          DISABLELOG=0
          break
        fi
      done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}
fct_CheckDBInstancePresence_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1:cmd
  #P2: DataPath
  #eval value=$($1 -G "$2" 2>/dev/null | wc -l)
  value=$($1 -G "$2" 2>/dev/null | wc -l)
  if [ ${value} -eq 0 ]||[ ${value} -eq 1 ];then
    fct_echo_log "Failure: DB instance is not present($2)"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}
fct_CheckDBInstancePresence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local DataModel DataPath cmd value
  local WaitTimer immediate_action i rc
  DataModel=$(echo "$1" |jq '.DataModel'|sed 's/"//g')
  if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
    fct_echo_log "Failure: DataModel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataPath=$(echo "$1" |jq '.DataPath'|sed 's/"//g')
  if [ "R$DataPath" = "R" ] || [ "$DataPath" = "null" ];then
    fct_echo_log "Failure: DataPath is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   
 
  if [ "${DataModel}" = "TR098" ];then
    cmd=cfgcli
  elif [ "${DataModel}" = "TR181" ];then
    cmd=tr181
  else
    echo "Failure: Unknown DataModel(${DataModel})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi


  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      fct_CheckDBInstancePresence_SubFunc ${cmd} ${DataPath}
      [ "R${DEBUG}" = "R1" ] && set +x ; return $?
  else
      rc=1
      DISABLELOG=1
      for (( i = 0; i < $WaitTimer ; i ++ ))
      do
        [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
        fct_CheckDBInstancePresence_SubFunc ${cmd} ${DataPath} 
        if [ $? -ne 0 ];then
          sleep 1
        else
          rc=0
          DISABLELOG=0
          break
        fi
      done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc 
}
fct_CheckDBInstanceNotPresence_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1:cmd
  #P2: DataPath
  #eval value=$($1 -G "$2" 2>/dev/null | wc -l)
  value=$($1 -G "$2" 2>/dev/null | wc -l)
  if [ ${value} -eq 0 ]||[ ${value} -eq 1 ];then
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  else
    fct_echo_log "Failure: DB instance is present($2)"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
}

fct_CheckDBInstanceNotPresence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local DataModel DataPath cmd value
  local WaitTimer immediate_action i rc
  DataModel=$(echo "$1" |jq '.DataModel'|sed 's/"//g')
  if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
    fct_echo_log "Failure: DataModel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataPath=$(echo "$1" |jq '.DataPath'|sed 's/"//g')
  if [ "R$DataPath" = "R" ] || [ "$DataPath" = "null" ];then
    fct_echo_log "Failure: DataPath is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   
 
  if [ "${DataModel}" = "TR098" ];then
    cmd=cfgcli
  elif [ "${DataModel}" = "TR181" ];then
    cmd=tr181
  else
    echo "Failure: Unknown DataModel(${DataModel})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi


  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      fct_CheckDBInstanceNotPresence_SubFunc ${cmd} ${DataPath}
      [ "R${DEBUG}" = "R1" ] && set +x ; return $?
  else
      rc=1
      DISABLELOG=1
      for (( i = 0; i < $WaitTimer ; i ++ ))
      do
        [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
        fct_CheckDBInstanceNotPresence_SubFunc ${cmd} ${DataPath} 
        if [ $? -ne 0 ];then
          sleep 1
        else
          rc=0
          DISABLELOG=0
          break
        fi
      done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc 

}
fct_AddKeyValuePair()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local File Key Value dir
  File=$(echo "$1" |jq '.File'|sed 's/"//g')
  if [ "R$File" = "R" ] || [ "$File" = "null" ];then
    fct_echo_log "Failure: File is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  Key=$(echo "$1" |jq '.Key'|sed 's/"//g')
  if [ "R$Key" = "R" ] || [ "$Key" = "null" ];then
    fct_echo_log "Failure: Key is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  Value=$(echo "$1" |jq '.Value'|sed 's/"//g')
  if [ "R$Value" = "R" ] || [ "$Value" = "null" ];then
    fct_echo_log "Failure: Value is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  dir=$(dirname ${File})
  [ ! -d ${dir} ] && mkdir -p ${dir}
  [ ! -f ${File} ] &&  touch  ${File}
  
  grep -E "^${Key}=" ${File} &>/dev/null
  if [ $? -eq 0 ];then
    sed -i "/^${Key}=/d" ${File}
  fi
  echo "${Key}=${Value}" >>${File}
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_UpdateKeyValuePair()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local File Key Value dir
  File=$(echo "$1" |jq '.File'|sed 's/"//g')
  if [ "R$File" = "R" ] || [ "$File" = "null" ];then
    fct_echo_log "Failure: File is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  Key=$(echo "$1" |jq '.Key'|sed 's/"//g')
  if [ "R$Key" = "R" ] || [ "$Key" = "null" ];then
    fct_echo_log "Failure: Key is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  Value=$(echo "$1" |jq '.Value'|sed 's/"//g')
  if [ "R$Value" = "R" ] || [ "$Value" = "null" ];then
    fct_echo_log "Failure: Value is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  dir=$(dirname ${File})
  [ ! -d ${dir} ] && mkdir -p ${dir}
  [ ! -f ${File} ] &&  touch  ${File}
  
  grep -E "^${Key}=" ${File} &>/dev/null
  if [ $? -eq 0 ];then
    sed -i "/^${Key}=/d" ${File}
    echo "${Key}=${Value}" >>${File}
  else
    fct_echo_log "Failure: ${Key} does not exist in ${File}"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_CheckKeyValuePair_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: File
  #P2: Key
  #P3: Value
  local cvalue
  if [ ! -f $1 ];then
    fct_echo_log "Failure: $1 does not exist"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  grep -E "^$2=$3$" $1 &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: Key value pair($2=$3) does not exist in $1"
    cvalue=$(grep -E "^$2=" $1 2>/dev/null | awk -F= '{print $2}')
    if [ "R${cvalue}" != "R" ];then
      fct_echo_log "Failure: Existing Key value pair($2=${cvalue}) in $1"
    fi
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0

}
fct_CheckKeyValuePair()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local File Key Value
  local WaitTimer immediate_action i rc
  File=$(echo "$1" |jq '.File'|sed 's/"//g')
  if [ "R$File" = "R" ] || [ "$File" = "null" ];then
    fct_echo_log "Failure: File is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  Key=$(echo "$1" |jq '.Key'|sed 's/"//g')
  if [ "R$Key" = "R" ] || [ "$Key" = "null" ];then
    fct_echo_log "Failure: Key is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  Value=$(echo "$1" |jq '.Value'|sed 's/"//g')
  if [ "R$Value" = "R" ] || [ "$Value" = "null" ];then
    fct_echo_log "Failure: Value is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      fct_CheckKeyValuePair_SubFunc ${File} ${Key} ${Value}
      [ "R${DEBUG}" = "R1" ] && set +x ; return $?
  else
    rc=1
    DISABLELOG=1
    for (( i = 0; i < $WaitTimer ; i ++ ))
    do
      [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
      fct_CheckKeyValuePair_SubFunc ${File} ${Key} ${Value}
      if [ $? -ne 0 ];then
        sleep 1
      else
        rc=0
        DISABLELOG=0
        break
      fi
    
    done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc
}
fct_DeleteKeyValuePair()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local File Key dir
  File=$(echo "$1" |jq '.File'|sed 's/"//g')
  if [ "R$File" = "R" ] || [ "$File" = "null" ];then
    fct_echo_log "Failure: File is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  Key=$(echo "$1" |jq '.Key'|sed 's/"//g')
  if [ "R$Key" = "R" ] || [ "$Key" = "null" ];then
    fct_echo_log "Failure: Key is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  dir=$(dirname ${File})
  [ ! -d ${dir} ] && mkdir -p ${dir}
  [ ! -f ${File} ] &&  touch  ${File}
  
  sed -i "/^${Key}=/d" ${File}
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_CreateFile()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local File FileType  TargetFile dir
  File=$(echo "$1" |jq '.File'|sed 's/"//g')
  if [ "R$File" = "R" ] || [ "$File" = "null" ];then
    fct_echo_log "Failure: File is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  FileType=$(echo "$1" |jq '.FileType'|sed 's/"//g')
  if [ "R$FileType" = "R" ] || [ "$FileType" = "null" ];then
    fct_echo_log "Failure: FileType is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  if [ "$FileType" = "File" ];then
    dir=$(dirname ${File})
    [ ! -d ${dir} ] && mkdir -p ${dir}
    [ ! -f ${File} ] && touch ${File}
  elif [ "$FileType" = "Directory" ];then
    [ ! -d ${File} ] && mkdir -p ${File}
  elif [ "$FileType" = "SoftLink" ];then
    TargetFile=$(echo "$1" |jq '.TargetFile'|sed 's/"//g')
    if [ "R$TargetFile" = "R" ] || [ "$TargetFile" = "null" ];then
      fct_echo_log "Failure: TargetFile is not defined"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    rm -rf ${File}
    dir=$(dirname ${File})
    [ ! -d ${dir} ] && mkdir -p ${dir}
    ln -s ${TargetFile} ${File}
  else
    fct_echo_log "Failure: Unknow FileType (${FileType})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_DeleteFile()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local File
  File=$(echo "$1" |jq '.File'|sed 's/"//g')
  if [ "R$File" = "R" ] || [ "$File" = "null" ];then
    fct_echo_log "Failure: File is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  rm -rf ${File}
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_UpdateDBValue()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local DataModel DataPath DBValue cmd value
  DataModel=$(echo "$1" |jq '.DataModel'|sed 's/"//g')
  if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
    fct_echo_log "Failure: DataModel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataPath=$(echo "$1" |jq '.DataPath'|sed 's/"//g')
  if [ "R$DataPath" = "R" ] || [ "$DataPath" = "null" ];then
    fct_echo_log "Failure: DataPath is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   
  DBValue=$(echo "$1" |jq '.DBValue'|sed 's/"//g')
  if [ "R$DBValue" = "R" ] || [ "$DBValue" = "null" ];then
    fct_echo_log "Failure: DBValue is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   
 
  if [ "${DataModel}" = "TR098" ];then
    cmd=cfgcli
  elif [ "${DataModel}" = "TR181" ];then
    cmd=tr181
  else
    echo "Failure: Unknown DataModel(${DataModel})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  ${cmd} -s ${DataPath} ${DBValue}|grep "success!"
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: Update DB value(${DataPath})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}
fct_DBObjectOperation()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local DataObjectConfig
  DataObjectConfig=$(echo "$1" |jq '.DataObjectConfig'|sed 's/"//g')
  if [ "R$DataObjectConfig" = "R" ] || [ "$DataObjectConfig" = "null" ];then
    fct_echo_log "Failure: DataObjectConfig is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  fct_check_json_file ${DataObjectConfig}
  [ $? -ne 0 ] && [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  dmcli dm ${DataObjectConfig}
  [ "R${DEBUG}" = "R1" ] && set +x ; return $?
}

fct_SendMessage()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local Channel Persistence Message translatedmsg rc
  Channel=$(echo "$1" |jq '.Channel'|sed 's/"//g')
  if [ "R$Channel" = "R" ] || [ "$Channel" = "null" ];then
    fct_echo_log "Failure: Channel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  Persistence=$(echo "$1" |jq '.Persistence'|sed 's/"//g')
  if [ "R$Persistence" = "R" ] || [ "$Persistence" = "null" ];then
    fct_echo_log "Failure: Persistence is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  Message=$(echo "$1" |jq '.Message')
  if [ "$Message" = "null" ];then
    fct_echo_log "Failure: Message is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  fct_get_json $CONFIG .SysParams.MQTTListeningIPAddress MQTTIP
  fct_get_json $CONFIG .SysParams.MQTTListeningPort MQTTPORT
  
  if [ "R$Message" = "R" ] ;then
    if [ ${Persistence} -eq 1 ];then
      mosquitto_pub -n -h ${MQTTIP} -p ${MQTTPORT} -t ${Channel} -r 
      rc=$?
    else
      mosquitto_pub -n -h ${MQTTIP} -p ${MQTTPORT} -t ${Channel} 
      rc=$?
    fi  
  else
    Message=$(echo "$1" |jq '.Message'|sed 's/"/\\"/g')
    eval translatedmsg=\"$Message\"
    echo "$translatedmsg" >/tmp/$$msg
    if [ ${Persistence} -eq 1 ];then
      mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${Channel} -r -f /tmp/$$msg
      rc=$?
    else
      mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${Channel} -f /tmp/$$msg
      rc=$?
    fi  
    rm -rf /tmp/$$msg
  fi
 [ "R${DEBUG}" = "R1" ] && set +x ; return $rc

}
fct_CheckUCIValue_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: Item
  #P2: Value
  local list i
  list=$(uci get $1)
  for i in $list
  do
    if [ "$i" = "$2" ];then
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    fi
  done
  fct_echo_log "Failure: UCI value ($1, $2) is not found,existing value (${list}) "
  [ "R${DEBUG}" = "R1" ] && set +x ; return 1
}
fct_CheckUCIValue()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local Item Value
  local WaitTimer immediate_action i rc
  Item=$(echo "$1" |jq '.Item'|sed 's/"//g')
  if [ "R$Item" = "R" ] || [ "$Item" = "null" ];then
    fct_echo_log "Failure: Item is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  Value=$(echo "$1" |jq '.Value'|sed 's/"//g')
  if [ "R$Value" = "R" ] || [ "$Value" = "null" ];then
    fct_echo_log "Failure: Value is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      fct_CheckUCIValue_SubFunc ${Item} ${Value}
      [ "R${DEBUG}" = "R1" ] && set +x ; return $?
  else
    rc=1
    DISABLELOG=1
    for (( i = 0; i < $WaitTimer ; i ++ ))
    do
      [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
      fct_CheckUCIValue_SubFunc ${Item} ${Value}
      if [ $? -ne 0 ];then
        sleep 1
      else
        rc=0
        DISABLELOG=0
        break
      fi
    
    done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc
}

fct_WaitForProcessesReady()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local WaitTimer endless rc i
  endless=0
  rc=1
  
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ]|| [ "$WaitTimer" = "-1" ];then
    endless=1
  fi
  
  if [ ${endless} -eq 1 ];then
    while true
    do
      COLOR=N d 3|grep down &>/dev/null
      if [ $? -eq 0 ];then
        sleep 1
      else
        rc=0
        break
      fi
    done
  else
    DISABLELOG=1
    for (( i = 0; i < $WaitTimer ; i ++ ))
    do
      [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
      COLOR=N d 3|grep down &>/dev/null
      if [ $? -eq 0 ];then
        sleep 1
      else
        rc=0
        DISABLELOG=0
        break
      fi
    
    done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc
}

fct_WaitForOneProcessReady()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local Process WaitTimer endless rc i
  endless=0
  rc=1

  Process=$(echo "$1" |jq '.Process'|sed 's/"//g')
  if [ "R$Process" = "R" ] || [ "$Process" = "null" ];then
    fct_echo_log "Failure: Process is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ]|| [ "$WaitTimer" = "-1" ];then
    endless=1
  fi
  
  if [ ${endless} -eq 1 ];then
    while true
    do
      pidof ${Process}  &>/dev/null
      if [ $? -ne 0 ];then
        sleep 1
      else
        rc=0
        break
      fi
    done
  else
    DISABLELOG=1
    for (( i = 0; i < $WaitTimer ; i ++ ))
    do
      [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
      pidof ${Process}  &>/dev/null
      if [ $? -ne 0 ];then
        sleep 1
      else
        rc=0
        DISABLELOG=0
        break
      fi
    
    done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc
}
fct_convert_key()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i field converted_key
  converted_key=
  nbr=$(echo "$1" |awk -F. '{print NF}')
  for (( i = 1; i <= $nbr ; i ++ ))
  do
    #field=$(echo "$1" |awk  -v var=$i -F. '{print var}')
    field=$(echo "$1" |cut -d "." -f $i)
    first_char=$(echo "$field"|cut -c 1)
    [ "R${first_char}" = "R" ] && continue
    case ${first_char} in
    [0-9] )
      converted_key=${converted_key}.\"${field}\"
    ;;
     *   )
      converted_key=${converted_key}.${field}
    ;;
    esac 
    
  done
  echo ${converted_key}
}
fct_ModifyJsonValue()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local JsonFile Key ValueType Value rc converted_key old_value
  JsonFile=$(echo "$1" |jq '.JsonFile'|sed 's/"//g')
  if [ "R$JsonFile" = "R" ] || [ "$JsonFile" = "null" ];then
    fct_echo_log "Failure: JsonFile is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  if [ ! -f $JsonFile ];then
    fct_echo_log "Failure: $JsonFile does not exist"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  Key=$(echo "$1" |jq '.Key'|sed 's/"//g')
  if [ "R$Key" = "R" ] || [ "$Key" = "null" ];then
    fct_echo_log "Failure: Key is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  ValueType=$(echo "$1" |jq '.ValueType'|sed 's/"//g')
  if [ "R$ValueType" = "R" ] || [ "$ValueType" = "null" ];then
    fct_echo_log "Failure: ValueType is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  if [ "$ValueType" != "string" ] && [ "$ValueType" != "int" ] && [ "$ValueType" != "bool" ] && [ "$ValueType" != "array" ];then
    fct_echo_log "Failure: Wrong ValueType (${ValueType}) is defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  Value=$(echo "$1" |jq '.Value'|sed 's/"//g')
  if [ "R$Value" = "R" ] || [ "$Value" = "null" ];then
    fct_echo_log "Failure: Value is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  converted_key=$(fct_convert_key "$Key")
  old_value=$(jq ''${converted_key}''  ${JsonFile})
  if [ "${old_value}" = "null" ];then
    fct_echo_log "Failure: ${converted_key} does not exist in ${JsonFile}"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  if [ "$ValueType" = "string" ];then
    jq ''${converted_key}' = "'${Value}'"'  ${JsonFile} >/tmp/json$$.json
    rc=$?
  elif [ "$ValueType" = "array" ];then
    #Value=$(echo "${Value}"|sed "s/'/\\\"/g")
    Value=$(echo "${Value}"|sed "s/'/\"/g")
    jq ''${converted_key}' = '${Value}''    ${JsonFile} >/tmp/json$$.json
    rc=$?
  else
    jq ''${converted_key}' = '${Value}''    ${JsonFile} >/tmp/json$$.json
    rc=$?
  fi
  if [ $rc -eq 0 ];then
    mv /tmp/json$$.json ${JsonFile}
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  else
    rm -rf /tmp/json$$.json
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
}

fct_CheckAlarmPresence_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: Alarm ID
  type d &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: Command d is not existing"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  d 12 |grep "AlarmIdentifier = $1" &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: AlarmID($1) is not existing"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}
fct_CheckAlarmPresence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local AlarmID
  local WaitTimer immediate_action i rc
  AlarmID=$(echo "$1" |jq '.AlarmID'|sed 's/"//g')
  if [ "R$AlarmID" = "R" ] || [ "$AlarmID" = "null" ];then
    fct_echo_log "Failure: AlarmID is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      fct_CheckAlarmPresence_SubFunc ${AlarmID}  
      [ "R${DEBUG}" = "R1" ] && set +x ; return $?
  else
      rc=1
      DISABLELOG=1
      for (( i = 0; i < $WaitTimer ; i ++ ))
      do
        [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
        fct_CheckAlarmPresence_SubFunc ${AlarmID} 
        if [ $? -ne 0 ];then
          sleep 1
        else
          rc=0
          DISABLELOG=0
          break
        fi
      done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}
fct_CheckAlarmNotPresence_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: Alarm ID
  type d &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: Command d is not existing"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  d 12 |grep "AlarmIdentifier = $1" &>/dev/null
  if [ $? -eq 0 ];then
    fct_echo_log "Failure: AlarmID($1) is existing"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}
fct_CheckAlarmNotPresence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local AlarmID
  local WaitTimer immediate_action i rc
  AlarmID=$(echo "$1" |jq '.AlarmID'|sed 's/"//g')
  if [ "R$AlarmID" = "R" ] || [ "$AlarmID" = "null" ];then
    fct_echo_log "Failure: AlarmID is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      fct_CheckAlarmNotPresence_SubFunc ${AlarmID}  
      [ "R${DEBUG}" = "R1" ] && set +x ; return $?
  else
      rc=1
      DISABLELOG=1
      for (( i = 0; i < $WaitTimer ; i ++ ))
      do
        [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
        fct_CheckAlarmNotPresence_SubFunc ${AlarmID} 
        if [ $? -ne 0 ];then
          sleep 1
        else
          rc=0
          DISABLELOG=0
          break
        fi
      done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}

fct_CompareKeyValuePair()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local File1 File2 ComareType Key Value1  Value2
  File1=$(echo "$1" |jq '.File1'|sed 's/"//g')
  if [ "R$File1" = "R" ] || [ "$File1" = "null" ];then
    fct_echo_log "Failure: File1 is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  File2=$(echo "$1" |jq '.File2'|sed 's/"//g')
  if [ "R$File2" = "R" ] || [ "$File2" = "null" ];then
    fct_echo_log "Failure: File2 is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  ComareType=$(echo "$1" |jq '.ComareType'|sed 's/"//g')
  if [ "R$ComareType" = "R" ] || [ "$ComareType" = "null" ];then
    fct_echo_log "Failure: ComareType is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  if [ "${ComareType}" != "Equal" ] && [ "${ComareType}" != "NotEqual" ];then
    fct_echo_log "Failure: Wrong ComareType - ${ComareType}"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  Key=$(echo "$1" |jq '.Key'|sed 's/"//g')
  if [ "R$Key" = "R" ] || [ "$Key" = "null" ];then
    fct_echo_log "Failure: Key is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  if [ ! -f ${File1} ] && [ ! -f ${File2} ];then
    fct_echo_log "Info: ${File1} & ${File2} are not existing"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi  
  
  Value1=$(grep -E "^${Key}=" ${File1}|awk -F= '{print $2}')
  Value1=$(echo ${Value1})
  Value2=$(grep -E "^${Key}=" ${File2}|awk -F= '{print $2}')
  Value2=$(echo ${Value2})
  if [ "${ComareType}" = "Equal" ];then
    if [ "R${Value1}" = "R${Value2}" ];then
      fct_echo_log "Info: Same Value - ${Value1}"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    else 
      fct_echo_log "Failure: Value1 - ${Value1}, Value2 - ${Value2}"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  else
    if [ "R${Value1}" = "R${Value2}" ];then
      fct_echo_log "Failure: Same Value - ${Value1}"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    else 
      fct_echo_log "Info: Value1 - ${Value1}, Value2 - ${Value2}"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    fi
  fi
}
fct_BackupDBParameter_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1:cmd
  #P2: DataPath
  
  local value

  pidof cfgmgr &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: $1 is not running"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  $1 -g $2 2>/dev/null |grep " failed" &>/dev/null
  if [ $? -eq 0 ];then
      fct_echo_log "Warning: Failed to get $2"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  value=$($1 -g $2 2>/dev/null | awk -F= '{print $2}')

  dir=$(dirname ${DBBACKUPFILE})
  [ ! -d ${dir} ] && mkdir -p ${dir}
  [ ! -f ${DBBACKUPFILE} ] &&  touch  ${DBBACKUPFILE}
  
  grep -E "^$2=" ${DBBACKUPFILE} &>/dev/null
  if [ $? -eq 0 ];then
    sed -i "/^$2=/d" ${DBBACKUPFILE}
  fi
  echo "$2=${value}" >>${DBBACKUPFILE}  
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_BackupDBParameter()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local DataModel DataPath cmd rc
  DataModel=$(echo "$1" |jq '.DataModel'|sed 's/"//g')
  if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
    fct_echo_log "Failure: DataModel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataPath=$(echo "$1" |jq '.DataPath'|sed 's/"//g')
  if [ "R$DataPath" = "R" ] || [ "$DataPath" = "null" ];then
    fct_echo_log "Failure: DataPath is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   
 
  if [ "${DataModel}" = "TR098" ];then
    cmd=cfgcli
    DBBACKUPFILE=${DBBACKUPDIR}/ht_backup_tr098
  elif [ "${DataModel}" = "TR181" ];then
    cmd=tr181
    DBBACKUPFILE=${DBBACKUPDIR}/ht_backup_tr181
  else
    echo "Failure: Unknown DataModel(${DataModel})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  fct_BackupDBParameter_SubFunc ${cmd} ${DataPath} 
  rc=$?
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}

fct_RestoreDBParameter_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1:cmd
  #P2: DataPath
  
  local value
  if [ ! -f ${DBBACKUPFILE} ];then
      fct_echo_log "Failure: ${DBBACKUPFILE} does not exist"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  grep -E "^$2=" ${DBBACKUPFILE} &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: Failed to find $2 in ${DBBACKUPFILE}"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  value=$(grep -E "^$2=" ${DBBACKUPFILE} | awk -F= '{print $2}')

  pidof cfgmgr &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: $1 is not running"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  $1 -s $2 "${value}" | grep "success!"
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: Update $2 to ${value}"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}
fct_RestoreDBParameter()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local DataModel DataPath cmd rc
  DataModel=$(echo "$1" |jq '.DataModel'|sed 's/"//g')
  if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
    fct_echo_log "Failure: DataModel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataPath=$(echo "$1" |jq '.DataPath'|sed 's/"//g')
  if [ "R$DataPath" = "R" ] || [ "$DataPath" = "null" ];then
    fct_echo_log "Failure: DataPath is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   
 
  if [ "${DataModel}" = "TR098" ];then
    cmd=cfgcli
    DBBACKUPFILE=${DBBACKUPDIR}/ht_backup_tr098
  elif [ "${DataModel}" = "TR181" ];then
    cmd=tr181
    DBBACKUPFILE=${DBBACKUPDIR}/ht_backup_tr181
  else
    echo "Failure: Unknown DataModel(${DataModel})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  fct_RestoreDBParameter_SubFunc ${cmd} ${DataPath} 
  rc=$?
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}
fct_CheckMsg()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: Wait second
  #P2: 1-kill mosquitto_sub, 0- no kill
  local i found line match
  i=0
  found=0
  for (( i = 0; i < $1 ; i ++ ))
  do
    cat ${RCVMSG}_orig|jq . >${RCVMSG} 2>/dev/null
    match=1
    while read line
    do
#      echo $line''
      grep -F "$line" ${RCVMSG} &>/dev/null
      if [ $? -eq 0 ];then
        continue
      else
        match=0
        break
      fi
    done <<< "${INPUTMSG}"
    
    if [ $match -eq 1 ];then
      found=1
      break
    else
      sleep 1
    fi
  done

  [ $2 -eq 1 ] && killall -9 mosquitto_sub &>/dev/null
  if [ $found -eq 1 ];then
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  else
    fct_echo_log "Failure: Assigned message is not received"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
}
 
fct_WaitMessage()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local Channel WaitTimer DataModel DataPath cmd rc inputmsg 
  Channel=$(echo "$1" |jq '.Channel'|sed 's/"//g')
  if [ "R$Channel" = "R" ] || [ "$Channel" = "null" ];then
    fct_echo_log "Failure: Channel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    fct_echo_log "Failure: WaitTimer is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi 
  WaitLocation=$(echo "$1" |jq '.WaitLocation'|sed 's/"//g')
  if [ "R$WaitLocation" = "R" ] || [ "$WaitLocation" = "null" ];then
    fct_echo_log "Failure: WaitLocation is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi 
  if [ "${WaitLocation}" = "Controller" ]||[ "${WaitLocation}" = "Modem" ];then
    fct_get_json $CONFIG .SysParams.MQTTListeningIPAddress MQTTIP
    fct_get_json $CONFIG .SysParams.MQTTListeningPort MQTTPORT
#  if [ "${WaitLocation}" = "Controller" ];then
#      MQTTIP=169.254.250.1
#  elif [ "${WaitLocation}" = "Modem" ];then
#      MQTTIP=169.254.251.1
  else
    fct_echo_log "Failure: Wrong WaitLocation(${WaitLocation})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  
  INPUTMSG=$(echo "$1" |jq '.Message')
  if [ "R$INPUTMSG" = "R" ] || [ "$INPUTMSG" = "null" ];then
    inputmsg=0
  else
    inputmsg=1
  fi 
#  echo "${Message}" >${INPUTMSG}
  
  if [ ${inputmsg} -eq 1 ];then
    rm -rf ${RCVMSG}
    #mosquitto_sub -h ${MQTTIP} -p ${MQTTPORT} -W $(( ${WaitTimer} + 10 )) -t "${Channel}" |strings -n 1 |tee ${RCVMSG}_orig |fct_CheckMsg ${WaitTimer}
    (mosquitto_sub -h ${MQTTIP} -p ${MQTTPORT} -W ${WaitTimer} -t "${Channel}" |strings -n 1 > ${RCVMSG}_orig) &
    fct_CheckMsg ${WaitTimer} 1
    rc=$?
  else
    mosquitto_sub -h ${MQTTIP} -p ${MQTTPORT} -W ${WaitTimer}  -t "${Channel}" |jq . >>${TESTLOG}
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}

fct_CGIPost()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local CGIName PostData 
  CGIName=$(echo "$1" |jq '.CGIName'|sed 's/"//g')
  if [ "R$CGIName" = "R" ] || [ "$CGIName" = "null" ];then
    fct_echo_log "Failure: CGIName is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  PostData=$(echo "$1" |jq '.PostData'|sed 's/"//g')
  if [ "R$PostData" = "R" ] || [ "$PostData" = "null" ];then
    fct_echo_log "Failure: PostData is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi 
  curl --noproxy "*" -v -X POST -H "Content-Type: application/x-www-form-urlencoded" -d "${PostData}" ${WEBURL}/${CGIName}   >>${TESTLOG} 2>&1
  rc=$?
  echo >>${TESTLOG}
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}

fct_CGIGet()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local CGIName PostData INPUTMSG inputmsg
  CGIName=$(echo "$1" |jq '.CGIName'|sed 's/"//g')
  if [ "R$CGIName" = "R" ] || [ "$CGIName" = "null" ];then
    fct_echo_log "Failure: CGIName is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  INPUTMSG=$(echo "$1" |jq '.ExpectedResponse')
  if [ "R$INPUTMSG" = "R" ] || [ "$INPUTMSG" = "null" ];then
    inputmsg=0
  else
    inputmsg=1
  fi  
   
  if [ ${inputmsg} -eq 1 ];then
    rm -rf ${RCVMSG}
    curl --noproxy "*" -v -X GET -H "Content-Type: application/x-www-form-urlencoded" ${WEBURL}/${CGIName} -o ${RCVMSG}_orig  >>${TESTLOG} 2>&1
    rc=$?
    echo >>${TESTLOG}
    cat ${RCVMSG}_orig >>${TESTLOG}
    if [ $rc -eq 0 ];then
      fct_CheckMsg 1 0
      rc=$?
    fi
  else
    curl --noproxy "*" -v -X GET -H "Content-Type: application/x-www-form-urlencoded" ${WEBURL}/${CGIName}  >>${TESTLOG} 2>&1
    rc=$?
    echo >>${TESTLOG}
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}


fct_AddDBInstance_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: cmd
  #P2: DataPath
  #P3: key name to store instance id
  
  local value

  pidof cfgmgr &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: $1 is not running"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  

  value=$($1 add $2 2>/dev/null | grep -v " fail"|sed "s/$2//g"|awk -F. '{print $1}')
  if [ "R${value}" != "R" ];then
    dir=$(dirname ${INSTANCEIDFILE})
    [ ! -d ${dir} ] && mkdir -p ${dir}
    [ ! -f ${INSTANCEIDFILE} ] &&  touch  ${INSTANCEIDFILE}
    
    grep -E "^$3=" ${INSTANCEIDFILE} &>/dev/null
    if [ $? -eq 0 ];then
      sed -i "/^$3=/d" ${INSTANCEIDFILE}
    fi
    echo "$3=${value}" >>${INSTANCEIDFILE}  
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  else
    fct_echo_log "Failure: Add instance ($2) failure"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
}
fct_AddDBInstance()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local DataModel DataPath SavedInstanceID cmd rc
  DataModel=$(echo "$1" |jq '.DataModel'|sed 's/"//g')
  if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
    fct_echo_log "Failure: DataModel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataPath=$(echo "$1" |jq '.DataPath'|sed 's/"//g')
  if [ "R$DataPath" = "R" ] || [ "$DataPath" = "null" ];then
    fct_echo_log "Failure: DataPath is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   
 
  SavedInstanceID=$(echo "$1" |jq '.SavedInstanceID'|sed 's/"//g')
  if [ "R$SavedInstanceID" = "R" ] || [ "$SavedInstanceID" = "null" ];then
    fct_echo_log "Failure: SavedInstanceID is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   


  if [ "${DataModel}" = "TR098" ];then
    cmd=cfgcli
    INSTANCEIDFILE=${DBBACKUPDIR}/ht_iisid_tr098
  elif [ "${DataModel}" = "TR181" ];then
    cmd=tr181
    INSTANCEIDFILE=${DBBACKUPDIR}/ht_iisid_tr181
  else
    echo "Failure: Unknown DataModel(${DataModel})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  fct_AddDBInstance_SubFunc ${cmd} ${DataPath} ${SavedInstanceID}
  rc=$?
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}

fct_DeleteDBInstance_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: cmd
  #P2: DataPath
  #P3: 1-get instance id from file, 0-direct delete
  #P4: key name to store instance id
  
  local value datapath

  if [ $3 -eq 1 ];then
      if [ ! -f ${INSTANCEIDFILE} ];then
          fct_echo_log "Failure: ${INSTANCEIDFILE} does not exist"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
      grep -E "^$4=" ${INSTANCEIDFILE} &>/dev/null
      if [ $? -ne 0 ];then
        fct_echo_log "Failure: Failed to find $4 in ${INSTANCEIDFILE}"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
      value=$(grep -E "^$4=" ${INSTANCEIDFILE} | awk -F= '{print $2}')
      datapath="$2${value}."
  else
          datapath="$2"
  fi
  
  pidof cfgmgr &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: $1 is not running"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  $1 del ${datapath} | grep "success!"
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: Delete ${datapath}"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}
fct_DeleteDBInstance()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local DataModel DataPath SavedInstanceID cmd rc savediisid
  DataModel=$(echo "$1" |jq '.DataModel'|sed 's/"//g')
  if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
    fct_echo_log "Failure: DataModel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataPath=$(echo "$1" |jq '.DataPath'|sed 's/"//g')
  if [ "R$DataPath" = "R" ] || [ "$DataPath" = "null" ];then
    fct_echo_log "Failure: DataPath is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   
 
  SavedInstanceID=$(echo "$1" |jq '.SavedInstanceID'|sed 's/"//g')
  if [ "R$SavedInstanceID" = "R" ] || [ "$SavedInstanceID" = "null" ];then
    savediisid=0
  else
    savediisid=1
  fi   


  if [ "${DataModel}" = "TR098" ];then
    cmd=cfgcli
    INSTANCEIDFILE=${DBBACKUPDIR}/ht_iisid_tr098
  elif [ "${DataModel}" = "TR181" ];then
    cmd=tr181
    INSTANCEIDFILE=${DBBACKUPDIR}/ht_iisid_tr181
  else
    echo "Failure: Unknown DataModel(${DataModel})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  fct_DeleteDBInstance_SubFunc ${cmd} ${DataPath} ${savediisid} ${SavedInstanceID}
  rc=$?
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}


fct_CheckFileListPresence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local FileList File FileListSource line files 
  local WaitTimer immediate_action i j rc filelistok
  local nbr source
  
  nbr=$(echo "$1" |jq '.FileList|length')
  if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]||[ "$nbr" = "0" ];then
    fct_echo_log "Info: FileList is not defined"
    FileListSource=$(echo "$1" |jq '.FileListSource'|sed 's/"//g')
    if [ "R$FileListSource" = "R" ] || [ "$FileListSource" = "null" ];then
      fct_echo_log "Failure: FileListSource is not defined"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    files=$( bash -c "${FileListSource}" )
    source=FileListSource    
  else
    source=FileList
  fi
  
  immediate_action=0
  WaitTimer=$(echo "$1" |jq '.WaitTimer'|sed 's/"//g')
  if [ "R$WaitTimer" = "R" ] || [ "$WaitTimer" = "null" ];then
    immediate_action=1
  fi
  
  if [ ${immediate_action} -eq 1 ];then
      if [ "$source" = "FileList" ];then
          for (( i = 0 ; i < $nbr ; i ++ ))
          do
            File=$(echo "$1" |jq ".FileList[$i]"|sed 's/"//g')
            fct_CheckFilePresence_SubFunc "File" "${File}"
            if [ $? -ne 0 ];then
              [ "R${DEBUG}" = "R1" ] && set +x ; return 1
            fi
          done
      else
          for File in $files
          do
            File=$(echo $File |sed 's/"//g')
            fct_CheckFilePresence_SubFunc "File" "${File}"
            if [ $? -ne 0 ];then
              fct_CheckFilePresence_SubFunc "Directory" "${File}"
              if [ $? -ne 0 ];then
                [ "R${DEBUG}" = "R1" ] && set +x ; return 1
              fi
            fi
          done
      fi
  else
      rc=1
      DISABLELOG=1
      for (( i = 0; i < $WaitTimer ; i ++ ))
      do
        [ $i -eq $(( $WaitTimer - 1 )) ] && DISABLELOG=0
        filelistok=1
        
        if [ "$source" = "FileList" ];then
            for (( j = 0 ; j < $nbr ; j ++ ))
            do
              File=$(echo "$1" |jq ".FileList[$j]"|sed 's/"//g')
              fct_CheckFilePresence_SubFunc "File" "${File}"
              if [ $? -ne 0 ];then
                fct_CheckFilePresence_SubFunc "Directory" "${File}"
                if [ $? -ne 0 ];then
                  filelistok=0
                  break
                fi
              fi
            done
        else
          for File in $files
          do
            File=$(echo $File |sed 's/"//g')
            fct_CheckFilePresence_SubFunc "File" "${File}"
            if [ $? -ne 0 ];then
              fct_CheckFilePresence_SubFunc "Directory" "${File}"
              if [ $? -ne 0 ];then
                filelistok=0
                break
              fi
            fi
          done
        fi

        if [ ${filelistok} -eq 0 ];then
          sleep 1
        else
          rc=0
          DISABLELOG=0
          break
        fi
      done
  fi
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}

fct_UpdateToDInDB()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local DeltaMinute DataModel DataPath DBValue cmd  current updatedate
  local i rc
  DeltaMinute=$(echo "$1" |jq '.DeltaMinute'|sed 's/"//g')
  if [ "R$DeltaMinute" = "R" ] || [ "$DeltaMinute" = "null" ];then
    fct_echo_log "Failure: DeltaMinute is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataModel=$(echo "$1" |jq '.DataModel'|sed 's/"//g')
  if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
    fct_echo_log "Failure: DataModel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataPath=$(echo "$1" |jq '.DataPath'|sed 's/"//g')
  if [ "R$DataPath" = "R" ] || [ "$DataPath" = "null" ];then
    fct_echo_log "Failure: DataPath is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   
 
 
  if [ "${DataModel}" = "TR098" ];then
    cmd=cfgcli
  elif [ "${DataModel}" = "TR181" ];then
    cmd=tr181
  else
    echo "Failure: Unknown DataModel(${DataModel})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  current=$(date +"%s")
#  date --date="@$current" '+%H:%M'
  current=$(( $current + ${DeltaMinute}*60 ))
  updatedate=$(date --date="@$current" '+%H:%M')

  ${cmd} -s ${DataPath} ${updatedate}|grep "success!"
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: Update DB value(${DataPath} to ${updatedate})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}


fct_BackupDBObject_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1:cmd
  #P2: DataPath
  #P3: TR181 or TR098
  
  local value line k v n dir oid
  
  pidof cfgmgr &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: $1 is not running"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  $1 -G $2 2>/dev/null |grep " failed" &>/dev/null
  if [ $? -eq 0 ];then
      fct_echo_log "Warning: Failed to get $2"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  oid=$($1 -G $2 2>/dev/null   |head -n 1|awk '{print $2}'|awk -F= '{print $2}'|sed 's/,//g')

  dir=$(dirname ${DBBACKUPFILE})
  [ ! -d ${dir} ] && mkdir -p ${dir}
  [ ! -f ${DBBACKUPFILE}_${oid}.json ] &&  touch  ${DBBACKUPFILE}_${oid}.json
  
  cat >${DBBACKUPFILE}_${oid}.json <<EOF
{
    "DataObjectOperationList" : [
        {
            "SequenceNbr" : 1,
            "DataModel" : "$3",
            "DataObjectOperation" : "Update",
            "DataObjectPath" : "$2",
            "DataObject" : {
EOF


  value=$( $1 -G $2 2>/dev/null   |tail -n +3 )
  n=0
  while read line
  do
    [ $n -ne 0 ]&& echo "," >>${DBBACKUPFILE}_${oid}.json
    n=$(( $n + 1 ))
    k=$(echo $line | awk -F= '{print $1}')
    k=$(echo $k)
    v=$(echo $line | awk -F= '{print $2}')
    v=$(echo $v)
    echo -n "               \"$k\" : \"$v\"" >>${DBBACKUPFILE}_${oid}.json
    
  done <<<"$value"
  echo >>${DBBACKUPFILE}_${oid}.json
  cat >>${DBBACKUPFILE}_${oid}.json <<EOF
            }
         }
     ]
}
EOF
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_BackupDBObject()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local DataModel DataPath cmd rc
  DataModel=$(echo "$1" |jq '.DataModel'|sed 's/"//g')
  if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
    fct_echo_log "Failure: DataModel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataPath=$(echo "$1" |jq '.DataPath'|sed 's/"//g')
  if [ "R$DataPath" = "R" ] || [ "$DataPath" = "null" ];then
    fct_echo_log "Failure: DataPath is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   
 
  if [ "${DataModel}" = "TR098" ];then
    cmd=cfgcli
    DBBACKUPFILE=${DBBACKUPDIR}/ht_backup_object_tr098
  elif [ "${DataModel}" = "TR181" ];then
    cmd=tr181
    DBBACKUPFILE=${DBBACKUPDIR}/ht_backup_object_tr181
  else
    echo "Failure: Unknown DataModel(${DataModel})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  fct_BackupDBObject_SubFunc ${cmd} ${DataPath} ${DataModel}
  rc=$?
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}

fct_RestoreDBObject_SubFunc()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1:cmd
  #P2: DataPath
  
  local value oid
  pidof cfgmgr &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: $1 is not running"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  $1 -G $2 2>/dev/null |grep " failed" &>/dev/null
  if [ $? -eq 0 ];then
      fct_echo_log "Warning: Failed to get $2"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  oid=$($1 -G $2 2>/dev/null   |head -n 1|awk '{print $2}'|awk -F= '{print $2}'|sed 's/,//g')
  
  if [ ! -f ${DBBACKUPFILE}_${oid}.json ];then
      fct_echo_log "Failure: ${DBBACKUPFILE}_${oid}.json does not exist"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  dmcli dm ${DBBACKUPFILE}_${oid}.json
  [ "R${DEBUG}" = "R1" ] && set +x ; return $?
}
fct_RestoreDBObject()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local DataModel DataPath cmd rc
  DataModel=$(echo "$1" |jq '.DataModel'|sed 's/"//g')
  if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
    fct_echo_log "Failure: DataModel is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  DataPath=$(echo "$1" |jq '.DataPath'|sed 's/"//g')
  if [ "R$DataPath" = "R" ] || [ "$DataPath" = "null" ];then
    fct_echo_log "Failure: DataPath is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi   
 
  if [ "${DataModel}" = "TR098" ];then
    cmd=cfgcli
    DBBACKUPFILE=${DBBACKUPDIR}/ht_backup_object_tr098
  elif [ "${DataModel}" = "TR181" ];then
    cmd=tr181
    DBBACKUPFILE=${DBBACKUPDIR}/ht_backup_object_tr181
  else
    echo "Failure: Unknown DataModel(${DataModel})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  fct_RestoreDBObject_SubFunc ${cmd} ${DataPath} 
  rc=$?
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return $rc  
}

fct_AddElementToJsonArray()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local JsonFile Key ValueType Value rc converted_key old_value
  JsonFile=$(echo "$1" |jq '.JsonFile'|sed 's/"//g')
  if [ "R$JsonFile" = "R" ] || [ "$JsonFile" = "null" ];then
    fct_echo_log "Failure: JsonFile is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  if [ ! -f $JsonFile ];then
    fct_echo_log "Failure: $JsonFile does not exist"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  Key=$(echo "$1" |jq '.Key'|sed 's/"//g')
  if [ "R$Key" = "R" ] || [ "$Key" = "null" ];then
    fct_echo_log "Failure: Key is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  Value=$(echo "$1" |jq '.Value'|sed 's/"//g')
  if [ "R$Value" = "R" ] || [ "$Value" = "null" ];then
    fct_echo_log "Failure: Value is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  converted_key=$(fct_convert_key "$Key")
  old_value=$(jq ''${converted_key}''  ${JsonFile})
  if [ "${old_value}" = "null" ];then
    fct_echo_log "Failure: ${converted_key} does not exist in ${JsonFile}"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  Value=$(echo "${Value}"|sed "s/'/\"/g")
  #jq ''${converted_key}' = '${Value}''    ${JsonFile} >/tmp/json$$.json
#  jq ".t1[.t1|length] |= . + \"3\"" ./t
  jq "${converted_key}[${converted_key}|length] |= . + ${Value}" ${JsonFile} >/tmp/json$$.json
  rc=$?

  if [ $rc -eq 0 ];then
    mv /tmp/json$$.json ${JsonFile}
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  else
    rm -rf /tmp/json$$.json
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}


fct_DeleteLastElementFromJsonArray()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local JsonFile Key ValueType Value rc converted_key old_value
  JsonFile=$(echo "$1" |jq '.JsonFile'|sed 's/"//g')
  if [ "R$JsonFile" = "R" ] || [ "$JsonFile" = "null" ];then
    fct_echo_log "Failure: JsonFile is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  if [ ! -f $JsonFile ];then
    fct_echo_log "Failure: $JsonFile does not exist"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  Key=$(echo "$1" |jq '.Key'|sed 's/"//g')
  if [ "R$Key" = "R" ] || [ "$Key" = "null" ];then
    fct_echo_log "Failure: Key is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  converted_key=$(fct_convert_key "$Key")
  old_value=$(jq ''${converted_key}''  ${JsonFile})
  if [ "${old_value}" = "null" ];then
    fct_echo_log "Failure: ${converted_key} does not exist in ${JsonFile}"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  #jq "${converted_key}[${converted_key}|length] |= . + ${Value}" ${JsonFile} >/tmp/json$$.json
  jq "del(${converted_key}[${converted_key}|length-1])" ${JsonFile}  >/tmp/json$$.json
  rc=$?

  if [ $rc -eq 0 ];then
    mv /tmp/json$$.json ${JsonFile}
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  else
    rm -rf /tmp/json$$.json
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_Check_PCIE_Device_Presence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local e911 dev
  e911=$(cat /sys/class/gpio/gpio28/value)
  if [ ${e911} -eq 0 ];then
    fct_echo_log "Info: E911 call is ongoing, PCIE is disconnected!"
    lspci
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  else
    dev=$(lspci|grep "Airgo Networks"|wc -l)
    if [ $dev -eq 2 ];then
        [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    else
        lspci
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_Itf_Presense()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      ifconfig ${itf} &>/dev/null
      if [ $? -ne 0 ];then
        fct_echo_log "Failure: ${itf} does not exist"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        continue
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_Itf_UP()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      ifconfig ${itf}|grep "UP "  &>/dev/null
      if [ $? -ne 0 ];then
        fct_echo_log "Failure: ${itf} is down"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        continue
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_Check_IPv6_Presense()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf ip
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      ip=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|grep "fe80"|awk '{print $1}'|sed 's/\/.*$//')
      if [ "R${ip}" = "R" ];then
        ifconfig ${itf}
        fct_echo_log "Failure: ${itf} IPv6 address is missing"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        continue
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Ping_All_IPv6()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf ip ips
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      #ip=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|grep "fe80"|awk '{print $1}'|sed 's/\/.*$//')
      ips=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|awk '{print $1}'|sed 's/\/.*$//')
      if [ "R${ips}" = "R" ];then
        ifconfig ${itf}
        fct_echo_log "Failure: ${itf} IPv6 address is missing"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        for ip in ${ips}
        do
            echo "$ip" |grep -E "^fe80" &>/dev/null
            if [ $? -eq 0 ];then
              ping ${ip}%${itf} -c 1
              if [ $? -ne 0 ];then
                fct_echo_log "Failure: ${itf} IPv6 address ($ip) ping failed"
                [ "R${DEBUG}" = "R1" ] && set +x ; return 1
              fi
            else
              ping ${ip} -c 1
              if [ $? -ne 0 ];then
                fct_echo_log "Failure: ${itf} IPv6 address ($ip) ping failed"
                [ "R${DEBUG}" = "R1" ] && set +x ; return 1
              fi
            fi
        done
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Ping_All_Global_IPv6()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf ip ips
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      ips=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|grep "fe80"|awk '{print $1}'|sed 's/\/.*$//')
      #ips=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|awk '{print $1}'|sed 's/\/.*$//')
      if [ "R${ips}" = "R" ];then
        ifconfig ${itf}
        fct_echo_log "Failure: ${itf} IPv6 address is missing"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        for ip in ${ips}
        do
            ping ${ip}%${itf} -c 1
            if [ $? -ne 0 ];then
              fct_echo_log "Failure: ${itf} IPv6 address ($ip) ping failed"
              [ "R${DEBUG}" = "R1" ] && set +x ; return 1
            fi
        done
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_Itf_Speed()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf ip ips Speed speed
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i'].Itf'|sed 's/"//g')
      Speed=$(echo  "$1" |jq '.ItfList['$i'].Speed'|sed 's/"//g')
      speed=$(ethtool $itf 2>/dev/null|grep Speed|awk '{print $2}')
      if [ "$speed" != "${Speed}" ];then
        ethtool $itf
        fct_echo_log "Failure: ${itf} speed (${speed}) is different from config (${Speed})"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        continue
      fi 
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_Check_Itf_Duplex()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf ip ips Duplex duplex
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i'].Itf'|sed 's/"//g')
      Duplex=$(echo  "$1" |jq '.ItfList['$i'].Duplex'|sed 's/"//g')
      duplex=$(ethtool $itf 2>/dev/null|grep Duplex|awk '{print $2}')
      if [ "$duplex" != "${Duplex}" ];then
        ethtool $itf
        fct_echo_log "Failure: ${itf} duplex (${duplex}) is different from config (${Duplex})"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        continue
      fi 
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_Itf_Config()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local nbr i rc itfpath itf ip ips Duplex duplex
  nbr=$(echo  "$1" |jq '.ItfPathList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itfpath=$(echo  "$1" |jq '.ItfPathList['$i']'|sed 's/"//g')
      itf=$(cat ${CONFIG}|jq ${itfpath} |sed 's/"//g')
      if [ "R${itf}" = "R" ]||[ "${itf}" = "null" ];then
        fct_echo_log "Failure: Failed to get interface from ${CONFIG}${ItfPath}"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        ifconfig ${itf}|grep "UP " &>/dev/null
        if [ $? -ne 0 ];then
          ifconfig ${itf}
          fct_echo_log "Failure: ${itf} is down or not present"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
      fi
    done
  else
    fct_echo_log "Failure: ItfPathList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_Route_Presense()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #set -x
  local nbr i rc ippath itf ip  RouteType Route EgressItf  IPVersion cmd
  nbr=$(echo  "$1" |jq '.RouteList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      RouteType=$(echo  "$1" |jq '.RouteList['$i'].RouteType'|sed 's/"//g')
      if [ "R$RouteType" = "R" ] || [ "$RouteType" = "null" ];then
        fct_echo_log "Failure: .RouteList[$i].RouteType is not defined"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi

      IPVersion=$(echo  "$1" |jq '.RouteList['$i'].IPVersion'|sed 's/"//g')
      if [ "R$IPVersion" = "R" ] || [ "$IPVersion" = "null" ];then
        fct_echo_log "Failure: .RouteList[$i].IPVersion is not defined"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
      if [ "$IPVersion" = "4" ];then
        cmd=route
      elif  [ "$IPVersion" = "6" ];then
        #cmd="route -A inet6" 
        cmd="ip -6 route" 
      else
        fct_echo_log "Failure: .RouteList[$i].IPVersion is set to ${IPVersion} (4 or 6)"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi

      Route=$(echo  "$1" |jq '.RouteList['$i'].Route'|sed 's/"//g')
      if [ "R$Route" = "R" ] || [ "$Route" = "null" ];then
        fct_echo_log "Failure: .RouteList[$i].Route is not defined"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi

      if [ "$RouteType" = "Json" ];then
          ip=$(cat ${CONFIG}|jq ${Route} |sed 's/"//g')
          if [ "R${ip}" = "R" ]||[ "${ip}" = "null" ];then
            fct_echo_log "Failure: Failed to get interface from ${CONFIG}${Route}"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
          else
            ${cmd}|grep "^${ip} " &>/dev/null
            if [ $? -ne 0 ];then
              ${cmd}
              fct_echo_log "Failure: ${ip} is not found in route table"
              [ "R${DEBUG}" = "R1" ] && set +x ; return 1
            fi
            
            EgressItf=$(echo  "$1" |jq '.RouteList['$i'].EgressItf'|sed 's/"//g')
            if [ "R$EgressItf" != "R" ] && [ "$EgressItf" != "null" ];then
                if [ "$IPVersion" = "4" ];then
                  itf=$( ${cmd} |grep "^${ip} "|awk '{print $NF}')
                else
                  itf=$( ${cmd} |grep "^${ip} "|grep -o "dev .*"|awk '{print $2}')
                fi
                if [ "${itf}" != "${EgressItf}"  ];then
                  ${cmd}
                  fct_echo_log "Failure: ${ip} egress itf (${itf}) is not equal to ${EgressItf}"
                  [ "R${DEBUG}" = "R1" ] && set +x ; return 1
                fi
            fi


          fi
      elif [ "$RouteType" = "Exact" ];then
          ${cmd}|grep "^${Route} " &>/dev/null
          if [ $? -ne 0 ];then
            ${cmd}
            fct_echo_log "Failure: ${Route} is not found in route table"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
          fi
          EgressItf=$(echo  "$1" |jq '.RouteList['$i'].EgressItf'|sed 's/"//g')
          if [ "R$EgressItf" != "R" ] && [ "$EgressItf" != "null" ];then
              if [ "$IPVersion" = "4" ];then
                itf=$( ${cmd} |grep "^${Route} "|awk '{print $NF}')
              else
                itf=$( ${cmd} |grep "^${Route} "|grep -o "dev .*"|awk '{print $2}')
              fi
              if [ "${itf}" != "${EgressItf}"  ];then
                ${cmd}
                fct_echo_log "Failure: ${Route} egress itf (${itf}) is not equal to ${EgressItf}"
                [ "R${DEBUG}" = "R1" ] && set +x ; return 1
              fi
          fi
      else
          fct_echo_log "Failure: .RouteList[$i].RouteType is set to ${RouteType} "
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    done
  else
    fct_echo_log "Failure: RouteList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}


fct_Check_DNS_Resolution()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #set -x
  local nbr i rc ippath itf ip  URLType NameServer URLParameterPath URL url DBValue Route EgressItf  IPVersion cmd
  local DNS dns dnsnbr j success
  RC=0
  nbr=$(echo  "$1" |jq '.URLList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      URLType=$(echo  "$1" |jq '.URLList['$i'].URLType'|sed 's/"//g')
      if [ "R$URLType" = "R" ] || [ "$URLType" = "null" ];then
        fct_echo_log "Failure: .URLList[$i].URLType is not defined"
        RC=1 && continue
      fi

      NameServer=$(echo  "$1" |jq '.URLList['$i'].NameServer'|sed 's/"//g')
      if [ "R$NameServer" = "R" ] || [ "$NameServer" = "null" ];then
        #NameServer=
        DNS=( )
      else
        NameServerType=$(echo  "$1" |jq '.URLList['$i'].NameServerType'|sed 's/"//g')
        if [ "R$NameServerType" = "R" ] || [ "$NameServerType" = "null" ];then
          fct_echo_log "Failure: .URLList[$i].NameServerType is not defined"
          RC=1 && continue
        else
          if [ "$NameServerType" = "Server" ];then
            DNS=( $NameServer )
          elif [ "$NameServerType" = "File" ];then
          	if [ ! -f $NameServer ];then
          		fct_echo_log "Failure: File - $NameServer is missing"
          		RC=1 && continue
          	else
	            dns=$(cat /tmp/dyn.resolve | awk '{print $2}')
	            if [ "R${dns}" = "R" ] ;then
	            	fct_echo_log "Failure: No DNS server defined in File - $NameServer "
	            	RC=1 && continue
	            else
	              DNS=( $dns )
	            fi
            fi
          else
            fct_echo_log "Info: .URLList[$i].NameServerType is unknown"
            RC=1 && continue
          fi
        
        fi
      fi

      if [ "$URLType" = "DB" ];then
        URLParameterPath=$(echo  "$1" |jq '.URLList['$i'].URLParameterPath'|sed 's/"//g')
        if [ "R$URLParameterPath" = "R" ] || [ "$URLParameterPath" = "null" ];then
          fct_echo_log "Failure: .URLList[$i].URLParameterPath is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        fct_get_db $URLParameterPath DBValue
        #url=$(cfgcli -g $URLParameterPath 2>/dev/null|awk -F= '{print $2}')
        if [ "R$DBValue" = "R" ];then
            fct_echo_log "Failure: $URLParameterPath is not defined"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        else
	          dnsnbr=${#DNS[@]}
	          if [ $dnsnbr -eq 0 ];then
              nslookup $DBValue 2>&1 |grep -E "an't find|connection timed out" &>/dev/null
              if [ $? -eq 0 ];then
                nslookup $DBValue
                fct_echo_log "Failure:  Failed to resolve $DBValue"
                RC=1 && continue
              else
                fct_echo_log "Info:  Succeed to resolve $DBValue"
              fi
	          	
	          else
  	          success=0
	            for (( j = 0 ; j < $dnsnbr ; j ++ ))
	            do
                nslookup $DBValue ${DNS[j]}  2>&1 |grep -E "an't find|connection timed out" &>/dev/null
                if [ $? -eq 0 ];then
                  nslookup $DBValue ${DNS[j]}
                  fct_echo_log "Failure:  Failed to resolve $DBValue (NameServer=${DNS[j]})"
                else
                  fct_echo_log "Info:  Succeed to resolve $DBValue (NameServer=${DNS[j]})"
              	  success=1
                fi
              done
              if [ $success -eq 0 ];then
              	fct_echo_log "Failure:  Failed to resolve $DBValue (NameServer=${NameServer})"
              	RC=1 && continue
              fi
            fi

            #nslookup $DBValue $NameServer 2>&1 |grep -E "an't find|connection timed out" &>/dev/null
            #if [ $? -eq 0 ];then
            #  nslookup $DBValue $NameServer
            #  fct_echo_log "Failure:  Failed to resolve $DBValue (NameServer=${NameServer})"
            #  #[ "R${DEBUG}" = "R1" ] && set +x ; return 1
            #  RC=1 && continue
            #fi
        fi
        
      elif  [ "$URLType" = "Exact" ];then
        URL=$(echo  "$1" |jq '.URLList['$i'].URL'|sed 's/"//g')
        if [ "R$URL" = "R" ] || [ "$URL" = "null" ];then
          fct_echo_log "Failure: .URLList[$i].URL is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
	          dnsnbr=${#DNS[@]}
	          if [ $dnsnbr -eq 0 ];then
              nslookup $URL 2>&1 |grep -E "an't find|connection timed out" &>/dev/null
              if [ $? -eq 0 ];then
                nslookup $URL
                fct_echo_log "Failure:  Failed to resolve $URL"
                RC=1 && continue
              else
                fct_echo_log "Info:  Succeed to resolve $URL"
              fi
	          	
	          else
  	          success=0
	            for (( j = 0 ; j < $dnsnbr ; j ++ ))
	            do
                nslookup $URL ${DNS[j]}  2>&1 |grep -E "an't find|connection timed out" &>/dev/null
                if [ $? -eq 0 ];then
                  nslookup $URL ${DNS[j]}
                  fct_echo_log "Failure:  Failed to resolve $URL (NameServer=${DNS[j]})"
                else
                  fct_echo_log "Info:  Succeed to resolve $URL (NameServer=${DNS[j]})"
              	  success=1
                fi
              done
              if [ $success -eq 0 ];then
              	fct_echo_log "Failure:  Failed to resolve $URL (NameServer=${NameServer})"
              	RC=1 && continue
              fi
            fi



        #nslookup $URL $NameServer 2>&1 |grep -E "an't find|connection timed out"  &>/dev/null
        #if [ $? -eq 0 ];then
        #  nslookup $URL $NameServer
        #  fct_echo_log "Failure:  Failed to resolve $URL (NameServer=${NameServer})"
        #  #[ "R${DEBUG}" = "R1" ] && set +x ; return 1
        #  RC=1 && continue
        #fi

      else
        fct_echo_log "Failure: .URLList[$i].URLType is set to ${URLType} (DB or Exact)"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi

    done
  else
    fct_echo_log "Failure: URLList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  #[ "R${DEBUG}" = "R1" ] && set +x ; return 0
  [ "R${DEBUG}" = "R1" ] && set +x ; return $RC
}

fct_Check_File_Presence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local nbr i rc file itf ip 
  nbr=$(echo  "$1" |jq '.FileList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      file=$(echo  "$1" |jq '.FileList['$i']'|sed 's/"//g')
      ls $file &>/dev/null
      if [ $? -ne 0 ];then
        fct_echo_log "Failure: ${file} is missing"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        if [ ! -s $file ];then
          ls -l $file
          fct_echo_log "Failure: ${file} size is zero"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_Check_Open_file_Nbr()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local MaxOpenFileNbr processes process rc fds
  MaxOpenFileNbr=$(echo "$1" |jq '.MaxOpenFileNbr'|sed 's/"//g')
  if [ "R$MaxOpenFileNbr" = "R" ] || [ "$MaxOpenFileNbr" = "null" ];then
    fct_echo_log "Failure: MaxOpenFileNbr is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  processes=$(ls /proc/[0-9]* -d)
  for process in ${processes}
  do
    fds=$( ls -1 ${process}/fd |wc -l )
    if [ $fds -gt $MaxOpenFileNbr ];then
      ls -l ${process}/fd
      fct_echo_log "Failure: ${process} opens too many files (${fds})"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  done
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_check_one_ri_item()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: ri item
  local value
  ri_host get $1 &>/dev/null
  if [ $? -eq 0 ];then
    value=$(ri_host get $1|awk '{print $2}')
    value=$(echo $value)
    if [ "R${value}" = "R" ];then
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    else
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    fi
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_Check_RI_Item()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc item itf ip 
  nbr=$(echo  "$1" |jq '.RIItemList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      item=$(echo  "$1" |jq '.RIItemList['$i']'|sed 's/"//g')
      fct_check_one_ri_item $item
      if [ $? -ne 0 ];then
        fct_echo_log "Failure: ${item} is missing"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_Nokia_Processes()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  COLOR=N d 3 |grep ":down" &>/dev/null
  if [ $? -eq 0 ];then
    d 3
    fct_echo_log "Failure: Process in down state"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_Check_Individual_Process()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local nbr i rc process itf ip 
  nbr=$(echo  "$1" |jq '.ProcessList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      process=$(echo  "$1" |jq '.ProcessList['$i']'|sed 's/"//g')
      pidof $process &>/dev/null
      if [ $? -ne 0 ];then
        fct_echo_log "Failure: Process ${process} is down"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_Check_Mount_Point()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local nbr i rc mp  
  nbr=$(echo  "$1" |jq '.MountPointList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      mp=$(echo  "$1" |jq '.MountPointList['$i']'|sed 's/"//g')
      grep " ${mp} "  /proc/mounts &>/dev/null
      if [ $? -ne 0 ];then
        fct_echo_log "Failure:  ${mp} is not mounted"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_check_one_partition()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: dir name
  #P2: threshold
  local per free
  per=$(df $1 2>/dev/null|grep "$1"|awk '{print $5}'|sed 's/%//g')
  if [ "R${per}" = "R" ];then
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  if [ $per -ge $2 ];then
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_Partition_Utilization()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local nbr i rc Partition   UtilizationThreshold
  nbr=$(echo  "$1" |jq '.PartitionList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      Partition=$(echo  "$1" |jq '.PartitionList['$i'].Partition'|sed 's/"//g')
      UtilizationThreshold=$(echo  "$1" |jq '.PartitionList['$i'].UtilizationThreshold'|sed 's/"//g')
      fct_check_one_partition ${Partition}  ${UtilizationThreshold}
      if [ $? -ne 0 ];then
        df ${Partition}
        fct_echo_log "Failure:  ${Partition} utilization is greater than ${UtilizationThreshold}"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_SW_Version_Consistence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local csw part msw
  if [ ! -f /etc/SWVersion ];then
    fct_echo_log "Failure: /etc/SWVersion does not exist"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  csw=$(cat /etc/SWVersion)
  echo >/tmp/diag_tmp
  d 65 /Device/Modem/State/SWM 1 1 >/tmp/diag_tmp
  part=$(grep ActiveModemPartitionGroup /tmp/diag_tmp|awk '{print $2}'|sed -e 's/"//g' -e 's/,//g')
  if [ "R${part}" = "R" ];then
    fct_echo_log "Failure: Can not get modem software version"
    rm -rf /tmp/diag_tmp
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    msw=$(grep PartitionGroup${part}ModemImageVersion /tmp/diag_tmp|awk '{print $2}'|sed -e 's/"//g' -e 's/,//g')
  fi
  if [ "$csw" != "${msw}" ];then
    fct_echo_log "Failure: Controller SW ($csw) is not equal to modem SW($msw)"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_Check_CfgMgr_Hung()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #set -x
  local cpid i 
  pidof cfgmgr &>/dev/null
  if [ $? -eq 0 ];then
    cfgcli -G InternetGatewayDevice.  &>/dev/null  &
    cpid=$!
    for (( i = 0; i < 50 ; i ++ ))
    do
      ps -p ${cpid} &>/dev/null
      if [ $? -eq 0 ];then
      	usleep 100000
      else
      	break
      fi
    done
    ps -p ${cpid} &>/dev/null
    if [ $? -eq 0 ];then
    	kill -9 ${cpid}
    	fct_echo_log "Failure: CfgMgr process is hung "
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  else
    fct_echo_log "Failure: CfgMgr process is down "
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_CONNTRACK_Table_Nbr()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local MaxRulePercent processes process rc fds max current per
  MaxRulePercent=$(echo "$1" |jq '.MaxRulePercent'|sed 's/"//g')
  if [ "R$MaxRulePercent" = "R" ] || [ "$MaxRulePercent" = "null" ];then
    fct_echo_log "Failure: MaxRulePercent is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  max=$(cat /proc/sys/net/nf_conntrack_max)
  current=$(cat /proc/net/nf_conntrack|wc -l)
  per=$(( $current * 100 / $max ))
  if [ $per -ge ${MaxRulePercent} ];then
    fct_echo_log "Failure: Current table ($current), Max($max)"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_Check_Itf_MTU()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf ip ips MTU mtu
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i'].Itf'|sed 's/"//g')
      MTU=$(echo  "$1" |jq '.ItfList['$i'].MTU'|sed 's/"//g')
      mtu=$(ifconfig $itf |grep MTU|awk -F: '{print $2}'|awk '{print $1}')
      if [ "$mtu" != "${MTU}" ];then
        ifconfig $itf
        fct_echo_log "Failure: ${itf} mtu (${mtu}) is different from config (${MTU})"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi 
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_Alarm_Presence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local lines
  lines=$(d 12|grep -v "Alarm Status (12)"|wc -l)
  if [ $lines -gt 0 ];then
    d 12
    fct_echo_log "Failure: Alarm exists"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_CPU_Utilization()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local CPULoadThreshold cpu
  CPULoadThreshold=$(echo "$1" |jq '.CPULoadThreshold'|sed 's/"//g')
  if [ "R$CPULoadThreshold" = "R" ] || [ "$CPULoadThreshold" = "null" ];then
    fct_echo_log "Failure: CPULoadThreshold is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  cpu=$(cat /proc/loadavg |awk '{print $2}'|awk -F. '{print $1}')
  if [ $cpu -gt ${CPULoadThreshold} ];then
    top -b -d 1 -n 1
    fct_echo_log "Failure: CPU load(${cpu}) > ${CPULoadThreshold} "
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_Memory_Utilization()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #set -x
  local MemoryLoadThreshold free total per
  MemoryLoadThreshold=$(echo "$1" |jq '.MemoryLoadThreshold'|sed 's/"//g')
  if [ "R$MemoryLoadThreshold" = "R" ] || [ "$MemoryLoadThreshold" = "null" ];then
    fct_echo_log "Failure: MemoryLoadThreshold is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  free=$(cat /proc/meminfo |grep MemFree|awk '{print $2}')
  total=$(cat /proc/meminfo |grep MemTotal|awk '{print $2}')
  per=$(( ($total - $free) * 100 / ${total} ))
  if [ $per -gt ${MemoryLoadThreshold} ];then
    top -b -d 1 -n 1
    free
    d 4
    fct_echo_log "Failure:Free momory(${free}), Total memory (${total}), Threshold (${MemoryLoadThreshold}) "
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_Check_Bridge_Itf()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local Bridge nbr i rc itf
  Bridge=$(echo "$1" |jq '.Bridge'|sed 's/"//g')
  if [ "R$Bridge" = "R" ] || [ "$Bridge" = "null" ];then
    fct_echo_log "Failure: Bridge is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      brctl show ${Bridge} |grep ${itf} &>/dev/null
      if [ $? -ne 0 ];then
        brctl show ${Bridge}
        fct_echo_log "Failure: ${itf} is not added to bridge (${Bridge})"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi 
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
fct_get_db()
{
  #P1: db data path
  #P2: Variant
  #P3: data model (TR098 or TR181)
  local cpid i value cmd
  if [ $# -eq 3 ];then
    if [ "$3" = "TR098" ];then
      cmd=cfgcli
    elif [ "$3" = "TR181" ];then
      cmd=tr181
    else
      eval ${2}=
      return
    fi
  else
    cmd=cfgcli
  fi
 
  pidof cfgmgr &>/dev/null
  if [ $? -eq 0 ];then
    echo >/tmp/diag_tmp
    ${cmd} -g $1  2>/dev/null >/tmp/diag_tmp &
    cpid=$!
    for (( i = 0; i < 50 ; i ++ ))
    do
      ps -p ${cpid} &>/dev/null
      if [ $? -eq 0 ];then
      	usleep 100000
      else
      	break
      fi
    done
    ps -p ${cpid} &>/dev/null
    if [ $? -eq 0 ];then
    	kill -9 ${cpid}
    fi
    value=$(cat /tmp/diag_tmp |awk -F= '{print $2}')
    eval ${2}=$value
  else
    eval ${2}=
  fi
  rm -rf /tmp/diag_tmp
}
fct_Ping_Itf_IPv4()
{
  [ "R${DEBUG}" = "R1" ] && set -x   
  local IPSource nbr i rc itf IP
  #set -x
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i'].Itf'|sed 's/"//g')
      IPSource=$(echo "$1" |jq '.ItfList['$i'].IPSource'|sed 's/"//g')
      if [ "$IPSource" != "R" ] && [ "$IPSource" != "null" ];then
          fct_get_db ${IPSource} ITFIP
          if [ "R$ITFIP" = "R" ];then
            fct_echo_log "Failure: No IPv4 defined in DB (${itf},${IPSource})"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
          else
            ping ${ITFIP} -c 1 
            if [ $? -ne 0 ];then
              fct_echo_log "Failure: Ping failure (${itf},${IPSource},${ITFIP} )"
              [ "R${DEBUG}" = "R1" ] && set +x ; return 1
            fi
          fi
      else
        IP=$(echo "$1" |jq '.ItfList['$i'].IP'|sed 's/"//g')
        if [ "$IP" != "R" ] && [ "$IP" != "null" ];then
            ping ${IP} -c 1 
            if [ $? -ne 0 ];then
              fct_echo_log "Failure: Ping failure (${itf},${IP} )"
              [ "R${DEBUG}" = "R1" ] && set +x ; return 1
            fi
        else
          fct_echo_log "Failure: No IPSource & IP are defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
      fi

    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_File_Executable()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local nbr i rc file itf ip 
  nbr=$(echo  "$1" |jq '.FileList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      file=$(echo  "$1" |jq '.FileList['$i']'|sed 's/"//g')
      if [ ! -x $file ];then
        fct_echo_log "Failure: ${file} is  not executable or missing"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_UBOOT_ENV()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local UBOOTENV MatchCondition Value value nbr i rc 
  nbr=$(echo  "$1" |jq '.UBOOTENVList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
        UBOOTENV=$(echo  "$1" |jq '.UBOOTENVList['$i'].UBOOTENV'|sed 's/"//g')
        if [ "R$UBOOTENV" = "R" ] || [ "$UBOOTENV" = "null" ];then
          fct_echo_log "Failure: UBOOTENV is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        MatchCondition=$(echo "$1" |jq '.UBOOTENVList['$i'].MatchCondition'|sed 's/"//g')
        if [ "R$MatchCondition" = "R" ] || [ "$MatchCondition" = "null" ];then
          fct_echo_log "Failure: MatchCondition is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        
        Value=$(echo "$1" |jq '.UBOOTENVList['$i'].Value'|sed 's/"//g')
        if [ "R$Value" = "R" ] || [ "$Value" = "null" ];then
          fct_echo_log "Failure: Value is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        value=$(fw_printenv ${UBOOTENV} 2>/dev/null|awk -F= '{print $2}')
        if [ "${MatchCondition}" = "Equal" ];then
          if [ "$Value" != "$value" ];then
            fct_echo_log "Failure: UBoot env ${UBOOTENV}(${value}) is not equal to ${Value}"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
          fi
        elif [ "${MatchCondition}" = "NotEqual" ];then
          if [ "$Value" = "$value" ];then
            fct_echo_log "Failure: UBoot env ${UBOOTENV}(${value}) is equal to ${Value}"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
          fi
        else
          fct_echo_log "Failure: Wrong MatchCondition defined (${MatchCondition})"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi

    done
  else
    fct_echo_log "Failure: UBOOTENVList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_UBIFS_MAX_Erase_Counter()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local EraseCounterThreshold nbr i rc itf ec
  EraseCounterThreshold=$(echo "$1" |jq '.EraseCounterThreshold'|sed 's/"//g')
  if [ "R$EraseCounterThreshold" = "R" ] || [ "$EraseCounterThreshold" = "null" ];then
    fct_echo_log "Failure: EraseCounterThreshold is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  for i in `ls -d /sys/devices/virtual/ubi/* 2>/dev/null`
  do
    [ ! -f ${i}/max_ec ] && continue
    ec=$(cat ${i}/max_ec)
    if [ $ec -gt ${EraseCounterThreshold} ];then
      d 60
      fct_echo_log "Failure: ${i} max erase counter (${ec}) > ${EraseCounterThreshold})"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  done
  
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_Modem_SBL_Version_Consistence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local current_version  sbl_version check
  if [ ! -f /usr/bin/SBL_Upgrade ];then
    fct_echo_log "Failure: /usr/bin/SBL_Upgrade is missing"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  #sblfile=$(strings /usr/bin/SBL_Upgrade | grep OEM_IMAGE_VERSION_STRING | head -n 1)
  #if [ ! -f ${sblfile} ];then
  #  fct_echo_log "Failure: ${sblfile} is missing"
  #  [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  #fi
  
  current_version=$(strings /dev/mtd0 | grep QC_IMAGE_VERSION_STRING=BOOT.SBL | awk -F= '{print $2}')
  if [ "R${current_version}" = "R" ];then
    fct_echo_log "Failure: Fail to get version from SBL partition (/dev/mtd0)"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  sbl_version=$(strings /usr/bin/SBL_Upgrade | grep QC_IMAGE_VERSION_STRING | head -n 1 | awk -F= '{print $2}')
  if [ "R${sbl_version}" = "R" ];then
    fct_echo_log "Failure: Fail to get version from SBL file (/usr/bin/SBL_Upgrade)"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  if [ "${current_version}" != "${sbl_version}" ];then
    fct_echo_log "Failure: SBL in partition (${current_version}) is not same as SBL_Upgrade file (${sbl_version})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}


fct_Check_LAN_Itf_Consistence()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local UBOOTENV MatchCondition Value value nbr i rc  eth
  nbr=$(echo  "$1" |jq '.LanItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
        LanItf=$(echo  "$1" |jq '.LanItfList['$i'].LanItf'|sed 's/"//g')
        if [ "R$LanItf" = "R" ] || [ "$LanItf" = "null" ];then
          fct_echo_log "Failure: LanItf is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        EthItf=$(echo "$1" |jq '.LanItfList['$i'].EthItf'|sed 's/"//g')
        if [ "R$EthItf" = "R" ] || [ "$EthItf" = "null" ];then
          fct_echo_log "Failure: EthItf is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        eth=$(ipqtest ethernet ${LanItf} |grep "Settings for "|awk '{print $3}'|sed 's/://g')
        if [ "${eth}" != "${EthItf}" ];then
            fct_echo_log "Failure:  ${LanItf}(${eth}) is not equal to ${EthItf}"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi

    done
  else
    fct_echo_log "Failure: LanItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_File_Content()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local File MatchCondition Value value nbr i rc 
  nbr=$(echo  "$1" |jq '.FileList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
        File=$(echo  "$1" |jq '.FileList['$i'].File'|sed 's/"//g')
        if [ "R$File" = "R" ] || [ "$File" = "null" ];then
          fct_echo_log "Failure: File is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        MatchCondition=$(echo "$1" |jq '.FileList['$i'].MatchCondition'|sed 's/"//g')
        if [ "R$MatchCondition" = "R" ] || [ "$MatchCondition" = "null" ];then
          fct_echo_log "Failure: MatchCondition is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        
        Value=$(echo "$1" |jq '.FileList['$i'].Value'|sed 's/"//g')
        if [ "R$Value" = "R" ] || [ "$Value" = "null" ];then
          fct_echo_log "Failure: Value is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi

        grep "${Value}" ${File} &>/dev/null
        rc=$?        
        if [ "${MatchCondition}" = "Contain" ];then
          if [ $rc -ne 0 ];then
            fct_echo_log "Failure: File ${File} does not contain (${Value}"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
          fi
        elif [ "${MatchCondition}" = "NotContain" ];then
          if [ $rc -eq 0 ];then
            grep "${Value}" ${File}
            fct_echo_log "Failure: File ${File} contain (${Value}"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
          fi
        else
          fct_echo_log "Failure: Wrong MatchCondition defined (${MatchCondition})"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi

    done
  else
    fct_echo_log "Failure: FileList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Run_Command()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local Command MatchCondition Value value nbr i rc  eth
  nbr=$(echo  "$1" |jq '.CommandList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
        Command=$(echo  "$1" |jq '.CommandList['$i']'|sed 's/"//g')
        if [ "R$Command" = "R" ] || [ "$Command" = "null" ];then
          fct_echo_log "Failure: Command is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        ${Command}
        if [ $? -ne 0 ];then 
            fct_echo_log "Failure:  Fail to run command (${Command})"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
    done
  else
    fct_echo_log "Failure: CommandList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_DB_Parameter()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local DBParameter Value value nbr i rc  DBValue DataModel Condition
  nbr=$(echo  "$1" |jq '.DBParameterList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
        DBParameter=$(echo  "$1" |jq '.DBParameterList['$i'].DBParameter'|sed 's/"//g')
        if [ "R$DBParameter" = "R" ] || [ "$DBParameter" = "null" ];then
          fct_echo_log "Failure: DBParameter is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        DataModel=$(echo  "$1" |jq '.DBParameterList['$i'].DataModel'|sed 's/"//g')
        if [ "R$DataModel" = "R" ] || [ "$DataModel" = "null" ];then
          fct_echo_log "Failure: DataModel is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        Condition=$(echo  "$1" |jq '.DBParameterList['$i'].Condition'|sed 's/"//g')
        if [ "R$Condition" = "R" ] || [ "$Condition" = "null" ];then
          fct_echo_log "Failure: Condition is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi


        Value=$(echo "$1" |jq '.DBParameterList['$i'].Value'|sed 's/"//g')
        if [ "$Value" = "null" ];then
          fct_echo_log "Failure: Value is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        
        pidof cfgmgr &>/dev/null
        if [ $? -eq 0 ];then
          fct_get_db $DBParameter DBValue $DataModel
            if [ "$Condition" = "Equal" ];then
              if [ "R${DBValue}" != "R${Value}" ];then
                  fct_echo_log "Failure: $DBParameter (${DBValue}) is not equal to ${Value}"
                  [ "R${DEBUG}" = "R1" ] && set +x ; return 1
              fi
            elif [ "$Condition" = "NotEqual" ];then
              if [ "R${DBValue}" = "R${Value}" ];then
                  fct_echo_log "Failure: $DBParameter (${DBValue}) is equal to ${Value}"
                  [ "R${DEBUG}" = "R1" ] && set +x ; return 1
              fi
            else
              fct_echo_log "Failure: Wrong Condition defined (${Condition})"
              [ "R${DEBUG}" = "R1" ] && set +x ; return 1
            fi
        else
          fct_echo_log "Failure: cfgmgr is not running"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
    done
  else
    fct_echo_log "Failure: DBParameterList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}


fct_Ping()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc ippath itf ip  Target Value TargetType EgressItf  IPVersion cmd WaitTimer
  nbr=$(echo  "$1" |jq '.TargetList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      Target=$(echo  "$1" |jq '.TargetList['$i'].Target'|sed 's/"//g')
      if [ "R$Target" = "R" ] || [ "$Target" = "null" ];then
        fct_echo_log "Failure: .TargetList[$i].Target is not defined"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi

      TargetType=$(echo  "$1" |jq '.TargetList['$i'].TargetType'|sed 's/"//g')
      if [ "R$TargetType" = "R" ] || [ "$TargetType" = "null" ];then
        fct_echo_log "Failure: .TargetList[$i].TargetType is not defined"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
      
      if [ "${TargetType}" = "DB" ];then
          fct_get_db ${Target} Value
          if [ "R$Value" = "R" ];then
            fct_echo_log "Failure: No target defined in DB (${Target})"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
          else
            Target=${Value}
          fi
       fi
 

      WaitTimer=$(echo  "$1" |jq '.TargetList['$i'].WaitTimer'|sed 's/"//g')
      if [ "R$WaitTimer" != "R" ] && [ "$WaitTimer" != "null" ];then
        WaitTimer="-W ${WaitTimer}"
      else
        WaitTimer=
      fi


      EgressItf=$(echo  "$1" |jq '.TargetList['$i'].EgressItf'|sed 's/"//g')
      if [ "R$EgressItf" != "R" ] && [ "$EgressItf" != "null" ];then
          ping -I ${EgressItf} -c 1 ${WaitTimer} ${Target} 
          if [ $? -ne 0 ];then
            fct_echo_log "Failure: Ping failure (${EgressItf},${Target} )"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
          fi
      else
          ping -c 1 ${WaitTimer} ${Target} 
          if [ $? -ne 0 ];then
            fct_echo_log "Failure: Ping failure (${Target} )"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
          fi
      fi
    done
  else
    fct_echo_log "Failure: TargetList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}