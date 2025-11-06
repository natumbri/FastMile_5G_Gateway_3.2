#!/bin/sh
#the version 2 for multi-ap R2
#will be called by nva
#refer to repacd
#lbd,mscd all disabled as son mode


. /lib/functions.sh
. /lib/functions/whc-debug.sh
. /lib/functions/service.sh

qca_config_controller_lan(){
    uci set "network.lan1=interface"
    uci_set network lan1 type 'bridge'
    uci_set network lan1 proto 'static'
    uci_set network lan1 ipaddr '192.168.2.201'
    uci_set network lan1 netmask '255.255.255.0'
    uci_set network lan1 force_link '1'
    uci_set network lan1 family 'ipv4'
    uci_commit network

    ubus call network reload
}

qca_get_guest_lan_mac(){
    
    mac=`ri_host dump|grep MACAddress|awk '{print $2}'`    
    first_byte="${mac%%:*}" #the first byte
    mac_tmp="${mac#*:}" #the remaining part
    delta=3*4+2
    first_byte=`printf %d 0x$first_byte`
    first_byte="$(($first_byte + $delta))"
    if [ $first_byte -gt 255 ];then
        first_byte="$(($first_byte - 256))"
    fi
    first_byte=`printf %02x $first_byte`
    mac="$first_byte:$mac_tmp"
    echo "guest_lan_mac:$mac"
    eval "$1='${mac}'"
}

qca_config_agent_lan(){
    local lan1_mac

    uci set "network.lan1=interface"
    uci_set network lan1 type 'bridge'
    #uci_set network lan1 proto 'ndk_dhcpv4'
    uci_set network lan1 force_link '1'
    #uci_set network lan1 family 'ipv4'
    #uci_set network lan1 netmask '255.255.255.0'
    #uci_set netowrk lan1 ifname ''
    qca_get_guest_lan_mac lan1_mac
    uci_set network lan1 macaddr $lan1_mac
    uci_set network lan1 stp '1'
    uci_set network lan1 ifname ' '
    uci_commit network

    #lguolian comment ad br-lan1 need IP
    #uci delete "dhcp.lan1"
    #uci set "dhcp.lan1=dhcp"
    #uci_set dhcp lan1 ignore '1'
    #uci_commit dhcp

    echo "call network reload"
    ubus call network reload
}


qca_update_map_bsta_iface(){

    local config="$1"
    local disabled="$3"

    local mode network cur_disabled map_type
    config_get mode "$config" mode
    config_get network "$config" network
    config_get cur_disabled "$config" disabled 0
    config_get map_type "$config" MapBSSType

    #the network is not sure backhaul or lan
    if [ "$mode" = "sta" ] && [ "$map_type" -eq 128 ]; then
         echo "set backhaul station interface value=$disabled cur_value=$cur_disabled"

        if [ "$disabled" != "$cur_disabled" ]; then
            uci_set wireless "$config" disabled $disabled
            echo "Set MAP station $config to Disabled=$disabled"
        fi
        
        if [ "$disabled" == "0" ];then
            #uci_set wireless "$config" network 'backhaul'
            uci_set wireless "$config" map 2

            uci_set wireless "$config" wps_pbc_skip 1
            uci_set wireless "$config" rrm 1
            uci_set wireless "$config" rrm_capie 1
            uci_set wireless "$config" sae 1 #default sae to true
            uci delete "wireless.$config.ssid" #to prevent connection to other bss
        fi
        uci_commit wireless
    fi
}

#update some mandatory optionns for ap interface
qca_update_ap_iface(){
    local config="$1"
    
    config_get mode "$config" mode
    config_get network "$config" network
    config_get bss_type "$config" MapBSSType
    config_get ifname "$config" ifname
    config_get device "$config" device
    config_get ssid "$config" ssid
    config_get key "$config" key
    config_get encrpt_mode "$config" encryption
   
    #add all fronthaul ap bss to map2 
    if [ "$2" = "$network" ] && [ "$mode" = "ap" ]; then
        uci_set wireless "$config" wds 1
        uci_set wireless "$config" rrm 1
        uci_set wireless "$config" map 2
       # uci_set wireless "$config" root_distance 0

    fi

    if [ "$bss_type" = "64" ]; then
        uci_set wireless "$config" map 2
        uci_set wireless "$config" MapBSSType 68

        #add one R2 backhaul BSS, index will be 7
        local r2_ifname
        r2_ifname=`echo $ifname|cut -c1-4`
        r2_ifname=${r2_ifname}"7"
           
        uci set "wireless.$r2_ifname=wifi-iface"
        uci_set wireless "$r2_ifname" device $device
        uci_set wireless "$r2_ifname" ifname $r2_ifname
        #uci_set wireless "$r2_ifname" network 'backhaul'
		uci_set wireless "$r2_ifname" network 'lan'
        uci_set wireless "$r2_ifname" ssid $ssid
        uci_set wireless "$r2_ifname" mode 'ap'
        uci_set wireless "$r2_ifname" disabled 0
        uci_set wireless "$r2_ifname" encryption $encrpt_mode
        uci_set wireless "$r2_ifname" key $key
        uci_set wireless "$r2_ifname" sae 0
        uci_set wireless "$r2_ifname" wds 1
        uci_set wireless "$r2_ifname" rrm 1
        uci_set wireless "$r2_ifname" map 2
        #uci_set wireless "$r2_ifname" map8021qvlan 0 #primary vlan
        uci_set wireless "$r2_ifname" MapBSSType 72
        #uci_set wireless "$r2_ifname" vapmac 'da:19:04:57:2c:c0'
        uci_set wireless "$r2_ifname" hidden 1

    fi

	uci_commit wireless

}

