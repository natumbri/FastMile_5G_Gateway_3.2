#!/bin/bash
#This tool is used to collect the information for debug.
#1. collect_info.sh CONTROLLER or MODEM   - collect local files and tar them into 1.tar.gz in history directory
#2. collect_info.sh DUMP CONTROLLER|MODEM - collect more files (d + tc + ramoops) than 1
#3. collect_info.sh                       - collect both controller & modem files and archive them into 1 file. 

CONFIG=/etc/hb/HB_Config.json
SSHFSIP=[fe80::200:ff:fe00:1]%rmnet_mhi_sw0
MODEMIP=fe80::200:ff:fe00:1%rmnet_mhi_sw0
COLLECT_INFO_CONF=/etc/hb/collect_info.json
TMPDIR=/tmp/log/history
AICActionDirectory=/log/actions
AICDetectorDirectory=/log/detectors
BOOTSEQ=/configs/BOOTSEQ

LIST_CONF=(\
ALL,Command,"COLOR=N d 1",general.log,PLTLog \
CONTROLLER,Command,"COLOR=N d 6",netifd.log,NetLog \
ALL,Command,"df -h",df_info,PLTLog \
ALL,Command,"free",free_info,PLTLog \
ALL,Command,"ps -e -o user -o pid -o ppid -o %cpu -o cputime -o %mem -o caught -o nlwp -o psr -o vsz -o rss -o trs -o cmd -H",ps_info,PLTLog \
ALL,Command,"COLOR=N d 4",meminfo,PLTLog \
CONTROLLER,Command,"iptables-save",iptables.log,NetLog \
CONTROLLER,Command,"ip6tables-save",ip6tables.log,NetLog \
ALL,Command,"syscfg show",syscfg.log,PLTLog \
MODEM,File,"/sys/kernel/debug/ipc_logging/ep-pcie-short/log",pcie.log,PLTLog \
ALL,File,"/log/lowSeverity",lowSeverity,OSLog \
ALL,File,"/log/lowSeverity.1",lowSeverity.1,OSLog \
ALL,File,"/log/os/highSeverity",highSeverity,OSLog \
ALL,File,"/log/os/highSeverity.1",highSeverity.1,OSLog \
CONTROLLER,File,"/log/os/local7",local7,WebLog \
CONTROLLER,File,"/log/os/local7.1",local7.1,WebLog \
ALL,File,"/log/watchdog.log",watchdog.log,WDLog \
CONTROLLER,File,"/proc/bt.log",bt.log,BTLog \
ALL,File,"/configs/uptime",uptime,PLTLog \
ALL,File,"/configs/date.conf",date.conf,PLTLog \
ALL,File,"/tmp/platform.log",platform.log,PLTLog \
ALL,File,"/tmp/pcd.log",pcd.log,PLTLog \
ALL,File,"/tmp/init_script.log",init_script.log,PLTLog \
ALL,File,"/tmp/init_script.log.1",init_script.log.1,PLTLog \
CONTROLLER,File,"/tmp/xlat.log",xlat.log,NetLog \
ALL,File,"/proc/meminfo",meminfo_proc.log,PLTLog \
ALL,File,"/configs/reset_counter",reset_counter.log,PLTLog \
ALL,File,"/configs/reboot_history",reboot_history.log,PLTLog \
ALL,File,"/configs/wd_reset_counter",wd_reset_counter.log,PLTLog \
ALL,File,"/configs/wd_reset_history",wd_reset_history.log,PLTLog \
CONTROLLER,File,"/configs/SWMState",SWMState.log,PLTLog \
ALL,File,"/configs/ModemSWMState",ModemSWMState.log,PLTLog \
ALL,File,"/tmp/RebootCounter",RebootCounter.log,PLTLog \
ALL,File,"/root/.ash_history",CommandHistory.log,PLTLog \
ALL,File,"/log/local6",local6,AppLog \
ALL,File,"/log/local6.1",local6.1,AppLog \
ALL,File,"/log/local4",local4,AppLog \
ALL,File,"/log/local4.1",local4.1,AppLog \
ALL,File,"/configs/BOOTSEQ",BOOTSEQ,PLTLog \
MODEM,File,"/tmp/BOOTSEQ",IPQ_BOOTSEQ,PLTLog \
ALL,File,"/proc/mounts",mounts,PLTLog \
CONTROLLER,File,"/proc/pl_lk",pl_lk,PLTLog \
CONTROLLER,File,"/sys/fs/pstore/console-ramoops-0",console_ramoops_0,PLTLog \
)

