#!/bin/bash

#This script contains common processes

SYSCONFIG_DIR=/configs
SYSCONFIG_DB=${SYSCONFIG_DIR}/syscfg.db
SYSCONFIG_SHM=/tmp/syscfg.shmid
SYSCONFIG=/usr/bin/syscfg_create
SYSCONFIG_UTILITY=/usr/bin/syscfg
SWVERSIONFILE=/etc/SWVersion
CONFIG=/etc/hb/HB_Config.json
ROMCONFIG=/rom/etc/hb/HB_Config.json
MQTTCONFIG=/etc/mosquitto/mosquitto.conf
SSHDCONFIG=/etc/ssh/sshd_config
ALLINONESSHDCONFIG=/etc/ssh/sshd_config_ext
HOSTSCONFIG=/etc/hosts
LOG4CCONFIG=/etc/log4crc
CUSTOMIZEDLOG4CCONFIG=/configs/customized_trace
DBUSCONF=/usr/share/dbus-1/system.conf
NTPCONF=/var/run/ntpd.conf
DEVICE=/dev/mhi_0306_00.01.00_pipe_14
MAINCHIPPOWER=/sys/devices/platform/f100000.pinctrl/gpiochip0/gpio/gpio100/value
MODEMCPINTERFACE=mhi_swip0
MODEMITFTYPE=530
REMOUNT_DIR=${SYSCONFIG_DIR}/etc
WEBCONFIG=/webs/config/lighttpd.conf
DPITF=rmnet_data0
DPITFREADYTIMER=10
PCIEDEVICEREADYTIMER=180
INITFIREWALLCMD=/usr/bin/init_firewall_chain
REMOTEPRECONFIGFLAG=/configs/precfg_remote_available
QRCODEDIRECTORY=/etc/qr
COMPRESSTRACEFILE=compress_trace
CONFDIR=/configs
REBOOTFILE=/configs/reboot_originator

fct_remount_file()
{
  #P1: source file
  grep " $1 " /proc/mounts &>/dev/null
  if [ $? -ne 0 ];then
      local filename=$(basename $1)
      if [ -f ${REMOUNT_DIR}/${filename} ];then
          local srcmd5=$(md5sum $1|awk '{print $1}')
          local dstmd5=$(md5sum ${REMOUNT_DIR}/${filename} |awk '{print $1}')
          if [ "${srcmd5}" != "${dstmd5}" ];then
              fct_echo "Info : Delete ${REMOUNT_DIR}/${filename} !"
              rm -rf ${REMOUNT_DIR}/${filename}
          fi
      fi
      fct_echo "Info : Re-mount $1 !"
      /sbin/mount-copybind ${REMOUNT_DIR}/${filename} $1
  fi
}

fct_remount_files()
{
  fct_remount_file ${CONFIG}
  fct_remount_file ${MQTTCONFIG}
  fct_remount_file ${LOG4CCONFIG}
  fct_remount_file ${DBUSCONF}
}
fct_remount_directory()
{
	#P1: source dir
	#P2: target dir
	
	[ ! -d $1 ] && mkdir -p $1
  [ ! -d $2 ] && return
  grep " $1 " /proc/mounts &>/dev/null
  if [ $? -ne 0 ];then
    mount --bind $2 $1
	fi
	
}	

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}