qca_stop_repacd_run() {
    PID=$(ps x| grep repacd-run | grep -v grep | awk '{print $1}')
    if [ $PID ]; then
        kill -s SIGTERM $PID
        echo "stopped repacd-run process $PID"
    fi
    PID2=$(ps | grep repacd-run | grep -v grep | awk '{print $1}')
    if [ $PID2 ]; then
        kill -s SIGTERM $PID2
        echo "stopped repacd-run process $PID2"
    fi
}

qca_start_repacd_run(){

    start-stop-daemon -S -x /usr/sbin/repacd-run.sh -b -- "map" "init" "son" "son" "star"
}

qca_config_bsta_wifi()
{
    echo "start map agent wifi"
    #enable station interface
    config_load wireless
    config_foreach qca_update_map_bsta_iface wifi-iface "lan" 0
    uci_set wireless wifi2 repacd_map_bsta_preference '3' #wifi2 is currently policy
    uci_commit wireless
}

qca_config_ap_wifi()
{
    echo "start config ap wifi"
    #enable station interface
    config_load wireless
    config_foreach qca_update_ap_iface wifi-iface "lan"
}

qca_config_wifi()
{
    whc_wifi_config_lock
    #common initial
    config_load wireless
    uci set "wireless.qcawifi=qcawifi"
    uci set "wireless.qcawifi.samessid_disable=1"
    uci_set wireless qcawifi son_event_bcast 1
    uci_commit wireless

    uci_set wireless wifi2 no_vlan 1
    uci_set wireless wifi1 no_vlan 1
    uci_set wireless wifi0 no_vlan 1

    #sta
    qca_config_bsta_wifi

    #ap
    qca_config_ap_wifi

    whc_wifi_config_unlock

}
#when role is selected, controller device should call this
qca_controller_init()
{
    echo "qca_controller_start"
    
    uci_set repacd repacd Role "CAP"
    uci_set repacd MAPConfig VlanNetworkOne "guest" #fixme later to get from network
    uci_set repacd FrontHaulMgr ManageFrontAndBackHaulsIndependently 0
    #we need to enable it on root,as guest wifi will not do this, if not we'll meet port_type wrong on hyctl show of root
    uci_set repacd MAPConfig MapTrafficSeparationActive 1
    uci_commit repacd

    #disable station interface
    whc_wifi_config_lock
    config_load wireless
    config_foreach qca_update_map_bsta_iface wifi-iface "lan" 1
    whc_wifi_config_unlock

    uci_set wsplcd config HyFiSecurity '1'
    uci_commit wsplcd

    echo "qca_controller_start finish"
}

qca_start_map_agent_wsplcd()
{
    echo "qca_start_map_wsplcd"
    uci_set wsplcd config RunMode 'ENROLLEE'
    uci_set wsplcd config HyFiSecurity '0'
    uci_set wsplcd config MapMaxBss '6'
    uci_set wsplcd config DeepClone '0'
    uci_set wsplcd config DeepCloneNoBSSID '0'
    uci_set wsplcd config ConfigSta '0'
    uci_set wsplcd config MapEnable '1'
    uci_set wsplcd config MapGenericPolicyFile '/etc/wsplcd/map/bss-policy.conf'
    uci_set wsplcd config ManageVAPInd '0'
#for test
    uci_set wsplcd config WriteDebugLogToFile 'NONE'
    uci_set wsplcd config DebugLevel 'DUMP'

#R2
	uci_set wsplcd config 'MapEnable' 2
	uci_set wsplcd config 'NumberOfVLANSupported' 2
	uci_set wsplcd config 'Map2TrafficSepEnabled' 1
	uci_set wsplcd config 'CombinedR1R2Backhaul' 0
	uci_set wsplcd config 'MapAgentCouterValueUnit' 1
    
    uci_commit wsplcd
}