fct_process_dmesg()
{
  #P1:dmesg file
  
  uptime_ts=`cat /proc/uptime | awk '{ print $1}'`
  #echo $uptime_ts
  cat $1 | awk -v uptime_ts=$uptime_ts 'BEGIN {
    now_ts = systime();
    start_ts = now_ts - uptime_ts;
    #print "system start time seconds:", start_ts;
    #print "system start time:", strftime("[%Y/%m/%d %H:%M:%S]", start_ts);
 }
{
    print strftime("[%Y/%m/%d %H:%M:%S]", start_ts + substr($1, 2, length($1) - 2)), $0
}'
}
fct_add_prefix_to_file()
{
  #P1: File
  #P2: log type
  if [ ! -f $1 ];then
      return
  else
      local filename=$(basename $1)
      local dirname=$(dirname $1)
      mv $1 ${dirname}/${PREFIX}_$2_${DATE}_${filename}
  fi
}
fct_collect_instant_network_info()
{
  #P1: directory 
  #P2: CONTROLLER or MODEM
  local pwd=$PWD cpid i
  echo "--------------------------ifconfig--------------------------" >$1/network.log
  ifconfig -a >>$1/network.log
  echo "--------------------------brctl--------------------------" >>$1/network.log
  brctl show >>$1/network.log
  echo "--------------------------ip--------------------------" >>$1/network.log
  ip -d link  2>/dev/null >>$1/network.log
  if [ $? -ne 0 ];then
    ip link  2>/dev/null >>$1/network.log
  fi
  echo "--------------------------netstat -pan--------------------------" >>$1/network.log
  netstat -pan  >>$1/network.log

  echo "--------------------------route info--------------------------" >>$1/network.log
  ip route  >>$1/network.log

  echo "--------------------------route6 info--------------------------" >>$1/network.log
  ip -6 route  >>$1/network.log
  
  fct_add_prefix_to_file $1/network.log NetLog
  
#  d 19 >>$1/network.log
#  fct_add_prefix_to_file $1/network.log NetLog
  
#  iptables-save >$1/iptables.log
#  fct_add_prefix_to_file $1/iptables.log NetLog
#  
#  ip6tables-save >$1/ip6tables.log
#  fct_add_prefix_to_file $1/ip6tables.log NetLog
  
  pidof cfgmgr &>/dev/null
  if [ $? -eq 0 ];then
       echo >$1/dumpwan.log
       cfgcli dumpwan  2>/dev/null >$1/dumpwan.log &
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
       	kill -9 ${cpid}  &>/dev/null
       fi
  	
       fct_add_prefix_to_file $1/dumpwan.log NetLog
  fi
  
  if [ -d /etc/config ];then
    cd /etc/config && tar -hcvf $1/uciconfig.tar -C /etc/config . &>/dev/null
    fct_add_prefix_to_file $1/uciconfig.tar Conf
  fi
  cd $pwd
  
  if [ -d /overlay/upper ];then
  	ls -lR /overlay/upper 2>/dev/null >>$1/filelist.log
#  elif  [ -d /tmp/root/upper ];then
#  	ls -lR /tmp/root/upper 2>/dev/null >>$1/filelist.log
  fi
  ls -lR /configs 2>/dev/null >>$1/filelist.log
  ls -lR /log 2>/dev/null >>$1/filelist.log
  ls -lR /tmp 2>/dev/null >>$1/filelist.log
  [ "$2" = "CONTROLLER"  ] && ls -lR /swr 2>/dev/null >>$1/filelist.log
  
  fct_add_prefix_to_file $1/filelist.log PLTLog
}
fct_remove_sensitive_info()
{
  #P1: input log file	
  [ ! -f $1 ] && return
  sed -i -e '/<SerialNumber>.*<\/SerialNumber>/c\ Processed SerialNumber' \
         -e '/name=Device.ManagementServer.Password&value/c\ Processed Password' \
         -e '/<Name>Device.ManagementServer.ConnectionRequestURL<\/Name>/{n;s/<Value.*/Processed Value/}' \
         -e '/\.IPAddress<\/Name>/{n;s/<Value.*/Processed IPAddress/}' \
         -e '/<Name>Device.DeviceInfo.SerialNumber<\/Name>/{n;s/<Value.*/Processed Device.DeviceInfo.SerialNumber/}' \
         -e '/<Name>Device.DeviceInfo.X_TMOBILE.MACAddress<\/Name>/{n;s/<Value.*/Processed Device.DeviceInfo.X_TMOBILE.MACAddress/}' \
         -e '/<Name>Device.ManagementServer.Password<\/Name>/{n;s/<Value.*/Processed Device.ManagementServer.Password/}' \
         -e '/<Name>Device.DeviceInfo.X_TMOBILE.GlobalIPAddress<\/Name>/{n;s/<Value.*/Processed Device.DeviceInfo.X_TMOBILE.GlobalIPAddress/}' \
         -e '/Username<\/Name>/{n;s/<Value.*/Processed Username/}' \
         -e '/\.IMSI<\/Name>/{n;s/<Value.*/Processed IMSI/}' \
         -e '/\.ICCID<\/Name>/{n;s/<Value.*/Processed ICCID/}' \
         -e '/\.IPAddressV[46]<\/Name>/{n;s/<Value.*/Processed IPAddress/}' \
         -e '/\.MACAddress<\/Name>/{n;s/<Value.*/Processed MACAddress/}' \
         -e '/\.BSSID<\/Name>/{n;s/<Value.*/Processed BSSID/}' \
         -e '/\.SSID<\/Name>/{n;s/<Value.*/Processed SSID/}' $1  
}	
fct_check_target_partition_space()
{
	#P1: target directory to be checked for available space
	#P2: requested file
	#P3: file number to be deleted
	local i
	local aval=$(df -k $1|tail -n 1|awk '{print $4}')
	aval=$(( ${aval} * 1024 ))
	local request=$(ls -l $2 |awk '{print $5}')
	fct_echo "Info: Request space(${request}), Available space(${aval})"
	if [ ${aval} -lt ${request} ];then
		for (( i = ${3}+1 ; i > 0 ; i -- ))
		do
			[ -f $1/${i}.tar.gz ] && {
				fct_echo "Info: Delete $1/${i}.tar.gz to release space"
				rm -f $1/${i}.tar.gz
				aval=$(df -k $1|tail -n 1|awk '{print $4}')
				aval=$(( ${aval} * 1024 ))
				[ ${aval} -gt ${request} ] && break
			}
		done
	fi
}	
fct_collect_log()
{
  #P1: logging nbr
  #P2: logging directory
  #P3: CONTROLLER or MODEM
  local i nbr Category Type Name ArchiveFile FileType 
  local pwd=$PWD

  if [ -f ${BOOTSEQ} ];then
  	RANDOM_NBR=$(cat ${BOOTSEQ})
  else
    RANDOM_NBR=
  fi
  if [ "R${PERIODIC_BACKUP}" = "R" ];then
    if [ -f  $2/log_hist ];then
      tail -n 40 $2/log_hist >/tmp/log_hist$$
      mv -f /tmp/log_hist$$ $2/log_hist
    fi
    fct_echo "Backup file - Start (BootSeq=${RANDOM_NBR})" >>$2/log_hist
  fi
  
  fct_get_json ${CONFIG} ".DiagMgntParams.AppTraceDirectory" AppTraceDirectory
  fct_get_json ${CONFIG} ".DiagMgntParams.SysLogOwnLowSeverityDirectory" SysLogOwnLowSeverityDirectory
  fct_get_json ${CONFIG} ".DiagMgntParams.SysLogOwnHighSeverityDirectory" SysLogOwnHighSeverityDirectory
  fct_get_json ${CONFIG} ".DiagMgntParams.OSLogDirectory" OSLogDirectory
  
  if [ "R${PERIODIC_BACKUP}" = "R" ];then
#    [ -f $2/$1.tar.gz ] && rm -rf $2/$1.tar.gz
    i=$1
    while [ $i -ge 1 ]
    do
      #[ -d $2/${i} ] && mv $2/${i} $2/$(( ${i} +1 ))
      [ -f $2/${i}.tar.gz ] && mv -f $2/${i}.tar.gz $2/$(( ${i} +1 )).tar.gz
      i=$(( $i - 1 ))
    done
  fi
  
  
  #Delete old files if any
  rm -rf ${TMPDIR}/${TARGET_DIR}
  if [ "R${PERIODIC_BACKUP}" = "R" ];then
    #[ ! -d $2/${TARGET_DIR} ] && mkdir -p $2/${TARGET_DIR}
    [ ! -d ${TMPDIR}/${TARGET_DIR} ] && mkdir -p ${TMPDIR}/${TARGET_DIR}
  else
    rm -rf /tmp/periodic_backup/* &>/dev/null
    [ ! -d /tmp/periodic_backup ] && mkdir -p /tmp/periodic_backup
    ln -s /tmp/periodic_backup ${TMPDIR}/${TARGET_DIR}
  fi
  
  fct_collect_instant_network_info ${TMPDIR}/${TARGET_DIR} $3
	local cmdnbr=`echo ${#LIST_CONF[@]}`
	for (( i = 0; i < $cmdnbr ; i ++ ))
	do
	  Category=$(echo "${LIST_CONF[i]}"|awk -F, '{print $1}')
	  if [ "${Category}" = "ALL" ] || [ "${Category}" = "$3" ];then
	  	Type=$(echo "${LIST_CONF[i]}"|awk -F, '{print $2}')
	  	Name=$(echo "${LIST_CONF[i]}"|awk -F, '{print $3}')
	  	ArchiveFile=$(echo "${LIST_CONF[i]}"|awk -F, '{print $4}')
	  	FileType=$(echo "${LIST_CONF[i]}"|awk -F, '{print $5}')
#	  	fct_echo "Info:$Type $Name $ArchiveFile $FileType"
	  	if [ "${Type}" = "File" ];then
	  		if [ -f ${Name} ];then
	  	  		cp ${Name} ${TMPDIR}/${TARGET_DIR}/${ArchiveFile} 2>/dev/null
	  	  		fct_add_prefix_to_file ${TMPDIR}/${TARGET_DIR}/${ArchiveFile} ${FileType}
	  		fi
	  	elif [ "${Type}" = "Command" ];then
	  		eval "${Name}" &> ${TMPDIR}/${TARGET_DIR}/${ArchiveFile}
	  		fct_add_prefix_to_file ${TMPDIR}/${TARGET_DIR}/${ArchiveFile} ${FileType}
	  	fi
	  fi
	done

#	local nbr=$(cat ${COLLECT_INFO_CONF} |jq '.CollectInfoList|length')
#	if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
#	  for (( i = 0 ; i < $nbr ; i ++ ))
#	  do
#	      Type=$(cat ${COLLECT_INFO_CONF} |jq '.CollectInfoList['$i'].Type'|sed 's/"//g')
#	      Type=$(echo $Type)
#	      Name=$(cat ${COLLECT_INFO_CONF} |jq '.CollectInfoList['$i'].Name'|sed 's/"//g')
#	      Name=$(echo $Name)
#	      ArchiveFile=$(cat ${COLLECT_INFO_CONF} |jq '.CollectInfoList['$i'].ArchiveFile'|sed 's/"//g')
#	      ArchiveFile=$(echo $ArchiveFile)
#	      FileType=$(cat ${COLLECT_INFO_CONF} |jq '.CollectInfoList['$i'].FileType'|sed 's/"//g')
#	      FileType=$(echo $FileType)
#	      
#	      if [ "R${Type}" = "R" ]||[ "R${Name}" = "R" ]||[ "R${FileType}" = "R" ];then
#	      	continue
#	      fi
#	      if [ "${Type}" = "null" ]||[ "${Name}" = "null" ]||[ "${ArchiveFile}" = "null" ]||[ "${FileType}" = "null" ];then
#	      	continue
#	      fi
#	      
#	      if [ "${Type}" = "File" ];then
#	      	if [ -f ${Name} ];then
#            cp ${Name} ${TMPDIR}/${TARGET_DIR}/${ArchiveFile} 2>/dev/null
#            fct_add_prefix_to_file ${TMPDIR}/${TARGET_DIR}/${ArchiveFile} ${FileType}
#	      	fi
#	      elif [ "${Type}" = "Command" ];then
#	      	eval "${Name}" &> ${TMPDIR}/${TARGET_DIR}/${ArchiveFile}
#	      	fct_add_prefix_to_file ${TMPDIR}/${TARGET_DIR}/${ArchiveFile} ${FileType}
#	      fi
#	  done
#	fi
  
  
  dmesg > ${TMPDIR}/${TARGET_DIR}/dmesg
  fct_process_dmesg ${TMPDIR}/${TARGET_DIR}/dmesg >${TMPDIR}/${TARGET_DIR}/dmesg_timestamp.log
  fct_add_prefix_to_file ${TMPDIR}/${TARGET_DIR}/dmesg KernLog
  fct_add_prefix_to_file ${TMPDIR}/${TARGET_DIR}/dmesg_timestamp.log KernLog
  
   [ -d ${AppTraceDirectory} ] && {
#   	 fct_remove_sensitive_info ${AppTraceDirectory}/TrAgent.0
#   	 fct_remove_sensitive_info ${AppTraceDirectory}/TrAgent.1
     cd ${AppTraceDirectory} && tar -chf ${TMPDIR}/${TARGET_DIR}/AppTrace.tar -C ${AppTraceDirectory} .  2>/dev/null
   }
   fct_add_prefix_to_file ${TMPDIR}/${TARGET_DIR}/AppTrace.tar AppTrace

  if [ "R${PERIODIC_BACKUP}" != "R" ];then
    echo "${DATE}" > ${TMPDIR}/${TARGET_DIR}/periodic_backup
    fct_add_prefix_to_file ${TMPDIR}/${TARGET_DIR}/periodic_backup PLTLog
  fi
 
  rm -rf /tmp/${TARGET_DIR}.tar.gz
  cd ${TMPDIR}/${TARGET_DIR} && tar -czf /tmp/${TARGET_DIR}.tar.gz -C ${TMPDIR}/${TARGET_DIR} . 2>/dev/null
  cd $pwd
  
  fct_check_target_partition_space $2  /tmp/${TARGET_DIR}.tar.gz $1
  
  mv /tmp/${TARGET_DIR}.tar.gz $2
  chmod 600 $2/*

  #Delete temp files
  rm -rf ${TMPDIR}/${TARGET_DIR}
  if [ "R${PERIODIC_BACKUP}" != "R" ];then
    rm -rf /tmp/periodic_backup &>/dev/null
  else
  	[ -f $2/0.tar.gz ] && rm -f $2/0.tar.gz
    fct_echo "Backup file - Done (BootSeq=${RANDOM_NBR})" >>$2/log_hist
  fi
}

fct_backup_log()
{
  #P1: CONTROLLER, MODEM
  fct_echo Backup Log : Starting!
  if [ "$1" = "CONTROLLER" ];then
    [ ${CrashCollectionNbr} -gt 0 ]&& fct_collect_log ${CrashCollectionNbr} ${CrashCollectionDirectory} CONTROLLER
  else
    [ ${CrashCollectionNbr} -gt 0 ]&& fct_collect_log ${CrashCollectionNbr} ${CrashCollectionDirectory} MODEM
  fi
  fct_echo Backup Log : Done!
}
fct_collect_d()
{
  fct_echo "Collect d : Start"
  COLOR=N d >${CrashCollectionDirectory}/generic/d.log
  fct_add_prefix_to_file ${CrashCollectionDirectory}/generic/d.log StatLog

  COLOR=N DEBUG=1 d 2 >${CrashCollectionDirectory}/generic/d_diag.log
  fct_add_prefix_to_file ${CrashCollectionDirectory}/generic/d_diag.log StatLog
  
  if [ -f /tmp/diag_test.log ];then
    cp /tmp/diag_test.log ${CrashCollectionDirectory}/generic/diag_test.log
    fct_add_prefix_to_file ${CrashCollectionDirectory}/generic/diag_test.log StatLog
  fi

  top -n 2 -d 1 -b >${CrashCollectionDirectory}/generic/top.log
  fct_add_prefix_to_file ${CrashCollectionDirectory}/generic/top.log PLTLog

  fct_echo "Collect d : Done"
}
fct_collect_network_info()
{
	#P1: CONTROLLER or MODEM
  fct_echo "Collect Network Info : Start"
#  echo "--------------------------ifconfig--------------------------" >${CrashCollectionDirectory}/generic/network.log
#  ifconfig -a >>${CrashCollectionDirectory}/generic/network.log
#  echo "--------------------------brctl--------------------------" >>${CrashCollectionDirectory}/generic/network.log
#  brctl show >>${CrashCollectionDirectory}/generic/network.log
#  echo "--------------------------ip--------------------------" >>${CrashCollectionDirectory}/generic/network.log
#  ip -d link  >>${CrashCollectionDirectory}/generic/network.log
#  echo "--------------------------netstat -pan--------------------------" >>${CrashCollectionDirectory}/generic/network.log
#  netstat -pan  >>${CrashCollectionDirectory}/generic/network.log
#
#  echo "--------------------------route info--------------------------" >>${CrashCollectionDirectory}/generic/network.log
#  ip route  >>${CrashCollectionDirectory}/generic/network.log
#
#  echo "--------------------------route6 info--------------------------" >>${CrashCollectionDirectory}/generic/network.log
#  ip -6 route  >>${CrashCollectionDirectory}/generic/network.log
#
#  fct_add_prefix_to_file ${CrashCollectionDirectory}/generic/network.log NetLog

  echo "--------------------------tc qdisc show--------------------------" >${CrashCollectionDirectory}/generic/qos.log
  tc -d qdisc show 2>/dev/null >>${CrashCollectionDirectory}/generic/qos.log
  echo "--------------------------tc qdisc statistics--------------------------" >>${CrashCollectionDirectory}/generic/qos.log
  tc -s qdisc show 2>/dev/null >>${CrashCollectionDirectory}/generic/qos.log
  echo "--------------------------tc class show--------------------------" >>${CrashCollectionDirectory}/generic/qos.log
  tc -d class show 2>/dev/null >>${CrashCollectionDirectory}/generic/qos.log
  echo "--------------------------tc class statistics--------------------------" >>${CrashCollectionDirectory}/generic/qos.log
  tc -s class show 2>/dev/null >>${CrashCollectionDirectory}/generic/qos.log
  echo "--------------------------tc filter show--------------------------" >>${CrashCollectionDirectory}/generic/qos.log
  tc -d filter show 2>/dev/null >>${CrashCollectionDirectory}/generic/qos.log
  echo "--------------------------tc filter statistics--------------------------" >>${CrashCollectionDirectory}/generic/qos.log
  tc -s filter show 2>/dev/null >>${CrashCollectionDirectory}/generic/qos.log
  fct_add_prefix_to_file ${CrashCollectionDirectory}/generic/qos.log QoSLog
  
#  if [ "$1" = "CONTROLLER" ];then
#  	echo "--------------------------netifd status--------------------------" >${CrashCollectionDirectory}/generic/netifd.log
#  	ubus call network.interface dump >>${CrashCollectionDirectory}/generic/netifd.log
#  	fct_add_prefix_to_file ${CrashCollectionDirectory}/generic/netifd.log NetLog
#  fi

  d 19 >${CrashCollectionDirectory}/generic/networkstats.log
  fct_add_prefix_to_file ${CrashCollectionDirectory}/generic/networkstats.log NetLog

  
  fct_echo "Collect Network Info : Done"
}
fct_prepare_env()
{
  local opid product sn imei
  fct_get_json ${CONFIG} ".DiagMgntParams.CrashCollectionNbr" CrashCollectionNbr
  fct_get_json ${CONFIG} ".DiagMgntParams.CrashCollectionDirectory" CrashCollectionDirectory
  [ ! -d ${CrashCollectionDirectory} ] && mkdir -p ${CrashCollectionDirectory}
  chmod 600 ${CrashCollectionDirectory}
  
  fct_get_json ${CONFIG} ".SysParams.AllInOne" AllInOne
}
fct_get_one_parameter()
{
	#P1: parameter path
	local i line key value dboutput cpid
  TMPFILE=/tmp/collect_info
  WAITTIMER=50
	
  echo >${TMPFILE}$$
  chmod 600 ${TMPFILE}$$

  #cfgcli -g $1 2>/dev/null  |grep -v " failed" | awk -F = '{print $NF}' >${TMPFILE}$$ &
  cfgcli -g $1 2>/dev/null  >${TMPFILE}$$ &
  cpid=$!
  for (( i = 0; i < ${WAITTIMER} ; i ++ ))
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
  	kill -9 ${cpid} &>/dev/null
  	wait ${cpid} 2>/dev/null
  fi
  cat ${TMPFILE}$$ |grep -v " failed" | awk -F = '{print $NF}'
  rm -rf ${TMPFILE}$$
}
fct_prepare_file_prefix()
{
	local msisdn identifer
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    opid=$(ri_host get OperatorID|awk '{print $2}')
  else
    opid=
  fi

  ri_host get Product &>/dev/null
  if [ $? -eq 0 ];then
    product=$(ri_host get Product|awk '{print $2}')
  else
    product=
  fi
  
  ri_host get SN &>/dev/null
  if [ $? -eq 0 ];then
    sn=$(ri_host get SN|awk '{print $2}')
  else
    sn=
  fi

  msisdn=
  identifer=
  pidof cfgmgr &>/dev/null
  if [ $? -eq 0 ];then
  	pidof CellularMgr &>/dev/null
  	if [ $? -eq 0 ];then
      msisdn=$(fct_get_one_parameter InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.USIM.MSISDN)
      msisdn=$(echo $msisdn)
#      msisdn=$(cfgcli -g InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.USIM.MSISDN 2>/dev/null|awk -F= '{print $2}')
      identifer=$(echo $msisdn)
    fi
  fi
  if [ "R${identifer}" = "R" ]||[ "${identifer}" = "NA" ];then
      ri_host get IMEI &>/dev/null
      if [ $? -eq 0 ];then
        identifer=$(ri_host get IMEI|awk '{print $2}')
      else
        identifer=
      fi
  fi

#  DATE="$(date '+%Y-%m-%d_%H-%M-%S%z')"  
   DATE="$(date '+%Y%m%dT%H%M%SZ')"   
  PREFIX=  
#  [ "R${opid}" != "R" ] && PREFIX=${opid}-
  [ "R${product}" != "R" ] && PREFIX=${PREFIX}${product}_
  [ "R${sn}" != "R" ] && PREFIX=${PREFIX}${sn}_
  [ "R${identifer}" != "R" ] && PREFIX=${PREFIX}${identifer}
  
  #PREFIX=${opid}-${product}_${sn}_${identifer}
}
fct_check_sshfs()
{
    fct_get_json ${CONFIG} ".SyncChannelParams.SSHFSControllerDirectoryList[0].Remote" Remote
    fct_get_json ${CONFIG} ".SyncChannelParams.SSHFSControllerDirectoryList[0].Local" Local
    [ ! -d ${Local} ] && mkdir -p ${Local}
    pidof sshfs &>/dev/null
    if [ $? -ne 0 ];then
      echo "Info: sshfs client is not running, start sshfs now!"
      start-stop-daemon -S -b -x sshfs -- root@${SSHFSIP}:${Remote} ${Local} -o auto_unmount -f -o reconnect -o nonempty -o cache=no 
#      /usr/bin/sshfs root@[fe80::200:ff:fe00:1]%rmnet_mhi_sw0:/log /tmp/modem/log -o auto_unmount -f -o reconnect -o nonempty -o cache=no

      sleep 1
      pidof sshfs &>/dev/null
      if [ $? -ne 0 ];then
        fct_echo "Failure: Mount modem (${SSHFSIP}:${Remote}) to local (${Local}),skip collecting modem log!" 
        return 1
      fi
    fi
    return 0
}
fct_collect_ramoops_log()
{
  fct_echo "Collect RAM OOPS Log : Start"
  local line file
  [ ! -d ${CrashCollectionDirectory}/ramoops ] && mkdir -p ${CrashCollectionDirectory}/ramoops && chmod 600 ${CrashCollectionDirectory}/ramoops 
  rm -rf ${CrashCollectionDirectory}/ramoops/*
  [ -d /log/ramoops_log ] && cp -p /log/ramoops_log/* ${CrashCollectionDirectory}/ramoops 2>/dev/null
  for file in `ls ${CrashCollectionDirectory}/ramoops/* 2>/dev/null`
  do
     fct_add_prefix_to_file ${file} CrashLog
  done

  [ -d /data/log/aee_exp ] && cp -rp /data/log/aee_exp/* ${CrashCollectionDirectory}/ramoops 2>/dev/null

  fct_echo "Collect RAM OOPS Log : Done"
}
fct_collect_aic_log()
{
	local pwd=$PWD	
	[ -d ${AICActionDirectory} ] && {
		cd ${AICActionDirectory} && tar -czhf ${CrashCollectionDirectory}/generic/AICActionLog.tar.gz -C ${AICActionDirectory} .  2>/dev/null
		fct_add_prefix_to_file ${CrashCollectionDirectory}/generic/AICActionLog.tar.gz PLTLog
		cd $pwd
	}
	
	[ -d ${AICDetectorDirectory} ] && {
		cd ${AICDetectorDirectory} && tar -czhf ${CrashCollectionDirectory}/generic/AICDetectorLog.tar.gz -C ${AICDetectorDirectory} .  2>/dev/null
		fct_add_prefix_to_file ${CrashCollectionDirectory}/generic/AICDetectorLog.tar.gz PLTLog
		cd $pwd
	}
}	
fct_dump_log()
{
  #P1: CONTROLLER or MODEM
  fct_backup_log $1
  [ ! -d ${CrashCollectionDirectory}/generic ] && mkdir -p ${CrashCollectionDirectory}/generic && chmod 600 ${CrashCollectionDirectory}/generic
  rm -rf ${CrashCollectionDirectory}/generic/*
  
  fct_collect_d
  fct_collect_network_info $1
  fct_collect_aic_log
  if [ "$1" = "CONTROLLER" ];then
    fct_collect_ramoops_log
  fi
  sync
  sync
}
fct_archive_file()
{
  fct_echo "Archive File : Start"
  local date host filename
  rm -rf /tmp/debug_controller_*.tar.gz
  rm -rf /tmp/debug_modem_*.tar.gz
  rm -rf /tmp/debug_all_*
  rm -rf /tmp/modem_log_*.gz
  rm -rf /tmp/${PREFIX}_DebugLog_*
  
  #date="$(date '+%Y%m%d-%H%M%S')"
  #host=$(hostname)
  #filename=${date}_$$.tar
  filename=$$.tar
  local pwd=$PWD

  [ ! -d /tmp/debug_all/controller ] && mkdir -p /tmp/debug_all/controller
  if [ "${AllInOne}" = "false" ];then
    [ ! -d /tmp/debug_all/modem ] && mkdir -p /tmp/debug_all/modem
  fi
  rm -rf /tmp/debug_all/controller/* 
  rm -rf /tmp/debug_all/modem/*
  
  cp -r ${CrashCollectionDirectory}/* /tmp/debug_all/controller
  if [ "${AllInOne}" = "false" ];then
    cp -r ${Local}/history/* /tmp/debug_all/modem
  fi
  #delete modem ram oops file to reduce flash space consumption
#  rm ${Local}/history/ramoops/*

  cd /tmp/debug_all && tar -chf /tmp/debug_all.tar -C /tmp/debug_all . 2>/dev/null
  cd $pwd
  rm -rf /tmp/debug_all
  fct_add_prefix_to_file /tmp/debug_all.tar DebugLog

#  cd ${CrashCollectionDirectory} && tar -chf /tmp/debug_controller_${filename} -C ${CrashCollectionDirectory} . 2>/dev/null
#  cd /tmp && tar -chf /tmp/debug_all_${filename}  -C /tmp debug_controller_${filename} 2>/dev/null
#  rm -rf /tmp/debug_controller_${filename}
#  cd ${Local}/history && tar -chf /tmp/debug_modem_${filename} -C ${Local}/history .  2>/dev/null
#  cd /tmp && tar -rhf /tmp/debug_all_${filename}  -C /tmp debug_modem_${filename} 2>/dev/null
  
#  rm -rf /tmp/debug_modem_${filename}
#  rm -rf /tmp/modem_log_${filename}.gz
  
#  fct_add_prefix_to_file /tmp/debug_all_${filename} DebugLog

  rm -rf ${CrashCollectionDirectory}/generic ${CrashCollectionDirectory}/ramoops
  if [ "${AllInOne}" = "false" ];then
  	rm -rf ${Local}/history/generic 
  fi
  
  fct_echo "Archive File : Done"

  cd $pwd

  echo 
  echo 
  echo "-------------------------------------------------------------"
  echo "Debug file is generated - /tmp/${PREFIX}_DebugLog_${DATE}_debug_all.tar"
  echo "-------------------------------------------------------------"
  
}

fct_collect_all_log()
{
  
  if [ "${AllInOne}" = "false" ];then
    #Dump modem log
    fct_check_sshfs
    if [ $? -eq 0 ];then
        [ -f /root/.ssh/known_hosts ] && rm -rf /root/.ssh/known_hosts
        echo "---------------------------Collect Modem Logs----------------------------------"
        
        ssh ${MODEMIP} /bin/collect_info.sh DUMP MODEM ${PREFIX} ${DATE}
        if [ $? -ne 0 ];then
          fct_echo "Failure: Failed to collect modem log,exit!"
          exit 1
        fi
    fi
  fi
  echo "---------------------------Collect Controller Logs----------------------------------"
  #Dump controller log
  fct_dump_log CONTROLLER
  
  echo "---------------------------Archive Logs----------------------------------"
  fct_archive_file 
}
#####################main#######################
if [ ! -f /bin/common_proc.sh ];then
  echo "Failure: /bin/common_proc.sh does not exist,exit!"
  exit 1
else
  . /bin/common_proc.sh
fi

fct_prepare_env
if [ "R${PERIODIC_BACKUP}" = "R" ];then
	TARGET_DIR=1
else
  TARGET_DIR=0
fi	
if [ $# -ge 1 ];then
  if [ "$1" = "CONTROLLER" ];then
    fct_prepare_file_prefix
    fct_backup_log CONTROLLER
  elif [ "$1" = "MODEM" ];then
    PREFIX=
    #DATE="$(date '+%Y-%m-%d_%H-%M-%S%z')"   
    DATE="$(date '+%Y%m%dT%H%M%SZ')"   
    fct_backup_log MODEM
  elif [ "$1" = "DUMP" ];then
    if [ "$2" = "MODEM" ];then
      PREFIX=$3
      DATE=$4
    else
      fct_prepare_file_prefix
    fi
    fct_dump_log $2
  else
    :
  fi
else
  fct_prepare_file_prefix
  #Generate upload file name used by SWMgr for UPLOAD RPC
  echo "${PREFIX}_Archive_${DATE}.tar.gz" >/tmp/uploadfilename
  fct_collect_all_log
fi
