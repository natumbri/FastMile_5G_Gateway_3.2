#!/bin/bash

##############################forwarding#########################
# feature 464xlatcfg
fct_Check_464xlatcfg_Process()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  pidof uciXlatCfg &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: uciXlatCfg Process doesn't exist!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    pidof 464xlatcfg &>/dev/null
    if [ $? -ne 0 ];then
      fct_echo_log "Failure: 464xlatcfg Process doesn't exist!"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    else
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    fi
  fi
}

fct_Check_xlat46Interface_Presense()
{
  #DISABLELOG=1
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

fct_Check_WanIpv6_Normal()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  ifconfig rmnet_data0 &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: wan interface is not exsit!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    #Target =$(echo  "$1" |jq '.Ipv6Address'|sed 's/"//g')
    Target=$(echo "$1" |jq '.Ipv6Address'|sed 's/"//g')
    fct_get_db ${Target} Value
      if [ "R$Value" = "R" ];then
        fct_echo_log "Failure: No Ipv6Address in DB (${Target})"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        Target=${Value}
      fi
      ping -c 1 ${WaitTimer} ${Target} 
      if [ $? -ne 0 ];then
        fct_echo_log "Failure: Ping failure (${Target} )"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
  fi
}

fct_Check_nslookup_ipv4only_arpa()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local dnsserver nslookupRsp
  dnsserver=$(sed -n '2p' /tmp/resolv.conf.auto | sed 's/ //g' | sed 's/nameserver//g')
  fct_echo_log "dnsserver= (${dnsserver})"
  #if [ ${dnsserver}="" ];then
  if [ ! -n "$dnsserver" ]; then
    fct_echo_log "Failure: there is no DNS config in /tmp/resolv.conf.auto."
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    nslookupRsp=$(nslookup ipv4only.arpa $dnsserver | grep 'No answer')
    #did not find 'No answer' means the DNS server response normally
    if [ ! -n "$nslookupRsp" ]; then
      fct_echo_log "succ: get 464 prefix normally"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    else
      fct_echo_log "Failure: ${nslookupRsp}"	
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
}

fct_Check_xlat_log()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local xlat_log
  xlat_log=$(grep -E 'No response received|Not Get any plat prefix|startup success' -o /tmp/xlat.log |tail -1)
  fct_echo_log "xlat_log=(${xlat_log})"
  if [ ! -n "$xlat_log" ]; then
    fct_echo_log "Failure: there is no '464xlatcfg startup success' find."
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    if [ "$xlat_log" = "startup success" ];then
      fct_echo_log "Success: 464xlatcfg startup success find."
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    fi
    
    if [ "$xlat_log" = "No response received" ];then
       fct_echo_log "Failure: No response received "
       [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi

    if [ "$xlat_log" = "Not Get any plat prefix" ];then
      fct_echo_log "Failure: Not Get any plat prefix "
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi

    fct_echo_log "Failure: there is no '464xlatcfg startup success' find."
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1

  fi
}


# check netifd
fct_Check_netifd_Process()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  pidof netifd &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: netifd doesn't exist!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}

#check rgwd begin 
fct_Check_CellularMgr_Process()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  pidof CellularMgr &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: CellularMgr Process doesn't exist!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    pidof CellularMgr &>/dev/null
    if [ $? -ne 0 ];then
      fct_echo_log "Failure: CellularMgr Process doesn't exist!"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    fi
  fi
}

fct_Check_Pub_Info_Correct()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local csw part
  if [ ! -f /etc/config/network ];then
    fct_echo_log "Failure: /etc/config/network does not exist"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  csw=$(cat /etc/SWVersion)
  echo >/tmp/diag_tmp
  d 65 /Device/Modem/State/Cellular/AccessPoint/1 1 1 >/tmp/diag_tmp
  part=$(grep ServiceType /tmp/diag_tmp|awk '{print $2}'|sed -e 's/"//g' -e 's/,//g')
  if [ "R${part}" = "R" ];then
    fct_echo_log "Failure: Can not get parameter from pub information"
    rm -rf /tmp/diag_tmp
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0	
}

fct_Check_Network_UCI_Exist()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr name
  if [ ! -f /etc/config/network ];then
    fct_echo_log "Failure: /etc/config/network does not exist"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  nbr=$(echo  "$1" |jq '.CheckList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
      do
        name=$(echo  "$1" |jq '.CheckList['$i']'|sed 's/"//g')
        uci show network.${name}
        if [ $? -ne 0 ];then
          fct_echo_log "Failure: ${itf} does not exist"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        else
          [ "R${DEBUG}" = "R1" ] && set +x ; return 0
        fi
      done
  fi
}

