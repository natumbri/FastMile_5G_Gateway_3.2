#!/bin/bash
#This script is called by pcd to :
#   Updated ACS/XMPP/NWCC config & enable SSH in debug load after factory reset
#   Clean APN IP6 addresses in each reboot

LOGFILE=/tmp/init_script.log
CONFIG=/etc/hb/HB_Config.json
WEBCONF=/webs/config/lighttpd.conf

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}

fct_check_ri_item()
{
  #P1: ri item
  local value
  ri_host get $1 &>/dev/null
  if [ $? -eq 0 ];then
    value=$(ri_host get $1|awk '{print $2}')
    value=$(echo $value)
    if [ "R${value}" = "R" ];then
      return 1
    else
      return 0
    fi
  else
    return 1
  fi
  
}

fct_show_ri()
{
  local value
  ri_host get $1 &>/dev/null
  if [ $? -eq 0 ];then
    value=$(ri_host get $1|awk '{print $2}')
    eval $1=$value
    return 0
  else
    return 1
  fi
}
fct_get_db_object()
{
  #P1: object path
  #P2: options -optional
  local value options
  
  fct_echo "Info: Get $1"
  
  options=$(echo $2)
  
  #wait for process ready
  fct_wait_for_cfgmgr_ready  
  
  #wait for socket ready
  while true
  do
    cfgcli ${options} -G $1  |grep "socket isnot ready" &>/dev/null
    if [ $? -eq 0 ];then
      sleep 1
    else
      break
    fi
  done
   
  #Get object 
  cfgcli ${options} -G $1  |grep -v "failed, please check the uri"
#  while true
#  do
#    value=$(cfgcli ${options} -G $1  |grep -v "failed, please check the uri")
#    if [ "R${value}" = "R" ];then
#       sleep 1
#    else
#      while read line
#      do
#        echo  "$line"
#      done <<< "${value}"    
#      #echo $value
#      break
#    fi
#  done
  
}  
fct_get_db_parameter()
{
  #P1: parameter path
  #P2: Variable
  #P3: options -optional
  local value options
  fct_echo "Info: Get $1"
  
  options=$(echo $3)
  
  local parameter=$(echo $1 |awk -F. '{print $NF}')
  local object=$(echo $1 |sed "s/${parameter}$//g")
  if [ "R${parameter}" = "R" ] || [ "R${object}" = "R" ] ;then
    fct_echo "Failure: $1 is incorrect"
    return 1
  fi

  fct_get_db_object ${object} "--no-stl" | grep -E " ${parameter} " &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo "Failure: $1 does not exist in data model"
    return 2
  fi
  
  fct_wait_for_cfgmgr_ready    
  #wait for socket ready
  while true
  do
    cfgcli ${options} -g $1  |grep "socket isnot ready" &>/dev/null
    if [ $? -eq 0 ];then
      sleep 1
    else
      break
    fi
  done 

  #get parameter
  while true
  do
    #value=$(cfgcli ${options} -g $1   |grep -v " failed"| awk -F = '{print $NF}')
    value=$(cfgcli ${options} -g $1   |grep -v " failed")
    if [ "R${value}" = "R" ];then
       sleep 1
    else
      value=$(echo $value | awk -F = '{print $NF}')
      eval ${2}=${value}
      fct_echo "Info: Get $1 - ${value}"
      break
    fi
  done     
  return 0
}  

fct_set_db_parameter()
{
  #P1: parameter path
  #P2: parameter value
  #p3: options -optional
  local value options
  fct_echo "Info: Set $1 to $2"
  
  options=$(echo $3)
  
  fct_wait_for_cfgmgr_ready    
  #wait for socket ready
  while true
  do
    cfgcli -g $1 --no-stl |grep "socket isnot ready" &>/dev/null
    if [ $? -eq 0 ];then
      sleep 1
    else
      break
    fi
  done 

  #set parameter
  while true
  do
    value=$(cfgcli $options -s $1 "$2"  |grep -v " failed")
    if [ "R${value}" = "R" ];then
       sleep 1
    else
      fct_echo "Info: Set $1 to $2 - Done"
      break
    fi
  done     
}  

