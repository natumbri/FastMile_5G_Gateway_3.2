#!/bin/bash

#sleep 30

while true; do
    if [ ! -e /configs/em_no_auto_startup_flag ] ; then
        exit 0
    fi
    sleep 30;
done
