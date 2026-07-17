#!/bin/bash
ssidNum=`cat /etc/wireless/mediatek/mt7915.1.dat | grep BssidNum | cut -d = -f2`
for ((i=0;i<$ssidNum;i++))
do
itf=ra$i
echo $itf
ifconfig $itf down
done
ssidNum=`cat /etc/wireless/mediatek/mt7915.2.dat | grep BssidNum | cut -d = -f2`
for ((i=0;i<$ssidNum;i++))
do
itf=rai$i
echo $itf
ifconfig $itf down
done

