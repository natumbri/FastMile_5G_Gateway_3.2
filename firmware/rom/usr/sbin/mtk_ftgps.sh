#!/bin/bash

echo "##### MTK GPS test #####"
logd&

mnld_test start&

sleep 1

for i in $(seq 0 59)
do
    fLatitude=$(logread | grep "Latitude:" | awk '{print $12}' | tail -n 1)

    fLongtitude=$(logread | grep "Longtitude:" | awk '{print $12}' | tail -n 1)

    fAltitude=$(logread | grep "Altitude:" | awk '{print $12}' | tail -n 1)
    if [[ $fLatitude == 0.0000000000 ]] && [[ $fLongtitude == 0.0000000000 ]] && [[ $fAltitude == 0.0000000000 ]];
    then
        sleep 5
    else
        echo 'Latitude : '$fLatitude
        echo 'Longtitude : '$fLongtitude
        echo 'Altitude : '$fAltitude
        echo "MTK GPS test pass"
        exit
    fi
done
echo "MTK GPS test fail"


