#!/bin/sh

# NOKIA: use /bin/login to login serial port with password
#[ "$(uci -q get system.@system[0].ttylogin)" = 1 ] || exec /bin/ash --login

exec /bin/login
