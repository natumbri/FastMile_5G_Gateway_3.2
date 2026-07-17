#!/bin/sh

# Subtract rndi0 from LAN section
lan_ifnames=$(uci get network.@device[0].ports)
if [[ "$lan_ifnames" != *"rndis0"* ]];
then
    echo "'rndis0' NOT existed, no need to down again"
    exit 0
fi
uci del_list network.@device[0].ports=rndis0
uci del_list network.@device[0].ports=ecm0
uci commit
sbin/wifi down
ifdown lan
ifup lan
sbin/wifi up
echo -e "\nConfigure usb tethering off done\n"
uci show network.@device[0]
