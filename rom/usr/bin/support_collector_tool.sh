#!/bin/sh
#set -x
#
# script  : support_tool_collector.sh
TOOL_VERSION="v0.0.5"
#
# history :
#  v0.0.1 - First draft version.
# Be sure to update TOOL_VERSION above after making changes.
#   v0.0.2 - added additional hyctl commands sourced Li Junkui DB 1/6/2020
#   v0.0.3 - refactored to support both QCA and MTK platforms as well as RGW, CPE, and extenders
#   v0.0.4 - Added addtional files and changed output filename, per TMO feedback
#   v0.0.5 - Added --outdir and --nolog options

PREFIX=''
OUTPUT_DIR="/tmp"
NEED_LOGS=1

# parameter check
while [ $# -gt 0 ]; do
  case ${1} in
    -o|--outdir)
      OUTPUT_DIR=$( echo ${2} | sed -e 's_//*_/_g' -e 's_/$__' )
      if [ ! -d "${OUTPUT_DIR}" -o ! -w "${OUTPUT_DIR}" ] ; then
        echo "ERROR: ${OUTPUT_DIR} is not a writeable directory"
        exit 1
      fi
      shift # advance past argument
      shift # advance past value
      ;;
    -n|--nolog)
      NEED_LOGS=0
      shift # advance past argument
      ;;
    -h|--help)
      echo ""
      echo "tool version : $TOOL_VERSION"
      echo ""
      echo "$0 [-o|--outdir] [-n|--nolog] [-h|--help] [prefix]";
      echo ""
      exit
      ;;
    -*|--*)
      echo "Unknown option ${1}"
      exit 1
      ;;
    *)
      PREFIX="${1}_"
      shift
      ;;
  esac
done


# check if the root user
if [ $(id -u) != 0 ]; then
  echo 'ERROR: This script must be run as root.'
  exit
fi

# Determine tools available and their paths:
RI_HOST=`command -v ri_host`
if [ -z "$RI_HOST" ]; then
  RI_HOST=`command -v ritool`
fi
IP=`command -v ip`
IPTABLES=`command -v iptables`
EBTABLES=`command -v ebtables`
DMESG=`command -v dmesg`
IW=`command -v iw`
IWCONFIG=`command -v iwconfig`
IWPRIV=`command -v iwpriv`
HYCTL=`command -v hyctl`
WPA_CLI=`command -v wpa_cli`
WLANCONFIG=`command -v wlanconfig`
USSA_CLI=`command -v ussa_cli`
NVA_CLI_TOOL=`command -v nva_cli_tool`
APSTATS=`command -v apstats`
PS=`command -v ps`
LANHOSTD=`command -v lanhostd`
D=`command -v d`

PSFLAGS='aux'
${PS} ${PSFLAGS} >/dev/null 2>&1
if [ $? -gt 0 ]; then
  PSFLAGS='w'
fi

# Check for MTK radio names
ip link ls | grep ra0: > /dev/null
HAS_RA0=$?

# Find bridge name
BRIDGE=''
for ii in `brctl show | awk '/^[a-z]/ { print $1; }'`
do
  case $ii in
    br-lan | br0)
      BRIDGE="$ii"
      ;;
  esac
done

# Helper functions
dump_nva_cli()
{
  # WARNING!!!!  This function assumes that the NVA log level is set to WARNING upon entry
  # If this assumption is wrong, it will clobber the previously set log level
  ${NVA_CLI_TOOL} -d 7
  ${NVA_CLI_TOOL} -e um_dump
  ${NVA_CLI_TOOL} -e dump_intf
  sleep 5
  ${NVA_CLI_TOOL} -d 4
}

# ------------------------------------------------------------------------------
# Setup file/directory prefix
# ------------------------------------------------------------------------------
product=$( ${RI_HOST} get Product )
if [ $? -ne 0 ]; then
  product=$( ${RI_HOST} get Mnemonic )
fi
if [ $? -eq 0 ]; then
  product=$( echo ${product} | sed -e 's/^[^:]*: *//' -e 's/[ /]/-/g' )
else
  product=''
fi

sn=$( ${RI_HOST} get SN )
if [ $? -ne 0 ]; then
  sn=$( ${RI_HOST} get G984Serial )
fi
if [ $? -eq 0 ]; then
  sn=$( echo ${sn} | sed -e 's/^[^:]*: *//' )
else
  sn=''
fi

identifier=''
pidof cfgmgr &>/dev/null
if [ $? -eq 0 ]; then
  identifier=$( cfgcli -g InternetGatewayDevice.WANDevice.2.X_ALU-COM_Cellular.Interface.1.USIM.MSISDN 2>/dev/null | awk -F= '{print $2}')
