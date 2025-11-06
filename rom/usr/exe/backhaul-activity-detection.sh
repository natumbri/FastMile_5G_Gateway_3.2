#!/bin/sh

# Backhaul activity detection
# Nokia - Angelo Cuffaro

getinterface () {
oldbh="$bh"

if [ "$apmode" = "router" ]; then
	bh=$(TYPE=`ubus call capin get_network_interfaces 2>/dev/null | grep -C 5 "\"servicetype\"" | grep -C 5 "\"INTERNET\"" | grep "\"name\""`;  echo $TYPE | cut -d'"' -f 4)
else
	if [ "$apmode" = "ap" ]; then
        INTFLIST=`ubus call capin get_vaps 2>/dev/null | grep -B 11 "\"mode\": \"ap\"" | grep -B 8 "\"hidden\": false"  | grep "name" | cut -d ':' -f 2 | cut -d '"' -f 2`
        INTFLIST=$(echo $INTFLIST)
        INTFLISTWIFI=""
        for INTF in $INTFLIST
        do
            INTF=${INTF%.v0}
            if [ -n $INTF ]; then
                INTFLISTWIFI=$(echo "$INTFLISTWIFI $INTF")
            fi
        done
        INTFLIST=$(echo $INTFLISTWIFI)
#if [ -z "$INTFLIST" ]; then
#INTFLISTSTA=`ubus call capin get_vaps 2>/dev/null | grep -B 11 "mode" | grep -B 11 "sta" | grep "name" | cut -d ':' -f 2 | cut -d '"' -f 2`
#INTFLISTSTA=$(echo $INTFLISTSTA)
#fi
        INTFLISTETH=""
        ETHINTF=`brctl show | grep eth`
        for INTF in $ETHINTF
        do
            INTF=$(echo $INTF| grep eth | cut -d'.' -f 1)
            if [ -n $INTF ]; then
                INTFLISTETH=$(echo "$INTFLISTETH $INTF")
            fi
        done
        INTFLISTETH=$(echo $INTFLISTETH)
        bh=""
        if [ -n "$INTFLIST" ]; then
            bh=`echo "$bh $INTFLIST"`
        fi
        if [ -n "$INTFLISTETH" ]; then
            bh=`echo "$bh $INTFLISTETH"`
        fi
	else
		bh=""
	fi
fi
}

calc_avg () {
local Metric   # metric name
local Cur      # current value
local Avg      # average value
local Type     # type of averaging: 0: filter, 1: running mean
local Samp     # # of contiguous samples for averaging
Metric="$1"
Cur="$2"
Type="$3"
Samp="$4"

Avg=$(eval echo \$A$Metric)    # get previous average value

if [ -n "$Avg" ]; then
	if [ "$Type" = 0 ]; then
		eval A$Metric=$(echo $Cur $Avg $filter | awk '{printf "%.4f\n",$3*$1 + (1-$3)*$2}')
	else
		eval A$Metric=$(echo $Cur $Avg $Samp | awk '{printf "%.4f\n",$2 + ($1-$2)/$3}')
	fi
	
else
	eval A$Metric="$Cur"
fi
NewAvg=$(eval echo \$A$Metric)
echo "OldAverage $Metric=$Avg NewAvg=$NewAvg Input=$Cur Sample=$Samp Type=$Type" >> $LOGFILE
}

