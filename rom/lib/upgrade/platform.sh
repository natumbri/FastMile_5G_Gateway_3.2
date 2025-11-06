
FLASH_TYPE=
IS_AB_PARTITION=

IMAGE_PRELOADER=preloader_*.bin
IMAGE_MCF_1=MCF_OTA_1.img
IMAGE_MCF_2=MCF_OTA_2.img
IMAGE_MODEM=modem*.img
IMAGE_DSP=dsp*.bin
IMAGE_SPMFW=spmfw*.img
IMAGE_PI=pi_img*.img
IMAGE_DPM=dpm*.img
IMAGE_MEDMCU=medmcu*.img
IMAGE_SSPM=sspm*.img
IMAGE_MCUPM=mcupm*.img
IMAGE_LK=lk*.img
IMAGE_TEE=tee*.img
IMAGE_BOOT=boot*.img
IMAGE_ROOTFS_SIG=root_ro*.sig
IMAGE_ROOTFS=*.squashfs
IMAGE_LOADER_EXT=loader_ext*.img

PARTITION_PRELOADER=preloader
PARTITION_MCF_1=mcf1
PARTITION_MCF_2=mcf2
PARTITION_MODEM=md1img
PARTITION_DSP=md1dsp
PARTITION_SPMFW=spmfw
PARTITION_PI=pi_img
PARTITION_DPM_1=dpm_1
PARTITION_DPM_2=dpm_2
PARTITION_MEDMCU_1=medmcu_1
PARTITION_MEDMCU_2=medmcu_2
PARTITION_SSPM_1=sspm_1
PARTITION_SSPM_2=sspm_2
PARTITION_MCUPM_1=mcupm_1
PARTITION_MCUPM_2=mcupm_2
PARTITION_LK_1=lk
PARTITION_LK_2=lk2
PARTITION_TEE_1=tee1
PARTITION_TEE_2=tee2
PARTITION_BOOT=boot
PARTITION_ROOTFS_SIG=rootfs_sig
PARTITION_ROOTFS=rootfs
PARTITION_LOADER_EXT_1=loader_ext1
PARTITION_LOADER_EXT_2=loader_ext2

PARTITION_BOOT_PARA=boot_para
PARTITION_USER_DATA=user_data

OFFSET_PRELOADER=2048


PELOAD_BAKDIR="/swr/preloader"
PRELOADINFO_FILENAME="/swr/preloader/preload_info.txt"
PRELOADINFO_KEY_FILENAME="preloader_filename"
PRELOADINFO_KEY_VERSION="preloader_version"
PRELOADINFO_KEY_MD5SUM="preloader_md5sum"
SWM_ENV_FILE="/configs/SWMState"
SWM_ENV_VERSION_NAME="DownloadImage"

get_flash_type() {
	if [ -n "$(cat /proc/partitions 2>/dev/null | grep mtd)" ]; then
		echo "nand"
	elif [ -n "$(cat /proc/partitions 2>/dev/null | grep mmcblk)" ]; then
		echo "emmc"
	fi
}

get_partition_dev() {
	local devtype=
	if [ "$FLASH_TYPE" = "nand" ]; then
		devtype=mtd
	elif [ "$FLASH_TYPE" = "emmc" ]; then
		devtype=block
	fi
	local dev=/dev/$devtype/$1
	if [ "$1" = "$PARTITION_PRELOADER" ] || [ "$1" = "$PARTITION_PRELOADER_A" ] || [ "$1" = "$PARTITION_PRELOADER_B" ]; then
		dev=$(get_preloader_dev $1)
	fi
	echo "$dev"
}

clear_partition_adapter() {
	if [ "$FLASH_TYPE" = "nand" ]; then
		echo "Clearing $1 partition"
		mtd erase $1
	elif [ "$FLASH_TYPE" = "emmc" ]; then
		local partition_dev=$(get_partition_dev $1)
		echo "Clearing $1 partition ($partition_dev)"
		dd if=/dev/zero of=$partition_dev
	fi
}