fi
if [ -z "${identifier}" -o "${identifier}" = "NA" ]; then
    identifier=$( ${RI_HOST} get IMEI )
    if [ $? -eq 0 ]; then
      identifier=$( echo ${identifier} | awk '{print $2}' )
    else
      identifier=''
    fi
fi

[ ! -z "${product}" ] && PREFIX="${PREFIX}${product}_"
[ ! -z "${sn}" ] && PREFIX="${PREFIX}${sn}_"
[ ! -z "${identifier}" ] && PREFIX="${PREFIX}${identifier}_"

DATE="$( date '+%Y%m%dT%H%M%SZ' )"

# Setup file and directory names
OUTPUT_NAME="${PREFIX}MESH_${DATE}"
OUTPUT_FILE="${OUTPUT_DIR}/${OUTPUT_NAME}.tar"
TOOL_TEMP_DIR="/tmp/support_tool_tmp"
TEMP_TOP_DIR="${TOOL_TEMP_DIR}/${OUTPUT_NAME}"
TEMP_DIR="${TEMP_TOP_DIR}/files"

# clear temp dir
rm -rf "$TEMP_TOP_DIR"
mkdir -p "$TEMP_DIR"

# ------------------------------------------------------------------------------
# Start collecting data
# ------------------------------------------------------------------------------
echo -n "Collecting: ."

# get top command result first
top -b -n 10 -d 1 > "$TEMP_DIR"/top10times.txt

echo -n "."

#save ri dump result as separated output file.
cat > "$TEMP_DIR"/ri_dump.txt << EOF
[ ri_host dump ]
$( ${RI_HOST} dump 2>&1 )

EOF

echo -n "."

#capture output for uptime to uptime.txt
cat > "$TEMP_DIR"/uptime.txt << EOF
[ uptime ]
$( uptime 2>&1 )

EOF

echo -n "."

#capture output for cat /proc/<ecd pid>/statm to proc_statm.txt
ECD_PID=$(pgrep ecd)
cat > "$TEMP_DIR"/proc_statm.txt << EOF
[ cat /proc/<ecd pid>/statm  ]
$( cat /proc/$ECD_PID/statm 2>&1 )

EOF

echo -n "."

# Capture ip output
${IP} route > "$TEMP_DIR"/ip_route.txt 2>&1
#capture output of "ip link" command to ip_link.txt
cat > "$TEMP_DIR"/ip_link.txt << EOF
[ ip link ]
$( ${IP} link 2>&1 )

[ ip neigh ]
$( ${IP} neigh 2>&1 )

[ ip addr show ]
$( ${IP} addr show 2>&1 )

[ ip route ]
$( ${IP} route show 2>&1 )

EOF

echo -n "."

#capture output of all sort of using iptables command to iptables.txt
cat > "$TEMP_DIR"/iptables.txt << EOF
[ iptables -L INPUT ]
$( ${IPTABLES} -L INPUT 2>&1 )

[ iptables -L FORWARD ]
$( ${IPTABLES} -L FORWARD 2>&1 )

[ iptables -L -nv ]
$( ${IPTABLES} -L -nv 2>&1 )

[ iptables -t mangle -L SNIFFER_FILTER -nv ]
$( ${IPTABLES} -t mangle -L SNIFFER_FILTER -nv 2>&1 )

[ iptables  -t mangle -L PREROUTING  -nv ]
$( ${IPTABLES}  -t mangle -L PREROUTING  -nv  2>&1 )

[ iptables  -t nat -L -nv ]
$( ${IPTABLES}  -t nat -L -nv 2>&1 )

[ iptables  -t mangle -L FORWARD ]
$( ${IPTABLES} -t mangle -L FORWARD 2>&1 )

[ iptables  -t raw -L -nv ]
$( ${IPTABLES}  -t raw -L -nv 2>&1 )

EOF

echo -n "."

#capture output of all sort of using ebtables command to ebtables.txt
cat > "$TEMP_DIR"/ebtables.txt << EOF
[ ebtables -L ]
$( ${EBTABLES} -L 2>&1 )

[ ebtables -t nat -L ]
$( ${EBTABLES} -t nat -L 2>&1 )

[ ebtables -L INPUT ]
$( ${EBTABLES} -t broute-L 2>&1 )

EOF

#capture output of "dmesg" command to dmesg.txt
cat > "$TEMP_DIR"/dmesg.txt << EOF
[ dmesg ]
$( ${DMESG} 2>&1 )