qca_start_map_agent_hyd()
{
    echo "qca_start_map_hyd"
    uci_set hyd config Enable '1'
    uci_set hyd config DisableSteering '0'
    uci_set hyd config Mode 'HYCLIENT'
    uci_set hyd Wlan 'WlanALDMulticast' '1'

    uci_set hyd MultiAP EnableController '0'
    uci_set hyd MultiAP EnableAgent '1'
    uci_set hyd MultiAP EnableZeroBss '1'
    uci_set hyd hy ForwardingMode 'SINGLE'
	uci_set hyd MultiAP 'EnableMapV2' 1 #from 11.1 csu1
	uci_set hyd MultiAP 'MapVersion' 2 #from 11.2
	uci_set hyd MultiAP 'Map2TrafficSepEnabled' 1
	uci_set hyd MultiAP 'NumberOfVLANSupported' 2
	uci_set hyd MultiAP 'CombinedR1R2Backhaul' 0
	uci_set hyd MultiAP 'VlanNetworkPrimary' 'lan'
    uci_set hyd MultiAP 'VlanIDNwPrimary' 0

    uci_commit hyd
}

qca_map_agent_apply_services()
{
    echo "qca_map_agent_apply_services"
    /etc/init.d/mcsd stop

    /etc/init.d/lbd stop

    /etc/init.d/hyfi-bridging restart
    /etc/init.d/wsplcd restart
    /etc/init.d/hyd restart

}

qca_map_controller_apply_services()
{
    echo "qca_map_controller_apply_services"
    /etc/init.d/mcsd stop

    /etc/init.d/lbd stop

    /etc/init.d/hyfi-bridging restart

    echo "call wifi reload legacy"
    wifi reload_legacy
    /etc/init.d/wsplcd restart
    /etc/init.d/hyd restart

}

qca_start_map_agent_repacd()
{
    uci_set repacd MAPWiFiLink 5gAttemptsCount '0'
    uci_set repacd MAPWiFiLink BSSIDTimeout '5'
#Now only 5G High could be wifi backhaul, no wifi backhaul switching.
    uci_set repacd MAPWiFiLink RSSINumMeasurements '1'
#ethernet onboarding will restart repacd, so we need to set the below parameters
    uci_set repacd MAPConfig Enable '1'
    uci_set repacd MAPConfig FirstConfigRequired '0'
    uci_set repacd repacd Enable '0'
    uci_set repacd repacd ConfigREMode 'son'
	uci_set repacd MAPConfig MapTrafficSeparationEnable 1
	uci_set repacd MAPConfig MapTrafficSeparationActive 0 #default as false, repacd-vlanmon-map will enable it if has vlan
    uci_set repacd MAPConfig MapVersionEnabled 2
    uci_set repacd MAPConfig NumberOfVLANSupported 2 #vlan create by RG team
	uci_set repacd MAPConfig EnableMapTSLogs 1
    uci_commit repacd
}

qca_map_agent_init()
{
    echo "qca_map_agent_init"

    #restart wspcld
    qca_start_map_agent_wsplcd

    #start hyd
    qca_start_map_agent_hyd

    #repacd for link manage
    qca_start_map_agent_repacd

    #make sure repacd-run.sh can run ok
    uci_set repacd repacd Role 'NonCAP'
    uci_set repacd FrontHaulMgr ManageFrontAndBackHaulsIndependently 1
    uci_set repacd FrontHaulMgr FrontHaulMgrTimeout 180
    uci_commit repacd

    #other services config
    uci_set lbd config Enable '0'
    uci_set lbd config WlanSteerMulticast '1'
    uci_set lbd config InactDetectionFromTx '1'
    uci_set lbd config_Adv AllowZeroAPInterfaces '1'
    uci_set lbd Estimator_Adv EnableNoiseFloor '1'
    uci_commit lbd
    uci_set mcsd config Enable '0'
    uci_commit mcsd
}

qca_map_version_init()
{
    uci_set hyd MultiAP 'MapVersion' 2

    #new add backhual switch timeout parameter
    uci_set hyd MultiAP 'BackhaulSteeringRspSendTimeout' 10
    uci commit hyd

    uci_set repacd MAPConfig MapVersionEnabled 2
    uci_commit repacd

    uci_set lbd config InactDetectionFromTx '1'
    uci_commit lbd
}

usage()
{
    echo "pls start with mode option, onboarding_init.sh [role] [first_init]"
    echo "role value show as below"
    echo "unselected|agent|controller"
    echo "first_init: 0/1 0:means not first init 1:first init"
}

echo "start onboarding init script"
if [ $# -ne 2 ]; then
    usage
    exit
fi

if [ $2 == "1" ]; then
    if [ $1 == "unselected" ];then
        qca_config_wifi
        echo "wifi reload legacy"
        wifi reload_legacy
    elif [ $1 == "agent" ]; then
        #traffic separation
        qca_config_agent_lan
        #common initial function
        qca_map_agent_init
        #start or stop some services
        qca_map_agent_apply_services
        qca_start_repacd_run
    elif [ $1 == "controller" ]; then
        qca_map_agent_init
        qca_controller_init
        qca_map_controller_apply_services
    else
        echo "unknown action"
        usage
    fi
else
    qca_map_version_init
    if [ $1 == "agent" ]; then
        qca_config_agent_lan
        qca_stop_repacd_run
        qca_start_repacd_run
    fi
fi

echo "onboarding init done"

exit

