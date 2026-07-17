#!/bin/sh
MAXFILES="5"
TMP_CVP_FILE="/tmp/cvp.log"
LOGS_CVP_FILE="/logs/voip/cvp.log"
LOGS_PATH="/logs"
LOGS_VOIP_PATH="/logs/voip"
if [[ -e "$TMP_CVP_FILE.1" ]]
    then
        let logs_avaliable_size=`df -m | grep "$LOGS_PATH" | awk '{print $4}'`
        if [ ! -d "$LOGS_VOIP_PATH" ]; then
            mkdir "$LOGS_VOIP_PATH"  
        fi
        let MAXFILES--
        for i in `seq $MAXFILES -1 1` ; do
          if [ -e "$LOGS_CVP_FILE.$i.tar.gz" ]; then
              if [ $logs_avaliable_size -gt 1 ]; then 
                   f=$i; let f++
                   mv -f $LOGS_CVP_FILE.$i.tar.gz $LOGS_CVP_FILE.$f.tar.gz
              else
                   f=$i; let f++
                   if [ -e "$LOGS_CVP_FILE.$f.tar.gz" ]; then
                      mv -f $LOGS_CVP_FILE.$i.tar.gz $LOGS_CVP_FILE.$f.tar.gz
                   fi        
              fi
          fi
       done
       tar czvf $LOGS_CVP_FILE.1.tar.gz $TMP_CVP_FILE.1
fi

