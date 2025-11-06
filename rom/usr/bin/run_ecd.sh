#!/bin/sh
#
# This script sets up a bunch of environment variables that the Technicolor
# EasyMesh stack needs. Please remove variables from this script when better
# methods for obtaining this information is implemented.
#
# These variables can be overridden by setting new values in $PWD/ecd.conf
#
# Once the environment variables are set, it runs /usr/bin/ecd

CONF_FILE="$HOME/ecd.conf"

# ecd variables
ECD_LOG_SINK=syslog
#ECD_LOG_SINK=stdout
#ECD_LOG_LEVEL=debug
ECD_LOG_LEVEL=info
ECD_EXTRA_OPTIONS=

# if file is not exist, do next, if not , wait and check
if [ -e /configs/em_no_auto_startup_flag ] ; then
    exit 0
fi

if [ -e ${CONF_FILE} ] ; then
  . ${CONF_FILE}
fi

# exec ECD to save memory
exec /usr/bin/ecd --log-path=$ECD_LOG_SINK --log-level=$ECD_LOG_LEVEL $ECD_EXTRA_OPTIONS
