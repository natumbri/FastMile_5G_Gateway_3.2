#!/bin/bash
echo "start_voip.sh: Start voip"
killall -9 voip 
mkdir -p /configs/alcatel/config
cp /usr/etc/alcatel/config/cvp_ipc /configs/alcatel/config
cp /usr/etc/alcatel/config/vd_cfg_ipc /configs/alcatel/config
cp /usr/etc/alcatel/config/vd_vm_ipc /configs/alcatel/config
cp /usr/etc/alcatel/config/vpp /configs/alcatel/config
cp /usr/etc/alcatel/config/vpp_event /configs/alcatel/config
cp /usr/etc/alcatel/config/alarm /configs/alcatel/config
cp /usr/etc/alcatel/config/trc_dbg /configs/alcatel/config
cp /usr/etc/alcatel/config/default_voip.txt /configs/alcatel/config
cp /usr/etc/alcatel/config/ont_generic.txt /configs/alcatel/config
cp /usr/etc/alcatel/config/client_specific.txt /configs/alcatel/config
cp /usr/etc/alcatel/config/subscriber_data.txt /configs/alcatel/config
cp /usr/etc/alcatel/config/voip_generic.txt /configs/alcatel/config
cp /usr/etc/alcatel/config/hardware_specific.txt /configs/alcatel/config
cp /usr/etc/alcatel/config/DefaultVoIPConfig.xml /configs/alcatel/config
cp /usr/etc/alcatel/config/precfg/ftpprofile_bcm240.xml /configs/alcatel/config/ftpprofile.xml

/usr/bin/voip&
