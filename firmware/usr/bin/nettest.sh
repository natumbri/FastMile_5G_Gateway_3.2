#!/bin/sh

counter=1000

while [ $counter -ge 0 ]; do
    echo -e  $counter
    counter=`expr $counter - 1`
    echo -e "[Setup call]----------------------------------------------"
    mtk_act_data_call
    sleep 1
    ping -c 5 8.8.8.8
    curl -s -o /dev/null -w "%{http_code}" www.google.com
    echo -e  ""
    curl -s -o /dev/null -w "%{http_code}" ipv6.google.com
    echo -e  ""
    ping -c 5 ipv6.google.com
    echo -e  ""
    sleep 5
    mtk_deact_data_call
    echo -e "[End call]------------------------------------------------"
    ping -c 5 8.8.8.8
    sleep 10
done