fct_enable_ssh()
{
  EnableSSHInDebugLoad=$(cat ${CONFIG}|jq .DiagMgntParams.EnableSSHInDebugLoad|sed 's/"//g')
  EnableSSHInDebugLoad=$(echo ${EnableSSHInDebugLoad})
  if [ "R${EnableSSHInDebugLoad}" = "R" ] || [ "${EnableSSHInDebugLoad}" = "null" ];then
    fct_echo "Info: EnableSSHInDebugLoad is not defined, skip processing"
    return
  else
    fct_echo "Info: EnableSSHInDebugLoad is ${EnableSSHInDebugLoad}"
  fi
  if [ "${EnableSSHInDebugLoad}" = "true" ];then
    #local value=$(cfgcli -g InternetGatewayDevice.X_ALU-COM_LanAccessCfg.SshDisabled |grep -v " failed" | awk -F = '{print $NF}')
    fct_get_db_parameter InternetGatewayDevice.X_ALU-COM_LanAccessCfg.SshDisabled  SshDisabled
    if [ "$SshDisabled" = "true" ];then
      fct_echo "Info: Enable ssh now"
      #cfgcli -s InternetGatewayDevice.X_ALU-COM_LanAccessCfg.SshDisabled false
      fct_set_db_parameter InternetGatewayDevice.X_ALU-COM_LanAccessCfg.SshDisabled false
    fi
  fi
}
fct_update_acs_url_backup()
{
  fct_echo Update ACS URL : Starting!
  local nbr i opid url
  
  nbr=$(cat  ${CONFIG} |jq '.SysParams.DebugLoadACSURLList|length')
  if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
    fct_echo "Info: No DebugLoadACSURLList is provisioned"
    fct_echo Update ACS URL : Done!
    return
  fi
  
  fct_show_ri OperatorID
  if [ $? -ne 0 ];then
    fct_echo "Info: Fail to get RI OperatorID"
    fct_echo Update ACS URL : Done!
    return
  fi
  OperatorID=$(echo ${OperatorID})
  if [ "R${OperatorID}" = "R" ];then
    fct_echo "Info: RI OperatorID is empty"
    fct_echo Update ACS URL : Done!
    return
  else
    fct_echo "Info: OPID is ${OperatorID}"
  fi
  
  for (( i = 0 ; i < $nbr ; i ++ ))
  do
      opid=$(cat  ${CONFIG} |jq ".SysParams.DebugLoadACSURLList[$i].OPID"|sed 's/"//g')
      opid=$(echo ${opid})
      if [ "R$opid" = "R" ] || [ "$opid" = "null" ];then
        continue
      fi
      
      if [ "${opid}" = "${OperatorID}" ];then
        url=$(cat  ${CONFIG} |jq ".SysParams.DebugLoadACSURLList[$i].URL"|sed 's/"//g')
        url=$(echo ${url})
        if [ "R$url" = "R" ] || [ "$opid" = "url" ];then
          fct_echo "Info: ACS URL in json is not provisioned"
          break
        fi
        fct_echo "Info: Update ACS URL to ${url}"
        #cfgcli -s InternetGatewayDevice.ManagementServer.URL url --no-rts
        fct_set_db_parameter InternetGatewayDevice.ManagementServer.URL "${url}" --no-rts
        break
      else
        continue
      fi
  done
  
  fct_echo Update ACS URL : Done!
}
fct_update_db_parameter()
{
  #P1: Source parameter of data path  
  #P2: Dest parameter of data path
  
  DBVALUE=
  #value=$(cfgcli -g $1 |grep -v " failed" | awk -F = '{print $NF}')
  fct_get_db_parameter $1 DBVALUE
  if [ "R${DBVALUE}" != "R" ];then
    fct_echo "Info: Update $2 to ${DBVALUE}"
    #cfgcli -s $2 "${DBVALUE}"
    fct_set_db_parameter $2  "${DBVALUE}"
    return 0
  fi
  return 1
  
}  
fct_update_acs_xmpp_parameters()
{
  fct_echo Update ACS XMPP Parameters : Starting!
  
  #ACS config
  fct_update_db_parameter InternetGatewayDevice.ManagementServer.X_ALU-COM_StagingACSURL InternetGatewayDevice.ManagementServer.URL
  if [ $? -eq 0 ];then
    fct_update_db_parameter InternetGatewayDevice.ManagementServer.X_ALU-COM_StagingPeriodicInformInterval InternetGatewayDevice.ManagementServer.PeriodicInformInterval
  fi
  
  #XMPP config
  #cfgcli -g InternetGatewayDevice.XMPP.Connection.1.Domain |grep  " failed" &>/dev/null
  fct_get_db_parameter InternetGatewayDevice.XMPP.Connection.1.Domain Domain
  if [ $? -eq 0 ];then
    fct_update_db_parameter InternetGatewayDevice.ManagementServer.X_ALU-COM_StagingXmppDomain InternetGatewayDevice.XMPP.Connection.1.Domain
  fi

  #NWCC related config
  fct_update_db_parameter InternetGatewayDevice.ManagementServer.X_ALU-COM_StagingNWCCL1Server InternetGatewayDevice.X_ALU-COM_NWCC.L1Server.URL
  fct_update_db_parameter InternetGatewayDevice.ManagementServer.X_ALU-COM_StagingNWCCL2Server InternetGatewayDevice.X_ALU-COM_NWCC.L2Server.URL
  fct_update_db_parameter InternetGatewayDevice.ManagementServer.X_ALU-COM_StagingNWCCRemoteMobileAccess InternetGatewayDevice.X_ALU-COM_NWCC.RemoteMobileAccess.URL
    
  fct_echo Update ACS XMPP Parameters : Done!
}

