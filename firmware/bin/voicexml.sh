#!/bin/bash
#This script searches the right voice xml file and publishes it to modem.
# P1:Voice Profile ID  -->Optional

#Note: This script is called in these cases:
# 1. VoiceMgr startup - call "voicexml.sh".
# 2. VoiceMgr id callback - call "voicexml.sh $id".
# 3. SWMgr  - call "voicexml.sh $id LDF.xml".
# 4. SWMgr  - call "voicexml.sh LDF.xml".

LOGFILE=/tmp/init_script.log
CONF=/etc/hb/HB_Config.json
MSGFILE=/etc/hb/MSG.json

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  #echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/voicexml.log
  echo "$(basename $0)[${date} ${uptime}] : ${*}" 
}
fct_get_json()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  #if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
  #  echo "Failure : Failed to get $2 from $1, exit!"
  #  exit 1
  #fi
  eval ${3}="\${value}"
}
fct_pub_msg()
{
  #P1: Channel
  #P2: msg File
  #P3: 0-Not persistence, 1-Persistence
  if [ $3 -eq 1 ];then
    mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t $1 -r -f $2
  else
    mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t $1 -f $2
  fi
}
fct_pub_voice_xml_msg()
{
  #P1: MSG in MSGFILE
  #P2: Sub-MSG in MSGFILE
  #P3: MSG content in file 
  
  local channel persistence msg translatedmsg MessageSender
  if [ ! -f ${MSGFILE} ];then
    fct_echo "Warning: ${MSGFILE} does not exist!"
    return
  fi

  fct_get_json $CONF .SysParams.MQTTListeningIPAddress MQTTIP
  fct_get_json $CONF .SysParams.MQTTListeningPort MQTTPORT

  
  channel=$(cat ${MSGFILE}|jq .${1}.Channel|sed 's/"//g')
  persistence=$(cat ${MSGFILE}|jq .${1}.Persistence|sed 's/"//g')
#  MessageSender=$3
#  msg=$(cat ${MSGFILE}|jq .${1}.Messages.${2}|sed 's/"/\\"/g')
#  eval translatedmsg=\"$msg\"
#  translatedmsg=$(echo "${translatedmsg}"|sed "s/\"Content\": {}/${Content}/")

  if [ "R${channel}" != "R" ]&&[ "R${persistence}" != "R" ];then
    if [ ${persistence} -eq 1 ];then
      mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${channel} -r -f $3
    else
      mosquitto_pub -h ${MQTTIP} -p ${MQTTPORT} -t ${channel} -f $3
    fi  
  else
    fct_echo "Warning: Failed to get MSG definition($1,$2)!"
  fi
}
fct_extract_xml_file()
{
  #p1: Source xml file
  #p2: Target xml file
  #p3: OPID
  echo '<?xml version="1.0" encoding="UTF-8"?>'>$2
  sed -n "/<$3>/,/<\/$3>/p" $1 >>$2
  local lines=$(cat $2|wc -l)
  if [ $lines -eq 1 ];then
    fct_echo "Failure: No XML found,exit!"
    exit 1
  fi
}

#######################main########################
exec 1>>${LOGFILE} 2>&1
DOWNLOADEDFILEPATH=/configs/download
INTEGRATEDFILEPATH=/etc/voice

#DOWNLOADEDVOICEXMLFILE=/configs/download/voice.xml
#INTEGRATEDVOICEXMLFILE=/etc/voice/voice.xml
#TMPXMLFILE=/tmp/voice.xml

#if [ -f ${DOWNLOADEDVOICEXMLFILE} ];then
#  VOICEXMLFILE=${DOWNLOADEDVOICEXMLFILE}
#else
#  if [ -f ${INTEGRATEDVOICEXMLFILE} ];then
#    VOICEXMLFILE=${INTEGRATEDVOICEXMLFILE}
#  else
#    fct_echo "Failure: ${DOWNLOADEDVOICEXMLFILE} & ${INTEGRATEDVOICEXMLFILE} do not exit,exit!"
#    exit
#  fi
#fi

ri_host get OperatorID &>/dev/null
if [ $? -ne 0 ];then
  fct_echo "Failure: No OPID defined,exit!"
  exit 1
fi

