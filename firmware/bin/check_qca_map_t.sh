#!/bin/sh

sleep 40

for i in 1,2,3
do
  mat_t=`cat /sys/kernel/debug/map-t`
  echo $mat_t

  if [ -n "$mat_t" ] ; then
    exit 1
  else
    rmmod qca_nss_map_t
    insmod /lib/modules/4.4.60/qca-nss-map-t.ko
  fi

  sleep 10

done
