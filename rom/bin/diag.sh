#!/bin/bash
# Para 1: Test config
# Para 2: CONTROLLER|MODEM|ALLINONE
# Sample:
#	 ./diag.sh diag.json
#	 RUN_FEATURE=WiFi3 ./diag.sh diag.json
#	 RUN_TC=wifi_tc5 ./diag.sh diag.json
#	 RUN_FEATURE =WiFi3 RUN_TC=wifi_tc5 ./diag.sh diag.json
#    EXIT_ON_ERROR=1 ./diag.sh diag.json


. /bin/diag_action.sh
[ -f /bin/diag_addon_action.sh ] && . /bin/diag_addon_action.sh

#DEBUG=0
TOTALFEATURENBR=0
TOTALCASENBR=0
TOTALSUCCESSCASENBR=0
TOTALFAILEDCASENBR=0
TOTALSKIPPEDCASENBR=0
SUCCESSFEATURENBR=0
FAILEDFEATURENBR=0
SKIPPEDFEATURENBR=0
SKIPTCLISTFILE=./skip_tclist
#EXIT_ON_ERROR=0

fct_display()
{
	#P1:OK|FAIL
	#P2:String
	if [ "$1" = "OK" ];then
	  if [ "R$COLOR" = "R" ];then
		  echo -e  "\033[1;32m$2\033[0m"
		else
		  echo -e  "$2"
		fi
  elif  [ "$1" = "FAIL" ];then
    if [ "R$COLOR" = "R" ];then
      echo -e  "\033[1;31m$2\033[0m"
    else
      echo -e  "$2"
    fi
	else
	  if [ "R$COLOR" = "R" ];then
		  echo -e  "\033[1;34m$2\033[0m"
		else
		  echo -e  "$2"
		fi
	fi
}
fct_echo()
{
  #P1: debug (option)
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}

