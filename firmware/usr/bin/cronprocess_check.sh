#!/bin/sh
interval=3600
while [ 1 ]
  do
    PIDS=`pgrep -f  "/usr/sbin/crond -f -c /tmp/ota_config_crontab -l 5"`
    if [ -z $PIDS ]; then
     $1
     $2
     $3
     /usr/sbin/crond -f -c /tmp/ota_config_crontab -l 5
    fi
sleep $interval
done