check_package_match_secureboot(){
	local secure_env=$(cat /sys/kernel/secure_dp/secureboot_status | awk -F '=' '{print $2}')
	echo "secure_env=$secure_env"
	if [ "${secure_env}" != "Enable" ] ;then
		echo "check_package_verified:<<secure_env is $secure_env, skip"
		return
	fi
	local version=$(cat $SWM_ENV_FILE |grep -e "^$SWM_ENV_VERSION_NAME=" | awk -F '=' '{print $2}' | awk 'NR==1')
	echo "check_package_verified: version=$version"
	if [ "R${version}" = "R" ] ||[ "R${version}" = "RNULL" ]; then
		echo "check_package_verified:<< Not find DownloadImage env,skip"
		return
	fi

	local a=${version%%B*}
	local rls_num=${a:0-6:4}
	echo "release num=$rls_num"
	if [ "R${rls_num}" = "R" ]; then
		echo "check_package_verified:<<release num($rls_num) is null,skip"
		return
	fi
	local b=$(echo $rls_num| awk '{print($0~/^[-]?([0-9])+[.]?([0-9])+$/)?"number":"string"}')
	if [ "${b}" = "string" ]; then
		echo "check_package_verified:<<release num($rls_num) invalid, skip."
		return
	fi
	if [ $rls_num -lt 2103 ] ;then
		echo "check_package_verified:<<release num($rls_num)<2103, skip."
		return
	fi

	local verified_num=$(tar -xzf  $1 -O | grep 'TEXAS&IRVING' | wc -l)
	echo "check_package_verified:number of key[$verified_num], SecureBoot env[$secure_env],version[$version]"

	if [ $verified_num -lt 6 ] ;then
		echo "check_package_verified:<<Error! SecureBoot is enabled while package isn't signed."
		exit 2
	fi
}

flash_image_adapter() {
	local dd_result=0
	v "flash_image_adapter, enter"

	if [ "$FLASH_TYPE" = "nand" ]; then
		local offset=${4:-0}
		local partition="$3"
		if [ "$3" = "$PARTITION_PRELOADER" ] || [ "$3" = "$PARTITION_PRELOADER_A" ] || [ "$3" = "$PARTITION_PRELOADER_B" ]; then
			# 256KB
			offset=262144
			partition="$PARTITION_PRELOADER"
			echo "Flashing $2 to $partition partition (offset=$offset)"
			tar -xzf $1 $2 -O | mtd -p $offset write - $partition
			dd_result=$?
			if [ $dd_result -ne 0 ];then
				echo "Erase preloader... because write failed"
				flash_erase /dev/mtd0 262144 1
			fi
		else
			echo "Erasing $partition partition"
			mtd erase $partition
			echo "Flashing $2 to $partition partition (offset=$offset)"
			tar -xzf $1 $2 -O | mtd -p $offset write - $partition
			dd_result=$?
		fi
		echo "return of flash $partition is ${dd_result}"
		if [ $dd_result -ne 0 ];then
			echo "flash $partition failed, exit! "
			restore_current_uptype
			exit 6
		fi
	elif [ "$FLASH_TYPE" = "emmc" ]; then
		local partition_dev=$(get_partition_dev $3)
		if [ "$3" = "$PARTITION_PRELOADER" ] || [ "$3" = "$PARTITION_PRELOADER_A" ] || [ "$3" = "$PARTITION_PRELOADER_B" ]; then
			if [ "$IS_AB_PARTITION" -eq 1 ]; then
				flash_preloader_header $3
			fi
			echo 0 > /sys/block/mmcblk0boot0/force_ro
			echo "Flashing $2 to $3 partition ($partition_dev, offset=${4:-0})"
			tar -xzf $1 $2 -O | dd of=$partition_dev seek=$4 bs=1
			dd_result=$?
		else
			echo "Erasing $partition_dev partition"
			dd if=/dev/zero of=$partition_dev bs=4K
			echo "Flashing $2 to $3 partition ($partition_dev, offset=${4:-0})"
			tar -xzf $1 $2 -O | dd of=$partition_dev
			dd_result=$?
		fi
		echo "return of flash  $partition_dev is ${dd_result}"
		if [ $dd_result -ne 0 ];then
			echo "flash $partition_dev failed, exit! "
			restore_current_uptype
			exit 6
		fi
	fi
	PARTITION_LIST_UPDATED="$PARTITION_LIST_UPDATED $3"
	v "flash_image_adapter, leave"
}

