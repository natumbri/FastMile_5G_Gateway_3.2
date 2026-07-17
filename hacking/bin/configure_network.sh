#!/bin/sh

# Wait for the proprietary MediaTek driver to fully initialize the radios
sleep 60

# Ensure the wireless interfaces are up before bridging them
ifconfig ra0 up
ifconfig rai0 up

# STRIP the IP from eth0 immediately to destroy the 60-second boot conflict
ifconfig eth0 0.0.0.0
ifconfig eth0 up

# Instantly assign your trusted .175 address to the actual bridge interface
ifconfig br-lan 192.168.0.175 netmask 255.255.255.0

# Force the physical WAN port into the bridge alongside the radios
brctl addif br-lan eth0

route del default
route add default gw 192.168.0.205 dev br-lan

# Apply matching SSID and security credentials on boot
iwpriv ra0 set AuthMode=WPA2PSK
iwpriv rai0 set AuthMode=WPA2PSK
iwpriv ra0 set EncrypType=AES
iwpriv rai0 set EncrypType=AES
iwpriv ra0 set WPAPSK="highway61"
iwpriv rai0 set WPAPSK="highway61"
iwpriv ra0 set SSID="it-me"
iwpriv rai0 set SSID="it-me"

