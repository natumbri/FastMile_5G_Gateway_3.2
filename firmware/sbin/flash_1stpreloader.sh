#!/bin/sh

. /lib/upgrade/bootctrl.sh
. /lib/upgrade/platform.sh

#/*check if 1st flash preloader is null, if yes, flash 1st preloader. the case is for swm step into activating again
#  only form MTK Nand.*/

echo "flash_1stpreloader:>> enter"

flashtype=$(get_flash_type)
if [ $flashtype != "nand" ]; then
	echo "flash_1stpreloader: << not NAND flash, leave"
	exit 0
fi

check_1stpreloader_is_null
ret=$?
if [ $ret -ne 0 ]; then
	echo "flash_1stpreloader: <<1st preloader is not NULL, leave"
	exit 0
fi

check_preload_is_upgrade
ret=$?
if [ $ret -ne 0 ]; then
	echo "flash_1stpreloader: << preloader is not upgrade during software upgrade, needn't recover leave"
	exit 0
fi

get_resvimg_flash_1stpreload
ret=$?
if [ $ret -ne 0 ];then
	echo "flash_1stpreloader: << get_resvimg_flash_1stpreload failed[$ret]"
	exit 5
fi
echo "flash_1stpreloader:<< complete,leave"
