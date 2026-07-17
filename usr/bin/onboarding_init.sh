#!/bin/sh
#will be called by nva
#refer to repacd
#lbd,mscd all disabled as son mode


. /lib/functions.sh
. /lib/functions/whc-debug.sh
. /lib/functions/service.sh

qca_update_map_bsta_iface(){

    local config="$1"
    local disabled="$3"

    local mode network cur_disabled map_type
    config_get mode "$config" mode
    config_get network "$config" network
    config_get cur_disabled "$config" disabled 0
    config_get map_type "$config" MapBSSType

    if [ "$2" = "$network" ] && [ "$mode" = "sta" ] && [ "$map_type" -eq 128 ]; then
         echo "set backhaul station interface value=$disabled cur_value=$cur_disabled"

        if [ "$disabled" != "$cur_disabled" ]; then
            uci_set wireless "$config" disabled $disabled
            echo "Set MAP station $config to Disabled=$disabled"
        fi
        
        if [ "$disabled" == "0" ];then
            uci_set wireless "$config" wps_pbc_skip 1
            uci_set wireless "$config" rrm 1
            uci_set wireless "$config" rrm_capie 1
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
    
    if [ "$2" = "$network" ] && [ "$mode" = "ap" ]; then
        uci_set wireless "$config" wds 1
        uci_set wireless "$config" rrm 1
       # uci_set wireless "$config" root_distance 0

        uci_commit wireless
    fi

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
    uci_commit
}

qca_config_ap_wifi()
{
    echo "start config api wifi"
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
    uci_set wireless qcawifi son_event_bcast 1
    uci_commit wireless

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
    uci_set repacd FrontHaulMgr ManageFrontAndBackHaulsIndependently 0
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
    uci_set wsplcd config MapMaxBss '5'
    uci_set wsplcd config DeepClone '0'
    uci_set wsplcd config DeepCloneNoBSSID '0'
    uci_set wsplcd config ConfigSta '0'
    uci_set wsplcd config MapEnable '1'
    uci_set wsplcd config MapGenericPolicyFile '/etc/wsplcd/map/bss-policy.conf'
    uci_set wsplcd config ManageVAPInd '0'
#for test
    uci_set wsplcd config WriteDebugLogToFile 'NONE'
    uci_set wsplcd config DebugLevel 'DUMP'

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
    uci_commit hyd
}

qca_map_agent_apply_services()
{
    echo "qca_apply_services"
    /etc/init.d/mcsd stop

    /etc/init.d/lbd stop

    /etc/init.d/hyfi-bridging start
    /etc/init.d/wsplcd start
    /etc/init.d/hyd start

}

qca_map_controller_apply_services()
{
    echo "qca_apply_services"
    /etc/init.d/mcsd stop

    /etc/init.d/lbd stop

    /etc/init.d/hyfi-bridging start

    wifi reload_legacy
    /etc/init.d/wsplcd start
    /etc/init.d/hyd start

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
    uci_set hyd MultiAP 'MapVersion' 1

    #new add backhual switch timeout parameter
    uci_set hyd MultiAP 'BackhaulSteeringRspSendTimeout' 10
    uci commit hyd

    uci_set repacd MAPConfig MapVersionEnabled 1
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
        wifi reload_legacy
    elif [ $1 == "agent" ]; then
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
        qca_stop_repacd_run
        qca_start_repacd_run
    fi
fi

echo "onboarding init done"

exit
