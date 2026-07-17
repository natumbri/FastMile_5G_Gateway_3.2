#!/bin/sh
#. /lib/functions.sh
. /lib/upgrade/bootctrl.sh
. /lib/upgrade/platform.sh

get_and_set_slot_info
check_run_activate_script
return 0