OPID=$(ri_host get OperatorID|awk '{print $2}')
if [ "R${OPID}" = "R" ];then
  fct_echo "Failure: No OPID defined,exit!"
  exit 1
fi

#Device.Services.VoiceService.{i}.VoiceProfile.{i}.X_ALU-COM_XML_Applied
#InternetGatewayDevice.Services.VoiceService.{i}.VoiceProfile.{i}.X_ALU-COM_XML_Applied
#<X_ALU-COM_XML_Applied ml="64" rw="RW" t="string" v=""/>

#dbid=
#pidof cfgmgr &>/dev/null
#if [ $? -eq 0 ];then
#  dbid=$(cfgcli -g InternetGatewayDevice.Services.VoiceService.1.VoiceProfile.1.X_ALU-COM_XML_Applied 2>/dev/null |awk -F= '{print $2}')
#fi


VOICEXMLFILE=
id=
if [ $# -ne 0 ];then
  echo "$*"|awk '{print $NF}'|grep -E "\.xml$" &>/dev/null
  if [ $? -eq 0 ];then
    callfromswm=1
  else
    callfromswm=0
  fi
  
  if [ ${callfromswm} -eq 0 ];then
      id=$1
  else
      #Called from SWMgr
      pidof cfgmgr &>/dev/null
      if [ $? -eq 0 ];then
          #cfgmgr is running
          dbid=$(cfgcli -g InternetGatewayDevice.Services.VoiceService.1.VoiceProfile.1.X_ALU-COM_XML_Applied 2>/dev/null |awk -F= '{print $2}')
          if [ "R${dbid}" != "R" ];then
              id=${dbid}
          else
              #No id defined in db
              [ $# -gt 1 ] && id=$1
          fi
      else
          #cfgmgr is not running
          [ $# -gt 1 ] && id=$1
      fi
  fi
else
  pidof cfgmgr &>/dev/null
  if [ $? -eq 0 ];then
    id=$(cfgcli -g InternetGatewayDevice.Services.VoiceService.1.VoiceProfile.1.X_ALU-COM_XML_Applied 2>/dev/null |awk -F= '{print $2}')
  fi
fi

[ "R${id}" != "R" ] && [ "R${VOICEXMLFILE}" = "R" ] && [ -f ${DOWNLOADEDFILEPATH}/${OPID}_${id}_voice.xml ] && VOICEXMLFILE=${DOWNLOADEDFILEPATH}/${OPID}_${id}_voice.xml
[ "R${id}" != "R" ] && [ "R${VOICEXMLFILE}" = "R" ] && [ -f ${INTEGRATEDFILEPATH}/${OPID}_${id}_voice.xml ] && VOICEXMLFILE=${INTEGRATEDFILEPATH}/${OPID}_${id}_voice.xml
[ "R${VOICEXMLFILE}" = "R" ] && [ -f ${DOWNLOADEDFILEPATH}/${OPID}_voice.xml ] && VOICEXMLFILE=${DOWNLOADEDFILEPATH}/${OPID}_voice.xml
[ "R${VOICEXMLFILE}" = "R" ] && [ -f ${INTEGRATEDFILEPATH}/${OPID}_voice.xml ] && VOICEXMLFILE=${INTEGRATEDFILEPATH}/${OPID}_voice.xml
[ "R${VOICEXMLFILE}" = "R" ] && [ -f ${DOWNLOADEDFILEPATH}/voice.xml ] && VOICEXMLFILE=${DOWNLOADEDFILEPATH}/voice.xml
[ "R${VOICEXMLFILE}" = "R" ] && [ -f ${INTEGRATEDFILEPATH}/voice.xml ] && VOICEXMLFILE=${INTEGRATEDFILEPATH}/voice.xml
if [ "R${VOICEXMLFILE}" = "R" ];then
    fct_echo "Failure: No voice XML found,exit!"
    exit 1
fi    

#fct_extract_xml_file  ${VOICEXMLFILE} ${TMPXMLFILE} ${OPID}
#fct_pub_voice_xml_msg ModemVoiceXMLConfig ModemVoiceXMLConfig ${TMPXMLFILE}

fct_pub_voice_xml_msg ModemVoiceXMLConfig ModemVoiceXMLConfig ${VOICEXMLFILE}