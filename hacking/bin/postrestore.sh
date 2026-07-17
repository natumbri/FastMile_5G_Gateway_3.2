#!/bin/sh
/bin/mkdir /storage
/bin/mount -o bind /data/storage /storage

LOG=/data/log/bootlog.log
LOWER=/rom/etc
UPPER=/data/overlay/upper
WORK=/data/overlay/work
TMPUPPER=/tmp/root/upper/etc

exec 2>>/data/log/postrestore.trace
set -x

echo "=== postrestore start $(cat /proc/uptime) ===" >> $LOG
ps >> /data/log/state-before.log
mount >> /data/log/state-before.log

( i=0; while [ $i -lt 30 ]; do echo "heartbeat $(cat /proc/uptime)" >> /data/log/heartbeat.log; sleep 1; i=$((i+1)); done ) &

if ! /bin/mount | /bin/grep -q "on /etc type overlay"; then
	/bin/mkdir -p $UPPER $WORK

	# if [ -d $TMPUPPER ]; then
	# 	echo "archiving tmp upper before merge" >> $LOG
	# 	( cd $TMPUPPER && /bin/tar -czf /data/tmpupper-snapshot.tgz . )
	# 	echo "snapshot rc=$? uptime=$(cat /proc/uptime)" >> $LOG

	#	echo "merging tmp upper into persistent upper (clobber)" >> $LOG
	#	cp -a $TMPUPPER/. $UPPER/ 2>> $LOG
	#	echo "merge rc=$? uptime=$(cat /proc/uptime)" >> $LOG
	# fi

	echo "attempting overlay mount" >> $LOG
	/bin/mount -t overlay overlay -o lowerdir=$LOWER,upperdir=$UPPER,workdir=$WORK /etc &
	MOUNT_PID=$!

	i=0
	while [ $i -lt 5 ]; do
		if ! kill -0 $MOUNT_PID 2>/dev/null; then
			break
		fi
		sleep 1
		i=$((i + 1))
	done

	if kill -0 $MOUNT_PID 2>/dev/null; then
		echo "mount TIMED OUT, killing pid $MOUNT_PID at $(cat /proc/uptime)" >> $LOG
		kill -9 $MOUNT_PID 2>/dev/null
	else
		wait $MOUNT_PID
		echo "mount rc=$? uptime=$(cat /proc/uptime)" >> $LOG
	fi
else
	echo "overlay already mounted" >> $LOG
fi

ps >> /data/log/state-after.log
mount >> /data/log/state-after.log

# Update /etc/rc.local
target_file="/etc/rc.local"

/bin/sed -i 's_# the system init finished. By default this file does nothing._&\n/etc/init.d/log start_' $target_file

last_line="exit 0"
export NEW_TEXT=$(cat << 'EOF'
sh /storage/bin/lighttpd_data.sh &
sh /storage/bin/restart_sshd.sh &
sh /storage/bin/configure_network.sh &
sh /storage/bin/create_sysupgrade.tgz.sh &
sh /storage/bin/start_snapclient.sh &
EOF
)

/usr:/bin/awk -v pat="$last_line" '
  $0 ~ pat { print ENVIRON["NEW_TEXT"] }
  { print }
' "$target_file" > temp_file && mv temp_file "$target_file"

echo "=== postrestore end $(cat /proc/uptime) ===" >> $LOG