do_upgrade() {
	v "do_upgrade, enter"
	local image_list=$(tar -tzf $1 | awk 1 ORS=' ')
	echo "$1 has image: $image_list"
	for image_name in $image_list; do {
		case "$image_name" in
			$IMAGE_PRELOADER)
				flash_image_adapter $1 $image_name $PARTITION_PRELOADER $OFFSET_PRELOADER;;
			$IMAGE_MCF_1)
				flash_image_adapter $1 $image_name $PARTITION_MCF_1;;
			$IMAGE_MCF_2)
				flash_image_adapter $1 $image_name $PARTITION_MCF_2;;
			$IMAGE_MODEM)
				flash_image_adapter $1 $image_name $PARTITION_MODEM;;
			$IMAGE_DSP)
				flash_image_adapter $1 $image_name $PARTITION_DSP;;
			$IMAGE_SPMFW)
				flash_image_adapter $1 $image_name $PARTITION_SPMFW;;
			$IMAGE_PI)
				flash_image_adapter $1 $image_name $PARTITION_PI;;
			$IMAGE_DPM)
				flash_image_adapter $1 $image_name $PARTITION_DPM_1
				flash_image_adapter $1 $image_name $PARTITION_DPM_2
				;;
			$IMAGE_MEDMCU)
				flash_image_adapter $1 $image_name $PARTITION_MEDMCU_1
				flash_image_adapter $1 $image_name $PARTITION_MEDMCU_2
				;;
			$IMAGE_SSPM)
				flash_image_adapter $1 $image_name $PARTITION_SSPM_1
				flash_image_adapter $1 $image_name $PARTITION_SSPM_2
				;;
			$IMAGE_MCUPM)
				flash_image_adapter $1 $image_name $PARTITION_MCUPM_1
				flash_image_adapter $1 $image_name $PARTITION_MCUPM_2
				;;
			$IMAGE_LK)
				flash_image_adapter $1 $image_name $PARTITION_LK_1
				flash_image_adapter $1 $image_name $PARTITION_LK_2
				;;
			$IMAGE_TEE)
				flash_image_adapter $1 $image_name $PARTITION_TEE_1
				flash_image_adapter $1 $image_name $PARTITION_TEE_2
				;;
			$IMAGE_BOOT)
				flash_image_adapter $1 $image_name $PARTITION_BOOT;;
			$IMAGE_ROOTFS_SIG)
				flash_image_adapter $1 $image_name $PARTITION_ROOTFS_SIG;;
			$IMAGE_ROOTFS)
				flash_image_adapter $1 $image_name $PARTITION_ROOTFS;;
			$IMAGE_LOADER_EXT)
				flash_image_adapter $1 $image_name $PARTITION_LOADER_EXT_1
				flash_image_adapter $1 $image_name $PARTITION_LOADER_EXT_2
				;;
			*) echo "Invalid image name: $image_name";;
		esac
	}; done
	v "do_upgrade, leave"
	return 0
}

