#!/bin/bash
#This script is called by pcd to init the config file

LOGFILE=/tmp/init_script.log
CONFIG=/etc/hb/HB_Config.json
WEBCONF=/webs/config/lighttpd.conf
DEFAULTWEBCERT=/configs/download/webcert.pem
DEFAULTWEBKEY=/configs/download/webkey.pem

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}

fct_wait_for_ip4_up()
{
	#p1: ipv4
  while true
  do
    ping $1 -c 1 &>/dev/null
    if [ $? -eq 0 ];then
      fct_echo "Info: IP $1 is ready!"
      break
    else
      sleep 1
    fi
  done
}
fct_delete_old_config()
{
	    grep "####Update_Config_Start####" ${WEBCONF}  &>/dev/null
	    if [ $? -eq 0 ];then
	    	fct_echo "Info: Delete old config"
	    	sed -i '/####Update_Config_Start####/,/####Update_Config_End####/d' ${WEBCONF}
	    fi

      sed -i "/server\.port/d" ${WEBCONF}
      sed -i "/server\.bind/d" ${WEBCONF}
	    sed -i '/\$SERVER\["socket"\]/d' ${WEBCONF}
}
fct_decrypt_key()
{
  WebCert=$(cat ${CONFIG}|jq .CertParams.WebCert|sed 's/"//g')
  WebCert=$(echo ${WebCert})
  if [ "R${WebCert}" = "R" ] || [ "${WebCert}" = "null" ];then
    WebCert=${DEFAULTWEBCERT}
    fct_echo "Failure: WebCert is not defined, Use default one (${WebCert})"
  else
    fct_echo "Info: WebCert is ${WebCert}"
  fi

  DecryptWebKey=$(cat ${CONFIG}|jq .CertParams.DecryptWebKey|sed 's/"//g')
  DecryptWebKey=$(echo ${DecryptWebKey})
  if [ "R${DecryptWebKey}" = "R" ] || [ "${DecryptWebKey}" = "null" ]||[ "${DecryptWebKey}" = "false" ];then
    UnencryptedWebKey=$(cat ${CONFIG}|jq .CertParams.UnencryptedWebKey|sed 's/"//g')
    FinalWebKey=$(echo ${UnencryptedWebKey})
    fct_echo "Failure: DecryptWebKey is disabled, Use UnencryptedWebKey (${FinalWebKey})"
    return
  else
    fct_echo "Info: DecryptWebKey is enabled"
  fi

  DecryptTool=$(cat ${CONFIG}|jq .CertParams.DecryptTool|sed 's/"//g')
  DecryptTool=$(echo ${DecryptTool})
  if [ "R${DecryptTool}" = "R" ] || [ "${DecryptTool}" = "null" ];then
    UnencryptedWebKey=$(cat ${CONFIG}|jq .CertParams.UnencryptedWebKey|sed 's/"//g')
    FinalWebKey=$(echo ${UnencryptedWebKey})
    fct_echo "Failure: DecryptTool is not defined, Use UnencryptedWebKey (${FinalWebKey})"
    return
  else
    fct_echo "Info: DecryptTool is ${DecryptTool}"
    if [ ! -x ${DecryptTool} ];then
      UnencryptedWebKey=$(cat ${CONFIG}|jq .CertParams.UnencryptedWebKey|sed 's/"//g')
      FinalWebKey=$(echo ${UnencryptedWebKey})
      fct_echo "Failure: DecryptTool is not existing, Use UnencryptedWebKey (${FinalWebKey})"
      return
    fi
  fi

  EncryptedWebKey=$(cat ${CONFIG}|jq .CertParams.EncryptedWebKey|sed 's/"//g')
  EncryptedWebKey=$(echo ${EncryptedWebKey})
  if [ "R${EncryptedWebKey}" = "R" ] || [ "${EncryptedWebKey}" = "null" ];then
    UnencryptedWebKey=$(cat ${CONFIG}|jq .CertParams.UnencryptedWebKey|sed 's/"//g')
    FinalWebKey=$(echo ${UnencryptedWebKey})
    fct_echo "Failure: EncryptedWebKey is not defined, Use UnencryptedWebKey (${FinalWebKey})"
    return
  else
    fct_echo "Info: EncryptedWebKey is ${EncryptedWebKey}"
    if [ ! -f ${EncryptedWebKey} ];then
      UnencryptedWebKey=$(cat ${CONFIG}|jq .CertParams.UnencryptedWebKey|sed 's/"//g')
      FinalWebKey=$(echo ${UnencryptedWebKey})
      fct_echo "Failure: EncryptedWebKey (${EncryptedWebKey}) is not existing, Use UnencryptedWebKey (${FinalWebKey})"
      return
    fi
  fi

  DecryptedWebKey=$(cat ${CONFIG}|jq .CertParams.DecryptedWebKey|sed 's/"//g')
  DecryptedWebKey=$(echo ${DecryptedWebKey})
  if [ "R${DecryptedWebKey}" = "R" ] || [ "${DecryptedWebKey}" = "null" ];then
    UnencryptedWebKey=$(cat ${CONFIG}|jq .CertParams.UnencryptedWebKey|sed 's/"//g')
    FinalWebKey=$(echo ${UnencryptedWebKey})
    fct_echo "Failure: DecryptedWebKey is not defined, Use UnencryptedWebKey (${FinalWebKey})"
    return
  else
    fct_echo "Info: DecryptedWebKey is ${DecryptedWebKey}"
  fi  
  
  rm -rf ${DecryptedWebKey}
  ${DecryptTool} ${EncryptedWebKey} ${DecryptedWebKey}
  if [ ! -f ${DecryptedWebKey} ];then
    UnencryptedWebKey=$(cat ${CONFIG}|jq .CertParams.UnencryptedWebKey|sed 's/"//g')
    FinalWebKey=$(echo ${UnencryptedWebKey})
    fct_echo "Failure: Fail to decrypt ${EncryptedWebKey}, Use UnencryptedWebKey (${FinalWebKey})"
    return
  else
    fct_echo "Info: Successful key decryption"
    FinalWebKey=${DecryptedWebKey}
  fi
}
fct_set_lan_access()
{
  #P1:Protocol - HTTP or HTTPS
  #P2:lanIpv4 
  #P3:Port
  
  #Only ipv4 is set for lan access
  
  fct_delete_old_config
  if [ "$1" = "HTTP" ];then
      #Update to :
      	#server.port = $3
      	#server.bind = "$2"
      	#$SERVER["socket"]  == "127.0.0.1:80" {}

	    cat >>${WEBCONF} <<EOF
####Update_Config_Start####
server.port = $3
server.bind = "$2"
\$SERVER["socket"]  == "127.0.0.1:80" {}
####Update_Config_End####
EOF

  else
      #Update HTTPS config
      	#server.port = 80
      	#server.bind = "127.0.0.1"
      	#Delete "$SERVER["socket"]  == "127.0.0.1:80" {}"
      	#Add HTTPS config
      
      fct_decrypt_key
      if [ "R${FinalWebKey}" = "R" ]||[ "${FinalWebKey}" = "null" ];then      
      	fct_echo "Failure: FinalWebKey is empty or null, use the defualt one (${DEFAULTWEBKEY})"
      	FinalWebKey=${DEFAULTWEBKEY}
      fi
      
      if [ -f ${FinalWebKey} ] && [ -f ${WebCert} ] && [ -f /configs/download/webdhparam.pem ];then
    	  cat >>${WEBCONF} <<EOF
####Update_Config_Start####
server.port = 80
server.bind = "127.0.0.1"
\$SERVER["socket"] == "$2:$3" {
	  ssl.engine    = "enable"
	  ssl.privkey = "${FinalWebKey}"
	  ssl.pemfile = "${WebCert}"
	  ssl.dh-file = "/configs/download/webdhparam.pem"
	  ssl.read-ahead = "disable"
	  ssl.cipher-list = "ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384:!aNULL:!EXPORT:!DES:!MD5:!RC4"
	  ssl.openssl.ssl-conf-cmd = ("Protocol" => "-ALL, TLSv1.2")
	  server.document-root        = "/webs/"
}
####Update_Config_End####
EOF
    else
    	  cat >>${WEBCONF} <<EOF
####Update_Config_Start####
server.port = 80
server.bind = "127.0.0.1"
####Update_Config_End####
EOF
    fi    
  fi
}
	
