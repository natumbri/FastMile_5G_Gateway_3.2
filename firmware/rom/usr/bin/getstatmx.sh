#! /bin/sh

if [ "$#" -lt 2 ]; then
  echo getstatmx sleep_secs app [app]...
  echo sleep_secs is the number of seconds to sleep between calls to statm and friends
  echo app is the name of an application to monitor
  echo if sleep_secs is 0 then statm and friends are called once and the script exits, otherwise it loops forever 
  echo memory sizes are in kiB
  exit
else
  sleep_secs=$1
  shift
fi

app_list=$*

echo "Unium Memory Leak Check Start"
while [ $sleep_secs -ge 0 ]
do
  date -Iseconds; 
  memfree=$(cat /proc/meminfo | awk '/MemFree:/ { print $2; }')
  for ii in $app_list
  do
    pid=$(pgrep $ii 2>/dev/null)
    if [ -n "$pid" ]; then
      for jj in $pid
      do
        mem=$(cat /proc/$jj/statm 2>/dev/null | awk '{ printf("VIRT: %6d RES: %6d SHR: %6d CODE: %6d DATA: %6d", $1*4, $2*4, $3*4, $4*4, $6*4); }')
        if [ -n "$mem" ]; then
          logger -s -t statm  "PID: $jj -- $ii - $mem -- MemFree: $memfree"
        fi
      done
    fi
  done

  if [ $sleep_secs -eq 0 ]; then
    sleep_secs=-1
  else
    sleep $sleep_secs 
  fi
done
echo "Unium Memory Leak Check Stop"