fct_get_json_list()
{
  #P1: config file
  #P2: path of array
  #P3 (option): key in array element
	local nbr i
	nbr=$(cat $1 |jq ''$2'|length')
	if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
	  for (( i = 0 ; i < $nbr ; i ++ ))
	  do
	    if [ $# -eq 3 ];then
	      cat $1 |jq ''$2'['$i'].'$3''|sed 's/"//g'
	    else
	      cat $1 |jq ''$2'['$i']'|sed 's/"//g'
	    fi
	  done
	fi
}
fct_show_feature()
{
  #P1: feature name
  fct_echo_log "--------------------------------------------------------"
  fct_echo_log "                   Feature: $1                           "
  fct_echo_log "--------------------------------------------------------"

}
fct_show_test()
{
  #P1: Test config
  printf "%-15s " "${CATEGORY}"  
  printf "%-30s " "${TestFeature}"  
  printf "%-40s " "${TestName}" 
#  printf "%-30s " "Result" 

  fct_echo_log "************************************************"
  fct_echo_log "Test Config: ${TestName}"
  fct_echo_log "$1"

}
fct_run_script()
{
  #P1: script
  fct_echo_log "Run script : $1" 
  "$1" &>>${TESTLOG}
}
fct_pack_log_file()
{
  sed -n '/: Test Config: '${TestName}'$/,$p'  ${TESTLOG} 2>/dev/null >${FAILEDTCLOGDIR}/${TestName}.log
}
fct_collect_app_log()
{
  tar -czf ${FAILEDTCLOGDIR}/${TestName}.tar.gz /log/rmem &>/dev/null
}
fct_tc_failure()
{
   #P1: info to log
   if [ $# -ne 0 ];then
     fct_echo_log "$1"
   fi
   fct_display FAIL "Fail"
   fct_echo_log "************************************************" && fct_echo_log ""
}

fct_run_one_action()
{
  #P1: action json definition
  local ActionType rc
  fct_echo_log "$1"

  ActionType=$(echo "$1" |jq '.ActionType'|sed 's/"//g')
#  printf "%-30s:" "ActionType"
  if [ "R$ActionType" != "R" ] && [ "$ActionType" != "null" ];then
    fct_${ActionType} "$1" &>>${TESTLOG}
    rc=$?
  else
      fct_echo_log "Failure: ActionType is not defined!"
      return 1
  fi
  return $rc
}

fct_run_tc()
{
  fct_run_one_action "$TestConfiguration"
  if [ $? -eq 0 ];then
    fct_display OK "Pass"
  else
    fct_tc_failure
  fi
}
fct_run_test()
{
  #P1: test testname list of one feature
  local i testnbr Test  j
  testnbr=$(echo "$1" |jq '.|length')
  if [ "R$testnbr" != "R" ] && [ "$testnbr" != "null" ];then
    for (( i = 0 ; i < $testnbr ; i ++ ))
    do
        TestName=$(echo "$1" |jq '.['$i'].TestName'|sed 's/"//g')
        if [ "R${RUN_TC}" != "R" ];then
            [ "${RUN_TC}" != "${TestName}" ] && {
                continue
            }
        fi

        #Show test config
        Test=$(echo "$1" |jq '.['$i']')
        
        fct_show_test "$Test"
        
        TestConfiguration=$(echo "$1" |jq '.['$i'].TestConfiguration')
        if [ "R$TestConfiguration" != "R" ] && [ "$TestConfiguration" != "null" ];then
                 fct_run_tc "${TestConfiguration}"
        else
            #No TestConfiguration defined
            fct_tc_failure "Failure: No TestConfiguration defined!"
            continue
        fi
    done
  fi
  
}
fct_run_feature_test_list()
{
  #P1:CONFIG file
  local i featurecasenbr featurecasenbr   FeatureTestList
  TOTALFEATURENBR=$(echo  "$1" |jq '.TestList|length')
  if [ "R$TOTALFEATURENBR" != "R" ] && [ "$TOTALFEATURENBR" != "null" ];then
    for (( i = 0 ; i < $TOTALFEATURENBR ; i ++ ))
    do
        TestFeature=$(echo  "$1" |jq '.TestList['$i'].TestFeature'|sed 's/"//g')
        if [ "R${RUN_FEATURE}" != "R" ];then
            [ "${RUN_FEATURE}" != "${TestFeature}" ] && {
                continue
            }
        fi
        
        fct_show_feature "$TestFeature"
        
        FeatureTestList=$(echo  "$1" |jq '.TestList['$i'].FeatureTestList')
        fct_run_test "${FeatureTestList}"
        
    done
  fi

}

fct_diag_exit()
{
    rm -rf /tmp/diag_$$.json
    exit $1
}
###############main########################
fct_diag_test()
{
  if [ $# -ne 2 ];then
    echo "Usage : $0 config CONTROLLER|MODEM|ALLINONE"
    exit 1
  fi
  START_TIME=$(date +%s)
  FORMAT_START_TIME=$(date '+%Y-%m-%d %H:%M:%S')
  
  rm -rf ${TESTLOG}
  
  [ ! -d ${FAILEDTCLOGDIR} ]&& mkdir -p ${FAILEDTCLOGDIR}
  rm -rf ${FAILEDTCLOGDIR}/*
  
  fct_check_json_file $1
  [ $? -ne 0 ] && exit 1
  
  cat $1 |jq '."'$2'"' >/tmp/diag_$$.json
  if [ ! -s /tmp/diag_$$.json ];then
    fct_diag_exit 1
  fi
  printf "%-15s " "Category"  
  printf "%-30s " "Feature"  
  printf "%-40s " "Test" 
  printf "%-30s \n" "Result" 
  
  CATEGORY=Common
  final_json=$(cat /tmp/diag_$$.json|jq .Common)
  fct_run_feature_test_list "${final_json}"
  
#  PRODUCT=$(ri_host get Product|awk '{print $2}')
  if [ ! -f /etc/SWVersion ] ;then
    echo "Failure: /etc/SWVersion does not exist, exit!"
    exit 1
  fi
  PRODUCT=$(cat  /etc/SWVersion |awk -F_ '{print $1}')
  CATEGORY=${PRODUCT}
  final_json=$(cat /tmp/diag_$$.json|jq '."'${PRODUCT}'"')
  fct_run_feature_test_list "${final_json}"
  
  echo
  echo "Please check ${TESTLOG} for failure report!"
  fct_diag_exit 0
}  

