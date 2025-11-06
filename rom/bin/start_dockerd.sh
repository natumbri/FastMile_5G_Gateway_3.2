#!/bin/bash
FLAG=/tmp/dockerd_flag

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/init_script.log 
}

fct_decompress_dockerd_tar()
{
	fct_echo "Info: Decompress docker tar file "
	[ ! -d /container/docker/bin/ ] && mkdir -p /container/docker/bin/
	tar -xzvf /container/docker/tar/docker-*.tgz -C /container/docker/bin
}	

fct_delete_all_dockers()
{
	fct_echo "Info: Delete all dockers "
	rm -rf /container/docker/var/lib/docker/containers/*
}	


fct_delete_all_dockers_and_images()
{
	fct_delete_all_dockers
	fct_echo "Info: Delete all docker images "
	rm -rf /container/docker/var/run/docker/* /container/docker/var/lib/docker/*
}	

fct_enter_sleep_state()
{
	fct_echo "Error: Failed to start dockerd, enter sleep state"
  while true
  do
  	sleep 1000
  done
	
}	
fct_reset_flag()
{
	local uptime
	fct_echo "Info: Reset ${FLAG}"
	uptime=$(cat /proc/uptime| awk -F. '{print $1}')
	echo "0 ${uptime}" > ${FLAG}
	chmod 600 ${FLAG}
	RESTART_CNT=0
	
}	
fct_check_dockerd_version()
{
	local cv nfile nv
	cv=$(/container/docker/bin/docker/dockerd -v |awk '{print $3}'|sed 's/,//g')
	if [ "R$cv" != "R" ];then
		nfile=$(ls -1 /container/docker/tar/docker-*.tgz |tail -n 1)
		if [ "R$nfile" != "R" ];then
			nv=$(basename $nfile |awk -F- '{print $2}'|sed 's/\.tgz//g')
			if [ "R$nv" != "R" ];then
				if [ "$nv" != "$cv" ];then
					fct_echo "Info: New dockerd version detected($nv), upgrade the existing one($cv)"
					fct_decompress_dockerd_tar
				fi
			fi
		fi
	fi
}	
###############main##############
export PATH=/usr/sbin:/usr/bin:/sbin:/bin:/container/docker/bin/docker
if [ ! -f ${FLAG} ];then
	fct_reset_flag
else
  RESTART_CNT=$(cat ${FLAG} | awk '{print $1}')
  RESTART_CNT=$(( ${RESTART_CNT} + 1 ))
  last_uptime=$(cat ${FLAG} | awk '{print $2}')
  uptime=$(cat /proc/uptime| awk -F. '{print $1}')
  uptime_gap=$(( ${uptime} - ${last_uptime} ))
  if [ ${uptime_gap} -gt 60 ];then
  	fct_reset_flag
  else
    echo "${RESTART_CNT} ${uptime}" > ${FLAG}
  fi
fi
fct_echo "Info: Start dockerd ($@) - ${RESTART_CNT}"
killall -9 dockerd &>/dev/null
rm -rf  /var/run/docker.pid
if [ ! -x /container/docker/bin/docker/dockerd ];then
	fct_decompress_dockerd_tar
else
	fct_check_dockerd_version
fi

if [ -x /container/docker/bin/docker/dockerd ];then
	if [ ${RESTART_CNT} -lt 3 ];then
    exec /container/docker/bin/docker/dockerd --icc=false $@
  elif [ ${RESTART_CNT} -ge 3 ] && [ ${RESTART_CNT} -lt 6 ];then
  	fct_decompress_dockerd_tar
  	exec /container/docker/bin/docker/dockerd --icc=false $@
  elif [ ${RESTART_CNT} -ge 6 ] && [ ${RESTART_CNT} -lt 9 ];then
  	fct_delete_all_dockers
  	killall -9 AppMgr &>/dev/null
  	exec /container/docker/bin/docker/dockerd --icc=false $@
  elif [ ${RESTART_CNT} -ge 9 ] && [ ${RESTART_CNT} -lt 12 ];then
  	fct_delete_all_dockers_and_images
  	killall -9 AppMgr &>/dev/null
  	exec /container/docker/bin/docker/dockerd --icc=false $@
  else
    fct_enter_sleep_state
  fi
else
  fct_enter_sleep_state
fi