#!/bin/bash
#Fixed software abnormaal reset after delete log files 11/4/2022
#Added 5GGW2-OMNI-2 support 2/8/2022
#Added d 12 command for ModemRFHWFailure check 9/2/2021
#Added MTK IDU wifi calibration file check and get partition info from file /configs/SWMState 10/27/2021 
 
start=$(date +%s)

fw_printenv FactoryQA

flag=$(fw_printenv FactoryQA | grep -o '[0-9]\+')

if [ ! -n "$flag" ];
then
  echo "FactoryQA isn't set"
  exit;
fi

if [[ "$flag" = "1" ]] || [[ "$flag" = "2" ]];
then
  if [[ "$flag" = "1" ]];
  then
    # fw_setenv FactoryQA 1
    LOG_NAME="/data/mtk_aging.log"
    idelay=125
    iloop=8
    agingqaflag="Aging"
  else
    # fw_setenv FactoryQA 2
    LOG_NAME="/data/mtk_qa.log"
    idelay=26m
    iloop=2
    agingqaflag="QA"
  fi
else
  echo "##### MTK6890 Normal Mode #####"
  exit;
fi

boardname=$(ri_host dump|grep Mnemonic|awk '{print $2}')
echo $boardname
if [ "$boardname" = "5G14-B" ];
  then
    echo "5GReceiver-HG-1 $agingqaflag test"
    echo "##### 5GReceiver-HG-1 $agingqaflag test #####" |xargs >>${LOG_NAME};
  else
    if [[ "$boardname" = "5G15-12W-A" ]] || [[ "$boardname" = "5G16-12W-A" ]] || [[ "$boardname" = "5G13-12W-A" ]];
    then
      echo "5GGW3-OMNI-1 $boardname $agingqaflag test"
      echo "##### 5GGW3-OMNI-1 $boardname $agingqaflag test #####" |xargs >>${LOG_NAME};
    else
      if [ "$boardname" = "5G19-01W-A" ];
      then	      
        echo "5GGW2-OMNI-2 $boardname $agingqaflag test"
        echo "##### 5GGW2-OMNI-2 $boardname $agingqaflag test #####" |xargs >>${LOG_NAME};
      else  	      
        echo "others $agingqaflag test"
        echo "##### others $agingqaflag test #####" |xargs >>${LOG_NAME};
      fi
    fi
fi

if [ ! -f "/swr/ftrandom" ]; 
then
    echo "/swr/ftrandom not exist"
    openssl rand -base64 80|md5sum|cut -c 2-10 >/swr/ftrandom
    sync
fi

cat /swr/ftrandom >>${LOG_NAME}

echo "-------------------------------------------General Status (1)--------------------------------------------"|xargs >>${LOG_NAME};
  
echo -ne "Kernel: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
uname -a >>${LOG_NAME};

echo -ne "Partition A: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
currentpart=$(cat /configs/SWMState |grep -w PartitionGroupAImageVersion| awk -F '=' '{print $2}')
if [ -n $currentpart ];
then
    echo $currentpart >>${LOG_NAME};
else
    echo >>${LOG_NAME};
fi

echo -ne "Partition B: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
currentpart=$(cat /configs/SWMState |grep -w PartitionGroupBImageVersion| awk -F '=' '{print $2}')
if [ -n $currentpart ];
then
    echo $currentpart >>${LOG_NAME};
else
    echo >>${LOG_NAME};
fi

echo -ne "Active Partition: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
fw_printenv ActivePartitionGroup >>${LOG_NAME};

echo -ne "Running SW (File): !!!SensitiveInfo=>!!! ">>${LOG_NAME};
cat /etc/SWVersion >>${LOG_NAME};

echo -ne "Controller SDK Version: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
cat /etc/ControllerSDKVersion >>${LOG_NAME};

echo -ne "Board Name: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
cat /tmp/sysinfo/board_name >>${LOG_NAME}; 

echo -ne "Model: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
cat /proc/device-tree/model >>${LOG_NAME};
echo >>${LOG_NAME};