platform_do_upgrade() {
	v "platform_do_upgrade, enter"
	FLASH_TYPE=$(get_flash_type)
	check_package_match_secureboot $1
	local bootctrl=$(get_bootctrl $BOOTCTRL_OFFSET 16)
	IS_AB_PARTITION=$(is_ab_partition)
	echo "FLASH_TYPE=$FLASH_TYPE, bootctrl=$bootctrl, IS_AB_PARTITION=$IS_AB_PARTITION"

	if [ "$IS_AB_PARTITION" -eq 1 ]; then
		do_upgrade_ab $1
	else
		do_upgrade $1
	fi
	#clear_partition_adapter $PARTITION_BOOT_PARA
	#bootctrl=$(get_bootctrl $BOOTCTRL_OFFSET 16)
	#echo "bootctrl=$bootctrl"
	v "platform_do_upgrade, leave"
	return 0
}
reserve_preloader()
{
	echo "reserve_preloader:>>enter,PELOAD_BAKDIR[$PELOAD_BAKDIR][$1][$2]"
	rm -rf $PELOAD_BAKDIR
	local cmd_result=$?
	if [ $cmd_result -ne 0 ];then
		echo "reserve_preloader:rm $PELOAD_BAKDIR failed"
	fi
	mkdir $PELOAD_BAKDIR
	cmd_result=$?
	if [ $cmd_result -ne 0 ];then
		echo "reserve_preloader:<<mkdir $PELOAD_BAKDIR failed,leave"
		return 1
	fi

	tar -xzf $1 $2 -C $PELOAD_BAKDIR
	cmd_result=$?
	if [ $cmd_result -ne 0 ];then
		echo "reserve_preloader:<<extract image[$2] from [$1] failed,leave"
		return 2
	fi
	local filename=$PELOAD_BAKDIR"/"$2
	if [ ! -f "$filename" ] ;then
		echo "reserve_preloader:<< [$filename] doesn't exist,leave"
		return 3
	fi
	chown root:root $filename

	local ver=$(cat $SWM_ENV_FILE |grep -e "^$SWM_ENV_VERSION_NAME=" | awk -F '=' '{print $2}' | awk 'NR==1')
	if [ "R${ver}" = "R" ] ||[ "R${ver}" = "RNULL" ]; then
		echo "reserve_preloader:<< Not find $SWM_ENV_VERSION_NAME env[$ver],leave"
		return 4
	fi

	local md5sum=$(md5sum $filename |awk '{print $1}')
	cmd_result=$?
	if [ $cmd_result -ne 0 ];then
		echo "reserve_preloader:<<md5 checksum generate failed[$cmd_result],leave"
		return 5
	fi

	echo -e "$PRELOADINFO_KEY_FILENAME=$filename\n$PRELOADINFO_KEY_VERSION=$ver\n$PRELOADINFO_KEY_MD5SUM=$md5sum">$PRELOADINFO_FILENAME
	cmd_result=$?
	if [ $cmd_result -ne 0 ];then
		echo "reserve_preloader:<<save $PRELOADINFO_FILENAME failed[$cmd_result],leave"
		return 6
	fi
	cat $PRELOADINFO_FILENAME
	echo "reserve_preloader:<<leave"
}

backup_preloader()
{
	echo "backup_preloader:>> enter [$1][$2]"
	echo "backup_preloader:FLASH_TYPE=$FLASH_TYPE,$PELOAD_BAKDIR"
	if [ "$FLASH_TYPE" = "emmc" ]; then
		[ -d $PELOAD_BAKDIR ] && rm -rf $PELOAD_BAKDIR
		echo "backup_preloader:<< flash is EMMC, skip it"
		return 0;
	fi
	reserve_preloader $1 $2
	local cmd_result=$?
	if [ $cmd_result -ne 0 ];then
		echo "backup_preloader:<<reserve_preloader failed[$cmd_result],leave"
		exit 6
	fi
	echo "backup_preloader:<<leave"
}
get_resvimg_flash_1stpreload()
{
	echo "get_resvimg_flash_1stpreload():>>enter"
	cat $PRELOADINFO_FILENAME

	local filename=$(cat $PRELOADINFO_FILENAME |grep -e "^$PRELOADINFO_KEY_FILENAME=" | awk -F '=' '{print $2}' | awk 'NR==1')
	if [ "R${filename}" = "R" ] ;then
		echo "get_resvimg_flash_1stpreload:<< Not find $PRELOADINFO_KEY_FILENAME[$filename] from file [$PRELOADINFO_FILENAME],leave"
		return 1
	fi

	if [ ! -f "$filename" ] ;then
		echo "get_resvimg_flash_1stpreload:<< [$filename] doesn't exist,leave"
		return 2
	fi

	local ver_file=$(cat $PRELOADINFO_FILENAME |grep -e "^$PRELOADINFO_KEY_VERSION=" | awk -F '=' '{print $2}' | awk 'NR==1')
	if [ "R${ver_file}" = "R" ] ;then
		echo "get_resvimg_flash_1stpreload:<< Not find $PRELOADINFO_KEY_VERSION[$ver_file] from file[$PRELOADINFO_FILENAME],leave"
		return 3
	fi

	local ver_env=$(cat $SWM_ENV_FILE |grep -e "^$SWM_ENV_VERSION_NAME=" | awk -F '=' '{print $2}' | awk 'NR==1')
	if [ "R${ver_env}" = "R" ] ||[ "R${ver_env}" = "RNULL" ]; then
		echo "get_resvimg_flash_1stpreload:<< Not find $SWM_ENV_VERSION_NAME[$ver_env] env from[$SWM_ENV_FILE],leave"
		return 4
	fi
	if [ "${ver_file}" != "${ver_env}" ] ;then
		echo "get_resvimg_flash_1stpreload:<< ver_file[$ver_file]!= ver_env[$ver_env],leave"
		return 5
	fi

	local md5_file=$(cat $PRELOADINFO_FILENAME |grep -e "^$PRELOADINFO_KEY_MD5SUM=" | awk -F '=' '{print $2}' | awk 'NR==1')
	if [ "R${md5_file}" = "R" ] ;then
		echo "get_resvimg_flash_1stpreload:<< Not find $PRELOADINFO_KEY_MD5SUM[$md5_file] from file[$PRELOADINFO_FILENAME],leave"
		return 6
	fi

	local md5_img=$(md5sum $filename |awk '{print $1}')
	cmd_result=$?
	if [ $cmd_result -ne 0 ];then
		echo "get_resvimg_flash_1stpreload:<<md5sum generate failed[$cmd_result],leave"
		return 7
	fi
	if [ "${md5_file}" != "${md5_img}" ] ;then
		echo "get_resvimg_flash_1stpreload:<< md5_file[$md5_file]!= md5_img[$md5_img],leave"
		return 8
	fi

	local offset=262144
	echo "get_resvimg_flash_1stpreload:Flashing $filename to $PARTITION_PRELOADER partition (offset=$offset)"
	echo "mtd -p $offset write $filename  $PARTITION_PRELOADER"
	mtd -p $offset write $filename $PARTITION_PRELOADER
	cmd_result=$?
	if [ $cmd_result -ne 0 ];then
		echo "get_resvimg_flash_1stpreload:<<Erase preloader... because write failed[$cmd_result],leave"
		flash_erase /dev/mtd0 262144 1
		return 9
	fi
	echo "get_resvimg_flash_1stpreload:<<leave"
	return 0
}