EOF

echo -n "."

# Capture netstat output
netstat -anp > "$TEMP_DIR"/netstat_anp.txt 2>&1

# Capture ifconfig output
ifconfig > "$TEMP_DIR"/ifconfig.txt 2>&1
ifconfig -a > "$TEMP_DIR"/ifconfig_a.txt 2>&1

# Capture cfgcli output
cfgcli -g InternetGatewayDevice.X_ALU-COM_Wifi.WorkMode > "$TEMP_DIR"/cfgcli_WorkMode.txt 2>&1
cfgcli -g InternetGatewayDevice.X_ALU-COM_Wifi.WorkRole > "$TEMP_DIR"/cfgcli_WorkRole.txt 2>&1
cfgcli dumpwan > "$TEMP_DIR"/cfgcli_dumpwan.txt 2>&1

# Capture uci output
uci show wireless > "$TEMP_DIR"/uci_show_wireless.txt 2>&1
uci show > "$TEMP_DIR"/uci_show.txt 2>&1

# Capture d 1 output
if [ -x "${D}" ]; then
  ${D} 1 > "$TEMP_DIR"/d_1.txt 2>&1
fi

# Capture iw output
if [ -x "${IW}" ]; then
  ${IW} dev > "$TEMP_DIR"/iw_dev.txt 2>&1
fi

# Capture iwconfig output
if [ -x "${IWCONFIG}" ]; then
  ${IWCONFIG} > "$TEMP_DIR"/iwconfig.txt 2>&1
fi

# Capture lanhostd output
if [ -x "${LANHOSTD}" ]; then
  ${LANHOSTD} dump > "$TEMP_DIR"/lanhostd_dump.txt 2>&1
fi

# Capture iwpriv output
# Make sure this happens after capturing dmesg output
if [ -x "${IWPRIV}" -a $HAS_RA0 -eq 0 ]; then
  dmesg -c > /dev/null
  cat > "$TEMP_DIR"/iwpriv.txt << EOF
[ iwpriv rai0 show radio_info ]
$( ${IWPRIV} rai0 show radio_info && dmesg -c )

[ iwpriv apclii0 show connStatus ]
$( ${IWPRIV} apclii0 show connStatus && dmesg -c )

[ iwpriv ra0 show stainfo ]
$( ${IWPRIV} ra0 show stainfo && dmesg -c )

[ iwpriv rai0 show stainfo ]
$( ${IWPRIV} rai0 show stainfo && dmesg -c )

EOF

fi

echo -n "."

# Capture brctl output
brctl show > "$TEMP_DIR"/brctl_show.txt 2>&1
if [ ! -z "$BRIDGE" ]; then
  brctl showmacs ${BRIDGE} > "$TEMP_DIR"/brctl_showmacs.txt 2>&1
  brctl showstp ${BRIDGE} > "$TEMP_DIR"/brctl_showstp.txt 2>&1
fi

# Capture hyctl output
if [ -x "$HYCTL" ]; then
  ${HYCTL} show > "$TEMP_DIR"/hyctl_showstp.txt 2>&1
  ${HYCTL} gethatbl ${BRIDGE} 5 > "$TEMP_DIR"/hyctl_gethatbl.txt 2>&1
  ${HYCTL} gethdtbl ${BRIDGE} 5 > "$TEMP_DIR"/hyctl_gethdtbl.txt 2>&1
  ${HYCTL} getfdb ${BRIDGE} 500 > "$TEMP_DIR"/hyctl_getfdb.txt 2>&1
  ${HYCTL} show ${BRIDGE} > "$TEMP_DIR"/hyctl_sh_brlan.txt 2>&1
fi

echo -n "."

# Capture ps output
${PS} ${PSFLAGS} > "$TEMP_DIR"/ps.txt
for ii in hyd nva ecd wsplcd hostapd nwsl nwhed ussa ubusd
do
  if [ ! -z `command -v ${ii}` ]; then
    ${PS} ${PSFLAGS} | grep ${ii} > "$TEMP_DIR"/ps_${ii}.txt
  fi
done

echo -n "."

