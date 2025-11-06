#!/bin/sh

# Add rndis0 into LAN section
lan_ifnames=$(uci get network.@device[0].ports)
if [[ "$lan_ifnames" == *"rndis0"* ]];
then
    echo "'rndis0' existed, no need to up again"
    exit 0
fi
uci add_list network.@device[0].ports=rndis0
uci add_list network.@device[0].ports=ecm0
uci commit
sbin/wifi down
ifdown lan
ifup lan
sbin/wifi up
echo -e "\nConfigure usb tethering on done\n"
uci show network.@device[0]