fct_wait_for_cfgmgr_ready()
{
  while true
  do
    pidof cfgmgr &>/dev/null
    if [ $? -eq 0 ];then
#      fct_echo "Info: CfgMgr is ready"
      break
    else
      sleep 1
    fi
  done
}
fct_check_factory_reset()
{
  local factoryreset
  factoryreset=$(/bin/d 65 /Device/Controller/State/Boot 1 10 |grep FactoryReset|awk -F: '{print $2}')
  factoryreset=$(echo ${factoryreset})
  if [ "R${factoryreset}" = "R" ];then
    fct_echo "Info: Failed to get factory reset status"
    return 1
  fi
  fct_echo "Info: Get factory reset status (${factoryreset})"
  if [ "${factoryreset}" = "true" ];then
    return 0
  else
    return 1
  fi
}
fct_clean_APN_ip6()
{
    local apns apn_id ip6
    #apns=$(cfgcli -G InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular. -f -S --no-stl |grep "\[AccessPoint." |awk -F. '{print $2}' )
    apns=$(fct_get_db_object InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular. "-f -S --no-stl" |grep "\[AccessPoint." |awk -F. '{print $2}' )
    while read apn_id
    do
      #ip6=$(cfgcli -g InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.AccessPoint.${apn_id}.X_ALU-COM_IPAddressV6 |grep -v " failed" | awk -F = '{print $NF}')
      fct_get_db_parameter InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.AccessPoint.${apn_id}.X_ALU-COM_IPAddressV6 IPAddressV6  "--no-stl"
      IPAddressV6=$(echo $IPAddressV6)
       fct_echo "Info: InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.AccessPoint.${apn_id}.X_ALU-COM_IPAddressV6 (${IPAddressV6})"
       if [ "R${IPAddressV6}" != "R" ];then
         fct_echo "Info: Clear InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.AccessPoint.${apn_id}.X_ALU-COM_IPAddressV6"
         #cfgcli -f -s InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.AccessPoint.${apn_id}.X_ALU-COM_IPAddressV6 "" --no-rts
         fct_set_db_parameter InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.AccessPoint.${apn_id}.X_ALU-COM_IPAddressV6 "" "-f --no-rts"
       fi
    done <<< "${apns}"
}  
fct_get_json_no_exit()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
    fct_echo "Failure : Failed to get $2 from $1, exit!"
    eval ${3}=
  fi
  eval ${3}=${value}
}
fct_compare_value()
{
  #P1: float a
  #P2: float b
  #Return 1, a>b
  #Return 0, a=b
  #Return 2, a<b
  local AAA aaa BBB bbb
  if [ "$1" = "$2" ];then
    return 0
  fi
  
  AAA=$(echo $1 |awk -F. '{print $1}')
  aaa=$(echo $1 |awk -F. '{print $2}')
  [ "R${aaa}" = "R" ] && aaa=0
  BBB=$(echo $2 |awk -F. '{print $1}')
  bbb=$(echo $2 |awk -F. '{print $2}')
  [ "R${bbb}" = "R" ] && bbb=0
  
  if [ $AAA -gt $BBB ];then
     return 1
  elif [ $AAA -lt $BBB ];then
    return 2
  else
    if [ $aaa -gt $bbb ];then
       return 1
    elif [ $aaa -lt $bbb ];then
      return 2
    else
      return 0
    fi
  fi
}
fct_run_data_migration_translate_tool()
{
  #P1 : source json
  #P2 : target json
  fct_echo Run Data Migration Translate Tool : Starting!
  TRANSLATE=translate
  [ ! -f $1 ] && {
    fct_echo "Info: $1 does not exist"
    return
  }
  [ ! -f $2 ] && {
    fct_echo "Info: $2 does not exist"
    return
  }
  
  type ${TRANSLATE} &>/dev/null
  if [ $? -ne 0 ] ;then
    fct_echo "Info: ${TRANSLATE} does not exist"
    return
  fi

  fct_get_json_no_exit ${CONFIG} ".SysParams.DataMigration.RunTranslationTool" RunTranslationTool
  if [ "R${RunTranslationTool}" = "R" ]||[ "${RunTranslationTool}" = "null" ]||[ "${RunTranslationTool}" = "false" ];then
    fct_echo "Info : RunTranslationTool is not defined or set to false, return!"
    return
  fi

  if [ "${RunTranslationTool}" = "true" ];then
      local s_md5=$(md5sum $1 |awk '{print $1}')
      local t_md5=$(md5sum $2 |awk '{print $1}')
      if [ "${s_md5}" != "${t_md5}" ];then
        fct_echo "Info: $2 is already translated, no need to translate it again"
        return
      fi
	  if [ -d /lib32 ];then
      	[ ! -f /lib32/libc.so ] && {
      	  fct_echo "Info: /lib32/libc.so does not exist"
      	  return
      	}
      	rm -rf /tmp/ldd
      	ln -s /lib32/libc.so /tmp/ldd
      	LDD=/tmp/ldd
      else
      	LDD=ldd
  	  fi
      ${LDD} $(which cfgmgr) 2>/dev/null |grep libdm.so &>/dev/null
      [ $? -ne 0 ] && {
        fct_echo "Info: cfgmgr does not support shared data migration library"
        return
      }
      [ -f /tmp/ldd ] && rm -rf /tmp/ldd &>/dev/null
      
      #For TMO case ( 2003 -> 2101), libdm.so is ready, run tool to translate json if set in json
      fct_echo "Info: Run ${TRANSLATE} to translate $2"
      rm -rf /tmp/DataMigration.json
      ${TRANSLATE} $2 /tmp/DataMigration.json
      if [ -f /tmp/DataMigration.json ];then
        fct_echo "Info: Succeed to translate $2" 
        mv $2 $2.old
        cp -f /tmp/DataMigration.json $2
        chmod 600 $2
        rm -rf /tmp/DataMigration.json
        fsync $2
      else
        fct_echo "Failure: ${TRANSLATE} does not generate output file"
      fi
  fi
  fct_echo Run Data Migration Translate Tool : Done!  
}
fct_check_data_migration_config()
{
  fct_echo Check Data Migration Config : Starting!
  local targetdir
  fct_get_json_no_exit ${CONFIG} ".SysParams.DataMigration.SourceConfigurationFile" SourceConfigurationFile
  if [ "R${SourceConfigurationFile}" = "R" ]||[ "${SourceConfigurationFile}" = "null" ];then
    fct_echo "Warning : SourceConfigurationFile is not defined, return!"
    fct_echo Check Data Migration Config  : Done!
    return
  fi
  fct_get_json_no_exit ${CONFIG} ".SysParams.DataMigration.TargetConfigurationFile" TargetConfigurationFile
  if [ "R${TargetConfigurationFile}" = "R" ]||[ "${TargetConfigurationFile}" = "null" ];then
    fct_echo "Warning : TargetConfigurationFile is not defined, return!"
    fct_echo Check Data Migration Config  : Done!
    return
  fi
  
  if [ ! -f ${SourceConfigurationFile} ];then
    fct_echo "Warning : ${SourceConfigurationFile} is not existing, return!"
    fct_echo Check Data Migration Config  : Done!
    return
  fi
  
  targetdir=$(dirname  ${TargetConfigurationFile})
  [ ! -d ${targetdir} ] && mkdir -p ${targetdir}

  if [ ! -f  ${TargetConfigurationFile} ];then
    fct_echo "Warning : ${TargetConfigurationFile} is not existing, return!"
    fct_echo Check Data Migration Config  : Done!
    return
  else
    fct_get_json_no_exit ${SourceConfigurationFile} ".DataMigrationFileVersion" SourceDataMigrationFileVersion
    if [ "R${SourceDataMigrationFileVersion}" = "R" ]||[ "${SourceDataMigrationFileVersion}" = "null" ];then
      fct_echo "Warning : SourceDataMigrationFileVersion is not defined, return!"
      fct_echo Check Data Migration Config  : Done!
      return
    fi
    
    fct_get_json_no_exit ${TargetConfigurationFile} ".DataMigrationFileVersion" TargetDataMigrationFileVersion
    if [ "R${TargetDataMigrationFileVersion}" = "R" ]||[ "${TargetDataMigrationFileVersion}" = "null" ];then
      fct_echo "Warning : TargetDataMigrationFileVersion is not defined, return!"
      fct_echo "Info : Copy ${SourceConfigurationFile} to ${TargetConfigurationFile}!"
      rm -rf ${TargetConfigurationFile}
      cp ${SourceConfigurationFile} ${TargetConfigurationFile}
      fct_echo Check Data Migration Config  : Done!
      return
    fi
    
    fct_echo "Info : SourceDataMigrationFileVersion(${SourceDataMigrationFileVersion}), TargetDataMigrationFileVersion(${TargetDataMigrationFileVersion})!"
    fct_compare_value ${SourceDataMigrationFileVersion} ${TargetDataMigrationFileVersion}
    local returncode=$?
    if [ ${returncode} -eq 0 ];then
      fct_run_data_migration_translate_tool ${SourceConfigurationFile} ${TargetConfigurationFile}
    fi
  fi
  
  fct_echo Check Data Migration Config : Done!
}
fct_clean_controller_apn_state()
{
  fct_echo Clean Controller APN State : Starting!
  local nbr values indexlist svlist index service 
  fct_get_json_no_exit ${CONFIG} ".CPParams.ModemLoopbackIP" MQTTListeningIPAddress
  fct_get_json_no_exit ${CONFIG} ".SysParams.MQTTListeningPort" MQTTListeningPort
  if [ "R${MQTTListeningIPAddress}" = "R" ]|| [ "R${MQTTListeningPort}" = "R" ];then
  	fct_echo "Warning: MQTT is not "
    return
  fi
  if [ "${MQTTListeningIPAddress}" = "null" ]|| [ "${MQTTListeningPort}" = "null" ];then
    return
  fi
  mosquitto_sub -h ${MQTTListeningIPAddress} -p ${MQTTListeningPort}  -t "/Device/Modem/State/Cellular/AccessPoint/#" -W 1 |jq . >/tmp/mqtt$$
  nbr=$(grep '"ServiceType"' /tmp/mqtt$$ |wc -l)
  if [ $nbr -eq 0 ];then
    rm -rf /tmp/mqtt$$
    fct_echo "Info: No APN state found"
    return
  fi
  values=$(grep '"Index"' /tmp/mqtt$$ |awk '{print $2}'|sed 's/,//g')
  indexlist=( ${values} )
  values=$(grep '"ServiceType"' /tmp/mqtt$$ |awk '{print $2}'|sed 's/,//g')
  svlist=( ${values} )
  for (( i = 0; i < ${nbr} ; i ++ ))  
  do
    fct_echo "Info: APN Index (${indexlist[i]}), Service Type (${svlist[i]})"
    echo ${svlist[i]} |grep "VOICE" &>/dev/null
    if [ $? -eq 0 ];then
      continue
    else
      fct_echo "Info: Clean APN Index (${indexlist[i]}), Service Type (${svlist[i]})"
      mosquitto_pub -h ${MQTTListeningIPAddress} -p ${MQTTListeningPort} -t /Device/Modem/State/Cellular/AccessPoint/${indexlist[i]} -n -r
    fi
  done
  
  rm -rf /tmp/mqtt$$
  fct_echo Clean Controller APN State : Done!
}  
fct_get_own_role()
{
  ROLE=
  fct_get_json_no_exit /etc/hb/HB_Config.json ".SysParams.AllInOne" AllInOne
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
################main##################
exec 1>>${LOGFILE} 2>&1
if [ -f /rom/etc/debug_load ];then
#  fct_wait_for_cfgmgr_ready
  fct_enable_ssh
  fct_check_factory_reset
  if [ $? -eq 0 ];then
    fct_update_acs_xmpp_parameters
  fi
else
  fct_echo "Info: This is release load, no update on DB parameters!"
fi
#fct_wait_for_cfgmgr_ready
fct_clean_APN_ip6
fct_check_data_migration_config
fct_get_own_role
[ "$ROLE" = "CONTROLLER" ] && fct_clean_controller_apn_state
exit 0
