#!/bin/sh
export PATH=/bin:/usr/bin:/sbin:/usr/sbin:$PATH
# cp /data/sysupgrade.tgz.real /data/sysupgrade.tgz
/usr/sbin/iptables -I INPUT 1 -p tcp --dport 23 -j ACCEPT                  

while :; do
if ps aux | grep -q '[/]usr/sbin/sshd -p 23 -f /data/sshd_config_ext'; then
 sleep 10
 continue
fi
/usr/sbin/sshd -p 23 -f /data/sshd_config_ext
done &

