#! /bin/sh
# script to start L1/L2 processes for MTK CPE 3.2 boards #

FONENDOSCOPE="/usr/bin/fonendoscope"
CLAIM="/etc/init.d/claim start"
#APCLOUD_WATCHDOG="/usr/bin/apcloud_watchdog"
#APCLOUD="/usr/bin/apcloud /etc/config/ apcloud"
APCLOUD_CONFIG="/etc/config/apcloud"
MPSTAT_APCLOUD="/usr/exe/apcloud_mpstat.sh"

log()
{
   date=`date -u`
   echo "[$date]$1" >> "/tmp/homeagent_startup.log"
}

#Avoid HA startup before init done
if [ ! -f /tmp/nwf-board-param.json ]
then
   log "File [/tmp/nwf-board-param.json] not yet created. Exiting..."
   exit 2
fi

#Calling Homeagent migration script
[ -f /usr/exe/home_agent_migration.sh ] && sh /usr/exe/home_agent_migration.sh

print_help()
{
    echo "Usage:"
    echo "$0 -[option] [value]"
    echo "-o <Start_L1/Start_L2/Restart_L1/Restart_L2/Stop_L1/Stop_L2>"
    echo "for L1 pass below params:"
    echo "-l L1url"
    echo "-u L1username"
    echo "-p L1password"
    echo "for L2 pass below params"
    echo "-m L2url"
    echo "-q L2username"
    echo "-t L2password"
    echo "-h help"
}

start_ethmond_process()
{
	if [ -f /configs/map_role ]; then
		mode=`cat /configs/map_role`
		if [ "$mode" == "Controller" ]; then
			if [ -z "`ps -eaf | grep ethmond | grep -v grep`" ]; then
				ubus call fonendoscope start '{"process":"ethmond"}'
				log "[Start]ethmond started"
			fi
		fi
	else
                # After factory reset, easymesh takes time for creation of map_role file
                role=`cfgcli -g InternetGatewayDevice.X_ALU-COM_Wifi.WorkRole | cut -d '=' -f2`
                if [ "$role" == "Controller" ]; then
                        if [ -z "`ps -eaf | grep ethmond | grep -v grep`" ]; then
                                ubus call fonendoscope start '{"process":"ethmond"}'
				log "[Start]ethmond started"
                        fi
                fi

        fi
}

start_dhcpmon_process()
{
	if [ -f /configs/map_role ]; then
		mode=`cat /configs/map_role`
		if [ "$mode" == "Controller" ]; then
			if [ -z "`ps -eaf | grep dhcpmon | grep -v grep`" ]; then
				ubus call fonendoscope start '{"process":"dhcpmon"}'
				log "[Start]dhcpmon started"
			fi
		fi
	else
                # After factory reset, easymesh takes time for creation of map_role file
                role=`cfgcli -g InternetGatewayDevice.X_ALU-COM_Wifi.WorkRole | cut -d '=' -f2`
                if [ "$role" == "Controller" ]; then
                        if [ -z "`ps -eaf | grep dhcpmon | grep -v grep`" ]; then
                                ubus call fonendoscope start '{"process":"dhcpmon"}'
				log "[Start]dhcpmon started"
                        fi
                fi

        fi
}

start_common_processes()
{
    #export LD_LIBRARY_PATH=/usr/local/howi/lib

    if [ -z "`ps -eaf | grep $FONENDOSCOPE | grep -v grep`" ]
    then
        $FONENDOSCOPE &
	log "[Start]fonendoscope started"
    fi

    sleep 5

    if [ -z "`ps -eaf | grep capin | grep -v grep`" ]
    then
        ubus call fonendoscope start '{"process":"capin"}'
	log "[Start]capin started"
    fi

    if [ -z "`ps -eaf | grep meshintf | grep -v grep`" ]
    then
        ubus call fonendoscope start '{"process":"meshintf"}'    
	log "[Start]meshintf started"
    fi

    $CLAIM &
}

start_fonendoscope_child_processes()
{
    if [ -z "`ps -eaf | grep plasmodium | grep -v grep`" ]
    then
        ubus call fonendoscope start '{"process":"plasmodium"}'
	log "[Start]plasmodium started"
    fi

    if [ -z "`ps -eaf | grep wifimon | grep -v grep`" ]
    then
        ubus call fonendoscope start '{"process":"wifimon"}'
	log "[Start]wifimon started"
    fi

    if [ -z "`ps -eaf | grep nemo | grep -v grep`" ]
    then
        ubus call fonendoscope start '{"process":"nemo"}'
	log "[Start]nemo started"
    fi

    if [ -z "`ps -eaf | grep ustatusd | grep -v grep`" ]
    then
        ubus call fonendoscope start '{"process":"ustatusd"}'
	log "[Start]ustatusd started"
    fi

    if [ -z "`ps -eaf | grep bw_ookla | grep -v grep`" ]
    then
        ubus call fonendoscope start '{"process":"bw_ookla"}'
	log "[Start]bw_ookla started"
    fi

    start_ethmond_process
    start_dhcpmon_process
}