echo -ne "Product: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
ri_host get Product|awk '{print $2}' >>${LOG_NAME};
echo -ne "SN: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
ri_host get SN |awk '{print $2}' >>${LOG_NAME};
echo -ne "HWVersion: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
ri_host get HWVersion|awk '{print $2}' >>${LOG_NAME};
echo -ne "Mnemonic: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
ri_host get Mnemonic |awk '{print $2}'>>${LOG_NAME};
echo -ne "OperatorID: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
ri_host get OperatorID |awk '{print $2}'>>${LOG_NAME};
echo -ne "CountryID: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
ri_host get CountryID |awk '{print $2}'>>${LOG_NAME};
echo -ne "PartNbr: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
ri_host get PartNbr |awk '{print $2}'>>${LOG_NAME};
echo -ne "PartNbr2: !!!SensitiveInfo=>!!! ">>${LOG_NAME};
ri_host get PartNbr2 |awk '{print $2}'>>${LOG_NAME};

sleep 60

d 3 >>${LOG_NAME}

free >>${LOG_NAME}

for i in $(seq 0 $iloop)
do 

  echo "----------------------------------------MTK6890 $agingqaflag log Index = $i----------------------------------------";

  uptime

  echo "----------------------------------------MTK6890 $agingqaflag log Index = $i----------------------------------------" |xargs >>${LOG_NAME};

  uptime >>${LOG_NAME}

  if [[ "$boardname" = "5G15-12W-A" ]] || [[ "$boardname" = "5G16-12W-A" ]] || [[ "$boardname" = "5G13-12W-A" ]] || [[ "$boardname" = "5G19-01W-A" ]];
  then
    echo "##### emmc device parameters #####" >>${LOG_NAME}
    cat /sys/kernel/debug/mmc0/ios >>${LOG_NAME}
  fi

  echo "##### flash write speed test #####" >>${LOG_NAME}
  sync
  time dd if=/dev/zero of=/data/flashtest bs=5M count=5 2>>${LOG_NAME}
  sync
  echo 3 > /proc/sys/vm/drop_caches
  echo "##### flash read speed test #####" >>${LOG_NAME}
  time dd if=/data/flashtest of=/dev/null bs=5M count=5 2>>${LOG_NAME}
  rm -rf /data/flashtest
  
  echo "##### memtester 4M 1 #####" >>${LOG_NAME}
  ddrresult=$(mtktest ddr | grep -o 'ok' |wc -l)
  echo $ddrresult
  if [ $ddrresult == 18 ]
  then
    echo "MTK6890 ddr test is pass." >>${LOG_NAME}
  else
    echo "MTK6890 ddr test is fail." >>${LOG_NAME}
  fi

  mtktest temperature >>${LOG_NAME}

  if [[ "$boardname" = "5G15-12W-A" ]] || [[ "$boardname" = "5G16-12W-A" ]] || [[ "$boardname" = "5G13-12W-A" ]] || [[ "$boardname" = "5G19-01W-A" ]];
  then
    mtktest wifi >>${LOG_NAME}
  fi

  d 12 >>${LOG_NAME}
  sleep $idelay
done

if [[ "$boardname" = "5G15-12W-A" ]] || [[ "$boardname" = "5G16-12W-A" ]] || [[ "$boardname" = "5G13-12W-A" ]] || [[ "$boardname" = "5G19-01W-A" ]];
then
  if test -s /mnt/vendor/nvcfg/e2p-2g; then
        echo "wifi e2p-2g file size isn't zero"
  else
        echo "wifi /mnt/vendor/nvcfg/e2p-2g file size is zero">>${LOG_NAME}
  fi

  if test -s /mnt/vendor/nvcfg/e2p-5g; then
        echo "wifi e2p-5g file size isn't zero"
  else
        echo "wifi /mnt/vendor/nvcfg/e2p-5g file size is zero">>${LOG_NAME}
  fi
fi

free >>${LOG_NAME}
collect_info.sh
str2=".tar"
lastversion=/swr/ftrandom
mylog=`sed -n '1p' $lastversion`
str3="$mylog$str2"
cd /swr
mv /tmp/*.tar $str3

pcd.sh stop
rm -rf /log/ramoops_log/*
rm -rf /log/os/*
rm -rf /log/history/*
rm -rf /log/rmem/*
rm -f /log/lowSeverity
rm -f /log/lowSeverity.1
openssl rand -base64 80|md5sum|cut -c 2-10 >/swr/ftrandom

if [[ "$flag" = "1" ]];
then
  echo "##### One cycle Aging test done #####" >>${LOG_NAME}
else
  echo "##### One cycle QA test done #####" >>${LOG_NAME}
fi
sync

end=$(date +%s)

difference=$(( end - start ))

echo $difference seconds


