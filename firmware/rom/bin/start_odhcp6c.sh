#!/bin/bash
fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  >>/tmp/init_script.log
}
################main##############
logger -p 4 "start_odhcp6c.sh: Start odhcp6c ($#,$@)"
fct_echo "start_odhcp6c.sh: Start odhcp6c ($#,$@)"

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
fct_echo "start_odhcp6c.sh: Convert args ($#,${ARGS})"
eval exec /usr/sbin/odhcp6c -s /bin/dhcpv6.script ${ARGS}


