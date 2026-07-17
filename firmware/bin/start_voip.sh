#!/bin/bash

fct_check_and_create_sw_link()
{
  #P1: target file
  #P2: sw link
  
  if [ -h $2 ];then
    local target=$(readlink $2)
    if [ "${target}" != "$1" ];then
    	echo "Info: Create softlink $2 to $1"
      rm -f $2 
      ln -s $1 $2 
    fi
  else
    rm -f $2 &>/dev/null
    echo "Info: Create softlink $2 to $1"
    ln -s $1 $2 
  fi
}
########main###############
logger "start_voip.sh: Start voip ($@)"
killall -9 voip &>/dev/null
[ ! -d /configs/alcatel ] && mkdir -p /configs/alcatel
fct_check_and_create_sw_link /usr/etc/alcatel/config /configs/alcatel/config
exec /usr/bin/voip $@
