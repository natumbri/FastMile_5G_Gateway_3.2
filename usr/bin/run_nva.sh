#!/bin/sh
#
# This script sets up a bunch of environment variables that the Technicolor
# EasyMesh stack needs. See run_ecd.sh for the full list. Please remove
# variables from this script when better methods for obtaining this
# information are implemented.
#
# These variables can be overridden by setting new values in $HOME/nva.conf
#
# Once the environment variables are set, it runs /usr/bin/nva

CONF_FILE="$HOME/nva.conf"

# -- Referenced and must be set
export MAP_1905_LOG_LEVEL=6
export MAP_AGENT_LOG_LEVEL=6
export MAP_LIB_LOG_LEVEL=6
export MAP_CONTROLLER_LOG_LEVEL=6
export MAP_VENDOR_IPC_LOG_LEVEL=6

# -- Referenced and must be set
export MAP_MODEL_NAME="PEMv1.1"
export MAP_MODEL_NUMBER=12345
export MAP_SERIAL_NUMBER="0987654321"
export MAP_MANUFACTURER_NAME="NOKIA"
export AL_ENTITY_TOPOLOGY_DISCOVERY_INTERVAL=60
export MAP_CONTROLLER_MACADDRESS=00:01:02:33:44:56

# nva variables
#NVA_LOG_SINK=stdout
NVA_LOG_SINK=null
NVA_LOG_LEVEL=info
#NVA_LOG_LEVEL=debug
NVA_EXTRA_OPTIONS=

# if file is not exist, do next, if not , wait and check
if [ -e /configs/em_no_auto_startup_flag ] ; then
    exit 0
fi


if [ -e ${CONF_FILE} ] ; then
  . ${CONF_FILE}
fi

# Exec NVA to save memory
exec /usr/bin/nva --log-path=$NVA_LOG_SINK --log-level=$NVA_LOG_LEVEL $NVA_EXTRA_OPTIONS