check_1stpreloader_is_null()
{
	local line1=$( hexdump -s 0x40000 -n 4096 /dev/mtd0 | awk 'NR==1')
	local line2=$( hexdump -s 0x40000 -n 4096 /dev/mtd0 | awk 'NR==2')
	local line3=$( hexdump -s 0x40000 -n 4096 /dev/mtd0 | awk 'NR==3')
	local line4=$( hexdump -s 0x40000 -n 4096 /dev/mtd0 | awk 'NR==4')
	echo "line1=$line1"
	echo "line2=$line2"
	echo "line3=$line3"
	echo "line4=$line4"

	if [ "$line4" = "" ] ;then
		if [ "$line1" = "0040000 ffff ffff ffff ffff ffff ffff ffff ffff" ] ;then
			if [ "$line2" = "*" ] ;then
				if [ "$line3" = "0041000" ] ;then
					echo "1st preload is NULL, need flash"
					return 0;
				fi
			fi
		fi
	fi
	echo "1st preload is NOT NULL, skip flash"
	return 1
}

platform_clear_boot_para(){
	clear_partition_adapter $PARTITION_BOOT_PARA
}

platform_check_image() {
	v "platform_check_image"
	case "$(get_magic_word $1 cat)" in
		# .gz files
		1f8b) ;;
		*)
			echo "Invalid sysupgrade file."
			return 1
			;;
	esac
	return 0
}

platform_pre_upgrade() {
	v "platform_pre_upgrade"
}

platform_copy_config() {
	v "platform_copy_config, enter"
	echo "UPGRADE_BACKUP=$UPGRADE_BACKUP, BACKUP_FILE=$BACKUP_FILE"
	local backup_list=$(tar -tzf $UPGRADE_BACKUP | awk 1 ORS=' ')
	echo "$UPGRADE_BACKUP: $backup_list"
	if [ "$FLASH_TYPE" = "nand" ]; then
		if [ ! -d /data ]; then
			mkdir -p /data
			mount_user_data
		fi
	elif [ "$FLASH_TYPE" = "emmc" ]; then
		if [ ! -d /data ]; then
			local partition_dev=$(get_partition_dev $PARTITION_USER_DATA)
			mkdir -p /data
			mount -o rw,noatime $partition_dev /data
		fi
	fi
	cp -af "$UPGRADE_BACKUP" "/data/$BACKUP_FILE"
	sync
	if [ ! -f /data/$BACKUP_FILE ]; then
		echo "Fail: copy $UPGRADE_BACKUP to /data/$BACKUP_FILE"
	fi
	v "platform_copy_config, leave"
}
