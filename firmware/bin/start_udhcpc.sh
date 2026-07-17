#!/bin/bash
fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/init_script.log
}
################main##############
logger -p 4 "start_udhcpc.sh: Start udhcpc ($#,$@)"
fct_echo "start_udhcpc.sh: Start udhcpc ($#,$@)"
ODU=0
type hwcap &>/dev/null
if [ $? -eq 0 ];then
	ETHWAN=$(hwcap EthWAN.NUMS)
	if [ "${ETHWAN}" = "0" ]||[ "R${ETHWAN}" = "R" ];then
		export APNInstance=$1
		export APNName=$2
		export APNState=$3
		shift 3
		ODU=1
	fi
else
	export APNInstance=$1
	export APNName=$2
	export APNState=$3
	shift 3
	ODU=1
fi

ARGS=
for (( i = 1; i <= $# ; i ++ ))  
do
	eval value=\${$i}
	echo "$value" |grep -F " " &>/dev/null
	if [ $? -eq 0 ];then
	  ARGS="${ARGS} \"$value\""
	else
	  ARGS="${ARGS} $value"
	fi
done
fct_echo "start_udhcpc.sh: ODU(${ODU}), Convert args ($#,${ARGS})"
if [ "$ODU" = "1" ];then
	eval exec /sbin/udhcpc -A 0 -f -S ${ARGS}
else
	eval exec /sbin/udhcpc -s /bin/dhcp.script -A 0 -f -S ${ARGS}
fi


