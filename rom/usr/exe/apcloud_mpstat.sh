#! /bin/sh

while true
do
mpstat 300 1 > /tmp/cpuutil_tmp.txt
cp /tmp/cpuutil_tmp.txt /tmp/cpuutil.txt
sleep 60
done
