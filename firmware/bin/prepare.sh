#!/bin/bash
#This script makes preparations for process startup

LOGFILE=/tmp/init_script.log
IPVERSION=6
BOOTSEQ=/configs/BOOTSEQ

##############################Main##############################
exec 1>>${LOGFILE} 2>&1
if [ ! -f /bin/common_proc.sh ];then
  echo "Failure: /bin/common_proc.sh does not exist,exit!"
  exit 1
else
  . /bin/common_proc.sh
fi

#fct_check_pcd_shmem

fct_get_json ${CONFIG} ".SysParams.AllInOne" AllInOne

fct_check_controller_serial_port
[ "${AllInOne}" = "true" ] && fct_check_controller_usb_port


fct_check_partition_mountpoint /configs
fct_check_partition_mountpoint /log
fct_check_partition_mountpoint /swr

[ -x  /bin/init.sh ] &&  /bin/init.sh CONTROLLER

[ -d /user_data ] && {
    [ ! -d /user_data/modemlog ] && {
    	rm -rf /user_data/modemlog  &>/dev/null
    	mkdir -p /user_data/modemlog
    	chmod 700 /user_data/modemlog 
    }
}

type remount_file.sh &>/dev/null
[ $? -eq 0 ] && remount_file.sh

fct_enable_remote_preconfig


if [ "${AllInOne}" = "true" ] ;then
#  mount -o remount,rw /
  IPVERSION=4
else
  fct_check_controller_file_integrity
fi

#fct_check_sshd_config

fct_create_sysconfig_shared_memory
# [ "${AllInOne}" = "true" ] && fct_create_modem_log_memory_disk
[ "${AllInOne}" = "false" ] && fct_create_local_sshfs_directory CONTROLLER
fct_update_log4c_conf
fct_customize_log4c_conf
fct_check_rsyslog_filter

fct_generate_communication_key
fct_check_kernel_module
fct_create_swr_dir CONTROLLER 
[ "${AllInOne}" = "true" ] && fct_create_swr_dir MODEM 
[ "${AllInOne}" = "false" ] && fct_check_pcie_device
fct_check_loopback_itf CONTROLLER CPLOIP CPLOITF
fct_check_control_plane_itf CONTROLLER ${IPVERSION} CPIP CPITF
[ "${AllInOne}" = "false" ] && fct_check_route CONTROLLER ${CPITF}
#fct_prepare_mqtt_config ${CPIP} ${CPITF} ${IPVERSION}
fct_prepare_mqtt_config ${CPLOIP} ${CPLOITF} 4
[ "${AllInOne}" = "false" ] && {
  #fct_prepare_sshd_config ${CPIP} ${CPITF} ${IPVERSION} CONTROLLER
  
  fct_prepare_sshd_config ${CPLOIP} ${CPLOITF} 4
  fct_prepare_ntpserver_config ${CPITF}
  fct_open_sdx_dpm_port ${CPITF}
  [ ! -s /bin/modem ]&& {
     echo "ssh fe80::200:ff:fe00:1%rmnet_mhi_sw0" >/bin/modem
     chmod 700 /bin/modem
  }
#  fct_check_ecm_ko
#  fct_check_ko ecm_ovs
}
[ "${AllInOne}" = "true" ] && {
	fct_prepare_sshd_config_for_allinone 
  fct_prepare_dbus_config ipv4 ${CPLOIP}
  #if [ ${IPVERSION} -eq 4 ];then
  #  fct_prepare_dbus_config ipv4 ${CPIP}
  #else
  #  fct_prepare_dbus_config ipv6 "${CPIP}%${CPITF}"
  #fi
}

#Skip web server ip binding,rules set in iptables.
#fct_update_web_config

#fct_remount_controller_files

fct_update_common_kernel_parameter
[ "${AllInOne}" = "false" ] && fct_performance_tunning

fct_init_firewall

fct_check_operator_qr_code
fct_check_help_screen_picture

fct_check_compress_trace_file
fct_check_data_migration_library
fct_check_data_migration_config


#fct_check_file_integrity
fct_prepare_cert_link
fct_update_file_mode

if [ "${AllInOne}" = "false" ] && [ -f ${BOOTSEQ} ];then
	scp ${BOOTSEQ} [fe80::200:ff:fe00:1%rmnet_mhi_sw0]:/tmp/
fi

touch /tmp/prepare_done
chmod 600 /tmp/prepare_done

#fct_check_pcd_shmem

exit 0