validate_url()
{
    mode=`echo "$1" | cut -d':' -f1`
    if [ $mode == "http" -o $mode == "https" ]
    then
        log "Mode: $mode" 
    else
        log "provide full url with port"
        exit 1
    fi
}

start_L1_processes()
{
    validate_url $L1url

    mqtt_mode=`echo "$L1url" | cut -d':' -f1`
    mqtt_server=`echo "$L1url" | cut -d'/' -f3 | cut -d':' -f1`
    mqtt_port=`echo "$L1url" | cut -d':' -f3 | cut -d'/' -f1`

    if [ -z "$mqtt_port" ]
    then
        if [ "$mqtt_mode" == "http" ]
        then
            mqtt_port=80
        else
            mqtt_port=443
        fi
    fi

    uci set plasmodium.mqtt.host=$mqtt_server
    uci set plasmodium.mqtt.port=$mqtt_port
    uci set plasmodium.mqtt.client_id=$L1username
    uci set plasmodium.user.username=$L1username
    uci set plasmodium.user.password=$L1password
    uci commit plasmodium
    start_fonendoscope_child_processes   
}

restart_L1_processes()
{
    mqtt_server=`echo "$L1url" | cut -d'/' -f3 | cut -d':' -f1`
    mqtt_port=`echo "$L1url" | cut -d':' -f3 | cut -d'/' -f1`

    if [ -z "$mqtt_port" ]
    then
        if [ "$mqtt_mode" == "http" ]
        then
            mqtt_port=80
        else
            mqtt_port=443
        fi
    fi

    uci set plasmodium.mqtt.host=$mqtt_server
    uci set plasmodium.mqtt.port=$mqtt_port
    uci set plasmodium.mqtt.client_id=$L1username
    uci set plasmodium.user.username=$L1username
    uci set plasmodium.user.password=$L1password
    uci commit plasmodium

    if [ -z "`ps -eaf | grep plasmodium | grep -v grep`" ]
    then
        ubus call fonendoscope start '{"process":"plasmodium"}'
    else
        ubus call fonendoscope restart '{"process":"plasmodium"}'
    fi

    if [ -z "`ps -eaf | grep wifimon | grep -v grep`" ]
    then
        ubus call fonendoscope start '{"process":"wifimon"}'
    else
        ubus call fonendoscope restart '{"process":"wifimon"}'
    fi

    if [ -z "`ps -eaf | grep ustatusd | grep -v grep`" ]
    then
        ubus call fonendoscope start '{"process":"ustatusd"}'
    else
        ubus call fonendoscope restart '{"process":"ustatusd"}'
    fi
    
    if [ -z "`ps -eaf | grep ethmond | grep -v grep`" ]
    then
	start_ethmond_process
    else
        ubus call fonendoscope stop '{"process":"ethmond"}'
	start_ethmond_process
    fi
        
    if [ -z "`ps -eaf | grep dhcpmon | grep -v grep`" ]
    then
	start_dhcpmon_process
    else
        ubus call fonendoscope stop '{"process":"dhcpmon"}'
	start_dhcpmon_process
    fi
}

start_L2_processes()
{
    validate_url $L2url
    apcloud_mode=`echo "$L2url" | cut -d':' -f1`
    apcloud_server=`echo "$L2url" | cut -d'/' -f3 | cut -d':' -f1`
    apcloud_port=`echo "$L2url" | cut -d':' -f3 | cut -d'/' -f1`

    if [ -z "$apcloud_port" ]
    then
        if [ "$apcloud_mode" == "http" ]
        then
            apcloud_port=80
        else
            apcloud_port=443
        fi
    fi

    uci set apcloud.main.server=$apcloud_server
    uci set apcloud.main.port=$apcloud_port
    uci set apcloud.main.username=$L2username
    uci set apcloud.main.password=$L2password
    uci commit apcloud

    [ -f /tmp/.ap_acs_triggered.txt ] && rm -rf /tmp/.ap_acs_triggered.txt
    #$APCLOUD_WATCHDOG &
    #$APCLOUD &
    ubus call fonendoscope start '{"process":"apcloud"}'
    if [ -z "`ps -eaf | grep backhaul-activity-detection | grep -v grep`" ]
    then
        ubus call fonendoscope start '{"process":"bhactivity"}'
    fi
    $MPSTAT_APCLOUD &
}

stop_processes()
{
    if [ $1 == 1 ]
    then
        ubus call fonendoscope stop '{"process":"rpcd"}'
        ubus call fonendoscope stop '{"process":"boardd"}'
        ubus call fonendoscope stop '{"process":"plasmodium"}'
        ubus call fonendoscope stop '{"process":"wifimon"}'
        ubus call fonendoscope stop '{"process":"nemo"}'
        ubus call fonendoscope stop '{"process":"ustatusd"}'
        ubus call fonendoscope stop '{"process":"bw_ookla"}'
	ubus call fonendoscope stop '{"process":"ethmond"}'
	ubus call fonendoscope stop '{"process":"dhcpmon"}'
    else
        ubus call fonendoscope stop '{"process":"apcloud"}'
	ubus call fonendoscope stop '{"process":"bhactivity"}'
	killall -9 apcloud_mpstat.sh
    fi
}

