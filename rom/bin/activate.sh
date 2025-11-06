#!/bin/bash

LOGFILE=/tmp/init_script.log
CONFIG=/etc/hb/HB_Config.json

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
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
fct_write_dwap_into_db()
{
	local Password
	ri_host get Password &>/dev/null
	if [ $? -eq 0 ];then
		Password=$(ri_host get Password|awk '{print $2}')
		[ "R${Password}" = "R" ] && return
		fct_echo "Info: Recover cwap in database from RI"
		cfgcli -s InternetGatewayDevice.X_Authentication.Account.Password ${Password} --no-rts
	fi
}
	
fct_check_wap()
{
	#P1: release to be activated
	local rl hashrl dwap cwap Password cwaphash dbpsw
	type get_intsecurity &>/dev/null
	[ $? -ne 0 ] && return
	hashrl=$(get_intsecurity SupportHashPasswordRelease)
	hashrl=$(echo ${hashrl})
	[ "R${hashrl}" = "R" ] && return
	rl=$(echo $1|cut -c 1-4)
	[ ${rl} -ge ${hashrl} ] && return
		
	#Recover dwap in ri	
	dwap=$(syscfg getencrypt DWAP|grep -v entering)
	if [ "R${dwap}" != "R" ];then
		ri_host get Password &>/dev/null
		if [ $? -eq 0 ];then
			Password=$(ri_host get Password|awk '{print $2}')
			if [ "${dwap}" != "{Password}" ];then
				fct_echo "Info: Recover DWAP in RI"
				ri_host set Password "${dwap}"
			fi
		else
			fct_echo "Info: Recover DWAP in RI"
			ri_host set Password "${dwap}"
		fi
	fi

	
	#Recover cwap in DB
	cwap=$(syscfg getencrypt CWAP|grep -v entering)
	if [ "R${cwap}" != "R" ];then
		cwaphash=$(syscfg getencrypt CWAPHash|grep -v entering)
		if [ "R${cwaphash}" != "R" ];then
			dbpsw=$(cfgcli -g InternetGatewayDevice.X_Authentication.Account.Password --no-sec|sed 's/Password=/ /g'|awk '{print $2}')
			if [ "${dbpsw}" = "${cwaphash}" ];then
				fct_echo "Info: Recover cwap in database"
				cfgcli -s InternetGatewayDevice.X_Authentication.Account.Password ${cwap} --no-rts
			else
				fct_write_dwap_into_db
			fi
		else
			fct_write_dwap_into_db
		fi
	else
		fct_write_dwap_into_db
	fi
}	
fct_get_part_info()
{
  ActivePartitionGroup=$(fw_printenv ActivePartitionGroup 2>/dev/null|awk -F= '{print $2}')
  if [ "${ActivePartitionGroup}" = "0" ]||[ "${ActivePartitionGroup}" = "A" ];then
    RUNNINGPART=A
    ALTERNATIVEPART=B
	runningpart=A
	alternativepart=B

  elif [ "${ActivePartitionGroup}" = "1" ]||[ "${ActivePartitionGroup}" = "B" ];then
    RUNNINGPART=B
    ALTERNATIVEPART=A
	runningpart=B
	alternativepart=A
  else
    fct_echo "Failure: Fail to get ActivePartitionGroup"
    exit 1
  fi
  if [ -f  /etc/SWVersion ];then
    RUNNINGVERSION=$(cat /etc/SWVersion)
  else
    if [ -f /configs/SWMState ];then
      RUNNINGVERSION=$(grep "PartitionGroup${RUNNINGPART}ImageVersion" /configs/SWMState |awk -F= '{print $2}')
      RUNNINGVERSION=$(echo ${RUNNINGVERSION})
    fi
  fi
  RUNNING_RELEASE=$(echo ${RUNNINGVERSION}|awk -F_ '{print $2}'|cut -c 2-7)

  ALTERNATIVE_RELEASE=
  ALTERNATIVEVERSION=
  UCIDIR=
  if [ -f /configs/SWMState ];then
    ALTERNATIVEVERSION=$(grep "PartitionGroup${ALTERNATIVEPART}ImageVersion" /configs/SWMState |awk -F= '{print $2}')
    ALTERNATIVEVERSION=$(echo ${ALTERNATIVEVERSION})
  
    if [ "R${ALTERNATIVEVERSION}" != "R" ];then
      ALTERNATIVE_RELEASE=$(echo ${ALTERNATIVEVERSION}|awk -F_ '{print $2}'|cut -c 2-7)
      if [ ${ALTERNATIVE_RELEASE} -ge 210103 ];then
      	ALTERNATIVEUCIDIR=/configs/uci_${ALTERNATIVEVERSION}_${ALTERNATIVEPART}
      else
      	ALTERNATIVEUCIDIR=/configs/remount
      fi
    fi
  fi
  
  fct_echo "Info: ActivePartitionGroup (${RUNNINGPART}), Version(${RUNNINGVERSION})"
  fct_echo "Info: AlternativePartitionGroup (${ALTERNATIVEPART}), Version(${ALTERNATIVEVERSION})"
  fct_echo "Info: AlternativePartitionGroup UCI directory(${ALTERNATIVEUCIDIR})"
}
fct_get_alternative_partition_device()
{
#	if [ -f /etc/openwrt_release ];then
#	fi
	local crootfs cdevice devices dev cdevname
	
	df / |tail -n 1 |grep "overlayfs:" &>/dev/null
	if [ $? -eq 0 ];then
		#OpenWrt
		crootfs=$(block info |grep 'MOUNT="/rom"'|awk -F: '{print $1}')
		if [ "R${crootfs}" = "R" ];then
			#QC MMC, rootfs name is contained in /proc/cmdline
			cdevname=$(cat /proc/cmdline |awk -F" rootfsname=" '{print $2}' |awk '{print $1}')
			if [ "R${cdevname}" = "R" ];then
				fct_echo "Warning: Fail to find active partition device name"
				return 1
			else
				cdevice=$(d 60 2>/dev/null |grep "${cdevname}"|awk -F: '{print $1}')
			fi
		else
			#MTK MMC, block info contains device mounted on /rom 
			cdevice=$(basename ${crootfs})
		fi
		
		devices=$(d 60 2>/dev/null |grep rootfs_[ab]|awk -F: '{print $1}')
		if [ "R${devices}" = "R" ];then
			devices=$(d 60 2>/dev/null |grep -E ":rootfs |:rootfs_1 "|awk -F: '{print $1}')
			if [ "R${devices}" = "R" ];then
				fct_echo "Warning: Fail to find rootfs devices"
				return 1
			fi
		fi
		while read dev
		do
			dev=$(basename ${dev})
			dev=$(echo ${dev})
			if [ "${dev}" != "${cdevice}" ] ;then
				ALTERNATIVE_DEVICE=/dev/${dev}
				break
			fi
		done <<< "${devices}"
		
	else
		#Non-OpenWrt
		fct_echo "Info: Non-OpenWrt system"
		if [ "${ALTERNATIVE_DEVICETYPE}" = "NAND" ];then
			local cdevicenbr=$(cat /proc/cmdline |awk -F" ubi.mtd=" '{print $2}' |awk '{print $1}')
			cdevice=mtd${cdevicenbr}
			
			devices=$(cat /proc/mtd |grep system_[ab]|awk -F: '{print $1}')
			if [ "R${devices}" = "R" ];then
				fct_echo "Warning: Fail to find rootfs devices"
				return 1
			fi
			while read dev
			do
				dev=$(echo ${dev})
				if [ "${dev}" != "${cdevice}" ] ;then
					ALTERNATIVE_DEVICE=$(echo ${dev} |sed 's/mtd//g')
					break
				fi
			done <<< "${devices}"
		else
			fct_echo "Warning: No support of MMC on Non-OpenWrt system "
		fi
	fi
}	
fct_get_alternative_partition_device_type()
{
	cat /proc/partitions | grep  mmcblk &>/dev/null
	if [ $? -eq 0 ];then
		ALTERNATIVE_DEVICETYPE=MMC
	else
		cat /proc/partitions | grep  mtdblock &>/dev/null
		if [ $? -eq 0 ];then
			ALTERNATIVE_DEVICETYPE=NAND
    	fi
    fi
}	
fct_mount_srcdir()
{
	#P1: mount directory
	local dev
	type mount_alt &>/dev/null
	if [ $? -ne 0 ];then
		fct_echo "Warning: Fail to find mount_alt"
		return 1
	fi
	
	[ ! -d $1 ] && mkdir -p $1
	mount_alt $1
	if [ $? -ne 0 ];then
		fct_echo "Warning: Fail to run mount_alt"
		return 1
	fi
	return 0

#	ALTERNATIVE_DEVICETYPE=
#	ALTERNATIVE_DEVICE=
#	fct_get_alternative_partition_device_type
#	if [ "R${ALTERNATIVE_DEVICETYPE}" = "R" ] ;then
#		fct_echo "Warning: Fail to find alternative partition device type"
#		return 1
#	else
#		fct_echo "Info: Alternative partition device type (${ALTERNATIVE_DEVICETYPE})"
#	fi
#
#	fct_get_alternative_partition_device
#	if  [ "R${ALTERNATIVE_DEVICE}" = "R" ] ;then
#		fct_echo "Warning: Fail to find alternative partition device"
#		return 1
#	else
#		fct_echo "Info: Alternative partition device (${ALTERNATIVE_DEVICE} )"
#	fi
#
#	fct_echo "Info: Mount ${ALTERNATIVE_DEVICE} to $1"
#	if [ "${ALTERNATIVE_DEVICETYPE}" = "MMC" ] ;then
#		mount -t squashfs ${ALTERNATIVE_DEVICE} $1
#		if [ $? -ne 0 ];then
#			fct_echo "Warning: Fail to mount ${ALTERNATIVE_DEVICE} to $1"
#			return 1
#		fi
#	elif [ "${ALTERNATIVE_DEVICETYPE}" = "NAND" ] ;then
#		if [ ! -c /dev/ubi${ALTERNATIVE_DEVICE}_0 ];then
#			ubiattach /dev/ubi_ctrl -m ${ALTERNATIVE_DEVICE} -d ${ALTERNATIVE_DEVICE}
#	    	ubiblock -c /dev/ubi${ALTERNATIVE_DEVICE}_0
#	    fi
#	    mount -o loop -t squashfs /dev/ubiblock${ALTERNATIVE_DEVICE}_0  $1	
#		if [ $? -ne 0 ];then
#			fct_echo "Warning: Fail to mount /dev/ubiblock${ALTERNATIVE_DEVICE}_0 to $1"
#			return 1
#		fi
#	fi
#	return 0
}	
fct_prepare_uci_files()
{
	#1: target uci directory
	
	fct_echo Prepare UCI Directory : Starting!
	local srcdir targetdir oldsrcdir nbr i filelist j ExcludeFileList filenbr excfile

	local prefix=/tmp/rootfs$$
	fct_mount_srcdir /tmp/rootfs$$
	if [ $? -ne 0 ];then
		fct_echo "Warning: Skip to prepare UCI files"
		return 1
	fi
	srcdir=/tmp/rootfs$$/etc/config

	if [ ! -d ${srcdir} ];then
		fct_echo "Warning: ${srcdir} is missing, skip to prepare UCI files"
		return 1
	fi
	
	targetdir=$1
	oldsrcdir=/etc/config
        #  if old source dir exists, (activate by SW upgrade / burn), 
        #      copy all files from old source dir to target 
        #      copy missing files from source to target 
        #      copy exclude files from source to target 
        #      copy mesh files from source to target if running release is R210103/R210200 and alternative release >=R2103
        #      Update dhcp UCI if running release is >= R220100 and alternative release <R220100
        #  if old source dir does not exist, (Factory reset)
        #      copy all files from source to target  
        if [ ! -d ${targetdir} ];then
              fct_echo "Info: Create ${targetdir}!"
              mkdir -p ${targetdir}
        	  if  [ "R${oldsrcdir}" != "R" ] && [ -d ${oldsrcdir} ];then
              	fct_echo "Info: Copy files from ${oldsrcdir} to ${targetdir}!"
              	cp -r -p -P ${oldsrcdir}/* ${targetdir}/
					
              	#Copy missing files
              	filelist=$(ls ${srcdir})
              	for j in ${filelist}
              	do
              	  if [ ! -f ${targetdir}/${j} ];then
              	    fct_echo "Info: Copy file ${srcdir}/${j} to ${targetdir}!"
              	    cp -r -p -P ${srcdir}/${j} ${targetdir}/
              	  fi
              	done
               
                if [ ${ALTERNATIVE_RELEASE} -gt ${RUNNING_RELEASE} ];then
                	LATEST_CONFIG=${prefix}${CONFIG}
                else
                	LATEST_CONFIG=${CONFIG}
            	fi
             	#Copy exclude files
             	ExcludeFileList=$(fct_get_json_list  ${LATEST_CONFIG} ".SysParams.RemountDirectoryExcludeFileList")
             	ExcludeFileList=$(echo ${ExcludeFileList})
             	if [ "R${ExcludeFileList}" != "R" ];then
             	    ExcludeFileList=( ${ExcludeFileList} )
             	    filenbr=$(echo ${#ExcludeFileList[@]})
             	    for (( j = 0; j < $filenbr ; j ++ ))
             	    do
             	        if [ -f ${prefix}${ExcludeFileList[j]} ];then
             	          fct_echo "Info: Copy exclude file ${prefix}${ExcludeFileList[j]} to ${targetdir}!"
             	          cp -r -p -P ${prefix}${ExcludeFileList[j]} ${targetdir}/
             	        else
             	          excfile=$(basename ${ExcludeFileList[j]})
             	          if [ -f ${targetdir}/${excfile} ];then
             	            fct_echo "Info: Exclude file ${prefix}${ExcludeFileList[j]} is missing, delete ${targetdir}/${excfile}!"
             	            rm -f ${targetdir}/${excfile}
             	          fi
             	        fi
             	    done
             	fi
               
               
				#copy mesh files from source to target if alternative release is R210103/R210200 and running release >=R210300
				if [ ${RUNNING_RELEASE} -ge 210300 ];then
					if [ "R${ALTERNATIVE_RELEASE}" != "R" ];then
						if [ ${ALTERNATIVE_RELEASE} -lt 210300 ];then
							fct_echo "Info: Copy mesh files from ${srcdir} to ${targetdir}!"
							[ -f ${srcdir}/wireless ] && cp -f -p -P ${srcdir}/wireless ${targetdir}/
							[ -f ${srcdir}/hyd ] && cp -f -p -P ${srcdir}/hyd ${targetdir}/
							[ -f ${srcdir}/lbd ] && cp -f -p -P ${srcdir}/lbd ${targetdir}/
							[ -f ${srcdir}/repacd ] && cp -f -p -P ${srcdir}/repacd ${targetdir}/
							[ -f ${srcdir}/wsplcd ] && cp -f -p -P ${srcdir}/wsplcd ${targetdir}/
						fi
					fi
				fi

				#Update dhcp UCI if running release is >= R220100 and alternative release <R220100
				#Update network UCI :
				#	Delete EthWanItf_1 if running release is >= R220100 and alternative release < R220100
				#	Delete EthWanItf_2 if running release is >= R220200 and alternative release < R220200
				if [ ${RUNNING_RELEASE} -ge 220100 ];then
					if [ "R${ALTERNATIVE_RELEASE}" != "R" ];then
						if [ ${ALTERNATIVE_RELEASE} -lt 220100 ];then
							if [ ! -d /tmp/activate$$ ];then
								mkdir -p /tmp/activate$$
							else
								rm -rf /tmp/activate$$/*
							fi

							fct_echo "Info: Update dhcp UCI file in ${targetdir}!"
							#uci commit dhcp
							uci -P /tmp/activate$$ -c ${targetdir} set dhcp.lan.dhcpv6="server"
							uci -P /tmp/activate$$ -c ${targetdir} set dhcp.lan.dhcpv6_pd="0"
							uci -P /tmp/activate$$ -c ${targetdir} set dhcp.wan.ignore="1"
							uci -P /tmp/activate$$ -c ${targetdir} set dhcp.wan.dhcpv6="disabled"
							uci -P /tmp/activate$$ -c ${targetdir} set dhcp.wan.master="0"
							uci -p /tmp/activate$$ -c ${targetdir} commit dhcp	
							
							fct_echo "Info: Update network UCI file in ${targetdir} - Delete EthWanItf_1 !"
							#uci commit network	
							uci -P /tmp/activate$$ -c ${targetdir} delete network.EthWanItf_1
							uci -p /tmp/activate$$ -c ${targetdir} commit network
						fi
					fi
				fi

				if [ ${RUNNING_RELEASE} -ge 220200 ];then
					if [ "R${ALTERNATIVE_RELEASE}" != "R" ];then
						if [ ${ALTERNATIVE_RELEASE} -lt 220200 ];then
							if [ ! -d /tmp/activate$$ ];then
								mkdir -p /tmp/activate$$
							else
								rm -rf /tmp/activate$$/*
							fi
							fct_echo "Info: Update network UCI file in ${targetdir} - Delete EthWanItf_2 !"
							#uci commit network	
							uci -P /tmp/activate$$ -c ${targetdir} delete network.EthWanItf_2
							uci -p /tmp/activate$$ -c ${targetdir} commit network
						fi
					fi
				fi

				sync

        	else     
        		#if old source dir does not exist, (Factory reset)
        		#      copy all files from source to target  
            	fct_echo "Info: Copy files from ${srcdir} to ${targetdir}!"
            	cp -r -p -P ${srcdir}/* ${targetdir}/
        	fi
        	umount /tmp/rootfs$$
      fi
	fct_echo Prepare UCI Directory : Done!    
}        	  

##############################Main##############################
exec 1>>${LOGFILE} 2>&1
if [ ! -f /configs/SWMState ];then
	fct_echo "Failure: /configs/SWMState is missing"
  exit 1
fi
fct_get_part_info

if [ ${ALTERNATIVE_RELEASE} -ge 210103 ];then
	fct_echo "Info: Delete uci directory (/configs/uci_*_${ALTERNATIVEPART})"
	rm -rf /configs/uci_*_${ALTERNATIVEPART}
else
	ucidir=/configs/remount
  if [ -d ${ucidir} ];then
  	  fct_echo "Info: Delete uci directory (${ucidir})"
      rm -rf ${ucidir}
  fi    
fi

fct_check_wap  ${ALTERNATIVE_RELEASE}

[ -f /configs/map_role ] && rm -f  /configs/map_role
[ -f /configs/easymesh/onboarding_sync_info ] && rm -f  /configs/easymesh/onboarding_sync_info

if [ "R${ALTERNATIVE_RELEASE}" != "R" ];then
	if [ ${ALTERNATIVE_RELEASE} -lt ${RUNNING_RELEASE} ];then
		fct_prepare_uci_files /configs/uci_${ALTERNATIVEVERSION}_${ALTERNATIVEPART}
	fi
	
fi

echo "${ALTERNATIVEVERSION}" >/configs/activating
fsync /configs/activating

if [ -f /tmp/activatefw.sh ];then
	. /tmp/activatefw.sh
	fct_activatefw
fi
exit 0