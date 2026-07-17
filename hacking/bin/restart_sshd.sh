#!/bin/sh

echo "Waiting for sshd to start..."
until pidof sshd > /dev/null; do
    sleep 2
done

/etc/init.d/sshd shutdown || true
/usr/sbin/sshd -p 22 -f /storage/config/sshd_config_22 -D & 

/usr/sbin/iptables -I INPUT 1 -p tcp --dport 22 -j ACCEPT                  
/usr/sbin/iptables -I INPUT 1 -p tcp --dport 23 -j ACCEPT

while :; do
if ps aux | grep -q '[/]usr/sbin/sshd -p 23 -f /storage/config/sshd_config_23'; then
 sleep 10
 continue
fi
/usr/sbin/sshd -p 23 -f /storage/config/sshd_config_23
done &