fct_set_lan_and_wan_access()
{
  #P1:Protocol - HTTP or HTTPS
  #P2:lanIpv4 
  #P3:Port
  
  #Both ipv4 & ipv6 are set for lan&wan access
  fct_delete_old_config
  if [ "$1" = "HTTP" ];then
      #Update to :
      	#server.port = $3
      	#Delete server.bind = 
      	#if $3 != 80 --> $SERVER["socket"]  == "127.0.0.1:80" {}
      	#$SERVER["socket"] == "[::]:$3" {}
      	#Delete HTTPS config
      	
      if [ "$3" != "80" ];then
      	fill_line='$SERVER["socket"]  == "127.0.0.1:80" {}'
      else
        fill_line=
      fi
	   	cat >>${WEBCONF} <<EOF
####Update_Config_Start####
server.port = $3
${fill_line}
\$SERVER["socket"] == "[::]:$3" {}
####Update_Config_End####
EOF
      
  else
      #Update HTTPS config
      #Update to :
      	#server.port = 80
      	#server.bind = "127.0.0.1"
      	#Delete "$SERVER["socket"]  == "127.0.0.1:80" {}"
      	#Delete $SERVER["socket"] == "[::]:$3" {}
      	#Add HTTPS config

      fct_decrypt_key
      if [ "R${FinalWebKey}" = "R" ]||[ "${FinalWebKey}" = "null" ];then      
      	fct_echo "Failure: FinalWebKey is empty or null, use the defualt one (${DEFAULTWEBKEY})"
      	FinalWebKey=${DEFAULTWEBKEY}
      fi
      
      if [ -f ${FinalWebKey} ] && [ -f ${WebCert} ] && [ -f /configs/download/webdhparam.pem ];then
	   	  cat >>${WEBCONF} <<EOF
####Update_Config_Start####
server.port = 80
server.bind = "127.0.0.1"
\$SERVER["socket"] == ":$3" {
	  ssl.engine    = "enable"
	  ssl.privkey = "${FinalWebKey}"
	  ssl.pemfile = "${WebCert}"
	  ssl.dh-file = "/configs/download/webdhparam.pem"
	  ssl.read-ahead = "disable"
	  ssl.cipher-list = "ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384:!aNULL:!EXPORT:!DES:!MD5:!RC4"
	  ssl.openssl.ssl-conf-cmd = ("Protocol" => "-ALL, TLSv1.2")
	  server.document-root        = "/webs/"
}
\$SERVER["socket"] == "[::]:$3" {
	  ssl.engine    = "enable"
	  ssl.privkey = "${FinalWebKey}"
	  ssl.pemfile = "${WebCert}"
	  ssl.dh-file = "/configs/download/webdhparam.pem"
	  ssl.read-ahead = "disable"
	  ssl.cipher-list = "ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384:!aNULL:!EXPORT:!DES:!MD5:!RC4"
	  ssl.openssl.ssl-conf-cmd = ("Protocol" => "-ALL, TLSv1.2")
	  server.document-root        = "/webs/"
}
####Update_Config_End####
EOF
    else
    	  cat >>${WEBCONF} <<EOF
####Update_Config_Start####
server.port = 80
server.bind = "127.0.0.1"
####Update_Config_End####
EOF
    fi  
  fi
}


