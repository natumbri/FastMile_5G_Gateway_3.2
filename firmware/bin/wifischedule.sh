#!/bin/sh
#Example:
#   wifischedule.sh  wifi-on
#   wifischedule.sh  wifi-off 

if [ $# -lt 1 ]; then
    echo "  usage:"
    echo "  wifischedule.sh  wifi-on/wifi-off"
    exit 1
fi

if [ $1 == "wifi-on" ]; then
    echo "Turn On Wifi Radios"
    cfgcli -s InternetGatewayDevice.LANDevice.1.WLANConfiguration.1.RadioEnabled true
    cfgcli -s InternetGatewayDevice.LANDevice.1.WLANConfiguration.5.RadioEnabled true

elif [ $1 == "wifi-off" ]; then
    echo "Turn Off Wifi Radios"
    cfgcli -s InternetGatewayDevice.LANDevice.1.WLANConfiguration.1.RadioEnabled false
    cfgcli -s InternetGatewayDevice.LANDevice.1.WLANConfiguration.5.RadioEnabled false
fi