det_state () {

avgtxbitrate=$(eval echo \$ATxBitRate)
avgrxbitrate=$(eval echo \$ARxBitRate)

bravgtxbitrate=$(eval echo \$ABrTxBitRate)
bravgrxbitrate=$(eval echo \$ABrRxBitRate)

# subtract br-lan average from backhaul tput if ap

#if [ "$apmode" = "ap" ]; then

#	avgtxbitrate=$(echo $avgtxbitrate $bravgtxbitrate | awk '{printf "%.4f\n",$1-$2}')
#	avgrxbitrate=$(echo $avgrxbitrate $bravgrxbitrate | awk '{printf "%.4f\n",$1-$2}')
#	echo "AP mode:adjusted for HA traffic: avgtxbitrate=$avgtxbitrate avgrxbitrate=$avgrxbitrate" >> $LOGFILE
#fi

echo "det_state txkpbs=$avgtxbitrate rxkbps=$avgrxbitrate apstate=$APState" >> $LOGFILE

# bash doesn't handle floats natively
txcheck=$(echo $avgtxbitrate $idlethreshTx | awk '{if ($1 > $2) print 1; else print 0;}')
rxcheck=$(echo $avgrxbitrate $idlethreshRx | awk '{if ($1 > $2) print 1; else print 0;}')

if [ "$txcheck" = "1" ] || [ "$rxcheck" = "1" ]; then
		echo "in active state" >> $LOGFILE
	[ "$APState" = "idle" ] && storeandsendstate "active"
else
	echo "in idle state" >> $LOGFILE
	[ "$APState" = "active" ] && storeandsendstate "idle"
fi
}

storeandsendstate () {

otime=$(date)

APState="$1"
echo "date=$otime updated UCI with apstate=$APState TxBitRate=$avgtxbitrate RxBitRate=$avgrxbitrate" >> $LOGFILE
uci set backhaul-activity.status.state="$APState"
uci set backhaul-activity.status.TxBitRate="$avgtxbitrate"
uci set backhaul-activity.status.RxBitRate="$avgrxbitrate"
uci commit backhaul-activity

### add sending a UBUS notification to the home agents
}

get_uci () {

# Rx and Tx thresholds (kbps) -- get from UCI if changed
idlethreshRx=$(uci get backhaul-activity.status.idlethreshRx 2>/dev/null)
[ -z "$idlethreshRx" ] && idlethreshRx='10'
idlethreshTx=$(uci get backhaul-activity.status.idlethreshTx 2>/dev/null)
[ -z "$idlethreshTx" ] && idlethreshRx='10'

# averaging interval # of samples
avg_int=$(uci get backhaul-activity.status.avg_int 2>/dev/null)
[ -z "$avg_int" ] && avg_int=10

# sampling interval # of seconds
samp_time=$(uci get backhaul-activity.status.samp_time 2>/dev/null)
[ -z "$samp_time" ] && samp_time=30

# maximum log size
maxlog=$(uci get backhaul-activity.status.maxlog 2>/dev/null)
[ -z "$maxlog" ] && maxlog=200

# Feature enabled
oldenable="$enable"
enable=$(uci get backhaul-activity.status.enable 2>/dev/null)
[ -z "$enable" ] && enable="1"

# Averaging Type  0 - low pass filter,  1 - straight mean
AvgType=$(uci get backhaul-activity.status.avgtype 2>/dev/null)
[ -z "$AvgType" ] && AvgType="1"
}

##################### start of main program ##############

# sleep 90 seconds to make sure network is up

sleep 90

LOGFILE=/tmp/bh-activity.txt
touch $LOGFILE

# initialize UCI file

if [ ! -e /etc/config/backhaul-activity ]; then
	touch /etc/config/backhaul-activity
	tindex=`uci add backhaul-activity status`
	uci rename backhaul-activity.$tindex='status'
	uci set backhaul-activity.status.enable='1'
	uci set backhaul-activity.status.state='active'
	uci set backhaul-activity.status.TxBitRate='0'
	uci set backhaul-activity.status.RxBitRate='0'
	uci set backhaul-activity.status.idlethreshRx='20'
	uci set backhaul-activity.status.idlethreshTx='20'
	uci set backhaul-activity.status.avg_int='10'
	uci set backhaul-activity.status.samp_time='30'
	uci set backhaul-activity.status.maxlog='200'
	uci set backhaul-activity.status.avgtype='1'
	uci commit backhaul-activity
fi
sleep 2
# get parameters from UCI
get_uci

# smoothing co-efficient for moving average filter (dependent on averaging interval)
filter=$(echo $avg_int | awk '{printf "%.4f\n",1/$1}')
#filter="0.5"
echo "filter=$filter" >> $LOGFILE