fct_update_lighttpd_conf()
{
	fct_echo Update lighttpd Config : Starting!
  local WebAccessFromWANCapability Port Protocol lanIpv4 httpDisabled  httpsDisabled i
  
  #Get web config from cfgmgr
  WebAccessFromWANCapability=$(cat ${CONFIG}|jq .SysParams.WebAccessFromWANCapability|sed 's/"//g')
  fct_echo "Info: WebAccessFromWANCapability=${WebAccessFromWANCapability}"
  Port=$(cfgcli -g InternetGatewayDevice.X_ASB_COM_AppCfg.HttpdCfg.Port --no-stl |grep -v " failed" | awk -F = '{print $NF}')
  Port=$(echo $Port)
  fct_echo "Info: DB Port=${Port}"
  [ "R${Port}" = "R" ] && Port=80
  Protocol=$(cfgcli -g InternetGatewayDevice.X_ASB_COM_AppCfg.HttpdCfg.Protocol --no-stl  |grep -v " failed" | awk -F = '{print $NF}')
  Protocol=$(echo $Protocol |tr "a-z" "A-Z" )
  Protocol=$(echo $Protocol)
  fct_echo "Info: DB Protocol=${Protocol}"
  [ "R${Protocol}" = "R" ] && Protocol=HTTP

  #Get LAN IP from cfgmgr
  while true
  do
    lanIpv4=$(cfgcli -g InternetGatewayDevice.LANDevice.1.LANHostConfigManagement.IPInterface.1.IPInterfaceIPAddress --no-stl  |grep -v " failed" | awk -F = '{print $NF}')
    lanIpv4=$(echo $lanIpv4)
    if [ "R${lanIpv4}" = "R" ];then
    	sleep 5
    else
      break
    fi
  done

  if [ "${WebAccessFromWANCapability}" = "false" ]||[ "${WebAccessFromWANCapability}" = "null" ];then
  	fct_echo "Info: set_lan_access $Protocol $lanIpv4 $Port"
  	fct_set_lan_access $Protocol $lanIpv4 $Port
  else
    httpDisabled=true
    httpsDisabled=true
    touch /tmp/init_config$$ && chmod 600 /tmp/init_config$$
    
    for (( i = 1 ; i < 3 ; i ++ ))
    do
    	cfgcli -G InternetGatewayDevice.WANDevice.${i}. -f -S --no-stl >/tmp/init_config$$
    	WANConnectionDevices=$(grep "\[WANConnectionDevice." /tmp/init_config$$ |awk -F. '{print $2}')
    	[ "R${WANConnectionDevices}" = "R" ] && continue
    	while read wanconnectiondevice_id
    	do
    	  cfgcli -G InternetGatewayDevice.WANDevice.${i}.WANConnectionDevice.${wanconnectiondevice_id}. -f -S --no-stl >/tmp/init_config$$
    	  WANIPConnection=$(grep "\[WANIPConnection." /tmp/init_config$$ |awk -F. '{print $2}')
    	  [ "R${WANIPConnection}" = "R" ] && continue
    	  while read wanipconnection_id
    	  do
    	  	if [ "${httpDisabled}" = "true" ];then
    	  		httpsetting=$(cfgcli -g InternetGatewayDevice.WANDevice.${i}.WANConnectionDevice.${wanconnectiondevice_id}.WANIPConnection.${wanipconnection_id}.X_ALU-COM_WanAccessCfg.HttpDisabled --no-stl |grep -v " failed" | awk -F = '{print $NF}')
    	    	fct_echo "Info: InternetGatewayDevice.WANDevice.${i}.WANConnectionDevice.${wanconnectiondevice_id}.WANIPConnection.${wanipconnection_id}.X_ALU-COM_WanAccessCfg.HttpDisabled(${httpsetting})"
    	    	[ "${httpsetting}" = "false" ] && httpDisabled=false
    	    fi
    	    if [ "${httpsDisabled}" = "true" ];then
    	  	  httpssetting=$(cfgcli -g InternetGatewayDevice.WANDevice.${i}.WANConnectionDevice.${wanconnectiondevice_id}.WANIPConnection.${wanipconnection_id}.X_ALU-COM_WanAccessCfg.HttpsDisabled --no-stl |grep -v " failed" | awk -F = '{print $NF}')
    	  	  fct_echo "Info: InternetGatewayDevice.WANDevice.${i}.WANConnectionDevice.${wanconnectiondevice_id}.WANIPConnection.${wanipconnection_id}.X_ALU-COM_WanAccessCfg.HttpsDisabled(${httpssetting})"
    	    	[ "${httpssetting}" = "false" ] && httpsDisabled=false
    	  	fi
    	    if [ "${httpDisabled}" = "false" ]&&[ "${httpsDisabled}" = "false" ];then
    	    	break
    	    fi
    	  done <<< "${WANIPConnection}"
    	  
    	  if [ "${httpDisabled}" = "false" ]&&[ "${httpsDisabled}" = "false" ];then
    	  	break
    	  fi
    	done <<< "${WANConnectionDevices}"
    	
    	if [ "${httpDisabled}" = "false" ]&&[ "${httpsDisabled}" = "false" ];then
    		break
    	fi
    done
    rm -rf /tmp/init_config$$
    
    if [ "${Protocol}" = "HTTP" ];then
    	if [ "${httpDisabled}" = "false" ];then
    		fct_echo "Info: set_lan_and_wan_access $Protocol $lanIpv4 $Port"
    		fct_set_lan_and_wan_access $Protocol $lanIpv4 $Port
    	else
    	  fct_echo "Info: set_lan_access $Protocol $lanIpv4 $Port"
    	  fct_set_lan_access $Protocol $lanIpv4 $Port
      fi
    else
    	if [ "${httpsDisabled}" = "false" ];then
    		fct_echo "Info: set_lan_and_wan_access $Protocol $lanIpv4 $Port"
    		fct_set_lan_and_wan_access $Protocol $lanIpv4 $Port
    	else
    	  fct_echo "Info: set_lan_access $Protocol $lanIpv4 $Port"
    	  fct_set_lan_access $Protocol $lanIpv4 $Port
      fi
    fi
  fi
  grep -F "${lanIpv4}" ${WEBCONF} &>/dev/null
  if [ $? -eq 0 ];then
    fct_wait_for_ip4_up ${lanIpv4}
  fi

  fct_echo Update lighttpd Config : Done!
}
fct_wait_for_cfgmgr_ready()
{
	while true
  do
  	pidof cfgmgr &>/dev/null
  	if [ $? -eq 0 ];then
  		fct_echo "Info: CfgMgr is ready"
  		break
  	else
  	  sleep 1
  	fi
	done
}
fct_check_web_conf()
{
	#P1: web conf file
	if [ ! -f  ${WEBCONF} ] || [ ! -s ${WEBCONF} ] ;then
		fct_echo "Info: Wrong ${WEBCONF}, recover it from ROM"
		cp -f /rom/${WEBCONF} ${WEBCONF}
	fi
		
}
################main##################
exec 1>>${LOGFILE} 2>&1
fct_check_web_conf ${WEBCONF}
fct_wait_for_cfgmgr_ready
fct_update_lighttpd_conf
fsync ${WEBCONF}
exit 0
