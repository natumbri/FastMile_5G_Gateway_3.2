#!/bin/sh /etc/rc.common

START=15

USE_PROCD=1

start_service() {
	[ -f /etc/hotplug.d/firmware/11-mtk-wifi-e2p ] && sh /etc/hotplug.d/firmware/11-mtk-wifi-e2p
}


