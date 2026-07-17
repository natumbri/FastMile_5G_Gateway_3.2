#!/bin/bash
#This script collects the information before reboot

###################Main#######################
if [ ! -f /bin/common_proc.sh ];then
  echo "Failure: /bin/common_proc.sh does not exist,exit!"
  exit 1
else
  . /bin/common_proc.sh
fi

fct_get_json ${CONFIG} ".SysParams.AllInOne" AllInOne
fct_get_json ${CONFIG} ".DiagMgntParams.AutoReboot" AutoReboot
if [ "${AllInOne}" = "true" ];then
  collect_info.sh MODEM
else
  collect_info.sh CONTROLLER
fi

if [ "true" = ${AutoReboot} ] ;then
	echo "PostActionScript"	 >${REBOOTFILE} && chmod 600 ${REBOOTFILE}
  exit 1
else
  exit 0
fi

