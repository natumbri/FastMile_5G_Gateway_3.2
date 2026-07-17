#!/bin/bash
mount -o remount rw /
profileOperation G>/dev/null 2>&1
echo "*******************************************************************"
echo "*                            GetEIDResult                         *"
echo "*******************************************************************"
cat /tmp/profileOperationOutput.log
