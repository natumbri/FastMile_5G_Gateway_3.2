#!/bin/bash
mount -o remount rw /

command="ADER"
formatIsCorrect="FALSE"

result=$(echo $command | grep "$1")

if [[ "" = "$1" ]] ; then
    formatIsCorrect="FALSE"
elif [[ "L" = "$1" ]];then
    formatIsCorrect="TRUE"
else
    if [[ "" = "$result" ]];then
        formatIsCorrect="FALSE"
    elif [[ "" = "$2" ]];then
        formatIsCorrect="FALSE"
    else
        formatIsCorrect="TRUE"
    fi
fi

if [[ "FALSE" = $formatIsCorrect ]] ;then
    echo "   Wrong input parameter for command profileOperation.sh!                       "
    echo "                                                                                "
    echo "********************************************************************************"
    echo "*  Please use correct command format:                                          *"
    echo "*  profileOperation.sh A 'ACCode': download+install+enable profile with ACCode *"
    echo "*  profileOperation.sh D 'ICCID' : disable profile through ICCID               *"
    echo "*  profileOperation.sh E 'ICCID' : enable profile through ICCID                *"
    echo "*  profileOperation.sh L         : list profiles info                          *"
    echo "*  profileOperation.sh R 'ICCID' : delete profile through ICCID                *"
    echo "********************************************************************************"
    exit
else
    case $1 in
        A) echo " "
           echo "Install profile is ongoing, please wait ... ..."
           echo " "
        ;;
        D) echo " "
           echo "Disable profile is ongoing, please wait ... ..."
           echo " "
        ;;
        E) echo " "
           echo "Enable profile is ongoing, please wait ... ..."
           echo " "
        ;;
        L) echo " "
           echo "Listing profile is ongoing, please wait ... ..."
           echo " "
        ;;
        R) echo " "
           echo "Delete profile is ongoing, please wait ... ..."
           echo " "
        ;;
    esac

profileOperation $1 $2 >>/dev/null 2>&1
echo        "*******************************************************************"

case $1 in
    A) echo "*                      InstallProfileResult                       *"
    ;;
    D) echo "*                      DisableProfileResult                       *"
    ;;
    E) echo "*                       EnableProfileResult                       *"
    ;;
    L) echo "*                        ListProfileResult                        *"
    ;;
    R) echo "*                       DeleteProfileResult                       *"
    ;;
    esac

echo        "*******************************************************************"
cat /tmp/profileOperationOutput.log

if [[ 'L' != $1 ]]; then
    #send potential pending notification
    profileOperation N >>/dev/null 2>&1
    cat /tmp/profileOperationOutput.log
fi
fi
