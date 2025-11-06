#!/bin/bash
#This tool is used to move 3rd party files to assigned directories.
#P1: The direcory where the FW image is extracted.
#P2: Target SW version - optional

CONFIG=/etc/hb/HB_Config.json
LOGFILE=/tmp/init_script.log
TRANSLATE=translate

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"
}

fct_create_dir()
{
  #P1: Directory
  if [ ! -d $1 ];then
    mkdir -p $1
    if [ $? -ne 0 ];then
      fct_echo "Failure: Failed to create $1,exit!" 
      exit 1
    fi
  else
    fct_echo "Info: $1 already exists, no need to create again!" 
  fi
}
fct_move_container_files()
{
  #P1:Directory
  
  #Docker operations
  fct_create_dir /container/docker/image/default
  fct_create_dir /container/docker/tar
  [ -f $1/bitdefender.gz ] && mv -f $1/bitdefender.gz /container/docker/image/default/
  ls $1/docker-*.tgz &>/dev/null
  if [ $? -eq 0 ];then
    rm -rf /container/docker/tar/docker-*.tgz
    if [ -d /backup ];then
    	[ ! -d /backup/tar ] && mkdir -m 755 -p /backup/tar
    	rm -rf /backup/tar/docker-*.tgz &>/dev/null
    	cp $1/docker-*.tgz  /backup/tar
    fi
    mv -f $1/docker-*.tgz /container/docker/tar/
  fi

  #K8S operations
  fct_create_dir /container/kube/tar
  ls $1/kube*.xz &>/dev/null
  if [ $? -eq 0 ];then
    rm -rf /container/kube/tar/kube*.xz
    mv -f $1/kube*.xz /container/kube/tar/  
  fi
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
fct_check_cfgmgr_datamigration_libary()
{
	#P1 : directory to store decompressed files
  [ ! -f /configs/DataMigration.json ] && {
  	fct_echo "Info: /configs/DataMigration.json does not exist"
  	return
  }
  [ ! -f $1/${TRANSLATE} ] && {
  	fct_echo "Info: $1/${TRANSLATE} does not exist"
  	return
  }
  chmod 700 $1/${TRANSLATE}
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
	if [ $? -ne 0 ];then
		    #For bridging load(2003 -> 2004), no libdm.so, run tool to translate json
			rm -rf /tmp/DataMigration.json
		    $1/${TRANSLATE} /configs/DataMigration.json /tmp/DataMigration.json
		    if [ -f /tmp/DataMigration.json ];then
		    	fct_echo "Info: Translate DataMigration.json" 
		    	mv /configs/DataMigration.json /configs/DataMigration.json.old
		    	cp -f /tmp/DataMigration.json /configs/DataMigration.json
		    	chmod 600 /configs/DataMigration.json
		    	rm -rf /tmp/DataMigration.json
		    	fsync /configs/DataMigration.json
		    fi
	else
#      fct_get_json_no_exit ${CONFIG} ".SysParams.DataMigration.RunTranslationTool" RunTranslationTool
#      if [ "R${RunTranslationTool}" = "R" ]||[ "${RunTranslationTool}" = "null" ];then
#        fct_echo "Info : RunTranslationTool is not defined, return!"
#        return
#      fi
      if [ -f $1/dm_translation ];then
      	RunTranslationTool=true
      else
        RunTranslationTool=false
      fi
      if [ "${RunTranslationTool}" = "true" ];then
      	  	  #For TMO case ( 2003 -> 2101), libdm.so is ready, run tool to translate json if set in json
			  rm -rf /tmp/DataMigration.json
		      $1/${TRANSLATE} /configs/DataMigration.json /tmp/DataMigration.json
		      if [ -f /tmp/DataMigration.json ];then
		      	fct_echo "Info: Translate DataMigration.json" 
		      	mv /configs/DataMigration.json /configs/DataMigration.json.old
		      	cp -f /tmp/DataMigration.json /configs/DataMigration.json
		      	chmod 600 /configs/DataMigration.json
		      	rm -rf /tmp/DataMigration.json
		      	fsync /configs/DataMigration.json
		      fi
      fi
	fi
}
fct_delete_target_uci_dir()
{
	#P1: target version
  ActivePartitionGroup=$(fw_printenv ActivePartitionGroup 2>/dev/null|awk -F= '{print $2}')
  if [ "${ActivePartitionGroup}" = "0" ]||[ "${ActivePartitionGroup}" = "A" ];then
    RUNNINGPART=A
    ALTERNATIVEPART=B
  elif [ "${ActivePartitionGroup}" = "1" ]||[ "${ActivePartitionGroup}" = "B" ];then
    RUNNINGPART=B
    ALTERNATIVEPART=A
  else
    fct_echo "Failure: Fail to get ActivePartitionGroup"
    exit 1
  fi

  local release=$(echo $1|awk -F_ '{print $2}'|cut -c 2-7)
  if [ ${release} -ge 210103 ];then
  	#UCIDIR=/configs/uci_$1_${ALTERNATIVEPART}
	  fct_echo "Info: Delete uci directory (/configs/uci_*_${ALTERNATIVEPART})"
	  rm -rf /configs/uci_*_${ALTERNATIVEPART}
  else
  	UCIDIR=/configs/remount
    if [ -d ${UCIDIR} ];then
    	  fct_echo "Info: Delete uci directory (${UCIDIR})"
        rm -rf ${UCIDIR}
    fi   
  fi
#  if [ -f /etc/SWVersion ];then
#    RUNNINGVERSION=$(cat /etc/SWVersion |awk -F_ '{print $2}'|cut -c 2-7)
#    if [ ${RUNNINGVERSION} -lt 210300 ];then
#      [ -f /configs/map_role ] && rm -f  /configs/map_role
#      [ -f /configs/easymesh/onboarding_sync_info ] && rm -f  /configs/easymesh/onboarding_sync_info
#    fi
#  fi
}
fct_get_load()
{
	#P1: directory
	LOAD=$(grep "<LoadName>" $1/*-LDF.xml 2>/dev/null |head -n 1|awk -F">" '{print $2}'|sed 's/<.*//g')
}
fct_delete_file()
{
	#P1: file
  if [ -f $1 ] || [ -h $1 ];then
  	fct_echo "Info: Delete $1"
  	rm -f $1		
  fi
}
fct_check_remote_preconfig()
{
  if [ -f /configs/precfg_remote_encryption.xml ];then
  	if [ ! -f /configs/precfg_version ];then
  		fct_echo "Info: Generate /configs/precfg_version"
  		cat /etc/SWVersion > /configs/precfg_version 
  	fi
  fi
}	
##############main####################
exec 1>>${LOGFILE} 2>&1

LOAD=
if [ $# -eq 0 ];then
  fct_echo "Failure: No directory assigned,exit!" 
  exit 1
else
  if [ ! -d $1 ];then
    fct_echo "Failure: Directory-$1 does not exist,exit!" 
    exit 1
  fi
#  if [ $# -ge 2 ];then
#  	LOAD=$2
#  else
#    fct_get_load $1
#  fi
fi
LOAD=$(grep "<LoadName>" $1/*-LDF.xml 2>/dev/null |head -n 1|awk -F">" '{print $2}'|sed 's/<.*//g')
fct_echo "Info: Target LOAD name is ${LOAD}"

#fct_check_cfgmgr_datamigration_libary $1
fct_move_container_files $1
if [ "R${LOAD}" != "R" ];then
  fct_delete_target_uci_dir ${LOAD}
else
  fct_echo "Failure: Target LOAD name is not found"
fi

fct_delete_file /configs/info.db
fct_delete_file /configs/SWMForceCommit

fct_check_remote_preconfig

exit 0

