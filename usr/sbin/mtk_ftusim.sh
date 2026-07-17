#!/bin/bash

echo "##### MTK usim test #####"

ft_usimid1=$(readsim |grep "mnc_len"|awk '{print $5}'| tail -n 1)

ft_usimid2='mnc_len=0'

if [ $ft_usimid1 \> $ft_usimid2 ]
then
    readsim
    echo "read usim card test pass"
else
    readsim
    echo "read usim card test fail"
fi

