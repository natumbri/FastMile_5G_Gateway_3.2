#!/bin/sh

start_agent()
{
    LOG_FILE="/tmp/localrrm_agent_startup.log"
    RRM_NO_AUTO_STARTUP_FLAG="/configs/em_no_auto_startup_flag"
    PROC_DEP=nva

    if [ -e ${RRM_NO_AUTO_STARTUP_FLAG} ] ; then
        return
    fi

    sleep 4

    echo ${PROC_DEP}" is ready, ai-agent start at " >> ${LOG_FILE} &&
    uptime >> ${LOG_FILE} &&

    exec /usr/bin/ai-agent

    return
}

start_agent

exit 0
