#!/bin/bash
OAM_PIPE=/tmp/oam.p
logger "start_tragent.sh: Start tr_agent ($@)"
killall -9 tr_agent
rm -rf /tmp/tr_pid /tmp/tr_socket /tmp/cfg181_socket3
exec 1>>${OAM_PIPE} 2>&1
exec /usr/bin/tr_agent -d /usr/etc/tr069_conf $@