# set initial rates to 0 for storing in UCI file
avgtxbitrate=0
avgrxbitrate=0

# start in active state to give apcloud time for initialization, etc
storeandsendstate "active"

#if [ "$enable" = "1" ]; then
#	storeandsendstate "idle"
#else
#	storeandsendstate "active"
#fi

# determine if we are in 5G CPE or extender

cfgapmode=$(cfgcli -g InternetGatewayDevice.X_ALU-COM_Wifi.WorkMode | cut -d'=' -f 2)

if [ "$cfgapmode" = "RGW" ]; then
	apmode="router"	
else
	if [ "$cfgapmode" = "AP_Bridge" ]; then
		apmode="ap"
		bh="veip0"			
	else
		apmode=""
	fi
fi

[ "$apmode" = "ap" ] && getinterface
# make sure either ethernet or wireless interface is up
while [ -z "$bh" ]; do
	getinterface
	sleep $samp_time 
done

sample=0

# idle until you get valid values - minimum will sleep 30 seconds

while [ -z "$dat_txb" ] || [ -z "$dat_rxb" ]; do
    dat_txb=0
    dat_rxb=0
    for bh1 in $bh
    do
        dat_txb=$(($dat_txb + $(cat /sys/class/net/$bh1/statistics/tx_bytes 2>/dev/null)))
        dat_rxb=$(($dat_rxb + $(cat /sys/class/net/$bh1/statistics/rx_bytes 2>/dev/null)))
    done
	br_txb=$(cat /sys/class/net/br-lan/statistics/tx_bytes 2>/dev/null)
	br_rxb=$(cat /sys/class/net/br-lan/statistics/rx_bytes 2>/dev/null)
	sleep $samp_time 
done

echo "At initial:txbytes=$dat_txb rxbytes=$dat_rxb" >> $LOGFILE

asampt="$samp_time"

while true; do

# get parameters from UCI - if they have changed
get_uci

if [ "$enable" = "0" ]; then
	if [ "$APState" = "idle" ]; then
		storeandsendstate "active"
	fi
	
	# this timer should be as large as possible to reduce the frequency of checking, not dependent on samp_time
	sleep 120
	continue
fi
		
