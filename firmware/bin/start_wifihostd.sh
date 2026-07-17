#!/bin/bash
logger "start_wifihostd.sh: Start wifihostd ($@)"
killall -9 wifihostd &>/dev/null
rm -rf /tmp/WLAN_IS_RUNNING
exec /usr/bin/wifihostd --nodaemon $@