fct_get_json()
{
  #P1: json file
  #P2: object path
  #P3: variable name
  local value
  value=$(cat $1|jq $2|sed 's/"//g')
  if [ "R${value}" = "R" ]||[ "${value}" = "null" ];then
    fct_echo "Failure : Failed to get $2 from $1, exit!"
    exit 1
  fi
  eval ${3}=${value}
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

fct_check_syscfg_db()
{
	#P1: file
  [ ! -f $1 ] && return
  local line=$(grep -v = $1 |wc -l)
  if [ ${line} -ne 0 ];then
  	fct_echo "Info: Delete illegal lines in $1"
  	sed -i '/=/!d' $1
  fi
}
	
fct_create_sysconfig_shared_memory()
{
  fct_echo Create SysConfig Shared Memory : Starting!
  if [ ! -d ${SYSCONFIG_DIR} ];then
    fct_echo "Failure: ${SYSCONFIG_DIR} does not exist, exit!"
    exit 1
  fi
  if [ ! -f ${SYSCONFIG_DB} ];then
    touch ${SYSCONFIG_DB}
#  else
#    sed -i '/BytesSentFromReboot/d' ${SYSCONFIG_DB}
#    sed -i '/BytesReceivedFromReboot/d' ${SYSCONFIG_DB}
#    sed -i '/PacketsSentFromReboot/d' ${SYSCONFIG_DB}
#    sed -i '/PacketsReceivedFromReboot/d' ${SYSCONFIG_DB}
#    sed -i '/DiscardPacketsSentFromReboot/d' ${SYSCONFIG_DB}
#    sed -i '/DiscardPacketsReceivedFromReboot/d' ${SYSCONFIG_DB}
#    sync
  fi
  if [ ! -f ${SYSCONFIG_SHM} ];then
    echo "Create Sysconfig SHM ..."
    if [ -x ${SYSCONFIG} ];then
    	fct_check_syscfg_db /configs/syscfg.db
    	fct_check_syscfg_db /configs/syscfg_bkup.db
      ${SYSCONFIG} -f /configs/syscfg.db
      if [ $? -ne 0 ];then
        fct_echo "Failure: Sysconfig SHM creation failure, exit!"
        exit 1
      fi
    else
      fct_echo "Failure: ${SYSCONFIG} does not exist, exit!"
      exit 1
    fi
  else
    fct_echo "Warning: SysConfig SHM already exists, no need to create again!"
  fi
  fct_echo Create SysConfig Shared Memory : Done!
}
fct_get_uboot_env()
{
  #P1: env name
  #P2: Variable name to store env value
  local env_value
  env_value=$(fw_printenv $1|awk -F= '{print $2}')
  if [ "R${env_value}" = "R" ];then
    fct_echo "Failure : Can not get $1, exit!"
    exit 1
  fi
  	eval ${2}=${env_value}
}
fct_get_modem_uboot_env()
{
  #P1: env name
  #P2: Variable name to store env value
  local env_value
  env_value=$(dual swm read $1 2>/dev/null |awk '{print $2}')
  if [ "R${env_value}" = "R" ];then
    fct_echo "Failure : Can not get $1, exit!"
    exit 1
  fi
  	eval ${2}=${env_value}
}

fct_get_producthash_from_uboot()
{
  #P1: variable name to store sw version hash
  local ActivePartitionGroup swversion producthash
  fct_get_uboot_env ActivePartitionGroup ActivePartitionGroup
  if [ "${ActivePartitionGroup}" = "A" ];then
    fct_get_uboot_env PartitionGroupAImageVersion swversion
  elif [ "${ActivePartitionGroup}" = "B" ];then
    fct_get_uboot_env PartitionGroupBImageVersion swversion
  else
    fct_echo "Failure : Unknown ActivePartitionGroup(${ActivePartitionGroup}), exit!"
    exit 1
  fi
  echo ${swversion} |awk -F_ '{print $1}' >/tmp/product$$
  producthash=$(md5sum /tmp/product$$)
  if [ "R${producthash}" = "R" ];then
    fct_echo "Failure : Can not get producthash, exit!"
    rm -rf /tmp/product$$
    exit 1
  fi
	eval ${1}=${producthash}
	rm -rf /tmp/product$$
}
fct_get_producthash_from_modem_uboot()
{
  #P1: variable name to store sw version hash
  local ActivePartitionGroup swversion producthash
  fct_get_modem_uboot_env ActivePartitionGroup ActivePartitionGroup
  if [ "${ActivePartitionGroup}" = "A" ];then
    fct_get_modem_uboot_env PartitionGroupAModemImageVersion swversion
  elif [ "${ActivePartitionGroup}" = "B" ];then
    fct_get_modem_uboot_env PartitionGroupBModemImageVersion swversion
  else
    fct_echo "Failure : Unknown ActivePartitionGroup(${ActivePartitionGroup}), exit!"
    exit 1
  fi
  echo ${swversion} |awk -F_ '{print $1}' >/tmp/product$$
  producthash=$(md5sum /tmp/product$$)
  if [ "R${producthash}" = "R" ];then
    fct_echo "Failure : Can not get producthash, exit!"
    rm -rf /tmp/product$$
    exit 1
  fi
	eval ${1}=${producthash}
	rm -rf /tmp/product$$
}

fct_create_local_sshfs_directory()
{
  #P1: CONTROLLER or MODEM
  fct_echo Create Local sshfs Directory : Starting!
  if [ "$1" = "CONTROLLER" ];then
    fct_get_json ${CONFIG} ".SyncChannelParams.SSHFSControllerDirectoryList[0].Local" LocalSSHFSDir
  else
    fct_get_json ${CONFIG} ".SyncChannelParams.SSHFSModemDirectoryList[0].Local" LocalSSHFSDir
  fi
  
  if [ "R${LocalSSHFSDir}" != "R" ];then
    if [ ! -d ${LocalSSHFSDir} ];then
      fct_echo "Info: Create ${LocalSSHFSDir}!"
      mkdir -p ${LocalSSHFSDir}
    fi
  fi
  
  fct_echo Create Local sshfs Directory : Done!
}
fct_create_modem_log_memory_disk()
{
  fct_echo Create Modem Log Memory Disk : Starting!
  fct_get_json ${CONFIG} ".DiagMgntParams.ModemLogMemoryDiskSize" ModemLogMemoryDiskSize
  fct_get_json ${CONFIG} ".DiagMgntParams.ModemLogDirectory" ModemLogDirectory
  if [ "${ModemLogMemoryDiskSize}" = "0" ];then
    fct_echo "Info: ModemLogMemoryDiskSize is set to 0,return!"
    return
  fi
	if [ ! -d ${ModemLogDirectory} ];then
	  echo  "Create Memory Disk ..."  
		mkdir -p ${ModemLogDirectory}
		mount  -t tmpfs -o size=${ModemLogMemoryDiskSize}M  tmpfs ${ModemLogDirectory}
		if [ $? -ne 0 ];then
		  echo " Failure: Mount tmpfs failure, exit!"
		  exit 1
		fi
	else
		grep -s "tmpfs ${ModemLogDirectory} tmpfs" /proc/mounts > /dev/null  
		if [ $? -ne 0 ];then
		  echo  "Create Memory Disk ..."
			mount  -t tmpfs -o size=${ModemLogMemoryDiskSize}M  tmpfs ${ModemLogDirectory}
		  if [ $? -ne 0 ];then
		    echo " Failure: Mount tmpfs failure, exit!"
		    exit 1
		  fi
		else
		  fct_echo "Info:  ${ModemLogDirectory} is already mounted!"
		fi
	fi
    
  fct_echo Create Modem Log Memory Disk : Done!
}
fct_generate_communication_key()
{
  #Get product name and calculate hash of product name
  local PRODUCTHASH
  fct_echo Generate Communication Key : Starting!
  if [ ! -f ${SWVERSIONFILE} ];then
    fct_echo "Failure : ${SWVERSIONFILE} does not exist!"
    exit 
    # fct_get_producthash_from_uboot PRODUCTHASH
  else
    cat ${SWVERSIONFILE} |awk -F_ '{print $1}' >/tmp/product$$
    PRODUCTHASH=$(md5sum /tmp/product$$)
    rm -rf /tmp/product$$
  fi
  if [ "R${PRODUCTHASH}" = "R" ];then
    fct_echo "Failure : Can not get PRODUCTHASH, exit!"
    exit 1
  fi
  if [ ! -x ${SYSCONFIG_UTILITY} ];then
    fct_echo "Failure : ${SYSCONFIG_UTILITY} does not exist, exit!"
    exit 1
  fi
  ${SYSCONFIG_UTILITY} setencrypt CommunicationKey ${PRODUCTHASH}
  if [ $? -ne 0 ];then
    fct_echo "Failure : Failed to set CommunicationKey, exit!"
    exit 1
  fi
  fct_echo Generate Communication Key : Done!
}
fct_generate_modem_communication_key()
{
  #Get product name and calculate hash of product name
  local PRODUCTHASH
  fct_echo Generate Communication Key : Starting!
  if [ ! -f ${SWVERSIONFILE} ];then
    fct_echo "Failure : ${SWVERSIONFILE} does not exist!"
    #fct_get_producthash_from_modem_uboot PRODUCTHASH
    exit 1
  else
    cat ${SWVERSIONFILE} |awk -F_ '{print $1}' >/tmp/product$$
    PRODUCTHASH=$(md5sum /tmp/product$$)
    rm -rf /tmp/product$$
  fi
  if [ "R${PRODUCTHASH}" = "R" ];then
    fct_echo "Failure : Can not get PRODUCTHASH, exit!"
    exit 1
  fi
  if [ ! -x ${SYSCONFIG_UTILITY} ];then
    fct_echo "Failure : ${SYSCONFIG_UTILITY} does not exist, exit!"
    exit 1
  fi
  ${SYSCONFIG_UTILITY} setencrypt CommunicationKey ${PRODUCTHASH}
  if [ $? -ne 0 ];then
    fct_echo "Failure : Failed to set CommunicationKey, exit!"
    exit 1
  fi
  fct_echo Generate Communication Key : Done!
}
fct_check_kernel_module()
{
  :
}
fct_wait_for_itf_ready()
{
  #P1:itf name
  while true
  do
    ifconfig $1 &>/dev/null
    if [ $? -eq 0 ];then
      break
    else
      pidof slattach &>/dev/null
      if [ $? -ne 0 ];then
        fct_echo "Info: Start slattach again!"
        if [ "$1" = "CONTROLLER" ];then
          start-stop-daemon -S -b -x slattach -- -s 115200 -p slip -L -F /dev/ttyMSM0
        else
          start-stop-daemon -S -b -x slattach -- -s 115200 -p slip -L /dev/ttyMSM0
        fi
      fi
      fct_echo "Info: Waiting for serial port ..."
      sleep 1
    fi
  done
}
fct_wait_ip_to_come_up()
{
  #P1: ip
  #p2: CONTROLLER or MODEM  
  local i up
  fct_echo "Wait for IP($1) to come up : Starting!"
  up=0
  for (( i = 0; i < ${PCIEDEVICEREADYTIMER} ; i ++ ))  
  do
    ping $1 -c 1 &>/dev/null
    if [ $? -eq 0 ];then
      up=1
      break
    else
      sleep 1
    fi
  done
  if [ $up -eq 0 ];then
     fct_echo "Failure : IP($1) ping failure!"
     AutoRebootWhenPCIEFailure=$(cat ${CONFIG}|jq .DiagMgntParams.AutoRebootWhenPCIEFailure|sed 's/"//g')
     if [ "R${AutoRebootWhenPCIEFailure}" = "R" ]||[ "${AutoRebootWhenPCIEFailure}" = "null" ]||[ "${AutoRebootWhenPCIEFailure}" = "false" ];then
       exit 1
     else [ "${AutoRebootWhenPCIEFailure}" = "true" ]
       fct_echo "Info : Autoreboot Now!"
     	 echo "PrepareScript"	 >${REBOOTFILE} && chmod 600 ${REBOOTFILE}
       if [ "$1" = "CONTROLLER" ];then
         type ipqtest &>/dev/null
         if [ $? -eq 0 ];then
           ipqtest misc sys_reboot
         else
           reboot
         fi
       elif [ "$1" = "MODEM" ];then
         reboot
       fi
     fi
  fi

  fct_echo "Wait for IP($1) to come up : Done!"
}

fct_check_modem_cpitf()
{
  #p1: MODEM CP interface name
  #Update .SysParams.ModemCPInterface in config
  fct_get_json ${CONFIG} ".SysParams.ModemCPInterface" VALUE
  if [ "$1"  != "${VALUE}" ];then
    fct_echo "Info: Update .SysParams.ModemCPInterface in ${CONFIG} to $1!"
    cp -f ${CONFIG} /tmp/$(basename ${CONFIG}) && fsync /tmp/$(basename ${CONFIG})
    sed -i "/ModemCPInterface/c\    		\"ModemCPInterface\" : \"$1\"," /tmp/$(basename ${CONFIG})
    fsync /tmp/$(basename ${CONFIG}) && cp -f /tmp/$(basename ${CONFIG}) ${CONFIG} && fsync ${CONFIG}
  fi
}

fct_wait_for_control_plane_itf()
{
  #p1: CONTROLLER or MODEM
  local itf power
  fct_echo Wait for CP Itf : Starting!
  if [ "$1" != "MODEM" ];then
    fct_echo "Info : Only run in modem chip!"
    fct_echo Wait for CP Itf : Done!
    return
  fi
  
  #sdx55test power charge_status
  sdx55test power batt_charge_status_check
  local dcadapter=$(cat /sys/devices/platform/f100000.pinctrl/gpiochip0/gpio/gpio89/value)
  if [ $dcadapter -ne 0 ];then
    fct_check_modem_cpitf ${MODEMCPINTERFACE}
    fct_echo "Info : 12V DC adapter connected, main chip in power on state!"
    fct_echo Wait for CP Itf : Done!
    return
  fi
    
  local batterycharging=
  local battery=$(cat /sys/class/power_supply/battery/present)
  if [ $battery -ne 0 ];then
    batterycharging=$(cat /sys/class/power_supply/battery/status)
  fi
  fct_echo "Info : Battery charging - ${batterycharging}!"
  
  local upson=$(cat /sys/devices/platform/f100000.pinctrl/gpiochip0/gpio/gpio92/value)
  local upslow=$(cat /sys/devices/platform/f100000.pinctrl/gpiochip0/gpio/gpio95/value)
  local upsmiss=$(cat /sys/devices/platform/f100000.pinctrl/gpiochip0/gpio/gpio94/value)
  local upsrplc=$(cat /sys/devices/platform/f100000.pinctrl/gpiochip0/gpio/gpio93/value)
  if [ $upson -eq 1 ] && [ $upslow -eq 1 ] && [ $upsmiss -eq 1 ] && [ $upsrplc -eq 1 ] ;then
    local upsstate="UPS_POWER_STATE_DISCONNECT"
  elif  [ $upson -eq 1 ] && [ $upslow -eq 0 ] && [ $upsmiss -eq 0 ] && [ $upsrplc -eq 0 ] ;then
    local upsstate="UPS_POWER_STATE_ON"
  elif  [ $upson -eq 1 ] && [ $upslow -eq 1 ] && [ $upsmiss -eq 0 ] && [ $upsrplc -eq 0 ] ;then
    local upsstate="UPS_POWER_STATE_LOW"
  elif  [ $upson -eq 0 ] && [ $upslow -eq 0 ] && [ $upsmiss -eq 1 ] && [ $upsrplc -eq 0 ] ;then
    local upsstate="UPS_POWER_STATE_MISS"
  elif  [ $upson -eq 0 ] && [ $upslow -eq 0 ] && [ $upsmiss -eq 0 ] && [ $upsrplc -eq 1 ] ;then
    local upsstate="UPS_POWER_STATE_RPLC"
  elif  [ $upson -eq 0 ] && [ $upslow -eq 0 ] && [ $upsmiss -eq 0 ] && [ $upsrplc -eq 0 ] ;then
    local upsstate="UPS_DC_ON"
  else
    local upsstate="Failure"
  fi
  fct_echo "Info : UPS status - ${upsstate}!"

  if [ "$batterycharging" = "Discharging" ];then
    fct_echo "Info : Power source - Internal battery!"
  else
    if [ "$upsstate" = "UPS_POWER_STATE_ON" ]||[ "$upsstate" = "UPS_POWER_STATE_LOW" ];then
      fct_echo "Info : Power source - UPS!"
    else
      if [ "$upsstate" = "UPS_POWER_STATE_MISS" ]||[ "$upsstate" = "UPS_DC_ON" ];then
        fct_check_modem_cpitf ${MODEMCPINTERFACE}
        fct_echo "Info : Power source - UPS DC!"
        fct_echo Wait for CP Itf : Done!
        return
      fi
    fi
  fi
  
  
#  if [ -f ${MAINCHIPPOWER} ];then
#    power=$(cat ${MAINCHIPPOWER})
#    if [ $power -ne 0 ];then
#      fct_echo "Info : Main chip in power on state!"
#      fct_echo Wait for CP Itf : Done!
#      return
#    fi
#  fi
  
  
  #Update .SysParams.ModemCPInterface in config
  fct_get_json ${CONFIG} ".SysParams.ModemCPInterface" VALUE
  if [ "lo"  != "${VALUE}" ];then
    fct_echo "Info: Update .SysParams.ModemCPInterface in ${CONFIG} to lo!"
    cp -f ${CONFIG} /tmp/$(basename ${CONFIG}) && fsync /tmp/$(basename ${CONFIG})
    sed -i "/ModemCPInterface/c\    		\"ModemCPInterface\" : \"lo\"," /tmp/$(basename ${CONFIG})
    fsync /tmp/$(basename ${CONFIG}) && cp -f /tmp/$(basename ${CONFIG}) ${CONFIG} && fsync ${CONFIG}
  fi
  
  fct_echo Wait for CP Itf : Done!
}


fct_check_control_plane_itf()
{
  #p1: CONTROLLER or MODEM
  #P2: 4/6 of IP version
  #P3: CPIP variant
  #P4: CPITF variant
  local itf ip
  if [ "$1" = "CONTROLLER" ];then
    itf=$(cat ${CONFIG}|jq .SysParams.ControllerCPInterface|sed 's/"//g')
  else
    itf=$(cat ${CONFIG}|jq .SysParams.ModemCPInterface|sed 's/"//g')
  fi
  if [ "R${itf}" = "R" ]||[ "${itf}" = "null" ];then
    fct_echo "Failure : Failed to get CP interface, exit!"
    exit 1
  fi
  eval ${4}=${itf}

  CheckCPInterfaceOnBoot=$(cat ${CONFIG}|jq .SysParams.CheckCPInterfaceOnBoot|sed 's/"//g')
  if [ "${CheckCPInterfaceOnBoot}" = "true" ];then
    while true
    do
        ifconfig ${itf} &>/dev/null
        if [ $? -ne 0 ];then
          fct_echo "Failure : CP interface (${itf}) does not exist, sleep 1s to check again!"
          sleep 1
        else
          fct_echo "Info : CP interface (${itf}) is ready !"
          break
        fi
    done
  fi
  
  ifconfig ${itf}|grep "UP " &>/dev/null
  if [ $? -ne 0 ];then
    ifconfig ${itf} up
  fi
  
  fct_get_json ${CONFIG} ".SysParams.AutoSetSerialCPInterface" AutoSetSerialCPInterface
  if [ "${AutoSetSerialCPInterface}" = "true" ];then
    ifconfig ${itf} &>/dev/null
    if [ $? -ne 0 ];then
      killall -9 slattach
      if [ "$1" = "CONTROLLER" ];then
        fct_echo "Info: Start IP over Serial port!"
        start-stop-daemon -S -b -x slattach -- -s 115200 -p slip -L -F /dev/ttyMSM0
        #slattach -s 115200 -p slip -L -F /dev/ttyMSM0&
      else
        grep "#S:023456:respawn:/sbin/getty -L ttyMSM0 115200 console" /etc/inittab &>/dev/null
        if [ $? -ne 0 ];then
          fct_echo "Info: Update inittab to comment console!"
          sed -i 's!S:023456:respawn:/sbin/getty -L ttyMSM0!#S:023456:respawn:/sbin/getty -L ttyMSM0!' /etc/inittab
          reboot
        fi
        
        fct_echo "Info: Start IP over Serial port!"
        start-stop-daemon -S -b -x slattach -- -s 115200 -p slip -L /dev/ttyMSM0
        #slattach -s 115200 -p slip -L /dev/ttyMSM0&
      fi
      fct_wait_for_itf_ready sl0
      ifconfig sl0 up
      if [ "$1" = "CONTROLLER" ];then
        ifconfig sl0 193.17.2.2 pointopoint 193.17.2.1 netmask 255.255.255.0
      else
        ifconfig sl0 193.17.2.3 pointopoint 193.17.2.1 netmask 255.255.255.0
      fi
    fi
  fi
  
  if [ $2 -eq 6 ];then
    ip=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|grep "fe80"|awk '{print $1}'|sed 's/\/.*$//')
  else
    ip=$(ifconfig ${itf}|grep "inet "|sed 's/inet//'|sed 's/addr://'|awk '{print $1}')
  fi
  if [ "R${ip}" = "R" ];then
    fct_echo "Failure : Failed to get CP IP on ${itf}, return!"
    return
  fi
  
  if [ "${CheckCPInterfaceOnBoot}" = "true" ];then
    if [ $2 -eq 6 ];then
      fct_wait_ip_to_come_up "${ip}%${itf}"  $1
    else
      fct_wait_ip_to_come_up "${ip}"  $1
    fi
  fi
  
  eval ${3}=${ip}
}
fct_check_modem_control_plane_itf()
{
  #p1: CONTROLLER or MODEM
  #P2: 4/6 of IP version
  #P3: CPIP variant
  #P4: CPITF variant
  local itf ip
  if [ "$1" = "CONTROLLER" ];then
    itf=$(cat ${CONFIG}|jq .SysParams.ControllerCPInterface|sed 's/"//g')
  else
    itf=$(cat ${CONFIG}|jq .SysParams.ModemCPInterface|sed 's/"//g')
  fi
  if [ "R${itf}" = "R" ]||[ "${itf}" = "null" ];then
    fct_echo "Failure : Failed to get CP interface, exit!"
    exit 1
  fi
  eval ${4}=${itf}
  
  ifconfig ${itf}  &>/dev/null
  if [ $? -ne 0 ];then
    echo "Warning: ${itf} is not existing, return!"
    return
  fi
  
  ifconfig ${itf}|grep "UP " &>/dev/null
  if [ $? -ne 0 ];then
    ifconfig ${itf} up
  fi
  
  fct_get_json ${CONFIG} ".SysParams.AutoSetSerialCPInterface" AutoSetSerialCPInterface
  if [ "${AutoSetSerialCPInterface}" = "true" ];then
    ifconfig ${itf} &>/dev/null
    if [ $? -ne 0 ];then
      killall -9 slattach
      if [ "$1" = "CONTROLLER" ];then
        fct_echo "Info: Start IP over Serial port!"
        start-stop-daemon -S -b -x slattach -- -s 115200 -p slip -L -F /dev/ttyMSM0
        #slattach -s 115200 -p slip -L -F /dev/ttyMSM0&
      else
        grep "#S:023456:respawn:/sbin/getty -L ttyMSM0 115200 console" /etc/inittab &>/dev/null
        if [ $? -ne 0 ];then
          fct_echo "Info: Update inittab to comment console!"
          sed -i 's!S:023456:respawn:/sbin/getty -L ttyMSM0!#S:023456:respawn:/sbin/getty -L ttyMSM0!' /etc/inittab
          reboot
        fi
        
        fct_echo "Info: Start IP over Serial port!"
        start-stop-daemon -S -b -x slattach -- -s 115200 -p slip -L /dev/ttyMSM0
        #slattach -s 115200 -p slip -L /dev/ttyMSM0&
      fi
      fct_wait_for_itf_ready sl0
      ifconfig sl0 up
      if [ "$1" = "CONTROLLER" ];then
        ifconfig sl0 193.17.2.2 pointopoint 193.17.2.1 netmask 255.255.255.0
      else
        ifconfig sl0 193.17.2.3 pointopoint 193.17.2.1 netmask 255.255.255.0
      fi
    fi
  fi
  
  if [ $2 -eq 6 ];then
    ip=$(ifconfig ${itf}|grep "inet6"|sed 's/inet6//'|sed 's/addr://'|grep "fe80"|awk '{print $1}'|sed 's/\/.*$//')
  else
    ip=$(ifconfig ${itf}|grep "inet "|sed 's/inet//'|sed 's/addr://'|awk '{print $1}')
  fi
  if [ "R${ip}" = "R" ];then
    fct_echo "Failure : Failed to get CP IP on ${itf}, return!"
    return
  fi
  
  if [ $2 -eq 6 ];then
    fct_wait_ip_to_come_up "${ip}%${itf}"  $1
  else
    fct_wait_ip_to_come_up "${ip}"  $1
  fi

  eval ${3}=${ip}
}
fct_prepare_modem_mqtt_config()
{
  #P1: cp ip
  #P2: cp itf
  #P3: 4/6 of IP version

  fct_echo Prepare Modem MQTT Config : Starting!
  local dstip port
  dstip=$(cat ${CONFIG}|jq .CPParams.ControllerLoopbackIP|sed 's/"//g')
  if [ "R${dstip}" = "R" ]||[ "${dstip}" = "null" ];then
    fct_echo "Failure : Failed to get peer CP loopback IP, exit!"
    exit 1
  fi
  
  port=$(cat ${CONFIG}|jq .SysParams.MQTTListeningPort|sed 's/"//g')
  if [ "R${port}" = "R" ]||[ "${port}" = "null" ];then
    fct_echo "Failure : Failed to get MQTTListeningPort, exit!"
    exit 1
  fi
  grep "address ${dstip}:${port}" ${MQTTCONFIG} &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo "Info : Generate new mqtt config!"
#    cat >${MQTTCONFIG} <<EOF
#user root
#connection modem
#address ${dstip}:1883
#topic # both 0 "" ""
#EOF
#  fi 

    cat >${MQTTCONFIG} <<EOF
user root
connection modem
address ${dstip}:1883
restart_timeout 5
#cleansession true
#topic # out 0 "" ""
topic /Device/Modem/State/General out 0 "" ""
topic /Device/Modem/State/Peer out 0 "" ""
topic /Device/Modem/State/Cellular/# out 0 "" ""
topic /Device/Modem/State/Voice out 0 "" ""
topic /Device/Modem/State/LCD out 0 "" ""
topic /Device/Modem/State/Power out 0 "" ""
topic /Device/Modem/State/SWM out 0 "" ""
#topic /Device/Modem/State/Antenna out 0 "" ""
topic /Device/Modem/State/Location/SetBasedAGPS out 0 "" ""
topic /Device/Modem/State/Location/SetAssistedAGPS out 0 "" ""
topic /Device/Modem/State/Location/AutonomousGPS out 0 "" ""
topic /Device/Modem/State/Location/OTDOA out 0 "" ""
topic /Device/Modem/State/Sensor/Temperature out 0 "" ""
topic /Device/Modem/State/RF out 0 "" ""
topic /Device/Controller/Config/FromLCD out 0 "" ""
topic /Device/Service/Cellular/Request out 0 "" ""
topic /Device/Service/LogicalLED/ModemTemperature out 0 "" ""
topic /Device/Service/LogicalLED/ModemTemperature out 0 "" ""
topic /Device/Service/Connection/Request out 0 "" ""
topic /Alarm/Report out 0 "" ""
topic /MaintenanceAction/Request out 0 "" ""
topic /MaintenanceAction/SyncResponse out 0 "" ""
topic /SWM/Ack out 0 "" ""
topic /SWM/Response out 0 "" ""
topic /WIFI/WPS/Request out 0 "" ""
topic /HeartBeat/Response out 0 "" ""
topic /Diag/Trace out 0 "" ""
topic /Diag/Log out 0 "" ""
topic /Diag/SpeedTest/Request out 0 "" ""
topic /Diag/AntennaSweep/Request out 0 "" ""
topic /Device/LCD/Display/1/Screen/1/Voice out 0 "" ""
topic /Device/LCD/Display/1/Screen/2/ToD out 0 "" ""
topic /Device/LCD/Display/1/Screen/6/Power out 0 "" ""
#in start
topic /Device/Modem/Config/# in 0 "" ""
#topic /Device/Modem/Config/Voice in 0 "" ""
#topic /Device/Modem/Config/VoiceXML in 0 "" ""
#topic /Device/Modem/Config/SIM in 0 "" ""
#topic /Device/Modem/Config/LCD in 0 "" ""
#topic /Device/Modem/Config/Power in 0 "" ""
#topic /Device/Modem/Config/Location/SetBasedAGPS in 0 "" ""
#topic /Device/Modem/Config/Location/SetAssistedAGPS in 0 "" ""
#topic /Device/Modem/Config/Location/AutonomousGPS in 0 "" ""
#topic /Device/Modem/Config/Location/OTDOA in 0 "" ""
#topic /Device/Modem/Config/Diag in 0 "" ""
#topic /Device/Modem/Config/Antenna in 0 "" ""
#topic /Device/Modem/State/General in 0 "" ""
#topic /Device/Modem/State/Peer in 0 "" ""
topic /Device/Modem/State/Cellular/# in 0 "" ""
#topic /Device/Modem/State/Voice in 0 "" ""
topic /Device/Modem/State/SIM in 0 "" ""
topic /Device/Modem/State/SIMLock in 0 "" ""
#topic /Device/Modem/State/LCD in 0 "" ""
#topic /Device/Modem/State/Power in 0 "" ""
#topic /Device/Modem/State/SWM in 0 "" ""
topic /Device/Modem/State/Antenna in 0 "" ""
#topic /Device/Modem/State/Location/SetBasedAGPS in 0 "" ""
#topic /Device/Modem/State/Location/SetAssistedAGPS in 0 "" ""
#topic /Device/Modem/State/Location/AutonomousGPS in 0 "" ""
#topic /Device/Modem/State/Location/OTDOA in 0 "" ""
#topic /Device/Modem/State/Sensor/Temperature in 0 "" ""
topic /Device/Modem/State/SMS in 0 "" ""
topic /Device/Controller/Config/ACS in 0 "" ""
topic /Device/Controller/Config/BT in 0 "" ""
#topic /Device/Controller/Config/FromLCD in 0 "" ""
topic /Device/Controller/State/General in 0 "" ""
topic /Device/Controller/State/Peer in 0 "" ""
topic /Device/Controller/State/ACSConnection in 0 "" ""
topic /Device/Controller/State/Boot in 0 "" ""
topic /Device/Controller/State/WIFIWPS in 0 "" ""
topic /Device/Controller/State/BT in 0 "" ""
topic /Device/Controller/State/LED/# in 0 "" ""
topic /Device/Controller/State/Sensor/Temperature in 0 "" ""
topic /Device/Controller/State/Fan in 0 "" ""
topic /Device/Controller/State/Power in 0 "" ""
topic /Device/Controller/Config/Timing in 0 "" ""
topic /Device/Service/Config/AllTraffic in 0 "" ""
topic /Device/Service/Config/UserTraffic in 0 "" ""
topic /Device/Service/Event/TR069Agent in 0 "" ""
topic /Device/Service/Cellular/Request in 0 "" ""
topic /Device/Service/Cellular/Response in 0 "" ""
topic /Device/Service/LogicalLED/ACSLinkState in 0 "" ""
topic /Device/Service/LogicalLED/WPS in 0 "" ""
topic /Device/Service/LogicalLED/CriticalAlarm in 0 "" ""
topic /Device/Service/LogicalLED/MajorAlarm in 0 "" ""
topic /Device/Service/LogicalLED/MinorAlarm in 0 "" ""
topic /Device/Service/LogicalLED/WarningAlarm in 0 "" ""
topic /Device/Service/LogicalLED/IndeterminateAlarm in 0 "" ""
topic /Device/Service/LogicalLED/CellSignal in 0 "" ""
topic /Device/Service/LogicalLED/CellularNetwork in 0 "" ""
topic /Device/Service/LogicalLED/CellMeasurementCellSignal in 0 "" ""
topic /Device/Service/LogicalLED/CellMeasurementCellularNetwork in 0 "" ""
topic /Device/Service/LogicalLED/SIM in 0 "" ""
topic /Device/Service/LogicalLED/DefaultPDNConnection in 0 "" ""
topic /Device/Service/LogicalLED/ControllerTemperature in 0 "" ""
#topic /Device/Service/LogicalLED/ModemTemperature in 0 "" ""
topic /Device/Service/LogicalLED/Process in 0 "" ""
topic /Device/Service/LogicalLED/SWUpgrade in 0 "" ""
topic /Device/Service/SWM/Request in 0 "" ""
topic /Device/Service/SWM/Ack in 0 "" ""
#topic /Device/Service/Connection/Request in 0 "" ""
topic /Device/Service/Connection/Response in 0 "" ""
topic /Feature/Config in 0 "" ""
#topic /Alarm/Report in 0 "" ""
topic /Alarm/SyncRequest in 0 "" ""
#topic /MaintenanceAction/Request in 0 "" ""
topic /MaintenanceAction/Response in 0 "" ""
topic /MaintenanceAction/SyncRequest in 0 "" ""
#topic /MaintenanceAction/SyncResponse in 0 "" ""
topic /SWM/Request in 0 "" ""
#topic /SWM/Ack in 0 "" ""
#topic /SWM/Response in 0 "" ""
topic /SWM/State in 0 "" ""
#topic /WIFI/WPS/Request in 0 "" ""
topic /HeartBeat/Request in 0 "" ""
#topic /HeartBeat/Response in 0 "" ""
#topic /Cellular/Config/Request in 0 "" ""
#topic /Cellular/Config/Response in 0 "" ""
topic /Diag/DebugControl in 0 "" ""
#topic /Diag/Trace in 0 "" ""
#topic /Diag/Log in 0 "" ""
#topic /Diag/SpeedTest/Request in 0 "" ""
#topic /Diag/AntennaSweep/Request in 0 "" ""
topic /Device/LCD/Display/1/Screen/1/ResetStatus in 0 "" ""
topic /Device/LCD/Display/1/Screen/1/Notification in 0 "" ""
topic /Device/LCD/Display/1/Screen/1/Status in 0 "" ""
#topic /Device/LCD/Display/1/Screen/1/Voice in 0 "" ""
topic /Device/LCD/Display/1/Screen/1/BT in 0 "" ""
#topic /Device/LCD/Display/1/Screen/2/ToD in 0 "" ""
topic /Device/LCD/Display/1/Screen/3/4GSignal in 0 "" ""
topic /Device/LCD/Display/1/Screen/3/5GSignal in 0 "" ""
topic /Device/LCD/Display/1/Screen/4/SpeedTest in 0 "" ""
topic /Device/LCD/Display/1/Screen/5/ConnectedDevices in 0 "" ""
#topic /Device/LCD/Display/1/Screen/6/Power in 0 "" ""
topic /Device/LCD/Display/1/Screen/7/AlarmInfo in 0 "" ""
topic /Device/LCD/Display/1/Screen/8/ThirdParty in 0 "" ""
topic /InternetGatewayDevice/# in 0 "" ""
#topic /TR069/ACSMethod/Inform/0~N in 0 "" ""
#topic /TR069/ACSMethod/Inform/Mix0~N in 0 "" ""
#topic /TR069/ACSMethod/TransferComplete in 0 "" ""
#topic /TR069/ACSMethod/Complete/Inform/0~N in 0 "" ""
#topic /TR069/ACSMethod/Complete/Inform/Mix0~N in 0 "" ""
#topic /TR069/ACSMethod/Complete/TransferComplete in 0 "" ""
#topic /TR069/CPEMethod in 0 "" ""
#topic /TR069/CPEMethodAck in 0 "" ""
EOF

    [ $3 -ne 6 ] && echo "bind_address $1" >>${MQTTCONFIG}
  fi 

  #Update MQTT server ip&version in json
  fct_get_json ${CONFIG} ".SysParams.MQTTListeningIPAddress" VALUE
  if [ $3 -eq 6 ];then
    if [ "$1%$2"  != "${VALUE}" ];then
      fct_echo "Info: Update MQTT IP $1%$2 into ${CONFIG}!"
      cp -f ${CONFIG} /tmp/$(basename ${CONFIG}) && fsync  /tmp/$(basename ${CONFIG})
      sed -i "/MQTTListeningIPAddress/c\    		\"MQTTListeningIPAddress\" : \"$1%$2\"," /tmp/$(basename ${CONFIG})
      fsync  /tmp/$(basename ${CONFIG}) && cp -f /tmp/$(basename ${CONFIG}) ${CONFIG} && fsync ${CONFIG}
    fi
  else
    
    if [ "$1"  != "${VALUE}" ];then
      fct_echo "Info: Update MQTT IP $1 into ${CONFIG}!"
      cp -f ${CONFIG} /tmp/$(basename ${CONFIG}) && fsync /tmp/$(basename ${CONFIG})
      sed -i "/MQTTListeningIPAddress/c\    		\"MQTTListeningIPAddress\" : \"$1\"," /tmp/$(basename ${CONFIG})
      fsync /tmp/$(basename ${CONFIG}) && cp -f /tmp/$(basename ${CONFIG}) ${CONFIG} && fsync ${CONFIG}
    fi
  fi
  fct_get_json ${CONFIG} ".SysParams.MQTTListeningIPVersion" VALUE
  if [ "$3"  != "${VALUE}" ];then
    fct_echo "Info: Update MQTT IP version $3 into ${CONFIG}!"
    cp -f ${CONFIG} /tmp/$(basename ${CONFIG}) && fsync /tmp/$(basename ${CONFIG})
    sed -i "/MQTTListeningIPVersion/c\    		\"MQTTListeningIPVersion\" : $3," /tmp/$(basename ${CONFIG})
    fsync /tmp/$(basename ${CONFIG}) && cp -f /tmp/$(basename ${CONFIG}) ${CONFIG} && fsync ${CONFIG}
  fi
  
  fct_echo Prepare Modem MQTT Config : Done!
}
fct_prepare_mqtt_config()
{
  #P1: cp ip
  #P2: cp itf
  #P3: 4/6 of IP version
  fct_echo Prepare MQTT Config : Starting!
  if [ ! -f ${MQTTCONFIG} ];then
    fct_echo "Failure : ${MQTTCONFIG} does not exist, exit!"
    exit 1
  fi
  
  #Update mqtt conf for ip & port
  #Note: No space allowed at the end of line
  if [ $3 -eq 6 ];then
    grep -E "^[[:space:]]*bind_address $1%$2" ${MQTTCONFIG} &>/dev/null
    if [ $? -ne 0 ];then
      cp -f ${MQTTCONFIG} /tmp/$(basename ${MQTTCONFIG}) && fsync /tmp/$(basename ${MQTTCONFIG})
      sed -i '/^[[:space:]]*bind_address /d' /tmp/$(basename ${MQTTCONFIG})
      fsync /tmp/$(basename ${MQTTCONFIG}) && cp -f /tmp/$(basename ${MQTTCONFIG}) ${MQTTCONFIG} && fsync ${MQTTCONFIG}
      fct_echo "Info: Write IP $1%$2 into ${MQTTCONFIG}!"
      echo "bind_address $1%$2" >>${MQTTCONFIG}
    fi
  else
    grep -E "^[[:space:]]*bind_address $1" ${MQTTCONFIG} &>/dev/null
    if [ $? -ne 0 ];then
      cp -f ${MQTTCONFIG} /tmp/$(basename ${MQTTCONFIG}) && fsync /tmp/$(basename ${MQTTCONFIG})
      sed -i '/^[[:space:]]*bind_address /d' /tmp/$(basename ${MQTTCONFIG})
      fsync /tmp/$(basename ${MQTTCONFIG}) && cp -f /tmp/$(basename ${MQTTCONFIG}) ${MQTTCONFIG} && fsync ${MQTTCONFIG}
      fct_echo "Info: Write IP $1 into ${MQTTCONFIG}!"
      echo "bind_address $1" >>${MQTTCONFIG}
    fi
  fi
  
  fct_get_json ${CONFIG} ".SysParams.MQTTListeningPort" VALUE
  grep -E "^[[:space:]]*port ${VALUE}" ${MQTTCONFIG} &>/dev/null
  if [ $? -ne 0 ];then
    cp -f ${MQTTCONFIG} /tmp/$(basename ${MQTTCONFIG}) && fsync /tmp/$(basename ${MQTTCONFIG})
    sed -i '/^[[:space:]]*port /d' /tmp/$(basename ${MQTTCONFIG})
    fsync /tmp/$(basename ${MQTTCONFIG}) && cp -f /tmp/$(basename ${MQTTCONFIG}) ${MQTTCONFIG} && fsync ${MQTTCONFIG}
    fct_echo "Info: Write port ${VALUE} into ${MQTTCONFIG}!"
    echo "port ${VALUE}" >>${MQTTCONFIG}
  fi
  
  #Update MQTT server ip&version in json
  fct_get_json ${CONFIG} ".SysParams.MQTTListeningIPAddress" VALUE
  if [ $3 -eq 6 ];then
    if [ "$1%$2"  != "${VALUE}" ];then
      fct_echo "Info: Update MQTT IP $1%$2 into ${CONFIG}!"
      cp -f ${CONFIG} /tmp/$(basename ${CONFIG}) && fsync /tmp/$(basename ${CONFIG})
      sed -i "/MQTTListeningIPAddress/c\    		\"MQTTListeningIPAddress\" : \"$1%$2\"," /tmp/$(basename ${CONFIG})
      fsync /tmp/$(basename ${CONFIG}) && cp -f /tmp/$(basename ${CONFIG}) ${CONFIG} && fsync ${CONFIG}
    fi
  else
    if [ "$1"  != "${VALUE}" ];then
      fct_echo "Info: Update MQTT IP $1 into ${CONFIG}!"
      cp -f ${CONFIG} /tmp/$(basename ${CONFIG}) && fsync /tmp/$(basename ${CONFIG})
      sed -i "/MQTTListeningIPAddress/c\    		\"MQTTListeningIPAddress\" : \"$1\"," /tmp/$(basename ${CONFIG})
      fsync /tmp/$(basename ${CONFIG}) && cp -f /tmp/$(basename ${CONFIG}) ${CONFIG} && fsync ${CONFIG}
    fi
  fi
  fct_get_json ${CONFIG} ".SysParams.MQTTListeningIPVersion" VALUE
  if [ "$3"  != "${VALUE}" ];then
    fct_echo "Info: Update MQTT IP version $3 into ${CONFIG}!"
    cp -f ${CONFIG} /tmp/$(basename ${CONFIG}) && fsync /tmp/$(basename ${CONFIG})
    sed -i "/MQTTListeningIPVersion/c\    		\"MQTTListeningIPVersion\" : $3," /tmp/$(basename ${CONFIG})
    fsync /tmp/$(basename ${CONFIG}) && cp -f /tmp/$(basename ${CONFIG}) ${CONFIG} && fsync ${CONFIG}
  fi
  
  fct_echo Prepare MQTT Config : Done!
}
fct_check_controller_serial_port()
{
	#Debug load: enable serial port
	#Release load: 
	#    DebugControlByFactoryQA=false
	#                    fl=1, enable serial port
	#                    fl=0, disable serial port
	#    DebugControlByFactoryQA=true
	#                    FactoryQA=0 or missing   Disable serial port
	#                    FactoryQA=other value    Enable serial port
	
  fct_echo Enable Controller Serial Port : Starting!
  local FactoryQA loadtype fl 
  if [ -f /rom/etc/debug_load ];then
      #Debug load, turn on serial port
      type serial_control &>/dev/null
      if [ $? -eq 0 ];then
        serial_control -t 1 -p 1
      else
        fct_echo "Info: serial_control is not existing, skip serial port check!"
      fi
      
  else
      #Release load of TMO product or debug load of non-TMO products
      loadtype=$(cat /rom/etc/SWVersion |awk -F_ '{print $2}'|cut -c 1)
      if [ "R${loadtype}" = "RR" ];then
          #Release load
          fct_get_json ${ROMCONFIG} ".DiagMgntParams.DebugControlByFactoryQA" DebugControlByFactoryQA
          if [ "${DebugControlByFactoryQA}" = "false" ];then
              # Release load of TMO product, no check of FactoryQA
              # fl=1, enable serial port
              # fl=0, disable serial port
              type readfl &>/dev/null
              if [ $? -eq 0 ];then
                  fl=$(readfl |grep "result:" |awk -F: '{print $2}')
                  fl=$(echo $fl)
                  if [ "$fl" = "1"  ];then
                      #Turn on serial port
                      type serial_control &>/dev/null
                      if [ $? -eq 0 ];then
                        serial_control -t 1 -p 1
                      else
                        fct_echo "Info: serial_control is not existing, skip serial port check!"
                      fi
                  elif [ "$fl" = "0"  ];then
                      #Turn off serial port
                      type serial_control &>/dev/null
                      if [ $? -eq 0 ];then
                        serial_control -t 0 -p 1
                      else
                        fct_echo "Info: serial_control is not existing, skip serial port check!"
                      fi
                  fi
              fi
          else
              # Release load of non-TMO products, check FactoryQA
              FactoryQA=$(fw_printenv FactoryQA 2>/dev/null|awk -F= '{print $2}')
              if  [ "R${FactoryQA}" != "R" ]&&[ "${FactoryQA}" != "0"  ];then
                    #Turn on serial port
                    type serial_control &>/dev/null
                    if [ $? -eq 0 ];then
                      serial_control -t 1 -p 1
                    else
                      fct_echo "Info: serial_control is not existing, skip serial port check!"
                    fi
              elif [ "R${FactoryQA}" = "R" ]||[ "${FactoryQA}" = "0"  ] ;then
                    #Turn off serial port
                    type serial_control &>/dev/null
                    if [ $? -eq 0 ];then
                      serial_control -t 0 -p 1
                    else
                      fct_echo "Info: serial_control is not existing, skip serial port check!"
                    fi
              fi
          fi

      else 
          #debug load of non-TMO products, check FactoryQA
          FactoryQA=$(fw_printenv FactoryQA 2>/dev/null|awk -F= '{print $2}')
          if  [ "R${FactoryQA}" != "R" ]&&[ "${FactoryQA}" != "0"  ];then
                #Turn on serial port
                type serial_control &>/dev/null
                if [ $? -eq 0 ];then
                  serial_control -t 1 -p 1
                else
                  fct_echo "Info: serial_control is not existing, skip serial port check!"
                fi
          elif [ "R${FactoryQA}" = "R" ]||[ "${FactoryQA}" = "0"  ] ;then
                #Turn off serial port
                type serial_control &>/dev/null
                if [ $? -eq 0 ];then
                  serial_control -t 0 -p 1
                else
                  fct_echo "Info: serial_control is not existing, skip serial port check!"
                fi
          fi

      fi
  fi 
  
  fct_echo Enable Controller Serial Port : Done!
}