fct_Check_Network_UCI_Align()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  
  local nbr i rc parameter
  nbr=$(echo  "$1" |jq '.CheckList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
      do
        parameter=$(echo  "$1" |jq '.CheckList['$i']'|sed 's/"//g')
        if [ "R$parameter" = "R" ] || [ "$parameter" = "null" ];then
          fct_echo_log "Failure: $parameter is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        echo -e "$parameter"
        rc=$(grep -inrw "$parameter" /etc/config/network)
        echo -e "$rc"
        if [ "R${rc}" = "R" ];then
          fct_echo_log "$parameter is invalid"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        else
          continue
        fi
      done
  else
    fct_echo_log "Failure: not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_ModemAgt_Log() 
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i errinfo rc
  nbr=$(echo  "$1" |jq '.ErrorList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      errinfo=$(echo  "$1" |jq '.ErrorList['$i']'|sed 's/"//g')
      rc=$(grep -inrw "$errinfo" /log/rmem/Modemagt.*)
      if [ "R${rc}" != "R" ];then
        fct_echo_log "Found error information"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        continue
      fi
    done
  else
    fct_echo_log "Failure: ErrorList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_Rgwd_Log()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i errinfo rc
  nbr=$(echo  "$1" |jq '.ErrorList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      errinfo=$(echo  "$1" |jq '.ErrorList['$i']'|sed 's/"//g')
      rc=$(grep -inrw "$errinfo" /log/rmem/RGService.*)
      if [ "R${rc}" != "R" ];then
        fct_echo_log "Found error information:"
        echo -e "$rc"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        continue
      fi
    done
  else
    fct_echo_log "Failure: ErrorList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
#check rgwd end

#check Core Network begin
fct_Ping_Test()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i Target Value EgressItf EgressItfType IPVersion WaitTimer
  nbr=$(echo  "$1" |jq '.TargetList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      Target=$(echo  "$1" |jq '.TargetList['$i'].Target'|sed 's/"//g')
      if [ "R$Target" = "R" ] || [ "$Target" = "null" ];then
        fct_echo_log "Failure: .TargetList[$i].Target is not defined"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi

      IPVersion=$(echo  "$1" |jq '.TargetList['$i'].IPVersion'|sed 's/"//g')
      if [ "R$IPVersion" != "R" ] && [ "$IPVersion" != "null" ];then
        IPVersion="-${IPVersion}"
      else
        IPVersion=
      fi

      WaitTimer=$(echo  "$1" |jq '.TargetList['$i'].WaitTimer'|sed 's/"//g')
      if [ "R$WaitTimer" != "R" ] && [ "$WaitTimer" != "null" ];then
        WaitTimer="-W ${WaitTimer}"
      else
        WaitTimer=
      fi

      EgressItf=$(echo  "$1" |jq '.TargetList['$i'].EgressItf'|sed 's/"//g')
      if [ "R$EgressItf" != "R" ] && [ "$EgressItf" != "null" ];then
          EgressItfType=$(echo  "$1" |jq '.TargetList['$i'].EgressItfType'|sed 's/"//g')
          if [ "${EgressItfType}" = "DB" ];then
              fct_get_db ${EgressItf} Value
              if [ "R$Value" = "R" ];then
                fct_echo_log "Failure: No interface defined in DB (${EgressItf}), please check attach"
                [ "R${DEBUG}" = "R1" ] && set +x ; return 1
              else
                EgressItf=${Value}
              fi
          fi
          ping ${IPVersion} -I ${EgressItf} -c 1 ${WaitTimer} ${Target} 
          if [ $? -ne 0 ];then
            fct_echo_log "Failure: Ping failure (${EgressItf},${Target}), please check DNS if bad address, otherwise check ROUTE"
            [ "R${DEBUG}" = "R1" ] && set +x ; return 1
          fi
      else
          ping ${IPVersion} -c 1 ${WaitTimer} ${Target} 
          if [ $? -ne 0 ];then
            fct_echo_log "Failure: Ping failure (${Target}), please check DNS if bad address, otherwise check ROUTE"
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
#check Core Network end

fct_Check_Processes_status()
{ 
  local cpid i nbr proc  
  nbr=$(echo  "$1" |jq '.proccesslist|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      proc=$(echo  "$1" |jq '.proccesslist['$i']'|sed 's/"//g') 
      cpid=$(pidof ${proc}  2>/dev/null)
      for (( i = 0; i < 30 ; i ++ ))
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
        fct_echo_log "case1:Success ${proc} process is up "
        [ "R${DEBUG}" = "R1" ] && set +x ; return 0
      else
        fct_echo_log "case1:Failure ${proc} process is down "
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    done
  else
    fct_echo_log "Failure: proccesslist is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_lighttpd_ip()
{    
    local port proc lanIpv4
    lanIpv4=$(cfgcli -g InternetGatewayDevice.LANDevice.1.LANHostConfigManagement.IPInterface.1.IPInterfaceIPAddress --no-stl  |grep -v " failed" | awk -F = '{print $NF}')
    lanIpv4=$(echo $lanIpv4)
    grep -F "${lanIpv4}" ${WEBCONF} &>/dev/null
    if [ $? -eq 0 ];then
      fct_echo_log "case2: get ip:$lanIpv4  OK "		
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    else
      if [ "R${lanIpv4}" = "R" ];then
        fct_echo_log "case2: return null"
        sleep 5
      else
        fct_echo_log "case2: get ip in conf failed "
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        break
      fi
    fi
}

fct_Check_lighttpd_config()
{
      proc=$(cfgcli -g InternetGatewayDevice.X_ASB_COM_AppCfg.HttpdCfg.Protocol | grep -v " failed" | awk -F = '{print $NF}')
      port=$(cfgcli -g InternetGatewayDevice.X_ASB_COM_AppCfg.HttpdCfg.Port  | grep -v " failed" | awk -F = '{print $NF}')
  #    echo "=======${proc}=${port}====="
      if [ "R${proc}" = "RHTTPS" ];then
        if [ ${port} -lt '443' ];then
          fct_echo_log "case3: ${proc} nok" 	
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        else
          fct_echo_log "case3: ${proc} ok" 		 	
          [ "R${DEBUG}" = "R1" ] && set +x ; return 0
        fi
      else
        fct_echo_log "case3: ${proc} ok"	
        [ "R${DEBUG}" = "R1" ] && set +x ; return 0
      fi
}

fct_Check_dnsmasq_port()
{
  netstat -apn|grep dnsmasq|grep -E ":67"
  if [ $? -ne 0 ];then
    fct_echo_log "case4: port:67 is not found" 	
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    fct_echo_log "case4: port:67 is is running OK"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi

}

fct_Check_dhcpv6_port()
{
  netstat -apn|grep odhcpd|grep -E ":547"
  if [ $? -ne 0 ];then
    fct_echo_log "odhcp: port:547 is not found" 	
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi

  netstat -apn|grep odhcpd|grep -E ":58"
  if [ $? -ne 0 ];then
    fct_echo_log "odhcp: port:58 is not found" 	
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
}

fct_Check_lighttpd_certfiles()
{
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

fct_Check_ItfIpv4_Normal()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf ip
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      ip=$(ifconfig ${itf}|grep "inet addr")
      if [ "R${ip}" = "R" ];then
        ifconfig ${itf}
        fct_echo_log "Failure: ${itf} IPv4 address is missing"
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

fct_Check_ItfIpv6_Normal()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf ip
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      ip=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|grep -v "fe80"|awk '{print $1}'|sed 's/\/.*$//')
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

fct_Check_dnsmasq_Process()
{
  [ "R${DEBUG}" = "R1" ] && set -x
  local pid
  ps -ef |grep dnsmasq | grep -v "grep" &>/dev/null
  pid=$(pidof dnsmasq)
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: dnsmasq doesn't exist!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    fct_echo_log "Info: dnsmasq is UP with pid is ${pid}!"
    ps -ef |grep dnsmasq | grep -v "grep"
    fct_echo_log "Info: dnsmasq listen on these interfaces w/ -i above!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}

#check Check_dnsmasq_Listen_Port
fct_Check_dnsmasq_Listen_Port()
{
  [ "R${DEBUG}" = "R1" ] && set -x
  local nbr i rc itf ip ip6 ip61
  nbr=$(echo  "$1" |jq '.ItfList|length')
  rc=0
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      ip=$(ifconfig ${itf}|grep "inet addr"|sed 's/inet//'|sed 's/addr://'|awk '{print $1}'|sed 's/\/.*$//')
      if [ "R${ip}" = "R" ];then
        ifconfig ${itf}
        fct_echo_log "Failure: ${itf} IPv4 address is missing"
        rc=1
        continue
      else
        fct_echo_log "Info: ${itf} IPv4 address is $ip"
        ip6=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|grep -v "fe80"|awk '{print $1}'|sed 's/\/.*$//')
        ip61=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|grep "fe80"|awk '{print $1}'|sed 's/\/.*$//')
        if [ "R${ip6}" = "R" ];then
          ifconfig ${itf}
          fct_echo_log "Failure: ${itf} IPv6 address is missing"
          rc=1
          continue
        else
          fct_echo_log "Info: ${itf} IPv6 address is $ip6"
          netstat -pan | grep ":53"|grep ${ip} 
          if [ $? -ne 0 ];then
            fct_echo_log "Failure:  Failed to listen on $ip on $itf"
            rc=1
            continue
          else
            fct_echo_log "Info:  Succeed to listen on $ip on $itf"
            netstat -pan | grep ":53"|grep ${ip6} 		
            if [ $? -ne 0 ];then
              fct_echo_log "Failure:  Failed to listen on $ip6 on $itf"
              rc=1
            continue
            else
              fct_echo_log "Info:  Succeed to listen on $ip6 on $itf"			   
              netstat -pan | grep ":53"|grep ${ip61} 
              if [ $? -ne 0 ];then
                fct_echo_log "Failure:  Failed to listen on $ip61 on $itf"
                rc=1
                continue
              else 
                fct_echo_log "Info:  Succeed to listen on $ip61 on $itf"
                continue
              fi
            fi
          fi
        fi
      fi
    done
  else
    fct_echo_log "Failure: ItfList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi 
   
  [ "R${DEBUG}" = "R1" ] && set +x ; return ${rc}

}

# check FirewallMgr
fct_Check_FirewallMgr_Process()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  pidof FirewallMgr &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: FirewallMgr doesn't exist!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}

#check conntrack tables
fct_Check_nf_conntrack_full_table()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local ret
  ret=$(dmesg | grep "nf_conntrack" |grep "table full")
  if [ "R${ret}" = "R" ];then
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  else
    fct_echo_log "Failure: nf_conntrack full table,dropping packet!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
}

#check firewall ipv4 snat ruls
fct_check_wan_ipv4_parameter()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #P1: ExternalIPAddress
  #P2: ConnectionStatus
  #P3: servicesType
  #P4: ifName
  if [ "R$1" = "R" ];then
    fct_echo_log "ExternalIPAddress is null"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  if [ "$2" != "Connected" ];then
    fct_echo_log "ConnectionStatus not is Connected, ConnectionStatus: $2 " 
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  if [ "R$3" = "R" ];then
    fct_echo_log "ServiceType is null"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    value=$(echo $3 |grep INTERNET)
    value1=$(echo $3 |grep IPTV)
    if [ "R$value" = "R" ] && [ "R$value1" = "R" ];then
      fct_echo_log "ServiceType not include INTERNET or IPTV"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
  
  if [ "R$4" = "R" ];then
    fct_echo_log "ifName is null"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    fct_echo_log "ExternalIPAddress : $1 ConnectionStatus:$2  servicesType:$3 ifName:$4"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  fi
}

fct_Check_ipv4_snat_rule()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i ipv4ExternalIPAddress Ipv4ConnectionStatus servicesType ifName ruleNum
  nbr=$(echo  "$1" |jq '.APNList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      ipv4ExternalIPAddress=$(echo  "$1" |jq '.APNList['$i'].ExternalIPAddress'|sed 's/"//g')
      ipv4ConnectionStatus=$(echo  "$1" |jq '.APNList['$i'].ConnectionStatus'|sed 's/"//g')
      servicesType=$(echo  "$1" |jq '.APNList['$i'].ServiceList'|sed 's/"//g')
      ifName=$(echo  "$1" |jq '.APNList['$i'].IfName'|sed 's/"//g')
      fct_get_db ${ipv4ExternalIPAddress} extIp
      fct_get_db ${ipv4ConnectionStatus} connStatus
      fct_get_db ${servicesType} serviceType
      fct_get_db ${ifName} ifname
      fct_check_wan_ipv4_parameter ${extIp}  ${connStatus} ${serviceType} ${ifname}
      if [ $? -eq 0 ];then
        ruleNum=`iptables-save |grep "POSTROUTING_WAN -o $ifname -j MASQUERADE" |wc -l`
        if [ $ruleNum -eq 0 ];then
          fct_echo_log "Failure:  ${ifName} don't have sat rule"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
      fi
    done
  else
    fct_echo_log "Failure: APNList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

#check 464 snat rule
fct_Check_464_snat_rule()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i  
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      ret=$(uci show network |grep 464xlat)
      if [ "R$ret" = "R" ];then
        fct_echo_log "no 464 configure"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 0
      else
        ruleNum=`iptables-save |grep "POSTROUTING -o $itf -j SNAT --to-source 192.0.0.1" |wc -l`
        if [ $ruleNum -eq 0 ];then
          fct_echo_log "Failure:  ${itf} don't have sat rule"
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

#check ipv4 lan acl rule
fct_Check_lan_ipv4_acl_rule()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #http
  HttpDisable=$(echo "$1" |jq '.HttpDisabled'|sed 's/"//g')
  fct_get_db ${HttpDisable} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No HttpDisable in DB (${HttpDisable})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "$Target" = "false" ];then
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 80" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv4 HttpDisable failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 80" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv4 HttpDisable set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #icmp
  IcmpEchoReqDisabled=$(echo "$1" |jq '.IcmpEchoReqDisabled'|sed 's/"//g')
  fct_get_db ${IcmpEchoReqDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No IcmpEchoReqDisabled in DB (${IcmpEchoReqDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p icmp -m icmp --icmp-type 8" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv4 IcmpEchoReqDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p icmp -m icmp --icmp-type 8" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv4 IcmpEchoReqDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #SshDisabled
  SshDisabled=$(echo "$1" |jq '.SshDisabled'|sed 's/"//g')
  fct_get_db ${SshDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No SshDisabled in DB (${SshDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 22" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: SshDisabled: $Target, acl of ipv4 SshDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 22" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: SshDisabled: $Target, acl of ipv4 SshDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #Tr69Disabled
  Tr69Disabled=$(echo "$1" |jq '.Tr69Disabled'|sed 's/"//g')
  fct_get_db ${Tr69Disabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No Tr69Disabled in DB (${Tr69Disabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 7547" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv4 Tr69Disabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 7547" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv4 Tr69Disabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
}

#check ipv6 lan acl rule
fct_Check_lan_ipv6_acl_rule()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #http
  HttpDisable=$(echo "$1" |jq '.HttpDisabled'|sed 's/"//g')
  fct_get_db ${HttpDisable} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No HttpDisable in DB (${HttpDisable})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "$Target" = "false" ];then
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 80" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv6 HttpDisable failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 80" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv6 HttpDisable set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #icmp
  IcmpEchoReqDisabled=$(echo "$1" |jq '.IcmpEchoReqDisabled'|sed 's/"//g')
  fct_get_db ${IcmpEchoReqDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No IcmpEchoReqDisabled in DB (${IcmpEchoReqDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p ipv6-icmp -m icmp6 --icmpv6-type 128" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv6 IcmpEchoReqDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p ipv6-icmp -m icmp6 --icmpv6-type 128" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv6 IcmpEchoReqDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #SshDisabled
  SshDisabled=$(echo "$1" |jq '.SshDisabled'|sed 's/"//g')
  fct_get_db ${SshDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No SshDisabled in DB (${SshDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 22" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: SshDisabled: $Target, acl of ipv6 SshDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 22" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: SshDisabled: $Target, acl of ipv6 SshDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #Tr69Disabled
  Tr69Disabled=$(echo "$1" |jq '.Tr69Disabled'|sed 's/"//g')
  fct_get_db ${Tr69Disabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No Tr69Disabled in DB (${Tr69Disabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 7547" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv6 Tr69Disabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 7547" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv6 Tr69Disabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
}

#check ipv4 wan acl rule
fct_Check_wan_ipv4_acl_rule()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  
  #get wan interface name
  IfName=$(echo "$1" |jq '.IfName'|sed 's/"//g')
  fct_get_db ${IfName} ifname
  if [ "R$ifname" = "R" ];then
    fct_echo_log "Failure: ifname is null in DB (${IfName})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  #http
  HttpDisable=$(echo "$1" |jq '.HttpDisabled'|sed 's/"//g')
  fct_get_db ${HttpDisable} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No HttpDisable in DB (${HttpDisable})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "$Target" = "false" ];then
      ruleNum=`iptables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 80" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv4 HttpDisable failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`iptables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 80" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv4 HttpDisable set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #icmp
  IcmpEchoReqDisabled=$(echo "$1" |jq '.IcmpEchoReqDisabled'|sed 's/"//g')
  fct_get_db ${IcmpEchoReqDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No IcmpEchoReqDisabled in DB (${IcmpEchoReqDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`iptables-save |grep "INPUT_WAN_ACCESS -i $ifname -p icmp -m icmp --icmp-type 8" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv4 IcmpEchoReqDisabled set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`iptables-save |grep "INPUT_WAN_ACCESS -i $ifname -p icmp -m icmp --icmp-type 8" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv4 IcmpEchoReqDisabled set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #SshDisabled
  SshDisabled=$(echo "$1" |jq '.SshDisabled'|sed 's/"//g')
  fct_get_db ${SshDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No SshDisabled in DB (${SshDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`iptables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 22" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: SshDisabled: $Target, acl of ipv4 SshDisabled set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`iptables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 22" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: SshDisabled: $Target, acl of ipv4 SshDisabled set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #Tr69Disabled
  Tr69Disabled=$(echo "$1" |jq '.Tr69Disabled'|sed 's/"//g')
  fct_get_db ${Tr69Disabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No Tr69Disabled in DB (${Tr69Disabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`iptables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 7547" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv4 Tr69Disabled set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`iptables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 7547" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv4 Tr69Disabled set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
}

#check ipv6 wan acl rule
fct_Check_wan_ipv6_acl_rule()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #get wan interface name
  IfName=$(echo "$1" |jq '.IfName'|sed 's/"//g')
  fct_get_db ${IfName} ifname
  if [ "R$ifname" = "R" ];then
    fct_echo_log "Failure: ifname is null in DB (${IfName})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  #http
  HttpDisable=$(echo "$1" |jq '.HttpDisabled'|sed 's/"//g')
  fct_get_db ${HttpDisable} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No HttpDisable in DB (${HttpDisable})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "$Target" = "false" ];then
      ruleNum=`ip6tables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 80" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv6 HttpDisable failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`ip6tables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 80" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv6 HttpDisable set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #icmp
  IcmpEchoReqDisabled=$(echo "$1" |jq '.IcmpEchoReqDisabled'|sed 's/"//g')
  fct_get_db ${IcmpEchoReqDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No IcmpEchoReqDisabled in DB (${IcmpEchoReqDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`ip6tables-save |grep "INPUT_WAN_ACCESS -i $ifname -p ipv6-icmp -m icmp6 --icmpv6-type 128" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv6 IcmpEchoReqDisabled set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`ip6tables-save |grep "INPUT_WAN_ACCESS -i $ifname -p ipv6-icmp -m icmp6 --icmpv6-type 128" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv6 IcmpEchoReqDisabled set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #SshDisabled
  SshDisabled=$(echo "$1" |jq '.SshDisabled'|sed 's/"//g')
  fct_get_db ${SshDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No SshDisabled in DB (${SshDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`ip6tables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 22" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: SshDisabled: $Target, acl of ipv6 SshDisabled set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`ip6tables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 22" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: SshDisabled: $Target, acl of ipv6 SshDisabled set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #Tr69Disabled
  Tr69Disabled=$(echo "$1" |jq '.Tr69Disabled'|sed 's/"//g')
  fct_get_db ${Tr69Disabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No Tr69Disabled in DB (${Tr69Disabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`ip6tables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 7547" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
          fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv6 Tr69Disabled set failed in wan side"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`ip6tables-save |grep "INPUT_WAN_ACCESS -i $ifname -p tcp -m tcp --dport 7547" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv6 Tr69Disabled set failed in wan side"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
}

#check ipv4 firewall level
fct_Check_ipv4_firewall_level()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #get firewall level
  Config=$(echo "$1" |jq '.Config'|sed 's/"//g')
  fct_get_db ${Config} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: Config is null in DB (${Config})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  if [ "$Value" = "Low" ];then
    ruleNum=`iptables-save |grep "FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FW_LEVEL -j DROP" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FW_LEVEL -j DROP failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  elif [ "$Value" = "High" ];then
    ruleNum=`iptables-save |grep "FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FW_LEVEL -j DROP" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FW_LEVEL -j DROP failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep " FORWARD_FWLEVEL_RULES -i br+ -p icmp -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A  FORWARD_FWLEVEL_RULES -i br+ -p icmp -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 80 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 80 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 443 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 443 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 443 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 443 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 23 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 23 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 21 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 21 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 25 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 25 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 465 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 465 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 53 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 53 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 109 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 109 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 110 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 110 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 995 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 995 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 143 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 143 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 993 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 993 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 587 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 587 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 22 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 22 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 123 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 123 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  elif [ "$Value" = "Off" ];then
    ruleNum=`iptables-save |grep "FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FW_LEVEL -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FW_LEVEL -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables -nvL FORWARD_FWLEVEL_RULES |wc -l`
    if [ $ruleNum -ne 2 ];then
      fct_echo_log "Failure: the FORWARD_FWLEVEL_RULES chain not is null"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  else
    fct_echo_log "Failure: Config $Value not support"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  fct_echo_log "The firewall level configuration is correct"
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

#check ipv6 firewall level
fct_Check_ipv6_firewall_level()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #get firewall level
  Config=$(echo "$1" |jq '.Config'|sed 's/"//g')
  fct_get_db ${Config} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: Config is null in DB (${Config})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  if [ "$Value" = "Low" ];then
    ruleNum=`ip6tables-save |grep "FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FW_LEVEL -j DROP" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FW_LEVEL -j DROP failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  elif [ "$Value" = "High" ];then
    ruleNum=`ip6tables-save |grep "FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FW_LEVEL -j DROP" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FW_LEVEL -j DROP failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep " FORWARD_FWLEVEL_RULES -i br+ -p ipv6-icmp -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A  FORWARD_FWLEVEL_RULES -i br+ -p ipv6-icmp -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 80 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 80 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 443 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 443 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 443 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 443 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 23 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 23 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 21 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 21 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 25 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 25 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 465 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 465 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 53 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 53 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 109 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 109 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 110 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 110 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 995 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 995 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 143 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 143 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`iptables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 993 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 993 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 587 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 587 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 22 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p tcp -m tcp --dport 22 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 123 -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FWLEVEL_RULES -i br+ -p udp -m udp --dport 123 -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  elif [ "$Value" = "Off" ];then
    ruleNum=`ip6tables-save |grep "FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FW_LEVEL -j FORWARD_FWLEVEL_RULES failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables-save |grep "FORWARD_FW_LEVEL -j ACCEPT" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A FORWARD_FW_LEVEL -j ACCEPT failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
    ruleNum=`ip6tables -nvL FORWARD_FWLEVEL_RULES |wc -l`
    if [ $ruleNum -ne 2 ];then
      fct_echo_log "Failure: the FORWARD_FWLEVEL_RULES chain not is null"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  else
    fct_echo_log "Failure: Config $Value not support"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  fct_echo_log "The firewall level configuration is correct"
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

#Check the ipv4 firewall rules for setting TCP MSS
fct_Check_ipv4_tcp_mss_pmtu()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #get wan interface name
  IfName=$(echo "$1" |jq '.IfName'|sed 's/"//g')
  fct_get_db ${IfName} ifname
  if [ "R$ifname" = "R" ];then
    fct_echo_log "Failure: ifname is null in DB (${IfName})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  ConnectionStatus=$(echo "$1" |jq '.ConnectionStatus'|sed 's/"//g')
  fct_get_db ${ConnectionStatus} Status
  if [ "R$Status" = "R" ] || [ "$Status" != "Connected" ];then
    fct_echo_log "ConnectionStatus not is connected,ConnectionStatus: $Status"
  else
    ruleNum=`iptables-save |grep "TCP_MSS -o $ifname -p tcp -m tcp --tcp-flags SYN,RST SYN -j TCPMSS --clamp-mss-to-pmtu" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -t mangle -A TCP_MSS -o $ifname -p tcp -m tcp --tcp-flags SYN,RST SYN -j TCPMSS --clamp-mss-to-pmtu failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
  
  xlatltewan=$(echo "$1" |jq '.xlatltewan'|sed 's/"//g')
  if [ "R$xlatltewan" = "R" ];then
    fct_echo_log "Failure: get xlatltewan failed"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  ret=$(uci show network |grep 464xlat)
  if [ "R$ret" = "R" ];then
    fct_echo_log "no 464 configure,Firewall IPv4 TCP MSS rule configuration is correct"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  else
    ruleNum=`iptables-save |grep "FORWARD -o $xlatltewan -p tcp -m tcp --tcp-flags SYN,RST SYN -j TCPMSS --clamp-mss-to-pmtu" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: iptables -t mangle -A FORWARD -o $xlatltewan -p tcp -m tcp --tcp-flags SYN,RST SYN -j TCPMSS --clamp-mss-to-pmtu failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
  fct_echo_log "Firewall IPv4 TCP MSS rule configuration is correct"
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

#Check the ipv6 firewall rules for setting TCP MSS
fct_Check_ipv6_tcp_mss_pmtu()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #get wan interface name
  IfName=$(echo "$1" |jq '.IfName'|sed 's/"//g')
  fct_get_db ${IfName} ifname
  if [ "R$ifname" = "R" ];then
    fct_echo_log "Failure: ifname is null in DB (${IfName})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  ConnectionStatus=$(echo "$1" |jq '.ConnectionStatus'|sed 's/"//g')
  fct_get_db ${ConnectionStatus} Status
  if [ "R$Status" = "R" ] || [ "$Status" != "Connected" ];then
    fct_echo_log "ConnectionStatus not is connected,ConnectionStatus: $Status"
  else
    ruleNum=`ip6tables-save |grep "TCP_MSS -o $ifname -p tcp -m tcp --tcp-flags SYN,RST SYN -j TCPMSS --clamp-mss-to-pmtu" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -t mangle -A TCP_MSS -o $ifname -p tcp -m tcp --tcp-flags SYN,RST SYN -j TCPMSS --clamp-mss-to-pmtu failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
  
  xlatltewan=$(echo "$1" |jq '.xlatltewan'|sed 's/"//g')
  if [ "R$xlatltewan" = "R" ];then
    fct_echo_log "Failure: get xlatltewan failed"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  ret=$(uci show network |grep 464xlat)
  if [ "R$ret" = "R" ];then
    fct_echo_log "no 464 configure,Firewall IPv6 TCP MSS rule configuration is correct"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 0
  else
    ruleNum=`ip6tables-save |grep "FORWARD -o $xlatltewan -p tcp -m tcp --tcp-flags SYN,RST SYN -j TCPMSS --clamp-mss-to-pmtu" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: ip6tables -t mangle -A FORWARD -o $xlatltewan -p tcp -m tcp --tcp-flags SYN,RST SYN -j TCPMSS --clamp-mss-to-pmtu failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
  fct_echo_log "Firewall IPv6 TCP MSS rule configuration is correct"
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

#Check the INPUT Chain default policy in wan side
fct_Check_INPUT_Chain_default_policy()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #get wan interface name
  IfName=$(echo "$1" |jq '.IfName'|sed 's/"//g')
  fct_get_db ${IfName} ifname
  if [ "R$ifname" = "R" ];then
    fct_echo_log "Failure: ifname is null in DB (${IfName})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  
  ConnectionStatus=$(echo "$1" |jq '.ConnectionStatus'|sed 's/"//g')
  fct_get_db ${ConnectionStatus} Status
  if [ "R$Status" = "R" ] || [ "$Status" != "Connected" ];then
    fct_echo_log "ConnectionStatus not is connected,ConnectionStatus: $Status"
  else
    ruleNum=`iptables-save |grep "INPUT_FW_DEFAULT -i $ifname -j DROP" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set iptables -A INPUT_FW_DEFAULT -i $ifname -j DROP failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
  ipv6ConnectionStatus=$(echo "$1" |jq '.ConnectionStatus'|sed 's/"//g')
  fct_get_db ${ipv6ConnectionStatus} Status
  if [ "R$Status" = "R" ] || [ "$Status" != "Connected" ];then
    fct_echo_log "ipv6ConnectionStatus not is connected,ConnectionStatus: $Status"
  else
    ruleNum=`ip6tables-save |grep "INPUT_FW_DEFAULT -i $ifname -j DROP" |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: set ip6tables -A INPUT_FW_DEFAULT -i $ifname -j DROP failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi

  fct_echo_log "The default rules on wan side of INPUT chain are configured correctly"
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}

fct_Check_IPv6_Presense_wan_config()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf ip
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      ip=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|grep '\/128'|awk '{print $1}'|sed 's/\/.*$//')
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
fct_Check_IPv6_Presense_br_config()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i rc itf ip
  nbr=$(echo  "$1" |jq '.ItfList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      itf=$(echo  "$1" |jq '.ItfList['$i']'|sed 's/"//g')
      ip=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|grep '\/64 Scope:Global'|awk '{print $1}'|sed 's/\/.*$//')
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

fct_Check_ipv4routetable_Process()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  ifconfig rmnet_data0 &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: wan interface is not exsit!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=$(echo "$1" |jq '.Ipv4Gateway'|sed 's/"//g')
    fct_get_db ${Target} Value
      if [ "R$Value" = "R" ];then
        fct_echo_log "Failure: No Ipv4Gateway in DB"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        Target=${Value}
      fi
      route -n | grep 0.0.0.0| grep ${Target}
      if [ $? -ne 0 ];then
        fct_echo_log "Failure: no IPv4 default route"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
  fi
}

fct_Check_ipv6routetable_Process()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  ifconfig rmnet_data0 &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: wan interface is not exsit!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=$(echo "$1" |jq '.Ipv6Gateway'|sed 's/"//g')
    fct_get_db ${Target} Value
      if [ "R$Value" = "R" ];then
        fct_echo_log "Failure: No Ipv6Gateway in DB"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        Target=${Value}
      fi
      ip -6 route | grep default | grep rmnet_data0
      if [ $? -ne 0 ];then
        fct_echo_log "Failure: no IPv6 default route"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
  fi
}

fct_Check_ipv4routetablelan_Process()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  ifconfig br-lan &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: br-lan interface is not exsit!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    route -n | grep 192.168.1.0 | grep 255.255.255.0 | grep br-lan
    if [ $? -ne 0 ];then
      fct_echo_log "Failure: no route to br-lan"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
}
fct_Check_ipv4routetablelan_Process_TMO()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  ifconfig br-lan &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: br-lan interface is not exsit!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    route -n | grep 192.168.12.0 | grep 255.255.255.0 | grep br-lan
    if [ $? -ne 0 ];then
      fct_echo_log "Failure: no route to br-lan"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
}
fct_Check_ipv6routetablelan_Process()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  ifconfig br-lan &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: br-lan interface is not exsit!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    ips=$(ifconfig br-lan|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|grep "Global"|awk '{print $1}'|sed 's/\/.*$//')
    fct_echo_log "(${ips})"
    if [ "R${ips}" = "R" ];then
      ifconfig br-lan
      fct_echo_log "Failure: ${itf} IPv6 address is missing"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    else
      ip -6 route | grep br-lan | grep ::/64 &>/dev/null
      if [ $? -ne 0 ];then
        fct_echo_log "find no ipv6 route to lan"	
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        fct_echo_log "find ipv6 route to lan"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 0
      fi
    fi
  fi
}

fct_Check_464routetable_Process()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  pidof 464xlatcfg &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo_log "Failure: 464xlatcfg Process doesn't exist!"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    ip route | grep default | grep 464-xlatltewan &>/dev/null
    if [ $? -ne 0 ];then
      fct_echo_log "Failure: 464xlat route doesn't exist!"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    else
      [ "R${DEBUG}" = "R1" ] && set +x ; return 0
    fi
  fi
}

#check ipv4 lan acl rule
fct_Check_tmo_lan_ipv4_acl_rule()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #http
  HttpDisable=$(echo "$1" |jq '.HttpDisabled'|sed 's/"//g')
  fct_get_db ${HttpDisable} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No HttpDisable in DB (${HttpDisable})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "$Target" = "false" ];then
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 80" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv4 HttpDisable failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 80" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv4 HttpDisable set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #icmp
  IcmpEchoReqDisabled=$(echo "$1" |jq '.IcmpEchoReqDisabled'|sed 's/"//g')
  fct_get_db ${IcmpEchoReqDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No IcmpEchoReqDisabled in DB (${IcmpEchoReqDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p icmp -m icmp --icmp-type 8" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv4 IcmpEchoReqDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p icmp -m icmp --icmp-type 8" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv4 IcmpEchoReqDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #SshDisabled
  SshDisabled=$(echo "$1" |jq '.SshDisabled'|sed 's/"//g')
  fct_get_db ${SshDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No SshDisabled in DB (${SshDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 22" |grep ACCEPT |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: SshDisabled: $Target, acl of ipv4 SshDisabled set failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
  
  #Tr69Disabled
  Tr69Disabled=$(echo "$1" |jq '.Tr69Disabled'|sed 's/"//g')
  fct_get_db ${Tr69Disabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No Tr69Disabled in DB (${Tr69Disabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 7547" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv4 Tr69Disabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`iptables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 7547" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv4 Tr69Disabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
}

#check ipv6 lan acl rule
fct_Check_tmo_lan_ipv6_acl_rule()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  #http
  HttpDisable=$(echo "$1" |jq '.HttpDisabled'|sed 's/"//g')
  fct_get_db ${HttpDisable} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No HttpDisable in DB (${HttpDisable})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "$Target" = "false" ];then
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 80" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv6 HttpDisable failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 80" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: HttpDisable: $Target, the acl of ipv6 HttpDisable set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #icmp
  IcmpEchoReqDisabled=$(echo "$1" |jq '.IcmpEchoReqDisabled'|sed 's/"//g')
  fct_get_db ${IcmpEchoReqDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No IcmpEchoReqDisabled in DB (${IcmpEchoReqDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p ipv6-icmp -m icmp6 --icmpv6-type 128" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv6 IcmpEchoReqDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p ipv6-icmp -m icmp6 --icmpv6-type 128" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: IcmpEchoReqDisabled: $Target, acl of ipv6 IcmpEchoReqDisabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
  
  #SshDisabled
  SshDisabled=$(echo "$1" |jq '.SshDisabled'|sed 's/"//g')
  fct_get_db ${SshDisabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No SshDisabled in DB (${SshDisabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 22" |grep ACCEPT |wc -l`
    if [ $ruleNum -eq 0 ];then
      fct_echo_log "Failure: SshDisabled: $Target, acl of ipv6 SshDisabled set failed"
      [ "R${DEBUG}" = "R1" ] && set +x ; return 1
    fi
  fi
  
  #Tr69Disabled
  Tr69Disabled=$(echo "$1" |jq '.Tr69Disabled'|sed 's/"//g')
  fct_get_db ${Tr69Disabled} Value
  if [ "R$Value" = "R" ];then
    fct_echo_log "Failure: No Tr69Disabled in DB (${Tr69Disabled})"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  else
    Target=${Value}
    if [ "${Target}" = "false" ];then
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 7547" |grep ACCEPT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv6 Tr69Disabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    else
      ruleNum=`ip6tables-save |grep "INPUT_LAN_ACCESS -i br+ -p tcp -m tcp --dport 7547" |grep REJECT |wc -l`
      if [ $ruleNum -eq 0 ];then
        fct_echo_log "Failure: Tr69Disabled: $Target, acl of ipv6 Tr69Disabled set failed"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    fi
  fi
}
fct_collect_error()
{
#P1:error show context
  errProInfo+=("Failure:$1\n");
}

fct_error()
{
#P1: context
  echo "Failure: $1";
  errProInfo+=("Failure:$1\n");
}

fct_basic_status()
{
#P1:process name
  file=$(which $1)
  [ $? -eq 0 ] || fct_error "cannot find $1 procedure file"
  [ -x "$file" ] || fct_error "procedure $file is NOT executable"

  ps aux | grep "$1" | grep -v "\<grep\>";
  return 0;
}

fct_do_check_dnsmasq()
{
  echo "${FUNCNAME[0]}"
  ls /var/run/dnsmasq/dnsmasq.cfg*c.pid || (fct_error "$1 pidfile not exist, please check"; return -1;)
  cat /var/run/dnsmasq/dnsmasq.cfg*c.pid
  netstat -pan | grep ":53\>" && fct_error "$1 default port[53] are listening, please check if someone alse has occupied"
  return 0;
}

fct_do_check_odhcpd()
{
  echo "${FUNCNAME[0]}"

  netstat -pan | grep ":547\>";
  return 0;
}

fct_do_check_ntpd()
{
  echo "${FUNCNAME[0]}";

  netstat -pan | grep "ntpd\>";
  cfgcli -g InternetGatewayDevice.WANDevice.2.WANConnectionDevice.1.WANIPConnection.1.X_ALU-COM_WanAccessCfg.NtpPort
  return 0;
}

fct_do_check_sshd()
{
  echo "${FUNCNAME[0]}";

  netstat -pan | grep sshd聽| grep LISTEN;
  return 0;
}

fct_do_check_lighttpd()
{
  echo "${FUNCNAME[0]}";

  netstat -pan | grep "lighttpd";
  return 0;
}

fct_do_check_464xlatcfg()
{
  echo "${FUNCNAME[0]}"
  
  ifconfig;
  return 0;
}

fct_do_check_netifd()
{
  echo "${FUNCNAME[0]}"
  return 0;
}

fct_Check_Forwarding_Processes()
{
  set -x 
  plist=$(echo $1 | jq '.ProcessList[]'|sed 's/[",]//g')
  
#echo "plist=$plist"
  fCnt=0;
  errProInfo=()
  for pName in $plist;
  do
    echo "fCnt=$fCnt"
    #echo "pName=$pName"
    pid=$(pidof $pName);
    if [ $? ]; then
      fct_basic_status "$pName"
      local flag_basic=$?;
      fct_do_check_$pName $pName
      local flag_indiv=$?;
      if [ $flag_basic -ne 0 ] || [ $flag_indiv -ne 0 ];then
        let fCnt++;
      fi
    fi
  done

  echo "Result of check forwarding processes:"
  echo -e ${errProInfo[@]}
  set +x 
  return $fCnt;
}

fct_Check_kernel_module()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
#  set -x
  local konum i rc kmodule
  konum=$(echo  "$1" |jq '.kolist|length')
  if [ "R$konum" != "R" ] && [ "$konum" != "null" ];then
    for (( i = 0 ; i < $konum ; i ++ ))
    do
      kmodule=$(echo  "$1" |jq '.kolist['$i']'|sed 's/"//g')
	  lsmod|grep ${kmodule}
      if [ $? -ne 0 ];then
        fct_echo_log "Failure: kmodule ${kmodule} is presence"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
    done
  else
    fct_echo_log "Failure: koList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}
#check Core Network begin
fct_WanPing6_Cap_Check()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i Target Value WanItf IPVersion WaitTimer ipvalue
  nbr=$(echo  "$1" |jq '.TargetList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      Target=$(echo  "$1" |jq '.TargetList['$i'].Target'|sed 's/"//g')
      if [ "R$Target" = "R" ] || [ "$Target" = "null" ];then
        fct_echo_log "Failure: .TargetList[$i].Target is not defined"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi

      IPVersion=$(echo  "$1" |jq '.TargetList['$i'].IPVersion'|sed 's/"//g')
      if [ "R$IPVersion" != "R" ] && [ "$IPVersion" != "null" ];then
        IPVersion="-${IPVersion}"
      else
        IPVersion=
      fi

      WaitTimer=$(echo  "$1" |jq '.TargetList['$i'].WaitTimer'|sed 's/"//g')
      if [ "R$WaitTimer" != "R" ] && [ "$WaitTimer" != "null" ];then
        WaitTimer="-W ${WaitTimer}"
      else
        WaitTimer=
      fi

      WanItf=$(echo  "$1" |jq '.TargetList['$i'].WanItf'|sed 's/"//g')
	  
      WanExpect=$(echo  "$1" |jq '.TargetList['$i'].WanExpect'|sed 's/"//g')
      if [ "R$WanExpect" = "R" ] || [ "$WanExpect" = "null" ];then
        WanExpect=2  
      fi
	  
      echo > /tmp/pingtest1.log
      if [ "R$WanItf" != "R" ] && [ "$WanItf" != "null" ];then
        fct_echo_log "WanItf ${WanItf}"
        tcpdump -i ${WanItf} -n > /tmp/pingtest1.log &
      else
        tcpdump -i rmnet_data0 -n > /tmp/pingtest1.log &	  
      fi
	  sleep 1
      ping ${IPVersion} -c 1 ${WaitTimer} ${Target} > /tmp/pingtest0.log
      if [ $? -ne 0 ];then
        ipvalue=$(grep PING /tmp/pingtest0.log | awk '{print $3}'| sed 's/(//' |sed 's/)://')
        sleep 3
        pidof tcpdump |xargs kill -SIGINT	
        value=$(cat /tmp/pingtest1.log | grep "${ipvalue}"|grep -rin "ICMP6, echo reply"| wc -l)	
		
        if [ "R$ipvalue" = "R" ] || [ "$ipvalue" = "null" ];then
          fct_echo_log "Failure: There is no ip resolved!"
        fi		
        if [ ${value} -lt ${WanExpect} ];then
          fct_echo_log "Failure: There are only (${value}) reply!"
        fi	
        fct_echo_log "Failure: Ping failure (${Target}), please check DNS if bad address, otherwise check ROUTE"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
        ipvalue=$(grep PING /tmp/pingtest0.log | awk '{print $3}'| sed 's/(//' |sed 's/)://')
        sleep 3
        pidof tcpdump |xargs kill -SIGINT	
        value=$(cat /tmp/pingtest1.log | grep "${ipvalue}"|grep -rin "ICMP6, echo reply" | wc -l)	
        if [ ${value} -lt ${WanExpect} ];then
          fct_echo_log "Failure: There are only (${value}) reply!"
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
fct_WanPing4_Cap_Check()
{
  [ "R${DEBUG}" = "R1" ] && set -x 
  local nbr i Target Value WanItf IPVersion WaitTimer ipvalue
  local ipvalue ipvalue1 ipvalue2 ipvalue3 ipvalue4 ip6Seg
  local pingrc
  
  nbr=$(echo  "$1" |jq '.TargetList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
    for (( i = 0 ; i < $nbr ; i ++ ))
    do
      Target=$(echo  "$1" |jq '.TargetList['$i'].Target'|sed 's/"//g')
      if [ "R$Target" = "R" ] || [ "$Target" = "null" ];then
        fct_echo_log "Failure: .TargetList[$i].Target is not defined"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi

      IPVersion=$(echo  "$1" |jq '.TargetList['$i'].IPVersion'|sed 's/"//g')
      if [ "R$IPVersion" != "R" ] && [ "$IPVersion" != "null" ];then
        IPVersion="-${IPVersion}"
      else
        IPVersion=
      fi

      WaitTimer=$(echo  "$1" |jq '.TargetList['$i'].WaitTimer'|sed 's/"//g')
      if [ "R$WaitTimer" != "R" ] && [ "$WaitTimer" != "null" ];then
        WaitTimer="-W ${WaitTimer}"
      else
        WaitTimer=
      fi

      WanItf=$(echo  "$1" |jq '.TargetList['$i'].WanItf'|sed 's/"//g')
      WanExpect=$(echo  "$1" |jq '.TargetList['$i'].WanExpect'|sed 's/"//g')
      if [ "R$WanExpect" = "R" ] || [ "$WanExpect" = "null" ];then
        WanExpect=2  
      fi
	  
      Itf464=$(echo  "$1" |jq '.TargetList['$i'].Itf464'|sed 's/"//g')	
      Expect464=$(echo  "$1" |jq '.TargetList['$i'].Expect464'|sed 's/"//g')
      if [ "R$Expect464" = "R" ] || [ "$Expect464" = "null" ];then
        Expect464=1
      fi	  
	  	  
      if [ "R$WanItf" != "R" ] && [ "$WanItf" != "null" ];then
        fct_echo_log "WanItf ${WanItf}"
        tcpdump -i ${WanItf} -n > /tmp/pingtest1.log &
      else
        tcpdump -i rmnet_data0 -n > /tmp/pingtest1.log &	  
      fi
	  
      if [ "R$Itf464" != "R" ] && [ "$Itf464" != "null" ];then
        fct_echo_log "Itf464 ${Itf464}"
        tcpdump -i ${Itf464} -n > /tmp/pingtest2.log &
      else
        tcpdump -i 464xlat_ltewan -n > /tmp/pingtest2.log &	  
      fi	  
	  sleep 1
	  
      ping ${IPVersion} -c 1 ${WaitTimer} ${Target} > /tmp/pingtest0.log
	  pingRc=$?	  
	  
      ipvalue=$(grep PING /tmp/pingtest0.log | awk '{print $3}'| sed 's/(//' |sed 's/)://')
      if [ "R$ipvalue" = "R" ] || [ "$ipvalue" = "null" ];then
        fct_echo_log "Failure: There is no ip resolved!"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
		ipvalue1=$(echo $ipvalue |awk -F. '{print $1}')
		ipvalue2=$(echo $ipvalue |awk -F. '{print $2}')
		ipvalue3=$(echo $ipvalue |awk -F. '{print $3}')
		ipvalue4=$(echo $ipvalue |awk -F. '{print $4}')		  
		ip6Seg=$(printf "%x%02x:%x%02x" ${ipvalue1} ${ipvalue2} ${ipvalue3} ${ipvalue4})
        fct_echo_log "ip6Seg: ${ip6Seg} ipvalue1:${ipvalue1}, ipvalue2:${ipvalue2}, ipvalue3:${ipvalue3} ,ipvalue4:${ipvalue4}!"		
      fi			
      sleep 3
      pidof tcpdump |xargs kill -SIGINT	
		
      value=$(cat /tmp/pingtest1.log | grep "${ip6Seg}"|grep -rin "ICMP6, echo reply"| wc -l)	
      if [ ${value} -lt ${WanExpect} ];then
        fct_echo_log "Failure: There are only (${value}) ip6Seg: ${ip6Seg} init ipv6 reply from wan!"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1		
      fi	
		
      value=$(cat /tmp/pingtest2.log | grep "${ipvalue}"|grep -rin "ICMP echo reply"| wc -l)	
      if [ ${value} -lt ${Expect464} ];then
        fct_echo_log "Failure: There are only (${value}) ipv4 reply for 464 interface!"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1		
      fi	
		
      value=$(cat /tmp/pingtest2.log | grep "${ip6Seg}"|grep -rin "ICMP6, echo reply"| wc -l)	
      if [ ${value} -lt ${Expect464} ];then
        fct_echo_log "Failure: There are only (${value}) ipv6 reply for 464 interface!"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1		
      fi

      if [ ${pingRc} -ne 0 ];then
        fct_echo_log "Failure: Ping failure (${Target}), please check DNS if bad address, otherwise check ROUTE"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      else
          fct_echo_log "Success: ping check success!"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 0				
      fi	  
    done
  else
    fct_echo_log "Failure: TargetList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  [ "R${DEBUG}" = "R1" ] && set +x ; return 0
}


fct_Check_DNS_Resolution_capCheck()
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
      dns=$(cat /tmp/resolv.conf.auto | awk '{print $2}')
      fct_echo_log "Info: gwj dns:$dns"
      for ip in $dns
      do
        ping -c2 $ip >/dev/null 2>&1
        if [ $? -eq 0 ];then
          dns=($ip)
          fct_echo_log "Info: the DNS server is $dns in $NameServer"
          break
        else
          continue
        fi
      done
	  
      fct_echo_log "Info: gwj 222 dns:$dns"
	  
      if [ "R${dns}" = "R" ] ;then
        fct_echo_log "Failure: No DNS server defined in File - $NameServer "
        RC=1 && continue
      else
        DNS=( $dns )
      fi
      fct_echo_log "Info: gwj DNS:$DNS"	  

      if [ "$URLType" = "DB" ];then
        URLParameterPath=$(echo  "$1" |jq '.URLList['$i'].URLParameterPath'|sed 's/"//g')
        if [ "R$URLParameterPath" = "R" ] || [ "$URLParameterPath" = "null" ];then
          fct_echo_log "Failure: .URLList[$i].URLParameterPath is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi
        fct_get_db $URLParameterPath DBValue
        #url=$(cfgcli -g $URLParameterPath 2>/dev/null|awk -F= '{print $2}')
        fct_echo_log "Info:  ACS URL is $DBValue"
        URL=$(echo $DBValue | awk -F'[/:]' '{print $4}')
        if [ "R$URL" = "R" ] || [ "$URL" = "null" ];then
          fct_echo_log "Failure: URL is not converted from $URL"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi        
      elif  [ "$URLType" = "Exact" ];then
        URL=$(echo  "$1" |jq '.URLList['$i'].URL'|sed 's/"//g')
        if [ "R$URL" = "R" ] || [ "$URL" = "null" ];then
          fct_echo_log "Failure: .URLList[$i].URL is not defined"
          [ "R${DEBUG}" = "R1" ] && set +x ; return 1
        fi		
      else
        fct_echo_log "Failure: URLList is not defined"
        [ "R${DEBUG}" = "R1" ] && set +x ; return 1
      fi
	  
        WanItf=$(echo  "$1" |jq '.TargetList['$i'].WanItf'|sed 's/"//g')
	  
        WanExpect=$(echo  "$1" |jq '.TargetList['$i'].WanExpect'|sed 's/"//g')
        if [ "R$WanExpect" = "R" ] || [ "$WanExpect" = "null" ];then
          WanExpect=2  
        fi
	  
        echo > /tmp/nslookuptest0.log
        echo > /tmp/nslookuptest1.log
        if [ "R$WanItf" != "R" ] && [ "$WanItf" != "null" ];then
          fct_echo_log "WanItf ${WanItf}"
          tcpdump -i ${WanItf} -n > /tmp/nslookuptest1.log &
        else
          tcpdump -i rmnet_data0 -n > /tmp/nslookuptest1.log &	  
        fi
	    sleep 1
	    nslookup $URL > /tmp/nslookuptest0.log
	    sleep 3
	    pidof tcpdump |xargs kill -SIGINT	
	    cat /tmp/nslookuptest0.log|grep -E "an't find|connection timed out" &>/dev/null		
	    if [ $? -eq 0 ];then
          fct_echo_log "Failure:  Failed to resolve $URL"		  
          RC=1
		  requestV4Ct=$(cat /tmp/nslookuptest1.log |grep "${URL}"|grep ".53:"|grep "A?" |wc -l)
		  dnsV4Id=$(cat /tmp/nslookuptest1.log |grep "${URL}"|grep ".53:"|grep "A?" |awk '{print $6}'|sed 's/+//g')
		  replyV4Ct=$(cat /tmp/nslookuptest1.log |grep "${dnsV4Id}"|grep ".53"|grep " A " |wc -l)
          if [ ${requestV4Ct} -lt 1 ];then		  
            fct_echo_log "Failure:  There are only ${requestV4Ct} A request for ${URL}"			      
          fi
          if [ ${replyV4Ct} -lt ${WanExpect} ];then			  
            fct_echo_log "Failure:  There are only ${replyV4Ct} A reply for ${URL}"			      
          fi		  
		  requestV6Ct=$(cat /tmp/nslookuptest1.log |grep "${URL}"|grep ".53:"|grep "AAAA?" |wc -l)
		  dnsV6Id=$(cat /tmp/nslookuptest1.log |grep "${URL}"|grep ".53:"|grep "AAAA?" |awk '{print $6}'|sed 's/+//g')
		  replyV6Ct=$(cat /tmp/nslookuptest1.log |grep "${dnsV6Id}"|grep ".53"|grep " AAAAA " |wc -l)	
          if [ ${requestV6Ct} -lt 1 ];then		  
            fct_echo_log "Failure:  There are only ${requestV6Ct} AAAA request for ${URL}"			      
          fi	  
          if [ ${replyV6Ct} -lt ${WanExpect} ];then			  
            fct_echo_log "Failure:  There are only ${replyV6Ct} AAAA reply for ${URL}"			      
          fi		                   		  		  
	    else
          fct_echo_log "Info:  Succeed to resolve $URL"
	    fi
        rm /tmp/nslookuptest*.log	
    done
  else
    fct_echo_log "Failure: URLList is not defined"
    [ "R${DEBUG}" = "R1" ] && set +x ; return 1
  fi
  #[ "R${DEBUG}" = "R1" ] && set +x ; return 0
  [ "R${DEBUG}" = "R1" ] && set +x ; return $RC
}