# Capture various files
for ii in /tmp/*.txt /tmp/plasmodium.* /tmp/ai-agent* /tmp/ai_controller* \
          /tmp/plasmodium_retry /tmp/plasmodium_running /tmp/localrrm_*.log \
          /tmp/ussa.log* /tmp/homeagent.log /tmp/resolv.conf* \
          /tmp/dhcp.leases /configs/dhcp.leases /etc/edge-controller_version.txt \
          /configs/easymesh/* /var/run/wpa_supplicant-*.conf /var/run/hostapd-*.conf \
          /release_note /configs/udhcpd.lease2
do
  if [ -f "${ii}" ]; then
    FILE_BASE=$( basename $ii )
    cat ${ii} > "$TEMP_DIR"/${FILE_BASE}
  fi
done

# Capture various config/text files
if [ -f /etc/buildinfo ]; then
  cat /etc/buildinfo > "$TEMP_DIR"/buildinfo.txt
fi
cat /configs/map_role > "$TEMP_DIR"/map_role.txt 2>&1
cat /proc/meminfo >  "$TEMP_DIR"/meminfo.txt
ls -alh /configs/easymesh/onboarding_sync_info > "$TEMP_DIR"/onboarding_sync_info.txt 2>&1
ls -lR /usr/etc/tr069_conf > "$TEMP_DIR"/ls_tr069.txt 2>&1
ls -lR /configs/download > "$TEMP_DIR"/ls_download.txt 2>&1
ls -lR /configs/factory > "$TEMP_DIR"/ls_factory.txt 2>&1

if [ -f /tmp/ndbus.log ]; then
  cat /tmp/ndbus.log > "$TEMP_DIR"/ndbus.log
fi

if [ -f /etc/Wireless/RT2860AP_AC/RT2860AP.dat ]; then
  cat /etc/Wireless/RT2860AP_AC/RT2860AP.dat > "$TEMP_DIR"/Wireless_RT2860AP_AC.dat
fi
if [ -f /etc/Wireless/RT2860AP/RT2860AP.dat ]; then
  cat /etc/Wireless/RT2860AP/RT2860AP.dat > "$TEMP_DIR"/Wireless_RT2860AP.dat
fi
if [ -f /usr/etc/nwf-product-cfg.json ]; then
  cat /usr/etc/nwf-product-cfg.json > "$TEMP_DIR"/nwf-product-cfg.json
fi
if [ -f /configs/ussa/ussa.conf ]; then
  cat /configs/ussa/ussa.conf > "$TEMP_DIR"/ussa.conf
fi
if [ -f /usr/etc/ussa/ReleaseNotes ]; then
  cat /usr/etc/ussa/ReleaseNotes > "$TEMP_DIR"/ussa_ReleaseNotes.txt
fi

# Capture wpa_cli output
rm -f "$TEMP_DIR"/wpa_cli_list_network.txt
if [ -x "$WPA_CLI" ]; then
  for ii in /var/run/wpa_supplicant-*
  do
    if [ -d $ii ]; then
      for jj in $ii/*
      do
        if [ -S "${jj}" ]; then
          ifc=`basename ${jj}`
          echo "[ $jj ]" >> "$TEMP_DIR"/wpa_cli_list_network.txt
          ${WPA_CLI} -p ${ii} -i ${ifc} list_network >> "$TEMP_DIR"/wpa_cli_list_network.txt 2>&1
        fi
      done
    fi
  done
fi

# Capture wlanconfig and iwpriv output
IFACE_LIST=$(ip link ls | awk '/^[0-9]+: +ath[0-9]+:/ { iface=$2; gsub(/:/, "", iface); print iface; }')
for ii in ${IFACE_LIST}
do
  if [ -x "$WLANCONFIG" ]; then
    ${WLANCONFIG} $ii list sta > "$TEMP_DIR"/wlanconfig_${ii}_list_sta.txt 2>&1
  fi
  pp=$(echo $ii | cut -c 4)
  if [ -x "${IWPRIV}" -a ! -f "$TEMP_DIR"/iwpriv_ath${pp}_get_channf.txt ]; then
    ${IWPRIV} $ii get_channf > "$TEMP_DIR"/iwpriv_ath${pp}_get_channf.txt 2>&1
  fi
done

IFACE_LIST=$(ip link ls | awk '/^[0-9]+: +wifi[0-9]+:/ { iface=$2; gsub(/:/, "", iface); print iface; }')
rm -f "$TEMP_DIR"/iwpriv.txt
for ii in ${IFACE_LIST}
do
  if [ -x "${APSTATS}" ]; then
    ${APSTATS} -r -i $ii > "$TEMP_DIR"/apstats_r_i_${ii}.txt 2>&1
  fi
  if [ -x "${IWPRIV}" ]; then
    for jj in g_chanutil g_ch_util_ap_tx g_ch_util_ap_rx g_ch_util_obss g_ch_util_nwifi g_ch_util_free
    do
      ${IWPRIV} $ii ${jj} >> "$TEMP_DIR"/iwpriv.txt 2>&1
    done
  fi
done

echo -n "."

# Capture ussa_cli output
if [ -x "$USSA_CLI" ]; then
  cat > "$TEMP_DIR"/ussa_cli.txt << EOF
[ ussa_cli -g radioCap ]
$( ${USSA_CLI} -g radioCap 2>&1 )

[ ussa_cli -g radioAll ]
$( ${USSA_CLI} -g radioAll 2>&1 )

[ ussa_cli -g radioIntfAll ]
$( ${USSA_CLI} -g radioIntfAll 2>&1 )

[ ussa_cli -g radioStatsAll ]
$( ${USSA_CLI} -g radioStatsAll 2>&1 )

[ ussa_cli -g vapAll ]
$( ${USSA_CLI} -g vapAll 2>&1 )

[ ussa_cli -g vapStatsAll ]
$( ${USSA_CLI} -g vapStatsAll 2>&1 )

[ ussa_cli -g staAll ]
$( ${USSA_CLI} -g staAll 2>&1 )

[ ussa_cli -g scanInfo ]
$( ${USSA_CLI} -g scanInfo 2>&1 )

[ ussa_cli -g 1905intfList ]
$( ${USSA_CLI} -g 1905intfList 2>&1 )

[ ussa_cli -g printDb ]
$( ${USSA_CLI} -g printDb 2>&1 )

EOF

fi

echo -n "."

if [ -x "$NVA_CLI_TOOL" -a "$HAS_RA0" -eq 0 ]; then
  # Only run this on MTK, for now
  dump_nva_cli > "$TEMP_DIR"/nva_cli_tool.txt 2>&1
fi

echo -n "."

# Capture any needed REST output
pidof ecd &>/dev/null
if [ $? -eq 0 ]; then
  REST_ADDR=127.0.0.1
  REST_PORT=18090
  if [ -e /configs/easymesh/rest_listen_address ]; then
    REST_ADDR=`cat /configs/easymesh/rest_listen_address`
  fi

  if [ -e /configs/easymesh/rest_listen_port ]; then
    REST_PORT=`cat /configs/easymesh/rest_listen_port`
  fi

  curl -is $REST_ADDR:$REST_PORT/1/topology -o "$TEMP_DIR"/topology.txt
  curl -is $REST_ADDR:$REST_PORT/1/aps -o "$TEMP_DIR"/aps.txt
  curl -is $REST_ADDR:$REST_PORT/debug/aps -o "$TEMP_DIR"/debug_aps.txt
  curl -is $REST_ADDR:$REST_PORT/debug/graph -o "$TEMP_DIR"/debug_graph.txt
  curl -is $REST_ADDR:$REST_PORT/debug/backhaul-steer -o "$TEMP_DIR"/debug_bh_steer.txt
  curl -is $REST_ADDR:$REST_PORT/debug/fronthaul-management -o "$TEMP_DIR"/debug_fh_mgmt.txt
  curl -is $REST_ADDR:$REST_PORT/debug/nvamgmt -o "$TEMP_DIR"/debug_nvamgmt.txt
  curl -is $REST_ADDR:$REST_PORT/debug/map-cfg -o "$TEMP_DIR"/debug_map_cfg.txt
  curl -is $REST_ADDR:$REST_PORT/debug/steering -o "$TEMP_DIR"/debug_steering.txt
fi

echo -n "."

# Tar and compress the collected files
tar -czf  "${TEMP_TOP_DIR}/files.tgz" -C "${TEMP_DIR}" .
rm -rf ${TEMP_DIR}

echo "."

# Capture the logs
if [ ${NEED_LOGS} -eq 1 -a -d /log ]; then
  echo "packaging /log directory"
  tar -czf "$TEMP_TOP_DIR"/log.tgz --exclude=.backup /log
fi
if [ ${NEED_LOGS} -eq 1 -a -d /logs ]; then
  echo "packaging /logs directory"
  tar -czf "$TEMP_TOP_DIR"/logs.tgz --exclude=.backup /logs
fi
if [ -d /tmp/modem/log ]; then
  echo "packaging /tmp/modem/log directory"
  tar -czf "$TEMP_TOP_DIR"/modem_log.tgz /tmp/modem/log
fi

# ------------------------------------------------------------------------------
# Package up all the output
# ------------------------------------------------------------------------------
echo "making file tar"
tar -cf  "${OUTPUT_FILE}" -C "${TOOL_TEMP_DIR}" "${OUTPUT_NAME}"

echo "Your support file is located at:"
echo "${OUTPUT_FILE}"
echo
echo "Please add this output file to your defect report"
