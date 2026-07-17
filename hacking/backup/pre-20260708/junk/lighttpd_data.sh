#!/bin/sh

/usr/sbin/iptables -I INPUT 1 -p tcp --dport 8088 -j ACCEPT
/webs/config/lighttpd -f /data/lighttpd_data.conf -m /webs/config/lib

