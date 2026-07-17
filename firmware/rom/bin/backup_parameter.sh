#!/bin/bash
#This tool is used to backup data objects according to input file.
#P1: Input json file
#P2: Output json file

fct_print_usage()
{
  echo "Usage: $0 Input_file Output_file"
  exit 1
}

fct_check_json_file()
{
  #P1: json file
  if [ ! -f $1 ];then
    echo "Failure : $1 does not exist,exit!"
    exit 1
  fi
  
  cat $1 |jq . &>/dev/null
  if [ $? -ne 0 ];then
    echo  "Failure : $1 format is wrong!"
    exit 1
  fi
}
fct_BackupOneDBObject()
{
  #P1: cmd
  #P2: DataPath
  #P3: output json file 
  #P4: Data model
  #P5: parameters
  
  local value linenbr parameters i line parameter value j

  pidof cfgmgr &>/dev/null
  if [ $? -ne 0 ];then
    echo "Failure: $1 is not running"
    exit 1
  fi
  
  linenbr=$($1 -G $2 2>/dev/null |wc -l )
  if [ ${linenbr} -eq 0 ];then
      echo "Warning: Failed to get $2"
      return 0
  fi
    
  
  cat >>$3 <<EOF
    {
      "SequenceNbr": "${OUTPUT_SEQ}",
      "DataModel": "$4",
      "DataObjectOperation": "Update",
      "DataObjectPath": "$2",
      "DataObject": {
EOF

  j=0
  while read line
  do
    if [ "$line" = "}" ] ||[ "$line" = "{" ];then
      continue
    fi
    parameter=$(echo "$line"|awk -F: '{print $1}'|sed 's/"//g')
    parameter=$(echo ${parameter})
    value=$($1 -g $2${parameter} 2>/dev/null | awk -F= '{print $2}')
#    value=$(echo "$line"|awk -F: '{print $2}'|sed 's/^[[:space:]]*//g')
    if [ "${value}" != "******" ];then
      [ $j -ne 0 ] && echo "," >>$3
      j=1
#      value=$(echo ${value})
      echo -n "        \"${parameter}\": \"${value}\"" >>$3
    fi
  done <<< "$5"
  
  echo >>$3
  echo "      }" >>$3
  echo -n "    }">>$3

  OUTPUT_SEQ=$(( ${OUTPUT_SEQ} + 1 ))
  
}

fct_backup_data_object()
{
  #P1: input json file
  #P2: output json file
  local objnbr i DataModel DataObjectOperation DataObjectPath cmd
  
  fct_check_json_file $1

  objnbr=$(cat $1 |jq '.DataObjectOperationList|length')
  if [ "R${objnbr}" = "R" ] || [ "${objnbr}" = "null" ];then
    echo "Info : No data object is found in $1,exit!"
    exit 0
  fi
  
  [ -f $2 ] && rm -rf $2
  OUTPUT_SEQ=1
  for (( i = 0 ; i < ${objnbr} ; i ++ ))
  do
      [ $i -ne 0 ] && echo "," >>$2
      DataModel=$(cat $1 |jq '.DataObjectOperationList['$i'].DataModel'|sed 's/"//g')
      DataObjectOperation=$(cat $1 |jq '.DataObjectOperationList['$i'].DataObjectOperation'|sed 's/"//g')
      DataObjectPath=$(cat $1 |jq '.DataObjectOperationList['$i'].DataObjectPath'|sed 's/"//g')
      DataObject=$(cat $1 |jq '.DataObjectOperationList['$i'].DataObject')
      if [ "${DataModel}" = "TR098" ];then
        cmd=cfgcli
      elif [ "${DataModel}" = "TR181" ];then
        cmd=tr181
      else
        echo "Warning: Wrong DataModel defined for data object ($i - ${DataModel}), skip it!"
        continue
      fi
      if [ "${DataObjectOperation}" != "Update" ];then
        echo "Info: DataObjectOperation is not Update for data object ($i - ${DataObjectOperation}), skip it!"
        continue
      fi
      if [ "R${DataObjectPath}" = "R" ] || [ "${DataObjectPath}" = "null" ];then
        echo "Info: DataObjectPath is not defined for data object ($i - ${DataObjectPath}), skip it!"
        continue
      fi
      
      fct_BackupOneDBObject ${cmd} ${DataObjectPath} $2 ${DataModel} "${DataObject}"
  done

  echo >> $2
  cat >/tmp/backup_object$$ <<EOF
{
  "DataObjectOperationList": [
EOF
  cat $2 >>/tmp/backup_object$$
  echo "  ]" >>/tmp/backup_object$$
  echo "}" >>/tmp/backup_object$$
  mv -f /tmp/backup_object$$ $2
}


#############main####################
if [ $# -ne 2 ];then
  fct_print_usage
fi

fct_backup_data_object $1 $2