fct_prepare_sshd_config()
{
  #P1: cp ip
  #P2: cp itf
  #P3: 4/6 of IP version

  fct_echo Prepare SSHD Config : Starting!
  local need_restart_sshd sshfsport loadtype fl FactoryQA
  need_restart_sshd=0
  
#  if [ -f /rom${SSHDCONFIG} ];then
#  	fct_echo "Info : Copy /rom${SSHDCONFIG} to ${SSHDCONFIG}"
#  	cp -f /rom${SSHDCONFIG} ${SSHDCONFIG}
#  fi
  if [ ! -f ${SSHDCONFIG} ];then
    fct_echo "Failure : ${SSHDCONFIG} does not exist, exit!"
    exit 1
  fi
  
  #Update sshd port
  sshfsport=$(cat ${CONFIG}|jq .CPParams.ControllerSSHFSPort|sed 's/"//g')
  if [ "R${sshfsport}" = "R" ]||[ "${sshfsport}" = "null" ];then
    :
  else
    grep -E "^[[:space:]]*Port ${sshfsport} " ${SSHDCONFIG} &>/dev/null
    if [ $? -ne 0 ];then
      fct_echo "Info: Update controller sshfs port to ${sshfsport} !"
      echo "Port ${sshfsport} " >>${SSHDCONFIG}
      need_restart_sshd=1
    fi
  fi
  
  if [ -f /rom/etc/debug_load ];then
        #Debug load
        #      1.Enable ssh 
        #      2.Allow remote root login 
        #      3.Comment key exchange settings for sshd_config_ext
        grep -E "^[[:space:]]*ListenAddress " ${SSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Enable SSH login again!"
          sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
          need_restart_sshd=1
        fi

        #grep -E "^[[:space:]]*PermitRootLogin no" ${SSHDCONFIG} &>/dev/null
        grep -E "^PermitRootLogin no" ${SSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Enable remote root login again!"
          sed -i 's/^PermitRootLogin no/PermitRootLogin yes/' ${SSHDCONFIG}
          need_restart_sshd=1
        fi

        grep -E "^PermitRootLogin yes" ${SSHDCONFIG} &>/dev/null
        if [ $? -ne 0 ];then
          fct_echo "Info: Enable remote root login again!"
          grep -E "^PermitRootLogin " ${SSHDCONFIG} &>/dev/null
          if [ $? -eq 0 ];then
            sed -i 's/^PermitRootLogin.*/PermitRootLogin yes/' ${SSHDCONFIG}
          else
            echo "PermitRootLogin yes" >>${SSHDCONFIG}
          fi
          need_restart_sshd=1
        fi
        
        grep -E "^Ciphers " ${ALLINONESSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Comment Ciphers again!"
          sed -i 's/^Ciphers /#Ciphers /' ${ALLINONESSHDCONFIG}
        fi
        grep -E "^KexAlgorithms " ${ALLINONESSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Comment KexAlgorithms again!"
          sed -i 's/^KexAlgorithms /#KexAlgorithms /' ${ALLINONESSHDCONFIG}
        fi
        grep -E "^macs " ${ALLINONESSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Comment Ciphers again!"
          sed -i 's/^macs /#macs /' ${ALLINONESSHDCONFIG}
        fi
        
  else
      loadtype=$(cat /rom/etc/SWVersion |awk -F_ '{print $2}'|cut -c 1)
      if [ "R${loadtype}" = "RR" ];then
          #Release Load
          fct_get_json ${ROMCONFIG} ".DiagMgntParams.DebugControlByFactoryQA" DebugControlByFactoryQA
          if [ "${DebugControlByFactoryQA}" = "false" ];then
              # Release load of TMO product, no check of FactoryQA
              #  fl=1
              #    1.Enable ssh 
              #    2.Allow remote root login 
              #  fl=0
              #    1.Disable ssh 
              #    2.Disable remote root login 
              type readfl &>/dev/null
              if [ $? -eq 0 ];then
                  fl=$(readfl | grep "result:" |awk -F: '{print $2}')
                  fl=$(echo $fl)
                  if [ "$fl" = "1"  ];then
                      grep -E "^[[:space:]]*ListenAddress " ${SSHDCONFIG} &>/dev/null
                      if [ $? -eq 0 ];then
                        fct_echo "Info: Enable SSH login again!"
                        sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
                        need_restart_sshd=1
                      fi
                      
                      #grep -E "^[[:space:]]*PermitRootLogin no" ${SSHDCONFIG} &>/dev/null
                      grep -E "^PermitRootLogin no" ${SSHDCONFIG} &>/dev/null
                      if [ $? -eq 0 ];then
                        fct_echo "Info: Enable remote root login again!"
                        sed -i 's/^PermitRootLogin no/PermitRootLogin yes/' ${SSHDCONFIG}
                        need_restart_sshd=1
                      fi
                  
                  elif [ "$fl" = "0"  ];then
                      #grep -E "^[[:space:]]*PermitRootLogin yes" ${SSHDCONFIG} &>/dev/null
                      grep -E "^PermitRootLogin yes" ${SSHDCONFIG} &>/dev/null
                      if [ $? -eq 0 ];then
                        fct_echo "Info: Disable remote root login again!"
                        sed -i 's/^PermitRootLogin yes/PermitRootLogin no/' ${SSHDCONFIG}
                        need_restart_sshd=1
                      fi
                      
                      if [ $3 -eq 6 ];then
                        grep -E "^[[:space:]]*ListenAddress \[$1%$2\] " ${SSHDCONFIG} &>/dev/null
                        if [ $? -ne 0 ];then
                          sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
                          fct_echo "Info: Write IP $1%$2 into ${SSHDCONFIG}!"
                          echo "ListenAddress [$1%$2] " >>${SSHDCONFIG}
                          need_restart_sshd=1
                        fi
                      else
                        grep -E "^[[:space:]]*ListenAddress $1 " ${SSHDCONFIG} &>/dev/null
                        if [ $? -ne 0 ];then
                          sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
                          fct_echo "Info: Write IP $1 into ${SSHDCONFIG}!"
                          echo "ListenAddress $1 " >>${SSHDCONFIG}
                          need_restart_sshd=1
                        fi
                      fi
                  fi
              fi
          else
              # Release load of non-TMO products, check FactoryQA
              #Factory mode. 
              #  If it is set to non-zero, 
              #      1.Enable ssh 
              #      2.Allow remote root login 
              #  If it is set to zero or missing, 
              #      1.Enable/disable ssh according to DisableSSHLogin 
              #      2.Disable remote root login.
              FactoryQA=$(fw_printenv FactoryQA 2>/dev/null|awk -F= '{print $2}')
              if  [ "R${FactoryQA}" != "R" ]&&[ "${FactoryQA}" != "0"  ];then
                    grep -E "^[[:space:]]*ListenAddress " ${SSHDCONFIG} &>/dev/null
                    if [ $? -eq 0 ];then
                      fct_echo "Info: Enable SSH login again!"
                      sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
                      need_restart_sshd=1
                    fi
              
                    #grep -E "^[[:space:]]*PermitRootLogin no" ${SSHDCONFIG} &>/dev/null
                    grep -E "^PermitRootLogin no" ${SSHDCONFIG} &>/dev/null
                    if [ $? -eq 0 ];then
                      fct_echo "Info: Enable remote root login again!"
                      sed -i 's/^PermitRootLogin no/PermitRootLogin yes/' ${SSHDCONFIG}
                      need_restart_sshd=1
                    fi
                    
              elif [ "R${FactoryQA}" = "R" ]||[ "${FactoryQA}" = "0"  ] ;then
                  #grep -E "^[[:space:]]*PermitRootLogin yes" ${SSHDCONFIG} &>/dev/null
                  grep -E "^PermitRootLogin yes" ${SSHDCONFIG} &>/dev/null
                  if [ $? -eq 0 ];then
                    fct_echo "Info: Disable remote root login again!"
                    sed -i 's/^PermitRootLogin yes/PermitRootLogin no/' ${SSHDCONFIG}
                    need_restart_sshd=1
                  fi
              
                  fct_get_json ${ROMCONFIG} ".DiagMgntParams.DisableSSHLogin" DisableSSHLogin
                  if [ "${DisableSSHLogin}" = "false" ];then
                    fct_echo "Info: DisableSSHLogin is set to false!"
                    grep -E "^[[:space:]]*ListenAddress " ${SSHDCONFIG} &>/dev/null
                    if [ $? -eq 0 ];then
                      fct_echo "Info: Enable SSH Login again!"
                      sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
                      need_restart_sshd=1
                    fi
                  else
                      if [ $3 -eq 6 ];then
                        grep -E "^[[:space:]]*ListenAddress \[$1%$2\] " ${SSHDCONFIG} &>/dev/null
                        if [ $? -ne 0 ];then
                          sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
                          fct_echo "Info: Write IP $1%$2 into ${SSHDCONFIG}!"
                          echo "ListenAddress [$1%$2] " >>${SSHDCONFIG}
                          need_restart_sshd=1
                        fi
                      else
                        grep -E "^[[:space:]]*ListenAddress $1 " ${SSHDCONFIG} &>/dev/null
                        if [ $? -ne 0 ];then
                          sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
                          fct_echo "Info: Write IP $1 into ${SSHDCONFIG}!"
                          echo "ListenAddress $1 " >>${SSHDCONFIG}
                          need_restart_sshd=1
                        fi
                      fi
                  fi
              fi
          
          fi
        
      else
          #Check FactoryQA if debug load of non-TMO products
          #Factory mode. 
          #  If it is set to non-zero, 
          #      1.Enable ssh 
          #      2.Allow remote root login 
          #  If it is set to zero or missing, 
          #      1.Enable/disable ssh according to DisableSSHLogin 
          #      2.Disable remote root login.
          FactoryQA=$(fw_printenv FactoryQA 2>/dev/null|awk -F= '{print $2}')
          if  [ "R${FactoryQA}" != "R" ]&&[ "${FactoryQA}" != "0"  ];then
                grep -E "^[[:space:]]*ListenAddress " ${SSHDCONFIG} &>/dev/null
                if [ $? -eq 0 ];then
                  fct_echo "Info: Enable SSH login again!"
                  sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
                  need_restart_sshd=1
                fi
          
                #grep -E "^[[:space:]]*PermitRootLogin no" ${SSHDCONFIG} &>/dev/null
                grep -E "^PermitRootLogin no" ${SSHDCONFIG} &>/dev/null
                if [ $? -eq 0 ];then
                  fct_echo "Info: Enable remote root login again!"
                  sed -i 's/^PermitRootLogin no/PermitRootLogin yes/' ${SSHDCONFIG}
                  need_restart_sshd=1
                fi
                
          elif [ "R${FactoryQA}" = "R" ]||[ "${FactoryQA}" = "0"  ] ;then
              #grep -E "^[[:space:]]*PermitRootLogin yes" ${SSHDCONFIG} &>/dev/null
              grep -E "^PermitRootLogin yes" ${SSHDCONFIG} &>/dev/null
              if [ $? -eq 0 ];then
                fct_echo "Info: Disable remote root login again!"
                sed -i 's/^PermitRootLogin yes/PermitRootLogin no/' ${SSHDCONFIG}
                need_restart_sshd=1
              fi
          
              fct_get_json ${ROMCONFIG} ".DiagMgntParams.DisableSSHLogin" DisableSSHLogin
              if [ "${DisableSSHLogin}" = "false" ];then
                fct_echo "Info: DisableSSHLogin is set to false!"
                grep -E "^[[:space:]]*ListenAddress " ${SSHDCONFIG} &>/dev/null
                if [ $? -eq 0 ];then
                  fct_echo "Info: Enable SSH Login again!"
                  sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
                  need_restart_sshd=1
                fi
              else
                  if [ $3 -eq 6 ];then
                    grep -E "^[[:space:]]*ListenAddress \[$1%$2\] " ${SSHDCONFIG} &>/dev/null
                    if [ $? -ne 0 ];then
                      sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
                      fct_echo "Info: Write IP $1%$2 into ${SSHDCONFIG}!"
                      echo "ListenAddress [$1%$2] " >>${SSHDCONFIG}
                      need_restart_sshd=1
                    fi
                  else
                    grep -E "^[[:space:]]*ListenAddress $1 " ${SSHDCONFIG} &>/dev/null
                    if [ $? -ne 0 ];then
                      sed -i '/^[[:space:]]*ListenAddress /d' ${SSHDCONFIG}
                      fct_echo "Info: Write IP $1 into ${SSHDCONFIG}!"
                      echo "ListenAddress $1 " >>${SSHDCONFIG}
                      need_restart_sshd=1
                    fi
                  fi
              fi
          fi
      fi
  fi
  
  if [ ${need_restart_sshd} -eq 1 ];then
    fct_echo "Info: Restart sshd service now!"
    /etc/rc.d/S50sshd restart
  fi
  
  if [ "R${sshfsport}" = "R" ]||[ "${sshfsport}" = "null" ];then
    sshfsport=22
  fi
   
  netstat -pan|grep sshd|grep LISTEN|awk '{print $4}'|grep -E ":${sshfsport}$" &>/dev/null
  if [ $? -ne 0 ];then
    /etc/rc.d/S50sshd start
  fi
  
  fct_echo Prepare SSHD Config : Done!
}

fct_prepare_sshd_config_for_allinone()
{

  fct_echo Prepare SSHD Config For All In One: Starting!
  local need_restart_sshd sshfsport loadtype fl FactoryQA

#  if [ -f /rom${ALLINONESSHDCONFIG} ];then
#  	fct_echo "Info : Copy /rom${ALLINONESSHDCONFIG} to ${ALLINONESSHDCONFIG}"
#  	cp -f /rom${ALLINONESSHDCONFIG} ${ALLINONESSHDCONFIG}
#  fi

  
  if [ ! -f ${ALLINONESSHDCONFIG} ];then
    fct_echo "Failure : ${ALLINONESSHDCONFIG} does not exist, exit!"
    exit 1
  fi

  if [ -f /rom/etc/debug_load ];then
        #Debug load
        #      1.Remove AllowUsers definition 
        #      2.Allow remote root login 
        #      3.Remove key exchange settings
        grep -E "^[[:space:]]*AllowUsers " ${ALLINONESSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Remove AllowUsers!"
          sed -i '/^[[:space:]]*AllowUsers /d' ${ALLINONESSHDCONFIG}
        fi

        grep -E "^PermitRootLogin no" ${ALLINONESSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Enable remote root login again!"
          sed -i 's/^PermitRootLogin no/PermitRootLogin yes/' ${ALLINONESSHDCONFIG}
        fi

        grep -E "^PermitRootLogin yes" ${ALLINONESSHDCONFIG} &>/dev/null
        if [ $? -ne 0 ];then
          fct_echo "Info: Enable remote root login again!"
          grep -E "^PermitRootLogin " ${ALLINONESSHDCONFIG} &>/dev/null
          if [ $? -eq 0 ];then
            sed -i 's/^PermitRootLogin.*/PermitRootLogin yes/' ${ALLINONESSHDCONFIG}
          else
            echo "PermitRootLogin yes" >>${ALLINONESSHDCONFIG}
          fi
        fi
        
        grep -E "^Ciphers " ${ALLINONESSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Comment Ciphers again!"
          sed -i 's/^Ciphers /#Ciphers /' ${ALLINONESSHDCONFIG}
        fi
        grep -E "^KexAlgorithms " ${ALLINONESSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Comment KexAlgorithms again!"
          sed -i 's/^KexAlgorithms /#KexAlgorithms /' ${ALLINONESSHDCONFIG}
        fi
        grep -E "^macs " ${ALLINONESSHDCONFIG} &>/dev/null
        if [ $? -eq 0 ];then
          fct_echo "Info: Comment Ciphers again!"
          sed -i 's/^macs /#macs /' ${ALLINONESSHDCONFIG}
        fi
        
  else
      loadtype=$(cat /rom/etc/SWVersion |awk -F_ '{print $2}'|cut -c 1)
      if [ "R${loadtype}" = "RR" ];then
          #Release Load
          fct_get_json ${ROMCONFIG} ".DiagMgntParams.DebugControlByFactoryQA" DebugControlByFactoryQA
          if [ "${DebugControlByFactoryQA}" = "false" ];then
              # Release load, no check of FactoryQA
              #  fl=1
              #    1.Remove AllowUsers definition 
              #    2.Allow remote root login 
              #  fl=0
              #    1.Add AllowUsers definition 
              #    2.Disable remote root login 
              type readfl &>/dev/null
              if [ $? -eq 0 ];then
                  fl=$(readfl | grep "result:" |awk -F: '{print $2}')
                  fl=$(echo $fl)
                  if [ "$fl" = "1"  ];then
                      grep -E "^[[:space:]]*AllowUsers " ${ALLINONESSHDCONFIG} &>/dev/null
                      if [ $? -eq 0 ];then
                        fct_echo "Info: Remove AllowUsers!"
                        sed -i '/^[[:space:]]*AllowUsers /d' ${ALLINONESSHDCONFIG}
                      fi

                      grep -E "^PermitRootLogin no" ${ALLINONESSHDCONFIG} &>/dev/null
                      if [ $? -eq 0 ];then
                        fct_echo "Info: Enable remote root login again!"
                        sed -i 's/^PermitRootLogin no/PermitRootLogin yes/' ${ALLINONESSHDCONFIG}
                      fi
                  
                  elif [ "$fl" = "0"  ];then
                      grep -E "^[[:space:]]*AllowUsers " ${ALLINONESSHDCONFIG} &>/dev/null
                      if [ $? -ne 0 ];then
                        fct_echo "Info: Add AllowUsers!"
                        echo "AllowUsers wmuser" >>${ALLINONESSHDCONFIG}
                      fi
                      
                      grep -E "^PermitRootLogin yes" ${ALLINONESSHDCONFIG} &>/dev/null
                      if [ $? -eq 0 ];then
                        fct_echo "Info: Disable remote root login again!"
                        sed -i 's/^PermitRootLogin yes/PermitRootLogin no/' ${ALLINONESSHDCONFIG}
                      fi
                  fi
              fi
          else
              # Release load, check FactoryQA
              #Factory mode. 
              #  If it is set to non-zero, 
              #      1.Remove AllowUsers definition 
              #      2.Allow remote root login 
              #  If it is set to zero or missing, 
              #      1.Add AllowUsers definition 
              #      2.Disable remote root login.
              FactoryQA=$(fw_printenv FactoryQA 2>/dev/null|awk -F= '{print $2}')
              if  [ "R${FactoryQA}" != "R" ]&&[ "${FactoryQA}" != "0"  ];then
                    grep -E "^[[:space:]]*AllowUsers " ${ALLINONESSHDCONFIG} &>/dev/null
                    if [ $? -eq 0 ];then
                      fct_echo "Info: Remove AllowUsers!"
                      sed -i '/^[[:space:]]*AllowUsers /d' ${ALLINONESSHDCONFIG}
                    fi

                    grep -E "^PermitRootLogin no" ${ALLINONESSHDCONFIG} &>/dev/null
                    if [ $? -eq 0 ];then
                      fct_echo "Info: Enable remote root login again!"
                      sed -i 's/^PermitRootLogin no/PermitRootLogin yes/' ${ALLINONESSHDCONFIG}
                    fi
              elif [ "R${FactoryQA}" = "R" ]||[ "${FactoryQA}" = "0"  ] ;then
                  grep -E "^[[:space:]]*AllowUsers " ${ALLINONESSHDCONFIG} &>/dev/null
                  if [ $? -ne 0 ];then
                    fct_echo "Info: Add AllowUsers!"
                    echo "AllowUsers wmuser" >>${ALLINONESSHDCONFIG}
                  fi
                  
                  grep -E "^PermitRootLogin yes" ${ALLINONESSHDCONFIG} &>/dev/null
                  if [ $? -eq 0 ];then
                    fct_echo "Info: Disable remote root login again!"
                    sed -i 's/^PermitRootLogin yes/PermitRootLogin no/' ${ALLINONESSHDCONFIG}
                  fi
              fi
          
          fi
        
      else
          #Check FactoryQA if debug load
          #Factory mode. 
          #  If it is set to non-zero, 
          #      1.Remove AllowUsers definition 
          #      2.Allow remote root login 
          #  If it is set to zero or missing, 
          #      1.Add AllowUsers definition 
          #      2.Disable remote root login.
          FactoryQA=$(fw_printenv FactoryQA 2>/dev/null|awk -F= '{print $2}')
          if  [ "R${FactoryQA}" != "R" ]&&[ "${FactoryQA}" != "0"  ];then
                grep -E "^[[:space:]]*AllowUsers " ${ALLINONESSHDCONFIG} &>/dev/null
                if [ $? -eq 0 ];then
                  fct_echo "Info: Remove AllowUsers!"
                  sed -i '/^[[:space:]]*AllowUsers /d' ${ALLINONESSHDCONFIG}
                fi

                grep -E "^PermitRootLogin no" ${ALLINONESSHDCONFIG} &>/dev/null
                if [ $? -eq 0 ];then
                  fct_echo "Info: Enable remote root login again!"
                  sed -i 's/^PermitRootLogin no/PermitRootLogin yes/' ${ALLINONESSHDCONFIG}
                fi
          elif [ "R${FactoryQA}" = "R" ]||[ "${FactoryQA}" = "0"  ] ;then
              grep -E "^[[:space:]]*AllowUsers " ${ALLINONESSHDCONFIG} &>/dev/null
              if [ $? -ne 0 ];then
                fct_echo "Info: Add AllowUsers!"
                echo "AllowUsers wmuser" >>${ALLINONESSHDCONFIG}
              fi
              
              grep -E "^PermitRootLogin yes" ${ALLINONESSHDCONFIG} &>/dev/null
              if [ $? -eq 0 ];then
                fct_echo "Info: Disable remote root login again!"
                sed -i 's/^PermitRootLogin yes/PermitRootLogin no/' ${ALLINONESSHDCONFIG}
              fi
          fi

      fi
  fi
  
  fct_echo Prepare SSHD Config For All In One: Done!
}

fct_prepare_ntpserver_config()
{
  #P1: CP itf name
  local value config_updated
  fct_echo Prepare NTP Server Config : Starting!
  config_updated=0
  value=$(uci show system.ntp.enabled|awk -F= '{print $2}'|sed "s/'//g")
  if [ ${value} -ne 1 ];then
    echo "Info : Set system.ntp.enabled=1"
    uci set system.ntp.enabled=1
    config_updated=1
  fi

  value=$(uci show system.ntp.enable_server|awk -F= '{print $2}'|sed "s/'//g")
  if [ ${value} -ne 1 ];then
    echo "Info : Set system.ntp.enable_server=1"
    uci set system.ntp.enable_server=1
    config_updated=1
  fi

  #value=$(uci show system.ntp.interface|awk -F= '{print $2}'|sed "s/'//g"|grep "$1" )
  uci -d '
' get system.ntp.interface|grep -E "$1$" &>/dev/null

  if [ $? -ne 0 ];then
    echo "Info : Add system.ntp.interface=$1"
    uci add_list system.ntp.interface=$1
    config_updated=1
  fi
  [ ${config_updated} -eq 1 ] && {
    echo "Info : Commit UCI config & restart ntpd"
    uci commit system
    /etc/init.d/ntpd restart
  }
  fct_echo Prepare NTP Server Config : Done!
}

fct_prepare_domain_name()
{
  #P1: cp ip
  fct_echo Prepare Modem Domain Name : Starting!
  fct_get_json ${CONFIG} ".SysParams.ModemDomainName" VALUE
  grep -E "$1 ${VALUE} " ${HOSTSCONFIG} &>/dev/null
  if [ $? -ne 0 ];then
    sed -i "/ ${VALUE}/d" ${HOSTSCONFIG}
    fct_echo "Info: Write domain $1 ${VALUE} into ${HOSTSCONFIG}!"
    echo "$1 ${VALUE} " >>${HOSTSCONFIG}
  fi
  
  fct_echo Prepare Modem Domain Name : Done!
}

fct_update_log4c_conf()
{
    fct_echo Update logrc Config : Starting!
    local lines
    #Update logging directory
    fct_get_json ${CONFIG} ".DiagMgntParams.AppTraceDirectory" AppTraceDirectory
    if [ "R${AppTraceDirectory}" = "R" ] || [ "${AppTraceDirectory}" = "null" ];then
      fct_echo "Failure: AppTraceDirectory in ${CONFIG} is undefined,exit!"
      exit 1
    fi
    if [ ! -d ${AppTraceDirectory} ] ;then
      fct_echo "Failure: ${AppTraceDirectory} does not exist,exit!"
      exit 1
    fi

#    grep "logdir=\"${AppTraceDirectory}\" " ${LOG4CCONFIG} &>/dev/null
#    if [ $? -eq 0 ];then
    lines=$(grep "logdir=\"" ${LOG4CCONFIG} |grep -v "\"${AppTraceDirectory}\"" |wc -l)
    if [ $lines -eq 0 ];then
      fct_echo "Info: ${LOG4CCONFIG} AppTraceDirectory has been updated, no need to update it again!"
    else
      fct_echo "Info: Update ${LOG4CCONFIG} AppTraceDirectory to ${AppTraceDirectory} !"
      local translated=$(echo ${AppTraceDirectory}|sed 's/\//\\\//g')
      cp -f ${LOG4CCONFIG} /tmp/$(basename ${LOG4CCONFIG}) && fsync /tmp/$(basename ${LOG4CCONFIG})
      sed -i "s/logdir=\"[^[:space:]]*\"/logdir=\"${translated}\"/" /tmp/$(basename ${LOG4CCONFIG})
      fsync /tmp/$(basename ${LOG4CCONFIG}) && cp -f /tmp/$(basename ${LOG4CCONFIG}) ${LOG4CCONFIG} && fsync ${LOG4CCONFIG}
    fi

	#Update logging file size
    fct_get_json ${CONFIG} ".DiagMgntParams.Log4cTraceFileSize" Log4cTraceFileSize
    if [ "R${Log4cTraceFileSize}" = "R" ] || [ "${Log4cTraceFileSize}" = "null" ];then
      fct_echo "Failure: Log4cTraceFileSize in ${CONFIG} is undefined,exit!"
      exit 1
    fi
    
    #grep " maxsize=\"${Log4cTraceFileSize}\" " ${LOG4CCONFIG} &>/dev/null
    lines=$(grep " maxsize=\"" ${LOG4CCONFIG} |grep -v "\"${Log4cTraceFileSize}\"" |wc -l)
    if [ $lines -eq 0 ];then
      fct_echo "Info: ${LOG4CCONFIG} Log4cTraceFileSize has been updated, no need to update it again!"
    else
      fct_echo "Info: Update ${LOG4CCONFIG} Log4cTraceFileSize to ${Log4cTraceFileSize} !"
      cp -f ${LOG4CCONFIG} /tmp/$(basename ${LOG4CCONFIG}) && fsync /tmp/$(basename ${LOG4CCONFIG})
      sed -i "s/maxsize=\"[^[:space:]]*\"/maxsize=\"${Log4cTraceFileSize}\"/" /tmp/$(basename ${LOG4CCONFIG})
      fsync /tmp/$(basename ${LOG4CCONFIG}) && cp -f /tmp/$(basename ${LOG4CCONFIG}) ${LOG4CCONFIG} && fsync ${LOG4CCONFIG}
    fi

	#Update logging file nbr
    fct_get_json ${CONFIG} ".DiagMgntParams.Log4cTraceFileNbr" Log4cTraceFileNbr
    if [ "R${Log4cTraceFileNbr}" = "R" ] || [ "${Log4cTraceFileNbr}" = "null" ];then
      fct_echo "Failure: Log4cTraceFileNbr in ${CONFIG} is undefined,exit!"
      exit 1
    fi
    
    #grep " maxnum=\"" ${LOG4CCONFIG}|grep -v " maxnum=\"${Log4cTraceFileNbr}\""  &>/dev/null
    lines=$(grep " maxnum=\"" ${LOG4CCONFIG} |grep -v "\"${Log4cTraceFileNbr}\"" |wc -l)
    if [ $lines -eq 0 ];then
      fct_echo "Info: ${LOG4CCONFIG} Log4cTraceFileNbr has been updated, no need to update it again!"
    else
      fct_echo "Info: Update ${LOG4CCONFIG} Log4cTraceFileNbr to ${Log4cTraceFileNbr} !"
      cp -f ${LOG4CCONFIG} /tmp/$(basename ${LOG4CCONFIG}) && fsync /tmp/$(basename ${LOG4CCONFIG})
      sed -i "s/maxnum=\"[^[:space:]]*\"/maxnum=\"${Log4cTraceFileNbr}\"/" /tmp/$(basename ${LOG4CCONFIG})
      fsync /tmp/$(basename ${LOG4CCONFIG}) && cp -f /tmp/$(basename ${LOG4CCONFIG}) ${LOG4CCONFIG} && fsync ${LOG4CCONFIG}
    fi
    
    fct_echo Update logrc Config : Done!
}

fct_modify_one_app_trace_config()
{
  #P1: module 
  #P2: FileSize
  #P3: FileNbr
  local size nbr
  [ $# -ne 3 ] && return
  size=$(grep "<rollingpolicy name=\"$1_rollingpolicy" ${LOG4CCONFIG} |awk '{print $4}'|awk -F= '{print $2}'|sed -e 's/"//g')
  nbr=$(grep "<rollingpolicy name=\"$1_rollingpolicy" ${LOG4CCONFIG} |awk '{print $5}'|awk -F= '{print $2}'|sed -e 's/"//g'|sed -e 's/\/>//g')
  if [ "$2" = "$size" ]&& [ "$3" = "$nbr" ];then
    return
  fi
  
  if [ "$2" != "$size" ];then
      #Update file size
      fct_echo "Info: Update ${LOG4CCONFIG} Log4cTraceFileSize to $2 ($1) !"
      cp -f ${LOG4CCONFIG} /tmp/$(basename ${LOG4CCONFIG}) && fsync /tmp/$(basename ${LOG4CCONFIG})
      sed -i "s/<rollingpolicy name=\"$1_rollingpolicy\" type=\"sizewin\" maxsize=\"[^[:space:]]*\"/<rollingpolicy name=\"$1_rollingpolicy\" type=\"sizewin\" maxsize=\"$2\"/" /tmp/$(basename ${LOG4CCONFIG})
      fsync /tmp/$(basename ${LOG4CCONFIG}) && cp -f /tmp/$(basename ${LOG4CCONFIG}) ${LOG4CCONFIG} && fsync ${LOG4CCONFIG}
  fi

  if [ "$3" != "$nbr" ];then
      #Update file nbr
      fct_echo "Info: Update ${LOG4CCONFIG} Log4cTraceFileNbr to $3 ($1) !"
      cp -f ${LOG4CCONFIG} /tmp/$(basename ${LOG4CCONFIG}) && fsync /tmp/$(basename ${LOG4CCONFIG})
      sed -i "s/<rollingpolicy name=\"$1_rollingpolicy\" type=\"sizewin\" maxsize=\"[^[:space:]]*\" maxnum=\"[^[:space:]]*\"/<rollingpolicy name=\"$1_rollingpolicy\" type=\"sizewin\" maxsize=\"$2\" maxnum=\"$3\"/" /tmp/$(basename ${LOG4CCONFIG})
#      sed -i "s/maxnum=\"[^[:space:]]*\"/maxnum=\"${Log4cTraceFileNbr}\"/" /tmp/$(basename ${LOG4CCONFIG})
      fsync /tmp/$(basename ${LOG4CCONFIG}) && cp -f /tmp/$(basename ${LOG4CCONFIG}) ${LOG4CCONFIG} && fsync ${LOG4CCONFIG}
  fi
}
fct_generate_customized_log4c_conf()
{
	local nbr i
  nbr=$(cat  ${CONFIG} |jq '.DiagMgntParams.CustomizedLog4cTraceList|length')
  if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
    fct_echo "Info: No CustomizedLog4cTraceList is defined"
    return
  fi
	for (( i = 0 ; i < $nbr ; i ++ ))
	do
	    AppName=$(cat  ${CONFIG} |jq ".DiagMgntParams.CustomizedLog4cTraceList[$i].AppName"|sed 's/"//g')
	    AppName=$(echo ${AppName})
	    if [ "R$AppName" = "R" ] || [ "$AppName" = "null" ];then
	    	continue
	    fi
	    FileSize=$(cat  ${CONFIG} |jq ".DiagMgntParams.CustomizedLog4cTraceList[$i].FileSize"|sed 's/"//g')
	    FileSize=$(echo ${FileSize})
	    if [ "R$FileSize" = "R" ] || [ "$FileSize" = "null" ];then
	    	continue
	    fi
	    FileNbr=$(cat  ${CONFIG} |jq ".DiagMgntParams.CustomizedLog4cTraceList[$i].FileNbr"|sed 's/"//g')
	    FileNbr=$(echo ${FileNbr})
	    if [ "R$FileNbr" = "R" ] || [ "$FileNbr" = "null" ];then
	    	continue
	    fi
      fct_echo "Info: AppName(${AppName}), FileSize(${FileSize}), FileNbr(${FileNbr})"

      grep "<rollingpolicy name=\"${AppName}_rollingpolicy" ${LOG4CCONFIG} &>/dev/null
      if [ $? -ne 0 ];then
        fct_echo "Warning: ${AppName} does not exist in ${LOG4CCONFIG} !"
        continue
      fi
      
      [ ! -f ${CUSTOMIZEDLOG4CCONFIG} ]&& touch ${CUSTOMIZEDLOG4CCONFIG}
      grep -E "^${AppName} ${FileSize} ${FileNbr}" ${CUSTOMIZEDLOG4CCONFIG} &>/dev/null
      if [ $? -eq 0 ];then
        continue
      fi
      grep -E "^${AppName} " ${CUSTOMIZEDLOG4CCONFIG} &>/dev/null
      if [ $? -eq 0 ];then
        sed -i "/^${AppName} /d" ${CUSTOMIZEDLOG4CCONFIG} 
      fi
      echo "${AppName} ${FileSize} ${FileNbr}" >> ${CUSTOMIZEDLOG4CCONFIG}
      fsync ${CUSTOMIZEDLOG4CCONFIG}
      
  done    
}
fct_customize_log4c_conf()
{
    fct_echo Customize logrc Config : Starting!
    local line module size nbr
    fct_generate_customized_log4c_conf
    
    if [ ! -f ${CUSTOMIZEDLOG4CCONFIG} ];then
      #fct_echo "Info: ${CUSTOMIZEDLOG4CCONFIG} does not exist,return!"
      fct_echo Customize logrc Config : Done!
      return
    fi
    
    while read line
    do
      module=$(echo "$line" |awk '{print $1}')
      size=$(echo "$line" |awk '{print $2}')
      nbr=$(echo "$line" |awk '{print $3}')
      if [ "R${module}" != "R" ] && [ "R${size}" != "R" ] && [ "R${nbr}" != "R" ];then
        fct_modify_one_app_trace_config $module $size $nbr
      fi
    done < ${CUSTOMIZEDLOG4CCONFIG}
    
    fct_echo Customize logrc Config : Done!
}

fct_prepare_dbus_config()
{
  #P1: ipv4 or ipv6
  #P2: ip address
  fct_echo Prepare D-Bus Config : Starting!
  if [ ! -f ${DBUSCONF} ];then
    fct_echo "Warning: ${DBUSCONF} does not exist, return!"
    return
  fi
  
  [ ! -d /var/run/dbus ] && mkdir -p /var/run/dbus
  
  fct_get_json ${CONFIG} ".SysParams.DBUSListeningPort" DBUSListeningPort
  grep -E "<listen>tcp:host=$2,port=${DBUSListeningPort},family=$1</listen>" ${DBUSCONF} &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo "Info: Update ${DBUSCONF}!"
    cp -f ${DBUSCONF} /tmp/$(basename ${DBUSCONF}) && fsync /tmp/$(basename ${DBUSCONF})
    sed -i "/<\/busconfig>/d"  /tmp/$(basename ${DBUSCONF})
    sed -i "/<listen>/d"  /tmp/$(basename ${DBUSCONF})
    echo "  <listen>tcp:host=$2,port=${DBUSListeningPort},family=$1</listen>" >>/tmp/$(basename ${DBUSCONF})
    echo "  <listen>unix:path=/var/run/dbus/system_bus_socket</listen>" >>/tmp/$(basename ${DBUSCONF})
    echo "</busconfig>" >>/tmp/$(basename ${DBUSCONF})
#    sed -i "/<listen>tcp/c\ <listen>tcp:host=$2,port=${DBUSListeningPort},family=$1</listen>" /tmp/$(basename ${DBUSCONF})
    fsync /tmp/$(basename ${DBUSCONF}) && cp -f /tmp/$(basename ${DBUSCONF}) ${DBUSCONF} && fsync ${DBUSCONF}
  fi
 
  fct_echo Prepare D-Bus Config : Done!

}

fct_get_json_list()
{
  #P1: config file
  #P2: path of array
  #P3 (option): key in array element
	local nbr i
	nbr=$(cat $1 |jq ''$2'|length')
	if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
	  for (( i = 0 ; i < $nbr ; i ++ ))
	  do
	    if [ $# -eq 3 ];then
	      cat $1 |jq ''$2'['$i'].'$3''|sed 's/"//g'
	    else
	      cat $1 |jq ''$2'['$i']'|sed 's/"//g'
	    fi
	  done
	fi
}

fct_create_swr_dir()
{
  #P1: CONTROLLER or MODEM
  fct_echo Create SWR Directory : Starting!
  local list i
  if [ "$1" = "CONTROLLER" ];then
    list=$(fct_get_json_list  ${CONFIG} ".SyncChannelParams.SSHFSControllerDirectoryList" "Local")
    for i in $list
    do
      if [ ! -d $i ];then
        fct_echo "Info: Create directory - $i"
        mkdir -p $i
      fi
    done
    list=$(fct_get_json_list  ${CONFIG} ".SyncChannelParams.SSHFSModemDirectoryList" "Remote")
    for i in $list
    do
      if [ ! -d $i ];then
        fct_echo "Info: Create directory - $i"
        mkdir -p $i
      fi
    done
  else
    list=$(fct_get_json_list  ${CONFIG} ".SyncChannelParams.SSHFSControllerDirectoryList" "Remote")
    for i in $list
    do
      if [ ! -d $i ];then
        fct_echo "Info: Create directory - $i"
        mkdir -p $i
      fi
    done
    list=$(fct_get_json_list  ${CONFIG} ".SyncChannelParams.SSHFSModemDirectoryList" "Local")
    for i in $list
    do
      if [ ! -d $i ];then
        fct_echo "Info: Create directory - $i"
        mkdir -p $i
      fi
    done
  fi
  
  if [ "$1" = "CONTROLLER" ];then
  	fct_get_json ${CONFIG} ".SWMParams.DownloadingDirectory" DownloadingDirectory
  	[ ! -d ${DownloadingDirectory} ]&& mkdir -p ${DownloadingDirectory}
  	fct_get_json ${CONFIG} ".SWMParams.ExtractedControllerImageDirectory" ExtractedControllerImageDirectory
  	[ ! -d ${ExtractedControllerImageDirectory} ]&& mkdir -p ${ExtractedControllerImageDirectory}
  	fct_get_json ${CONFIG} ".SWMParams.ExtractedModemImageDirectory" ExtractedModemImageDirectory
  	[ ! -d ${ExtractedModemImageDirectory} ]&& mkdir -p ${ExtractedModemImageDirectory}
  else
  	fct_get_json ${CONFIG} ".SWMParams.ModemImageLoadDirectory" ModemImageLoadDirectory
  	[ ! -d ${ModemImageLoadDirectory} ]&& mkdir -p ${ModemImageLoadDirectory}
	fi
	
  fct_echo Create SWR Directory : Done!
}

fct_start_netmgrd()
{
  pidof netmgrd &>/dev/null
  if [ $? -eq 0 ];then
    fct_echo "Info: /usr/bin/netmgrd already started, no need to start it again!"
  else
    fct_echo "Info: Start /usr/bin/netmgrd now!"
    start-stop-daemon -S -b -x /usr/bin/netmgrd
  fi

}
fct_open_sdx_dpm_port()
{
  #p1: CP itf
  fct_echo Open SDX DPM Port : Starting!
  local i found

  CheckCPInterfaceOnBoot=$(cat ${CONFIG}|jq .SysParams.CheckCPInterfaceOnBoot|sed 's/"//g')
  if [ "${CheckCPInterfaceOnBoot}" = "false" ];then
      fct_echo "Info : CheckCPInterfaceOnBoot is set to false !"
      return
  fi
  
  if [ ! -f /sys/class/net/$1/type ];then
    fct_echo "Info: /sys/class/net/$1/type does not exist, return!"
    fct_echo Open SDX DPM Port : Done!
    return
  fi
  local type=$(cat /sys/class/net/$1/type)
  if [ "$type" != "$MODEMITFTYPE" ];then
    fct_echo "Info: CP ITF ($1) is not modem interface, no need to start manager program!"
    fct_echo Open SDX DPM Port : Done!
    return
  fi
  
#  if [ ! -c ${DEVICE} ];then
#    fct_echo "Failure: ${DEVICE} does not exist, exit!"
#    exit 1
#  fi
#  ps -ef|grep "/bin/cat ${DEVICE}"|grep -v "grep" &>/dev/null
#  if [ $? -eq 0 ];then
#    fct_echo "Info: ${DEVICE} already openned, no need to open it again!"
#  else
#    fct_echo "Info: Open SDX DPM port now!"
#    start-stop-daemon -S -b -x /bin/cat -- ${DEVICE}
#  fi

  fct_echo "Info: Wait for ${DEVICE}!"
  while true
  do
    if [ ! -c ${DEVICE} ];then
      sleep 1
    else
      break
    fi
  done
  fct_echo "Info: ${DEVICE} is ready!"
  
  #ps -ef|grep "/usr/bin/netmgrd"|grep -v "grep" &>/dev/null
  
  fct_echo "Info: Wait for ${DPITF}!"
  found=0
  while true
  do
      fct_start_netmgrd
      for (( i = 0; i < ${DPITFREADYTIMER} ; i ++ ))
      do
          ifconfig ${DPITF} &>/dev/null
          if [ $? -ne 0 ];then
            fct_echo "Info: Sleep 1s to check itf again!"
            sleep 1
          else
            fct_echo "Info: ${DPITF} is ready!"
            found=1
            break
          fi
      done
      if [ $found -eq 0 ];then
          fct_echo "Info: Restart netmgrd again!"
          killall -9 netmgrd
      else
          break
      fi
  done
  
  fct_echo Open SDX DPM Port : Done!
}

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



fct_check_loopback_itf()
{
  fct_echo Check Loopback Interface : Starting!
  #p1: CONTROLLER or MODEM
  #P2: CPIP variant
  #P3: CPITF variant
  local itf ip netmask
  itf=$(cat ${CONFIG}|jq .CPParams.CPLoopbackInterface|sed 's/"//g')
  if [ "R${itf}" = "R" ]||[ "${itf}" = "null" ];then
    fct_echo "Failure : Failed to get CP loopback interface, exit!"
    exit 1
  fi
  
  if [ "$1" = "CONTROLLER" ];then
    ip=$(cat ${CONFIG}|jq .CPParams.ControllerLoopbackIP|sed 's/"//g')
    netmask=$(cat ${CONFIG}|jq .CPParams.ControllerLoopbackIPNetmask|sed 's/"//g')
  else
    ip=$(cat ${CONFIG}|jq .CPParams.ModemLoopbackIP|sed 's/"//g')
    netmask=$(cat ${CONFIG}|jq .CPParams.ModemLoopbackIPNetmask|sed 's/"//g')
  fi
  if [ "R${ip}" = "R" ]||[ "${ip}" = "null" ];then
    fct_echo "Failure : Failed to get CP loopback IP, exit!"
    exit 1
  fi
  if [ "R${netmask}" = "R" ]||[ "${netmask}" = "null" ];then
    fct_echo "Failure : Failed to get CP loopback IP netmask, exit!"
    exit 1
  fi


  ifconfig ${itf} ${ip} netmask ${netmask}&>/dev/null
  if [ $? -ne 0 ];then
    fct_echo "Failure : Failed to set CP loopback interface (${itf}), exit!"
    exit 1
  fi
  
  ifconfig ${itf}|grep "UP " &>/dev/null
  if [ $? -ne 0 ];then
    ifconfig ${itf} up
  fi
  [ "$1" = "MODEM" ] && systemctl restart sshd
  	
  eval ${2}=${ip}
  eval ${3}=${itf}  
  fct_echo Check Loopback Interface : Done!

}

fct_check_route()
{
  fct_echo Check Route : Starting!
  #p1: CONTROLLER or MODEM
  #P2: CPITF variant
  local dstip
  
  if [ "$1" = "MODEM" ];then
    dstip=$(cat ${CONFIG}|jq .CPParams.ControllerLoopbackIP|sed 's/"//g')
  else
    dstip=$(cat ${CONFIG}|jq .CPParams.ModemLoopbackIP|sed 's/"//g')
  fi
  if [ "R${dstip}" = "R" ]||[ "${dstip}" = "null" ];then
    fct_echo "Failure : Failed to get peer CP loopback IP, exit!"
    exit 1
  fi
  
  ifconfig $2 &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo "Info : CP ITF ($2) does not exist, return!"
    fct_echo Check Route : Done!
    return
  fi
  
  route|grep "^${dstip} " &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo "Info : Add route to ${dstip} via $2!"
    route add ${dstip} dev $2
  fi

  fct_echo Check Route : Done!
}

fct_check_partition_mountpoint()
{
  #P1: directory
  local dir
  if [ -h $1 ];then
    dir=$(readlink -f $1)
  else 
    dir=$1
  fi
  grep " ${dir} " /proc/mounts &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo "Failure : $1 is not mounted!"
    exit 1
  fi
  
  local attr=$(grep " ${dir} " /proc/mounts |awk '{print $4}'| awk -F, '{print $1}')
  if [ "$attr" != "rw" ];then
    fct_echo "Failure : $1 is not rw($attr)!"
    exit 1
  fi
  
}
fct_update_web_config()
{
  fct_echo Update Web Config : Starting!
  local lanip
  lanip=$(uci -X show network.lan.ipaddr |awk -F= '{print $2}'|sed "s/'//g")
  lanip=$(echo $lanip)
  if [ "R${lanip}" = "R" ];then
    fct_echo "Failure : LAN IP is not defined in UCI config!"
    return
  fi
  if [ ! -f ${WEBCONFIG}  ];then
    fct_echo "Failure : ${WEBCONFIG} does not exist!"
    return
  fi
  
  #Update http(80)
  grep -E "^server.bind = \"${lanip}\""  ${WEBCONFIG} &>/dev/null
  if [ $? -eq 0 ];then
    fct_echo "Info : ${WEBCONFIG} is already updated to $lanip(http), no need to update again !"
  else
    fct_echo "Info : Update ${WEBCONFIG} to $lanip (http)!"
    echo "server.bind = \"${lanip}\"" >> ${WEBCONFIG}
  fi
    
  #Update https(443)
  grep "\$SERVER\[\"socket\"\] == \"${lanip}:443\" {"  ${WEBCONFIG} &>/dev/null
  if [ $? -eq 0 ];then
    fct_echo "Info : ${WEBCONFIG} is already updated to $lanip(https), no need to update again !"
  else
    fct_echo "Info : Update ${WEBCONFIG} to $lanip (https)!"
    sed -i  "/:443/c\  \$SERVER\[\"socket\"\] == \"${lanip}:443\" {"     ${WEBCONFIG}
  fi
  
  fct_wait_ip_to_come_up "${lanip}" CONTROLLER
  fct_echo Update Web Config : Done!
  
}
#fct_remount_controller_files()
#{
#  fct_echo Remount Files : Starting!
#  local remountdir list i file
##  fct_get_json ${CONFIG} ".SysParams.RemountTargetDirectory" RemountTargetDirectory
#  remountdir=$(cat ${CONFIG}|jq .SysParams.RemountTargetDirectory|sed 's/"//g')
#  if [ "R${remountdir}" = "R" ]||[ "${remountdir}" = "null" ];then
#    fct_echo "Info : RemountTargetDirectory is not set,return!"
#    fct_echo Remount Files : Done!
#    return
#  fi
#  
#  if [ ! -d ${remountdir} ];then
#    fct_echo "Info : Create remount directory (${RemountTargetDirectory})!"
#    mkdir -p ${remountdir}
#    if [ $? -ne 0 ];then
#      fct_echo "Failure : Failed to create remount directory (${RemountTargetDirectory}),return!"
#      fct_echo Remount Files : Done!
#      return
#    fi
#  fi
#  
#  list=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountFileList" )
#  for i in $list
#  do
#    file=$(basename $i)
#    if [ ! -f ${remountdir}/${file} ];then
#      #No file in remount directory,move source file to it and create softlink.
#      if [ -f ${i} ]&&[ ! -h ${i} ];then
#        fct_echo "Info: Copy $i to ${remountdir} & create softlink"
#        cp ${i} ${remountdir}
#        rm -rf ${i}
#        ln -s ${remountdir}/${file} ${i}
#      fi 
#    else
#      #File exists in remount directory but source file is not softlink. Delete it & create softlink.
#      if [ -f ${i} ]&&[ ! -h ${i} ];then
#        fct_echo "Info: Delete file ($i)& Create softlink"
#        rm -rf ${i}
#        ln -s ${remountdir}/${file} ${i}
#      fi 
#      #File exists in remount directory but source file does not exists, create softlink.
#      if [ ! -f ${i} ] ;then
#        fct_echo "Info: Create softlink $i"
#        ln -s ${remountdir}/${file} ${i}
#      fi 
#      
#    fi
#    
#  done
# 
#  fct_echo Remount Files : Done!
#}

fct_set_core_binding_of_interrupt()
{
  #P1: interrupt name
  #P2: smp_affinity
  #P3: sequence number of interrupt
  local intlist interrupt
  intlist=$(cat /proc/interrupts |grep -E " $1$"|awk '{print $1}'|sed 's/://g'|sed -n "$3,$3p")
  while read interrupt
  do
  	interrupt=$(echo $interrupt)
  	if [ "R${interrupt}" != "R" ];then
      sh -c "echo $2 > /proc/irq/${interrupt}/smp_affinity"
    else
      fct_echo "Warning: Fail to find interrupt nbr ($1,$2,$3)"
    fi
  done <<< "$intlist"
  
}

fct_performance_tunning()
{
  fct_echo Performance Tunning : Starting!
  local corenbr
  
#  echo 9003008 > /proc/sys/dev/nss/n2hcfg/extra_pbuf_core1
	[ -f /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor  ] && sh -c "echo performance > /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor" 
  
  
  corenbr=$(cat /proc/cpuinfo |grep -E "processor\t:"|wc -l)
  if [ "${corenbr}" = "4" ];then
      [ -f /sys/class/net/rmnet_data0/queues/rx-0/rps_cpus ] && sh -c "echo e >  /sys/class/net/rmnet_data0/queues/rx-0/rps_cpus"
      [ -f /sys/class/net/rmnet_mhi0/queues/rx-0/rps_cpus  ] && sh -c "echo 1 >  /sys/class/net/rmnet_mhi0/queues/rx-0/rps_cpus"
      
      #nss_queue0~nss_queue3 for NSS NPU0
      fct_set_core_binding_of_interrupt nss_queue0 1 1
      fct_set_core_binding_of_interrupt nss_queue1 2 1
      fct_set_core_binding_of_interrupt nss_queue2 4 1
      fct_set_core_binding_of_interrupt nss_queue3 8 1

      #nss_queue0~nss_queue3 for NSS NPU1
      fct_set_core_binding_of_interrupt nss_queue0 8 2
      fct_set_core_binding_of_interrupt nss_queue1 4 2
      fct_set_core_binding_of_interrupt nss_queue2 2 2
      fct_set_core_binding_of_interrupt nss_queue3 1 2
      
      fct_set_core_binding_of_interrupt nss_empty_buf_queue 8 1
      fct_set_core_binding_of_interrupt nss_empty_buf_queue 8 2
      fct_set_core_binding_of_interrupt ce8 8 1
  fi
  
  fct_echo Performance Tunning : Done!

}
fct_update_common_kernel_parameter()
{
	#Note: echo of bash builtin command has problem to write to proc file system. Use echo of sh builtin instead.
	[ -f /proc/sys/net/core/netdev_max_backlog  ] && sh -c "echo 10000 > /proc/sys/net/core/netdev_max_backlog" 
	
	sysctl -w net.ipv4.tcp_keepalive_probes=3
}	

fct_remount_controller_files()
{

  fct_echo Remount Files : Starting!
  local remountdir list i file
  remountdir=$(cat ${CONFIG}|jq .SysParams.RemountTargetDirectory|sed 's/"//g')
  if [ "R${remountdir}" = "R" ]||[ "${remountdir}" = "null" ];then
    fct_echo "Info : RemountTargetDirectory is not set,return!"
    fct_echo Remount Files : Done!
    return
  fi
  
  if [ ! -d ${remountdir} ];then
    fct_echo "Info : Create remount directory (${RemountTargetDirectory})!"
    mkdir -p ${remountdir}
    if [ $? -ne 0 ];then
      fct_echo "Failure : Failed to create remount directory (${RemountTargetDirectory}),return!"
      fct_echo Remount Files : Done!
      return
    fi
  fi
  
  list=$(fct_get_json_list  ${CONFIG} ".SysParams.RemountFileList" )
  for i in $list
  do
    fct_remount_file $i
  done
 
  fct_echo Remount Files : Done!
}


fct_check_pcie_device()
{
  fct_echo Check PCIE Device : Starting!
  local e911 i dev found
  
  CheckCPInterfaceOnBoot=$(cat ${CONFIG}|jq .SysParams.CheckCPInterfaceOnBoot|sed 's/"//g')
  if [ "${CheckCPInterfaceOnBoot}" = "false" ];then
      fct_echo "Info : CheckCPInterfaceOnBoot is set to false !"
      return
  fi
  
  found=0
  if [ -f /sys/class/gpio/gpio28/value ];then
    while true
    do
      e911=$(cat /sys/class/gpio/gpio28/value)
      if [ ${e911} -eq 0 ];then
        sleep 1
      else
        break
      fi
    done
  fi
  for (( i = 0; i < ${PCIEDEVICEREADYTIMER} ; i ++ ))
  do
      dev=$(lspci|grep "Airgo Networks"|wc -l)
      if [ $dev -eq 2 ];then
          found=1
          break
      else
          sleep 1
      fi
  done
  
  if [ $found -eq 0 ];then
     fct_echo "Failure : PCIE devices do not exist!"
     AutoRebootWhenPCIEFailure=$(cat ${CONFIG}|jq .DiagMgntParams.AutoRebootWhenPCIEFailure|sed 's/"//g')
     if [ "R${AutoRebootWhenPCIEFailure}" = "R" ]||[ "${AutoRebootWhenPCIEFailure}" = "null" ]||[ "${AutoRebootWhenPCIEFailure}" = "false" ];then
       exit 1
     else [ "${AutoRebootWhenPCIEFailure}" = "true" ]
       fct_echo "Info : Autoreboot Now!"
       echo "PrepareScript"	 >${REBOOTFILE} && chmod 600 ${REBOOTFILE}
       ipqtest misc sys_reboot
     fi
  fi
  fct_echo Check PCIE Device : Done!
}

fct_check_ecm_ko()
{
	#P1: ko name
	fct_echo "Check ko : ecm !"
	lsmod|grep -E "^ecm " &>/dev/null
	if [ $? -ne 0 ];then
	  fct_echo "Load ko : ecm !"
	  #modprobe $1
	  /etc/init.d/qca-nss-ecm stop
	  /etc/init.d/qca-nss-ecm start
	fi
}

fct_init_firewall()
{
  fct_echo Init Firewall : Starting!
  local InitFirewallRequired
  InitFirewallRequired=$(cat ${CONFIG}|jq .SysParams.InitFirewallRequired|sed 's/"//g')
  if [ "R${InitFirewallRequired}" = "R" ]||[ "${InitFirewallRequired}" = "null" ];then
    fct_echo "Info : InitFirewallRequired is not set,return!"
    fct_echo Init Firewall : Done!
    return
  fi

  if [ "${InitFirewallRequired}" = "true" ];then
    if [ -x ${INITFIREWALLCMD} ];then
      fct_echo "Info : Run ${INITFIREWALLCMD}!"
      ${INITFIREWALLCMD}
    else
      fct_echo "Info : ${INITFIREWALLCMD} does not exist!"
    fi
  fi
  fct_echo Init Firewall : Done!
}

fct_enable_remote_preconfig()
{
  fct_echo Enable Remote Preconfig : Starting!
  [ ! -f ${REMOTEPRECONFIGFLAG} ] && touch ${REMOTEPRECONFIGFLAG}
  fct_echo Enable Remote Preconfig : Done!
}
fct_check_file()
{
  #P1: file
  if [ ! -f $1 ];then
      echo "Failure: $1 does not exist,exit!"
      exit 1
  fi
}
fct_check_replace_file()
{
  #P1: file 1
  #P2: file 2
  #P3: file mode
  fct_check_file $1
  fct_check_file $2
  local srcmd5=$(md5sum $1|awk '{print $1}')
  local dstmd5=$(md5sum $2 |awk '{print $1}')
  if [ "${srcmd5}" != "${dstmd5}" ];then
      fct_echo "Info : Replace $1 by $2 !"
      cp -f $2 $1  && fsync $1
      chmod $3 $1
  else
     fct_echo "Info : No need to replace $1!"
  fi
}
fct_check_sshd_config()
{
  fct_echo Check SSHD Config : Starting!
  #Backup default files
  [ ! -f /etc/shadow_rootdisabled ]      && cp /etc/shadow /etc/shadow_rootdisabled
  [ ! -f /etc/passwd_rootdisabled ]      && cp /etc/passwd /etc/passwd_rootdisabled
  [ ! -f /etc/sshd_config_rootdisabled ] && cp /etc/ssh/sshd_config /etc/sshd_config_rootdisabled

  #Factory mode. 
  #  Non-zero : use updated files. 
  #  zero or missing : use default files.
  local FactoryQA=$(fw_printenv FactoryQA 2>/dev/null|awk -F= '{print $2}')
  if  [ "R${FactoryQA}" != "R" ]&&[ "${FactoryQA}" != "0"  ];then
      fct_check_replace_file /etc/shadow /etc/shadow_orig 400
      fct_check_replace_file /etc/passwd /etc/passwd_orig 640
      fct_check_replace_file /etc/ssh/sshd_config /etc/sshd_config_orig 640
  else
      fct_check_replace_file /etc/shadow /etc/shadow_rootdisabled 400
      fct_check_replace_file /etc/passwd /etc/passwd_rootdisabled 640
      fct_check_replace_file /etc/ssh/sshd_config /etc/sshd_config_rootdisabled 640
  fi
  fct_echo Check SSHD Config : Done!
}  
  
fct_check_operator_qr_code()
{
  fct_echo Check Operator QR Code : Starting!
  fct_get_json ${CONFIG} ".DeviceMgrParams.LCDMgrParams.OperatorQRCodeFile" OperatorQRCodeFile
  fct_get_json ${CONFIG} ".SyncChannelParams.SSHFSModemDirectoryList[0].Local" LocalSSHFSDir
  if [ "R${OperatorQRCodeFile}" = "R" ]||[ "${OperatorQRCodeFile}" = "null" ];then
    fct_echo "Warning : OperatorQRCodeFile is not defined, return!"
    fct_echo Check Operator QR Code : Done!
    return
  fi

  if [ "R${LocalSSHFSDir}" = "R" ]||[ "${LocalSSHFSDir}" = "null" ];then
    fct_echo "Warning : LocalSSHFSDir is not defined, return!"
    fct_echo Check Operator QR Code : Done!
    return
  fi
  
  if [ ! -d ${LocalSSHFSDir}/qr ];then
    fct_echo "Info: Create ${LocalSSHFSDir}/qr!"
    mkdir -p ${LocalSSHFSDir}/qr
  fi

  if [ ! -d ${LocalSSHFSDir}/lcd ];then
    fct_echo "Info: Create ${LocalSSHFSDir}/lcd!"
    mkdir -p ${LocalSSHFSDir}/lcd
  fi
  
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    local opid=$(ri_host get OperatorID|awk '{print $2}')
    echo "${opid}" >${LocalSSHFSDir}/lcd/opid
    fsync ${LocalSSHFSDir}/lcd/opid
  else
    fct_echo "Warning : OperatorID is not defined, return!"
    fct_echo Check Operator QR Code : Done!
    return
  fi
  
  if [ ! -f ${OperatorQRCodeFile} ];then
      if [ -f ${QRCODEDIRECTORY}/${opid}_operator.png ];then
          fct_echo "Info : Copy ${QRCODEDIRECTORY}/${opid}_operator.png to ${OperatorQRCodeFile}!"
          cp ${QRCODEDIRECTORY}/${opid}_operator.png ${OperatorQRCodeFile} && chmod 400 ${OperatorQRCodeFile}
      else
          if [ -f ${QRCODEDIRECTORY}/operator.png ];then
              fct_echo "Info : Copy ${QRCODEDIRECTORY}/operator.png to ${OperatorQRCodeFile}!"
              cp ${QRCODEDIRECTORY}/operator.png ${OperatorQRCodeFile} && chmod 400 ${OperatorQRCodeFile}
          else
              fct_echo "Warning : ${QRCODEDIRECTORY}/${opid}_operator.png & ${QRCODEDIRECTORY}/operator.png are not existing!"
          fi
      fi
  else
      if [ -f ${QRCODEDIRECTORY}/${opid}_operator.png ];then
          fct_check_replace_file ${OperatorQRCodeFile} ${QRCODEDIRECTORY}/${opid}_operator.png 400
      else
          if [ -f ${QRCODEDIRECTORY}/operator.png ];then
              fct_check_replace_file ${OperatorQRCodeFile} ${QRCODEDIRECTORY}/operator.png 400
          else
              fct_echo "Warning : ${QRCODEDIRECTORY}/${opid}_operator.png & ${QRCODEDIRECTORY}/operator.png are not existing!"
          fi
      fi
  fi
  
  fct_echo Check Operator QR Code : Done!

}

fct_check_help_screen_picture()
{
  fct_echo Check Help Screen Picture : Starting!
  fct_get_json ${CONFIG} ".DeviceMgrParams.LCDMgrParams.HelpScreenPicture" HelpScreenPicture
  fct_get_json ${CONFIG} ".SyncChannelParams.SSHFSModemDirectoryList[0].Local" LocalSSHFSDir
  if [ "R${HelpScreenPicture}" = "R" ]||[ "${HelpScreenPicture}" = "null" ];then
    fct_echo "Warning : HelpScreenPicture is not defined, return!"
    fct_echo Check Help Screen Picture : Done!
    return
  fi

  if [ "R${LocalSSHFSDir}" = "R" ]||[ "${LocalSSHFSDir}" = "null" ];then
    fct_echo "Warning : LocalSSHFSDir is not defined, return!"
    fct_echo Check Help Screen Picture : Done!
    return
  fi
  
  if [ ! -d ${LocalSSHFSDir}/qr ];then
    fct_echo "Info: Create ${LocalSSHFSDir}/qr!"
    mkdir -p ${LocalSSHFSDir}/qr
  fi

  if [ ! -d ${LocalSSHFSDir}/lcd ];then
    fct_echo "Info: Create ${LocalSSHFSDir}/lcd!"
    mkdir -p ${LocalSSHFSDir}/lcd
  fi
  
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    local opid=$(ri_host get OperatorID|awk '{print $2}')
    if [ ! -f ${LocalSSHFSDir}/lcd/opid ];then
      echo "${opid}" >${LocalSSHFSDir}/lcd/opid
      fsync ${LocalSSHFSDir}/lcd/opid
    fi
  else
    fct_echo "Warning : OperatorID is not defined, return!"
    fct_echo Check Help Screen Picture : Done!
    return
  fi
  
  if [ ! -f ${HelpScreenPicture} ];then
      if [ -f ${QRCODEDIRECTORY}/${opid}_help.png ];then
          fct_echo "Info : Copy ${QRCODEDIRECTORY}/${opid}_help.png to ${HelpScreenPicture}!"
          cp ${QRCODEDIRECTORY}/${opid}_help.png ${HelpScreenPicture} && chmod 400 ${HelpScreenPicture}
      else
          if [ -f ${QRCODEDIRECTORY}/help.png ];then
              fct_echo "Info : Copy ${QRCODEDIRECTORY}/help.png to ${HelpScreenPicture}!"
              cp ${QRCODEDIRECTORY}/help.png ${HelpScreenPicture} && chmod 400 ${HelpScreenPicture}
          else
              fct_echo "Warning : ${QRCODEDIRECTORY}/${opid}_help.png & ${QRCODEDIRECTORY}/help.png are not existing!"
          fi
      fi
  else
      if [ -f ${QRCODEDIRECTORY}/${opid}_help.png ];then
          fct_check_replace_file ${HelpScreenPicture} ${QRCODEDIRECTORY}/${opid}_help.png 400
      else
          if [ -f ${QRCODEDIRECTORY}/help.png ];then
              fct_check_replace_file ${HelpScreenPicture} ${QRCODEDIRECTORY}/help.png 400
          else
              fct_echo "Warning : ${QRCODEDIRECTORY}/${opid}_help.png & ${QRCODEDIRECTORY}/help.png are not existing!"
          fi
      fi
  fi
  
  fct_echo Check Help Screen Picture : Done!

}

fct_check_compress_trace_file()
{
  fct_echo Check Compress Trace File : Starting!
  fct_get_json ${CONFIG} ".DiagMgntParams.CompressTraceFile" CompressTraceFile
  if [ "R${CompressTraceFile}" = "R" ]||[ "${CompressTraceFile}" = "null" ];then
    fct_echo "Warning : CompressTraceFile is not defined, return!"
    fct_echo Check Compress Trace File : Done!
    return
  fi
  
  fct_get_json ${CONFIG} ".DiagMgntParams.AppTraceDirectory" AppTraceDirectory
  if [ "R${AppTraceDirectory}" = "R" ]||[ "${AppTraceDirectory}" = "null" ];then
    fct_echo "Warning : AppTraceDirectory is not defined, return!"
    fct_echo Check Compress Trace File : Done!
    return
  fi
  
  if [ "${CompressTraceFile}" = "false" ];then
    [ -f ${AppTraceDirectory}/${COMPRESSTRACEFILE} ] && rm -rf ${AppTraceDirectory}/${COMPRESSTRACEFILE}
  else
    [ ! -f ${AppTraceDirectory}/${COMPRESSTRACEFILE} ] && touch ${AppTraceDirectory}/${COMPRESSTRACEFILE}
  fi

  fct_echo Check Compress Trace File : Done!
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
    fct_echo "Info : Copy ${SourceConfigurationFile} to ${TargetConfigurationFile}!"
    cp ${SourceConfigurationFile} ${TargetConfigurationFile}
#    fct_run_data_migration_translate_tool ${SourceConfigurationFile} ${TargetConfigurationFile}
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
    if [ ${returncode} -eq 1 ];then
      fct_echo "Info : Copy ${SourceConfigurationFile} to ${TargetConfigurationFile}!"
      cp ${SourceConfigurationFile} ${TargetConfigurationFile}
#      fct_run_data_migration_translate_tool ${SourceConfigurationFile} ${TargetConfigurationFile}
#    elif [ ${returncode} -eq 0 ];then
#      fct_run_data_migration_translate_tool ${SourceConfigurationFile} ${TargetConfigurationFile}
    fi
  fi
  
  fct_echo Check Data Migration Config : Done!
}

fct_check_data_migration_library()
{
  fct_echo Check Data Migration Library : Starting!
  local library versionfile
  fct_get_json_no_exit ${CONFIG} ".SysParams.DataMigration.SourceLibraryVersionFile" SourceLibraryVersionFile
  if [ "R${SourceLibraryVersionFile}" = "R" ]||[ "${SourceLibraryVersionFile}" = "null" ];then
    fct_echo "Warning : SourceLibraryVersionFile is not defined, return!"
    fct_echo Check Data Migration Library  : Done!
    return
  fi

  fct_get_json_no_exit ${CONFIG} ".SysParams.DataMigration.SourceLibrary" SourceLibrary
  if [ "R${SourceLibrary}" = "R" ]||[ "${SourceLibrary}" = "null" ];then
    fct_echo "Warning : SourceLibrary is not defined, return!"
    fct_echo Check Data Migration Library  : Done!
    return
  fi
  fct_get_json_no_exit ${CONFIG} ".SysParams.DataMigration.RunningLibrary" RunningLibrary
  if [ "R${RunningLibrary}" = "R" ]||[ "${RunningLibrary}" = "null" ];then
    fct_echo "Warning : RunningLibrary is not defined, return!"
    fct_echo Check Data Migration Library  : Done!
    return
  fi
  fct_get_json_no_exit ${CONFIG} ".SysParams.DataMigration.TargetLibraryPath" TargetLibraryPath
  if [ "R${TargetLibraryPath}" = "R" ]||[ "${TargetLibraryPath}" = "null" ];then
    fct_echo "Warning : TargetLibraryPath is not defined, return!"
    fct_echo Check Data Migration Library  : Done!
    return
  fi
  
  if [ ! -f ${SourceLibraryVersionFile} ];then
    fct_echo "Warning : ${SourceLibraryVersionFile} is not existing, return!"
    fct_echo Check Data Migration Library  : Done!
    return
  fi

  if [ ! -f ${SourceLibrary} ];then
    fct_echo "Warning : ${SourceLibrary} is not existing, return!"
    fct_echo Check Data Migration Library  : Done!
    return
  fi
  
  [ ! -d ${TargetLibraryPath} ] && mkdir -p ${TargetLibraryPath} && chmod 700 ${TargetLibraryPath}
  
  versionfile=$(basename  ${SourceLibraryVersionFile})
  sourcefile=$(basename  ${SourceLibrary})
  library=$(basename  ${SourceLibrary})
  if [ ! -f  ${TargetLibraryPath}/${versionfile} ];then
    fct_echo "Info : Copy ${SourceLibraryVersionFile} to ${TargetLibraryPath}!"
    cp -f ${SourceLibraryVersionFile} ${TargetLibraryPath}
    fct_echo "Info : Copy ${SourceLibrary} to ${TargetLibraryPath}!"
    cp -f ${SourceLibrary} ${TargetLibraryPath}
    chmod 700 ${TargetLibraryPath}/${versionfile}
    chmod 700 ${TargetLibraryPath}/${sourcefile}
    fsync ${TargetLibraryPath}/${versionfile}
    fsync ${TargetLibraryPath}/${sourcefile}
  else
    SourceLibraryVersion=$(cat ${SourceLibraryVersionFile} |grep "version"|awk -F= '{print $2}')
    SourceLibraryVersion=$(echo ${SourceLibraryVersion})
    if [ "R${SourceLibraryVersion}" = "R" ];then
      fct_echo "Warning : version in ${SourceLibraryVersionFile} is not defined, return!"
      fct_echo Check Data Migration Library  : Done!
      return
    fi
    TargetLibraryVersion=$(cat ${TargetLibraryPath}/${versionfile} |grep "version"|awk -F= '{print $2}')
    TargetLibraryVersion=$(echo ${TargetLibraryVersion})
    if [ "R${TargetLibraryVersion}" = "R" ];then
      fct_echo "Warning : version in ${TargetLibraryPath}/${versionfile} is not defined!"
      fct_echo "Info : Copy ${SourceLibraryVersionFile} to ${TargetLibraryPath}!"
      cp -f ${SourceLibraryVersionFile} ${TargetLibraryPath}
      fct_echo "Info : Copy ${SourceLibrary} to ${TargetLibraryPath}!"
      cp -f ${SourceLibrary} ${TargetLibraryPath}
      chmod 700 ${TargetLibraryPath}/${versionfile}
      chmod 700 ${TargetLibraryPath}/${sourcefile}
      fsync ${TargetLibraryPath}/${versionfile}
      fsync ${TargetLibraryPath}/${sourcefile}
      fct_echo Check Data Migration Library  : Done!
      return
    fi
    
    if [ ${TargetLibraryVersion} -gt ${SourceLibraryVersion} ];then
      fct_echo "Info : ${TargetLibraryPath}/${versionfile} (${TargetLibraryVersion}) is greater than ${SourceLibraryVersionFile} (${SourceLibraryVersion})!"
      if [ -f ${TargetLibraryPath}/${library} ] && [ -s ${TargetLibraryPath}/${library} ];then 
        fct_echo "Info : Copy ${TargetLibraryPath}/${library} to ${RunningLibrary}!"
        cp -f ${TargetLibraryPath}/${library} ${RunningLibrary} 
        chmod 700 ${RunningLibrary} 
        fsync ${RunningLibrary} 
      else
        fct_echo "Info : Invalid file - ${TargetLibraryPath}/${library}!"
        fct_echo "Info : Copy ${SourceLibraryVersionFile} to ${TargetLibraryPath}!"
        cp -f ${SourceLibraryVersionFile} ${TargetLibraryPath}
        fct_echo "Info : Copy ${SourceLibrary} to ${TargetLibraryPath}!"
        cp -f ${SourceLibrary} ${TargetLibraryPath}
        chmod 700 ${TargetLibraryPath}/${versionfile}
        chmod 700 ${TargetLibraryPath}/${sourcefile}
        fsync ${TargetLibraryPath}/${versionfile}
        fsync ${TargetLibraryPath}/${sourcefile}
      fi
    elif [ ${TargetLibraryVersion} -lt ${SourceLibraryVersion} ];then
      fct_echo "Info : ${TargetLibraryPath}/${versionfile} (${TargetLibraryVersion}) is less than ${SourceLibraryVersionFile} (${SourceLibraryVersion})!"
      fct_echo "Info : Copy ${SourceLibraryVersionFile} to ${TargetLibraryPath}!"
      cp -f ${SourceLibraryVersionFile} ${TargetLibraryPath}
      fct_echo "Info : Copy ${SourceLibrary} to ${TargetLibraryPath}!"
      cp -f ${SourceLibrary} ${TargetLibraryPath}
      chmod 700 ${TargetLibraryPath}/${versionfile}
      chmod 700 ${TargetLibraryPath}/${sourcefile}
      fsync ${TargetLibraryPath}/${versionfile}
      fsync ${TargetLibraryPath}/${sourcefile}
    fi
  fi
  
  fct_echo Check Data Migration Library : Done!
}

fct_check_modem_debug_port()
{
	#Debug load: enable usb/serial port
	#Release load: 
	#                    FactoryQA=0 or missing   Disable usb/serial port
	#                    FactoryQA=other value    Enable usb/serial port
	
  fct_echo Check Modem USB Port : Starting!
  type modem_usb_control &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo "Info: modem_usb_control is not existing, skip modem usb port check!"
    return 
  fi

  if [ -f /rom/etc/debug_load ];then
       #Turn on serial port
       fct_echo "Info: Turn on modem usb port!"
       modem_usb_control 1
       fct_echo "Info: Turn on modem serial port!"
       serial_control 1
  else
    #Release load
    local FactoryQA=$(dual swm read FactoryQA 2>/dev/null|awk '{print $2}')
    if  [ "R${FactoryQA}" != "R" ]&&[ "${FactoryQA}" != "0"  ];then
       #Turn on serial port
       fct_echo "Info: Turn on modem usb port!"
       modem_usb_control 1
       fct_echo "Info: Turn on modem serial port!"
       serial_control 1
    elif [ "R${FactoryQA}" = "R" ];then
       #Turn off serial port
       fct_echo "Info: Turn off modem usb port!"
       modem_usb_control 0
       fct_echo "Info: Turn off modem serial port!"
       serial_control 0
    else
       #Turn off serial port
       fct_echo "Info: Turn off modem usb port!"
       modem_usb_control 0
       fct_echo "Info: Turn off modem serial port!"
       serial_control 0
    fi
  fi
  
  fct_echo Check Modem USB Port : Done!
}

fct_check_file_integrity()
{
  fct_echo Check File Integrity : Starting!
  local nbr HOME FILE_LIST i file
  HOME=/swr/backup
  FILE_LIST=(cert.pem key.pem rf.qcn wifi.cal opid master_key)
  [ ! -d ${HOME}/db ] && mkdir -p ${HOME}/db
  
  if [ ! -d ${HOME}/factory ] && [ -d /configs/factory ];then
    fct_echo "Info: Copy files from /configs/factory to ${HOME} !"
    cp -r /configs/factory ${HOME}
  fi

  if [ -d ${HOME}/factory ] && [ ! -d /configs/factory ];then
    fct_echo "Info: Copy files from ${HOME}/factory to /configs !"
    cp -r ${HOME}/factory /configs
  fi

  nbr=`echo ${#FILE_LIST[@]}`
  for (( i = 0; i < $nbr ; i ++ ))
  do
    if [ -f /configs/factory/${FILE_LIST[i]} ] && [ ! -s /configs/factory/${FILE_LIST[i]} ] ;then
        if [ -f ${HOME}/factory/${FILE_LIST[i]} ] && [ -s ${HOME}/factory/${FILE_LIST[i]} ];then
          fct_echo "Info: Copy files from ${HOME}/factory/${FILE_LIST[i]}  to /configs/factory  !"
          cp -f ${HOME}/factory/${FILE_LIST[i]} /configs/factory
        fi
    fi
    if [ ! -f /configs/factory/${FILE_LIST[i]} ] ;then
        if [ -f ${HOME}/factory/${FILE_LIST[i]} ] && [ -s ${HOME}/factory/${FILE_LIST[i]} ];then
          fct_echo "Info: Copy files from ${HOME}/factory/${FILE_LIST[i]}  to /configs/factory  !"
          cp -f ${HOME}/factory/${FILE_LIST[i]} /configs/factory
        fi
    fi
  done  


  if [ -f /configs/config_encryption.cfg ] && [ -s /configs/config_encryption.cfg ] ;then
    fct_echo "Info: Copy files from /configs/config_encryption.cfg  to ${HOME}/db !"
    cp -f /configs/config_encryption.cfg ${HOME}/db
  fi
  
  if [ -f /configs/config_encryption.cfg.bak ] && [ -s /configs/config_encryption.cfg.bak ] ;then
    fct_echo "Info: Copy files from /configs/config_encryption.cfg.bak  to ${HOME}/db !"
    cp -f /configs/config_encryption.cfg.bak ${HOME}/db
  fi

  if [ -f /configs/config_encryption.cfg ] && [ ! -s /configs/config_encryption.cfg ] ;then
    if [ -f /configs/config_encryption.cfg.bak ] && [ ! -s /configs/config_encryption.cfg.bak ] ;then
      if [ -f ${HOME}/db/config_encryption.cfg ];then
        fct_echo "Info: Copy files from ${HOME}/db/config_encryption.cfg  to /configs  !"
        cp -f ${HOME}/db/config_encryption.cfg /configs
      fi
    fi
  fi
  
  fct_echo Check File Integrity : Done!
}
fct_check_controller_file_integrity()
{
	fct_echo Check Controller File Integrity : Starting!
  local list i current_md5  orig_md5
  list=$(fct_get_json_list  ${CONFIG} ".DiagMgntParams.ControllerIntegrityCheckList")
  for i in $list
  do
  	if [ -f $i ];then
        current_md5=$(md5sum $i|awk '{print $1}')
        orig_md5=$(md5sum /rom$i|awk '{print $1}')
        
        if [ "${current_md5}" != "${orig_md5}" ];then
          fct_echo "Info: $i is modified, recover it now!"
          cp -fp /rom$i $i
        fi
    else
          fct_echo "Info: $i is missing, recover it now!"
          cp -fp /rom$i $i
    fi
  done
	fct_echo Check Controller File Integrity : Done!
}	

fct_prepare_cert_link()
{
	fct_echo Perpare Certificate Link : Starting!
	if [ -d /etc/ssl/certs ];then
	  if [ ! -h /etc/ssl/certs/TMO_Root_CA_1.crt ];then
	  	if [ -f /configs/download/acsCA.pem ];then
	  		fct_echo "Info: Create soft link (/etc/ssl/certs/TMO_Root_CA_1.crt) to /configs/download/acsCA.pem!"
	  		ln -s /configs/download/acsCA.pem /etc/ssl/certs/TMO_Root_CA_1.crt
	  	fi
	  fi
	fi
	fct_echo Perpare Certificate Link : Done!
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
      	rm -rf /tmp/ldd &>/dev/null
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
	    rm -rf /tmp/ldd
	    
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
fct_generate_rsyslog_app_filter()
{
	local nbr i app
  nbr=$(cat  ${CONFIG} |jq '.DiagMgntParams.OSLogAPPNameFilter|length')
  if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
    fct_echo "Info: No OSLogAPPNameFilter is defined"
    return
  fi
	for (( i = 0 ; i < $nbr ; i ++ ))
	do
		app=$(cat  ${CONFIG} |jq ".DiagMgntParams.OSLogAPPNameFilter[$i]"|sed 's/"//g')
		echo ":APP-NAME, isequal, \"${app}\" ~ " >>/etc/rsyslog.d/filter.conf
  done
}

fct_generate_rsyslog_content_filter()
{
	local nbr i content
  nbr=$(cat  ${CONFIG} |jq '.DiagMgntParams.OSLogContentFilter|length')
  if [ "R$nbr" = "R" ] || [ "$nbr" = "null" ]|| [ "$nbr" = "0" ];then
    fct_echo "Info: No OSLogContentFilter is defined"
    return
  fi
	for (( i = 0 ; i < $nbr ; i ++ ))
	do
		content=$(cat  ${CONFIG} |jq ".DiagMgntParams.OSLogContentFilter[$i]"|sed 's/"//g')
		echo ":msg, contains, \"${content}\"  ~" >>/etc/rsyslog.d/filter.conf
  done
}
	
fct_check_rsyslog_filter()
{
  fct_echo Check Rsyslog Filter : Starting!
  
  if [ ! -f /etc/rsyslog.d/filter.conf ];then
  	fct_echo "Info : Generate /etc/rsyslog.d/filter.conf"
  	[ ! -d /etc/rsyslog.d/ ] && mkdir -p /etc/rsyslog.d/
  	fct_generate_rsyslog_app_filter
    fct_generate_rsyslog_content_filter
    fsync /etc/rsyslog.d/filter.conf 
  	if [ -s /etc/rsyslog.d/filter.conf ];then
  	  fct_echo "Info: Restart rsyslogd"
  	  if [ -x /etc/rc.d/S09rsyslogd ];then
  	  	/etc/rc.d/S09rsyslogd restart
  	  else
  	  	killall -9 rsyslogd
  	  	start-stop-daemon -S -b -x /usr/sbin/rsyslogd
  	  fi
  	fi
  fi
  fct_echo Check Rsyslog Filter : Done!
}	
fct_update_file_mode()
{
  [ -f /log/lowSeverity ] && chmod 600 /log/lowSeverity
  [ -f /log/lowSeverity.1 ] && chmod 600 /log/lowSeverity.1
  [ -f /log/os/highSeverity ] && chmod 600 /log/os/highSeverity
  [ -f /log/os/highSeverity.1 ] && chmod 600 /log/os/highSeverity.1
}	
fct_check_controller_usb_port()
{
	#Debug load: enable usb port
	#Release load: 
	#                    FactoryQA=0 or missing   Disable usb port
	#                    FactoryQA=other value    Enable usb port
	
  fct_echo Check Controller USB Port : Starting!
  #MTK IDU: 
  #		modem_usb_control 1: Turn on USB debug & USB Storage functionalities.
  #		modem_usb_control 0: Turn off USB debug functinality & turn on USB Storage functionalities.
  #MTK ODU: 
  #		modem_usb_control 1: Turn on USB debug & USB Storage functionalities.
  #		modem_usb_control 0: Turn off USB debug & USB Storage functionalities.
  
  type modem_usb_control &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo "Info: modem_usb_control is not existing, skip usb port check!"
    return 
  fi
  
  local CheckUSBPort=$(cat ${CONFIG}|jq .DiagMgntParams.CheckUSBPort|sed 's/"//g')
  if [ "R${CheckUSBPort}" = "R" ]||[ "${CheckUSBPort}" = "null" ]||[ "${CheckUSBPort}" = "false" ];then
  	fct_echo "Info : CheckUSBPort is missing or set to false, skip checking! "
  	fct_echo Check Controller USB Port : Done!
    return
  fi

  if [ -f /rom/etc/debug_load ];then
     #Debug load, turn on usb port
     fct_echo "Info: Turn on usb port!"
     modem_usb_control 1
  else
    #Release load
    local FactoryQA=$(fw_printenv FactoryQA 2>/dev/null|awk -F= '{print $2}')
    if  [ "R${FactoryQA}" != "R" ]&&[ "${FactoryQA}" != "0"  ];then
       #Turn on usb port
       fct_echo "Info: Turn on usb port!"
       modem_usb_control 1
    elif [ "R${FactoryQA}" = "R" ];then
       #Turn off usb port
       fct_echo "Info: Turn off  usb port!"
       modem_usb_control 0
    else
       #Turn off usb port
       fct_echo "Info: Turn off  usb port!"
       modem_usb_control 0
    fi
  fi
  
  fct_echo Check Controller USB Port : Done!
}

fct_check_pcd_shmem()
{
	fct_echo Check PCD Shared Memory : Starting!
   local shmkey
   type ipcrm &>/dev/null
   if [ $? -eq 0 ];then
       if [ -x /bin/ftok.sh ];then
           shmkey=$(/bin/ftok.sh /proc/version 124)
           if [ "R${shmkey}" != "R" ];then
               ipcs -m|grep -E "^0x${shmkey} " &>/dev/null
               if [ $? -ne 0 ];then
                 fct_echo "Error: Fail to find PCD shared memory - ${shmkey}"
                 ipcs -m
                 exit 1
               fi
           fi
       fi
   fi
   fct_echo Check PCD Shared Memory : Done!
}
