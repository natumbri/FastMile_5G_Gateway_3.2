#!/bin/sh
#
# This script sets up a bunch of environment variables that the Technicolor
# EasyMesh stack needs. See run_ecd.sh for the full list. Please remove
# variables from this script when better methods for obtaining this
# information are implemented.
#
# These variables can be overridden by setting new values in $HOME/ussa.conf
#
# Once the environment variables are set, it runs /usr/bin/ussa

# ussa default variables

# USSA_SCAN_24G_INTERVAL=30 
# USSA_SCAN_5GL_INTERVAL=30
# USSA_SCAN_5GH_INTERVAL=30
# USSA_SCAN_5GA_INTERVAL=30
# USSA_SCAN_24G_DWELL_MIN=55
# USSA_SCAN_24G_DWELL_MAX=70
# USSA_SCAN_5GL_DWELL_MIN=55
# USSA_SCAN_5GL_DWELL_MAX=70
# USSA_SCAN_5GH_DWELL_MIN=55
# USSA_SCAN_5GH_DWELL_MAX=70
# USSA_SCAN_5GA_DWELL_MIN=55
# USSA_SCAN_5GA_DWELL_MAX=70
# USSA_SCAN_24G_TX_THRESHOLD=20
# USSA_SCAN_24G_RX_THRESHOLD=20
# USSA_SCAN_5GL_TX_THRESHOLD=20
# USSA_SCAN_5GL_RX_THRESHOLD=20
# USSA_SCAN_5GH_TX_THRESHOLD=20
# USSA_SCAN_5GH_RX_THRESHOLD=20
# USSA_SCAN_5GA_TX_THRESHOLD=20
# USSA_SCAN_5GA_RX_THRESHOLD=20
# USSA_SCAN_CONFIG=1
# USSA_LOG_LEVEL=6 //3:error 6:info 7:debug
# USSA_LOG_SINK=0 //0:ussa.log 1:stderr
# USSA_SCAN_24G_NOISE_EVALUATE=5
# USSA_SCAN_5GL_NOISE_EVALUATE=5
# USSA_SCAN_5GH_NOISE_EVALUATE=5
# USSA_SCAN_5GA_NOISE_EVALUATE=5
# USSA_SCAN_FIRST_INTERVAL=300
# USSA_UPDATE_INTF_INTERVAL=30
# USSA_UPDATE_CLIENTS_INTERVAL=10

# ussa configure file /configs/ussa/ussa.conf
# wldrv open debug should create /configs/ussa/wldrv_debug 

# if file is not exist, do next, if not , wait and check
if [ -e /configs/em_no_auto_startup_flag ] ; then
    exit 0
fi


# run ubusd firstly
if [ `ps ww | grep ubusd | grep -v grep | wc -l` -le 0 ];then
    echo "run ubusd"
    /usr/bin/ubusd &
    sleep 1
else
    echo "ubusd already run"
fi

# run nva process
if [ -e /configs/ussa/ussa_debug_flag ] ; then
    echo "run debug ussa"
    export LD_LIBRARY_PATH=/configs/ussa
    if [ -e /configs/ussa/ussa ] ; then
        /configs/ussa/ussa &
    else
        /usr/bin/ussa &
    fi
else
    /usr/bin/ussa &
fi

# run nwhed
/usr/bin/run_nwhed.sh &
