#!/bin/sh

fct_echo_log()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}" >>/log/rmem/migration.log
}

if [ $# -lt 2 ];then
    echo "Usage : $0 SW_version1 SW_version2"
    exit 1
fi

src_release=$1
dst_release=$2
strlength=${#src_release}
needCompareStrLength=$(($strlength-13))

if [ "${src_release:0:$needCompareStrLength}" = "${dst_release:0:$needCompareStrLength}" ];then
    fct_echo_log "Same release, not need do migration"
    exit 1
fi

SSHRootPwd=$(/usr/sbin/ri_host dump | grep RootPassword | awk -F ' ' '{print $2}')

if [ "R$SSHRootPwd" = "R" ]; then
    fct_echo_log "Get SSH root password failed"
    exit 0
fi

seedLength=$(/usr/bin/get_intsetting SuperAdminPSWSeedLength)

if [ "R$seedLength" = "R" ]; then
    fct_echo_log "Cannot get seedLength from configuration file, use the default value"
    exit 1
fi

SuperPassword=${SSHRootPwd:0:$seedLength}
isNeedMigration=$(/usr/bin/get_intsetting ModifySuperAdminPSW)

fct_echo_log "Password Seed length:" $seedLength
fct_echo_log "Need do migration:" $isNeedMigration

if [ "$isNeedMigration" = "true" ]; then
    result=$(/usr/bin/cfgcli -s InternetGatewayDevice.X_Authentication.WebAccount.Password $SuperPassword --from-omci | awk -F ' ' '{print $3}')
    if [ "R$result" = "Rsuccess!" ];then
        fct_echo_log "set password success"
    else
        fct_echo_log "set password failed"
    fi
fi
