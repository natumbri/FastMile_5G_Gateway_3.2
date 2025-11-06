#!/bin/bash
OAM_PIPE=/tmp/oam.p
exec 1>>${OAM_PIPE} 2>&1
exec  /usr/bin/cfgmgr 