restart_extender_process()
{
    sleep 5
    ubus call fonendoscope restart '{"process":"plasmodium"}'
    ubus call fonendoscope restart '{"process":"wifimon"}'
    ubus call fonendoscope restart '{"process":"ustatusd"}'
}

stop_all_processes()
{
    killall fonendoscope
}

if [ $# -gt 2 ]
then
    if [ $# -lt 8 ]
    then 
        echo "arguments provided to script are insufficient"
        print_help
    else
        while getopts 'o:l:u:p:m:q:t:h' c
        do
            case $c in
                o)
                    option=$OPTARG
                    if [ "$OPTARG" == "-l" -o "$OPTARG" == "-u" -o "$OPTARG" == "-p" -o "$OPTARG" == "-m" -o "$OPTARG" == "-q" -o "$OPTARG" == "-t" -o "$OPTARG" == "-h" ]
                    then
                        log "option is NULL"
                        OPTIND=$OPTIND-1
                    else
                        log "option=$OPTARG"
                    fi
                    ;;
                l)
                    L1url=$OPTARG
                    if [ "$OPTARG" == "-o" -o "$OPTARG" == "-u" -o "$OPTARG" == "-p" -o "$OPTARG" == "-m" -o "$OPTARG" == "-q" -o "$OPTARG" == "-t" -o "$OPTARG" == "-h" ]
                    then
                        log "L1url is NULL"
                        OPTIND=$OPTIND-1
                    else
                        log "L1url=$OPTARG"
                    fi
                    ;;
                u)
                    L1username=$OPTARG
                    if [ "$OPTARG" == "-o" -o "$OPTARG" == "-l" -o "$OPTARG" == "-p" -o "$OPTARG" == "-m" -o "$OPTARG" == "-q" -o "$OPTARG" == "-t" -o "$OPTARG" == "-h" ]
                    then
                        log "L1username is NULL"
                        OPTIND=$OPTIND-1
                    fi
                    ;;
                p)
                    L1password=$OPTARG
                    if [ "$OPTARG" == "-o" -o "$OPTARG" == "-u" -o "$OPTARG" == "-l" -o "$OPTARG" == "-m" -o "$OPTARG" == "-q" -o "$OPTARG" == "-t" -o "$OPTARG" == "-h" ]
                    then
                        log "L1password is NULL"
                        OPTIND=$OPTIND-1
                    fi
                    ;;
                m)
                    L2url=$OPTARG
                    if [ "$OPTARG" == "-o" -o "$OPTARG" == "-u" -o "$OPTARG" == "-p" -o "$OPTARG" == "-l" -o "$OPTARG" == "-q" -o "$OPTARG" == "-t" -o "$OPTARG" == "-h" ]
                    then
                        log "L2url is NULL"
                        OPTIND=$OPTIND-1
                    else
                        log "L2url=$OPTARG"
                    fi
                    ;;
                q)
                    L2username=$OPTARG
                    if [ "$OPTARG" == "-o" -o "$OPTARG" == "-u" -o "$OPTARG" == "-p" -o "$OPTARG" == "-m" -o "$OPTARG" == "-l" -o "$OPTARG" == "-t" -o "$OPTARG" == "-h" ]
                    then
                        log "L2username is NULL"
                        OPTIND=$OPTIND-1
                    fi
                    ;;
                t)
                    L2password=$OPTARG
                    if [ "$OPTARG" == "-o" -o "$OPTARG" == "-u" -o "$OPTARG" == "-p" -o "$OPTARG" == "-m" -o "$OPTARG" == "-q" -o "$OPTARG" == "-l" -o "$OPTARG" == "-h" ]
                    then
                        log "L2password is NULL"
                        OPTIND=$OPTIND-1
                    fi
                    ;;
                h)
                    print_help;;
                *)
                    exit 1
                    ;;
            esac
        done

        if [ "$option" == "Start_L1" ]
        then
            log "Starting L1 processes"
            start_common_processes
            start_L1_processes
        elif [ "$option" == "Start_L2" ]
        then
            log "Starting L2 processes"
            start_common_processes
            start_L2_processes
        elif [ "$option" == "Restart_L1" ]
        then 
            log "Restart L1 processes"
            start_common_processes
            restart_L1_processes
        elif [ "$option" == "Restart_L2" ]
        then
            log "Restart L2 processes"
            stop_processes 2
            start_common_processes
            start_L2_processes
        else
            log "Invalid first argument to script\n"
            print_help
        fi
    fi
else
    if [ "$2" == "Stop_L1" ]
    then
        stop_processes 1
    elif [ "$2" == "Stop_L2" ]
    then
        stop_processes 2
    elif [ "$2" == "Stop_All" ]
    then
        stop_all_processes
    elif [ "$2" == "Restart_EXTP" ]
    then
        restart_extender_process
    else
        echo "Invalid arguments to script"
        print_help
    fi
fi

