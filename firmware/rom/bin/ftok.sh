#!/bin/bash
    #P1:pathname 
    #P2: projid
    
    pathname=$1
    proj_id=$2
    key=0
#    str_st_ino=`stat --format='%i' "${pathname}" 2>/dev/null`;
#    str_st_dev=`stat --format='%d' "${pathname}" 2>/dev/null`;
    str_st_ino=`stat -c '%i' "${pathname}" 2>/dev/null`;
    str_st_dev=`stat -c '%d' "${pathname}" 2>/dev/null`;
    if [ "x${str_st_ino}" = "x" -o "x${str_st_dev}" = "x" ] ; then
        exit 1
    fi

    let st_ino=${str_st_ino}
    let st_dev=${str_st_dev}

    let key1=${st_ino}\&16#FFFF
    let key2=${st_dev}\&16#FF
    let key2=${key2}\<\<16
    let key3=${proj_id}\&16#FF
    let key3=${key3}\<\<24
    let key=${key1}\|${key2}
    let key=${key}\|${key3}
    printf %x $key
