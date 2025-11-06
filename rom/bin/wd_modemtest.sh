#!/bin/bash
#This script detects modem crash (MTK)
#Modem Statu:
#  0: INVALID
#  1: GATED
#  2: BOOT_WAITING_FOR_HS1
#  3: BOOT_WAITING_FOR_HS2
#  4: READY
#  5: EXCEPTION
#  6: RESET
#  7: WAITING_TO_STOP

CONFIG=/etc/hb/HB_Config.json
WATCHDOGDIR=/tmp/watchdog
TMPCONFIG=${WATCHDOGDIR}/config
FLASHALARM=${WATCHDOGDIR}/flashalarm
DEBUG=${WATCHDOGDIR}/debug
LOGFILE=/log/watchdog.log
LOGFILESIZE=100000
MSGFILE=/etc/hb/MSG.json
WATCHDOG_LOCK_FD=199
WATCHDOG_LOCK_FILE=/tmp/watchdog.lock
CONTROLLERCPINTERFACE=rmnet_mhi_sw0
MODEMCPIP=fe80::200:ff:fe00:1%${CONTROLLERCPINTERFACE}

CPSTATE=${WATCHDOGDIR}/cpstate
#OVERLAYFSDIR=/overlay/upper

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo -e "$(basename $0)[${date} ${uptime}] : ${*}" >>${LOGFILE}
  return 0
}
fct_debug()
{
  if [ -f ${DEBUG} ];then
    local date="$(date '+%Y-%m-%d %H:%M:%S')"
    local uptime="$(cat /proc/uptime | awk '{print $1}')"
    echo -e "$(basename $0)[${date} ${uptime}] : ${*}" >>${LOGFILE}
  fi
  return 0
}


fct_test()
{
  local rc state  usb usbfile usbdev
  rc=0
  USB_CONNECTED=0
  usbfile=$(ls -1d /sys/firmware/devicetree/base/usb@*|tail -n 1)
  if [ "R${usbfile}" != "R" ];then
  	usbdev=$(basename ${usbfile} |awk -F@ '{print $2}')
  	if [ "R${usbdev}" != "R" ];then
      if [ -f /sys/devices/platform/${usbdev}.usb/udc/${usbdev}.usb/state ];then
        usb=$(cat /sys/devices/platform/${usbdev}.usb/udc/${usbdev}.usb/state)
        usb=$(echo ${usb})
        [ "R${usb}" = "Rconfigured" ] && return 0
      fi
    fi
  fi
  
  #Check modem log over ethernet
	netstat -pan|grep emdlogger1 |grep ESTABLISHED|awk '{print $4}' |grep -v "10001" &>/dev/null
	if [ $? -eq 0 ];then
		return 0
	fi
  
  
#  #Check USB connection. If connected, skip modem check.
#  [ ! -f /sys/devices/platform/extcon_usb/extcon/extcon0/state ] && return 0
#  USB_CONNECTED=$(cat /sys/devices/platform/extcon_usb/extcon/extcon0/state|grep "USB="|awk -F= '{print $2}')
#  USB_CONNECTED=$(echo ${USB_CONNECTED})
#  [ "${USB_CONNECTED}" != "0" ] && return

  [ ! -f /sys/kernel/ccci/boot ] && return 0
  state=$(cat /sys/kernel/ccci/boot |awk -F[:\|] '{print $2}')
  state=$(echo ${state})
  [ "R${state}" = "R" ] && return 0
  if [ "${state}" = "5" ];then
  	if [ ! -f /tmp/modem_crashed ];then
  		touch /tmp/modem_crashed
  		fct_echo "Failure: Modem crash detected!"
    else
      fct_echo "Failure: Modem crashed,trigger recovery action!"
      rc=1
  	fi
  else
    if [ -f /tmp/modem_crashed ];then
    	fct_echo "Failure: Modem crash recovered!"
    	rm -f /tmp/modem_crashed
    fi
  fi

  return $rc
}
#######################main##############################
set +e
# [ ! -f ${DEBUG} ] && touch ${DEBUG}
[ ! -d ${WATCHDOGDIR} ] && mkdir -p ${WATCHDOGDIR}

#if [ ! -f /tmp/prepare_done ];then
#  fct_debug "Info: Application is not started,skip test!"
#  exit 0
#fi

ret=0
fct_debug "Modem Crash Test : Starting"
fct_test
ret=$?
fct_debug "Modem Crash Test : End"
exit "$ret"