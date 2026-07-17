#!/bin/sh

start_controller()
{
    LOG_FILE="/tmp/localrrm_controller_startup.log"
    RRM_NO_AUTO_STARTUP_FLAG="/configs/em_no_auto_startup_flag"
    PROC_DEP=ecd

    if [ -e ${RRM_NO_AUTO_STARTUP_FLAG} ] ; then
        return
    fi

    sleep 4    

    echo ${PROC_DEP}" is ready, ai_controller start at " >> ${LOG_FILE} &&
    uptime >> ${LOG_FILE} &&

    exec /usr/bin/ai_controller 

    return
   
}

enable_controller()
{
    PROC_DEP=ai_controller
    RRM_AUTO_ENABLE_FLAG="/configs/localrrm_auto_enable_flag"

    if [ ! -e ${RRM_AUTO_ENABLE_FLAG} ] ; then
        return
    fi

    while [ `ps auxw | grep ${PROC_DEP} | grep -v grep | wc -l` -le 0 ] ; do
	#while [ `ps | grep ${PROC_DEP} | grep -v grep | wc -l` -le 0 ] ; do
        sleep 3 ;
    done && sleep 15 &&
    aci enable &

    return
}

start_controller 

exit 0
