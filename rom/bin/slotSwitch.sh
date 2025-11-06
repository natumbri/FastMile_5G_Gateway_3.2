#!/bin/bash
mount -o remount rw /

formatIsCorrect="FALSE"

if [[ "" = "$1" ]] || [[ "" = "$2" ]] || [[ 1 != "$1" ]] || [[ 1 > "$2" ]] || [[ 2 < "$2" ]]; then
    formatIsCorrect="FALSE"
else
    formatIsCorrect="TRUE"
fi

if [[ "FALSE" = $formatIsCorrect ]] ;then
    echo "********************************************************************************"
    echo "*  Wrong input parameter for command slotSwitch.sh!                            *"
    echo "*                                                                              *"
    echo "*  Please use correct command format: slotSwitch.sh logicalSlotId simType      *"
    echo "*  logicalSlotId should be 1; simType should be 1:USIM or 2:eSIM               *"
    echo "********************************************************************************"
    exit
else
    slotSwitch $1 $2 >/dev/null;cat /tmp/slotSwitchOutput.log
fi
