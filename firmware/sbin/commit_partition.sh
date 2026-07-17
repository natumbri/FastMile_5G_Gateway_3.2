#!/bin/sh
. /lib/upgrade/bootctrl.sh
. /lib/upgrade/platform.sh
. /lib/functions.sh
check_clear_swm_env 2
nand_update_2nd_preload
return 0
