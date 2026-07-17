#!/bin/sh

# /bin/cp /storage/config/lighttpd.conf /webs/config/
# /webs/config/lighttpd -f /webs/config/lighttpd.conf -m /webs/config/lib

# echo "Waiting for lighttpd to start..."
# until pidof lighttpd > /dev/null; do
#   	sleep 2
# done

/usr/sbin/iptables -I INPUT 1 -p tcp --dport 8088 -j ACCEPT
/usr/sbin/iptables -I INPUT 1 -p tcp --dport 80 -j ACCEPT

/bin/cp /storage/config/lighttpd.conf /webs/config/
/bin/kill $(pidof lighttpd) || true
/webs/config/lighttpd -f /webs/config/lighttpd.conf -m /webs/config/lib 