# verify that interface hasn't changed e.g. from wired to wireless or from eth0 to eth1, check at every sample
	[ "$apmode" = "ap" ] && getinterface

	echo "bh=$bh oldbh=$oldbh apmode=$apmode samp_time=$samp_time sample=$sample" >> $LOGFILE
	
	# if interface is not avaiable then idle until it is
	while [ -z "$bh" ]; do
		sleep $samp_time
		getinterface
		echo "lost backhaul bh=$bh oldbh=$oldbh" >> $LOGFILE
	done

	# reset sample counter, and long term averages if feature was turned off and on

	if [ "$oldenable" != "$enable" ]; then
		sample=0
		movesettle=""
		eval ATxBitRate=""
		eval ARxBitRate=""
		eval ABrTxBitRate=""
		eval ABrRxBitRate=""
	fi
	
	if [ $sample -ge $avg_int ] || ( [ "$movesettle" = "1" ] && [ "$AvgType" = "0" ] ); then
		[ -z "$movesettle" ] && movesettle="1"
		sample=0
		det_state
	fi

	sample=$((sample + 1))

    dat_txb1=0
    dat_rxb1=0
    for bh1 in $bh
    do
        dat_txb1=$(($dat_txb1 + $(cat /sys/class/net/$bh1/statistics/tx_bytes 2>/dev/null)))
        dat_rxb1=$(($dat_rxb1 + $(cat /sys/class/net/$bh1/statistics/rx_bytes 2>/dev/null)))
    done
	br_txb1=$(cat /sys/class/net/br-lan/statistics/tx_bytes 2>/dev/null)
	br_rxb1=$(cat /sys/class/net/br-lan/statistics/rx_bytes 2>/dev/null)
		
	# idle until you get valid values
	while [ -z "$dat_txb1" ] || [ -z "$dat_rxb1" ]; do
        dat_txb1=0
        dat_rxb1=0
        for bh1 in $bh
        do
            dat_txb1=$(($dat_txb1 + $(cat /sys/class/net/$bh1/statistics/tx_bytes 2>/dev/null)))
            dat_rxb1=$(($dat_rxb1 + $(cat /sys/class/net/$bh1/statistics/rx_bytes 2>/dev/null)))
        done
		br_txb1=$(cat /sys/class/net/br-lan/statistics/tx_bytes 2>/dev/null)
		br_rxb1=$(cat /sys/class/net/br-lan/statistics/rx_bytes 2>/dev/null)
		
		sleep $samp_time
		# calculate new sample interval
		asampt=$((asampt+samp_time))
		echo "stat missing asampt=$asampt" >> $LOGFILE		
	done
	
	echo "In loop:txbytes=$dat_txb1 rxbytes=$dat_rxb1 bh=$bh oldbh=$oldbh sample=$sample" >> $LOGFILE
	
	##"************* kbits/per/second ***************************************"
	## only do calculation if we are in 5GCPE OR if we are in extender and we haven't changed backhaul interface 
	## e.g. from wireles to wired of if wired from eth to eth1
	## Also only do calculation if feature has not changed from enabled to disabled or vice versa
	## the reason for these checks is to make sure we have a good initial sample that is from the right
	## backhaul interface and is not older than asampt. i.e. we skip the calculation and then use the new values
	## as the initial value
	
	if ( [ "$bh" = "$oldbh" ] || [ "$apmode" = "router" ] ) && ( [ "$oldenable" = "$enable" ] ); then
	
		dattxbytes=$(echo $dat_txb1 $dat_txb $asampt | awk '{printf "%.2f\n",($1-$2)*8/($3*1000)}')
		datrxbytes=$(echo $dat_rxb1 $dat_rxb $asampt | awk '{printf "%.2f\n",($1-$2)*8/($3*1000)}')
		brtxbytes=$(echo $br_txb1 $br_txb $asampt | awk '{printf "%.2f\n",($1-$2)*8/($3*1000)}')
		brrxbytes=$(echo $br_rxb1 $br_rxb $asampt | awk '{printf "%.2f\n",($1-$2)*8/($3*1000)}')
			
		echo "Calculated thruput: txkbps=$dattxbytes rxkbps=$datrxbytes" >> $LOGFILE
		echo "Calculated br-lan thruput: txkbps=$brtxbytes rxkbps=$brrxbytes" >> $LOGFILE
		
				# check for rollover before adding to average	

		if [ $(($dat_txb1-$dat_txb)) -ge 0 ] && [ $(($dat_rxb1-$dat_rxb)) -ge 0 ]; then
		
			calc_avg 'TxBitRate' "$dattxbytes" "$AvgType" "$sample"
			calc_avg 'RxBitRate' "$datrxbytes" "$AvgType" "$sample"
		fi
		if [ $(($br_txb1-$br_txb)) -ge 0 ] && [ $(($br_rxb1-$br_rxb)) -ge 0 ]; then
		
			calc_avg 'BrTxBitRate' "$brtxbytes" "$AvgType" "$sample"
			calc_avg 'BrRxBitRate' "$brrxbytes" "$AvgType" "$sample"
		fi
	fi

	# reset sample interval if it was delayed
	asampt="$samp_time"
	
	dat_txb=${dat_txb1}
	dat_rxb=${dat_rxb1}
	br_txb=${br_txb1}
	br_rxb=${br_rxb1}

	
	sleep $samp_time
	logsize=$(du -s "$LOGFILE" 2>/dev/null |  awk -v OFS='[ \t]+' '{print $1}')
	if [ -n "$logsize" ] && [ $logsize -gt $maxlog ]; then
		cat /dev/null > "$LOGFILE"
	fi
 done
