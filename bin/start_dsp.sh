#!/bin/bash

fct_prepare_settings()
{
	echo write_reg,0xa4c,0x81200908 > /sys/kernel/debug/mtksocaudio
	amixer -c 0 cset name="ETDM_PB_CH1 DL1_CH1" 1
	amixer -c 0 cset name="ETDM_PB_CH1 DL1_CH2" 1
	amixer -c 0 cset name="ETDM_HD_Mux" "Low_Jitter"
	amixer -c 0 cset name="ETDM_PCM1_MUX" "PCM"
	amixer -c 0 cset name="UL1_CH1 ETDM_CAP_CH1" 1
	amixer -c 0 cset name="UL1_CH2 ETDM_CAP_CH1" 1
	amixer -c 0 cset name="ETDM_HD_Mux" "Low_Jitter"
	amixer -c 0 cset name="ETDM_PCM0_MUX" "PCM"
	[ ! -d /var/tmp/osal ] && mkdir -p /var/tmp/osal
}
########main###############
logger "start_dsp.sh: Start dsp ($@)"
killall -9 ve_vtsp_main &>/dev/null
fct_prepare_settings
exec /usr/bin/ve_vtsp_main 1 1 $@
