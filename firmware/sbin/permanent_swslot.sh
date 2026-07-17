#!/bin/sh
#. /lib/functions.sh
. /lib/upgrade/bootctrl.sh
. /lib/upgrade/platform.sh

permanent_change_slot_info
nand_update_2nd_preload
return 0