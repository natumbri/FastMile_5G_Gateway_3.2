2025-11-06T12:31:55.74052 Starting Process Control Daemon v1.1.6
2025-11-06T12:31:55.74053 Copyright (C) 2010 Texas Instruments Incorporated
2025-11-06T12:31:55.74054 Copyright (C) 2011 PCD Project - http://www.rt-embedded.com/pcd
2025-11-06T12:31:55.76791 pcd: Loaded 59 rules.
2025-11-06T12:31:55.76792 pcd: Initialization complete.
2025-11-06T12:31:55.76792 pcd: Info: Starting Process Control Daemon v1.1.6
2025-11-06T12:31:55.76793 Copyright (C) 2010 Texas Instruments Incorporated
2025-11-06T12:31:55.76793 Copyright (C) 2011 PCD Project - http://www.rt-embedded.com/pcd
2025-11-06T12:31:55.76794 .
2025-11-06T12:31:55.96853 pcd: Starting process /bin/prepare.sh (Rule service_prepare).
2025-11-06T12:31:55.96854 pcd: Starting process /bin/backuplog.sh (Rule service_backuplog).
2025-11-06T12:31:56.16876 pcd: Rule service_backuplog: Success (Process /bin/backuplog.sh (14836)).
2025-11-06T12:32:00.78177 pcd: Rule service_prepare: Success (Process /bin/prepare.sh (14835)).
2025-11-06T12:32:00.98277 pcd: Starting process /usr/bin/dbus-daemon (Rule service_dbus).
2025-11-06T12:32:00.98278 pcd: Starting process /usr/bin/syseventd (Rule service_SysEvent).
2025-11-06T12:32:00.98279 pcd: Starting process /usr/sbin/mosquitto (Rule service_MQTT).
2025-11-06T12:32:01.04399 1762432321: mosquitto version 1.6.12 starting
2025-11-06T12:32:01.04400 1762432321: Config loaded from /etc/mosquitto/mosquitto.conf.
2025-11-06T12:32:01.04403 1762432321: Opening ipv4 listen socket on port 1883.
2025-11-06T12:32:01.04426 1762432321: mosquitto version 1.6.12 running
2025-11-06T12:32:01.18383 pcd: Rule service_MQTT: Success (Process /usr/sbin/mosquitto (20031)).
2025-11-06T12:32:01.18384 pcd: Rule service_SysEvent: Success (Process /usr/bin/syseventd (20029)).
2025-11-06T12:32:01.18384 pcd: Rule service_dbus: Success (Process /usr/bin/dbus-daemon (20028)).
2025-11-06T12:32:01.18385 pcd: Starting process /bin/start_wifihostd.sh (Rule service_wifihostd).
2025-11-06T12:32:01.18385 pcd: Starting process /usr/bin/rgwd (Rule service_rgwd).
2025-11-06T12:32:01.18386 pcd: Starting process /bin/syseventhandler.sh (Rule service_SysEventHandler).
2025-11-06T12:32:01.38934 pcd: Rule service_wifihostd: Success (Process /bin/start_wifihostd.sh (20214)).
2025-11-06T12:32:01.38936 pcd: Starting process /usr/bin/SyncAgent (Rule service_SyncAgent).
2025-11-06T12:32:01.38936 pcd: Starting process /usr/bin/InitMgr (Rule service_InitMgr).
2025-11-06T12:32:01.40657 system_call+174: touch /tmp/WLAN_IS_RUNNING
2025-11-06T12:32:01.40659 
2025-11-06T12:32:01.41993 system_call+174: touch /tmp/wifistartup2g
2025-11-06T12:32:01.41994 
2025-11-06T12:32:01.42572 system_call+174: touch /tmp/wifistartup5g
2025-11-06T12:32:01.42573 
2025-11-06T12:32:01.58863 pcd: Rule service_SyncAgent: Success (Process /usr/bin/SyncAgent (20369)).
2025-11-06T12:32:01.69270 1762432321: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:01.69274 1762432321: New client connected from 127.0.0.1 as database_detect_LIB_LOG_5154 (p2, c1, k60).
2025-11-06T12:32:01.70693 1762432321: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:01.70709 1762432321: New client connected from 127.0.0.1 as mosq-ZyDWbulNLByGczqnas (p2, c1, k60).
2025-11-06T12:32:01.72261 Conf file /etc/debug.ini open success
2025-11-06T12:32:01.74058 1762432321: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:01.74076 1762432321: New client connected from 127.0.0.1 as SyncAgent_LIB_LOG_20369 (p2, c1, k60).
2025-11-06T12:32:01.74288 1762432321: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:01.74303 1762432321: New client connected from 127.0.0.1 as mosq/SyncAgent (p2, c1, k60).
2025-11-06T12:32:01.78299 This is RGW program
2025-11-06T12:32:01.79062 pcd: Starting process /usr/bin/SWMAgent (Rule service_SWMAgent).
2025-11-06T12:32:01.79063 pcd: Starting process /usr/bin/DiagAgent (Rule service_DiagAgent).
2025-11-06T12:32:01.79650 1762432321: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:01.79956 1762432321: New client connected from 127.0.0.1 as rgwd_LIB_LOG_20215 (p2, c1, k60).
2025-11-06T12:32:01.80031 timer.c:147 timer_server_init [20215] INFO:success to create pthread[548353870496]
2025-11-06T12:32:01.80137 timer.c:147 timer_server_init [20215] INFO:success to create pthread[548353727136]
2025-11-06T12:32:01.83071 uci: Entry not found
2025-11-06T12:32:01.86924 uci: Entry not found
2025-11-06T12:32:01.90115 main+606: running wifihostd with not_daemon.
2025-11-06T12:32:01.90116 
2025-11-06T12:32:01.90127 Conf file /etc/debug.ini open success
2025-11-06T12:32:01.91158 uci: Entry not found
2025-11-06T12:32:01.92275 1762432321: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:01.92303 1762432321: New client connected from 127.0.0.1 as wifihostd_LIB_LOG_20214 (p2, c1, k60).
2025-11-06T12:32:01.93626 Conf file /etc/debug.ini open success
2025-11-06T12:32:01.94545 uci: Entry not found
2025-11-06T12:32:01.94987 1762432321: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:01.95252 1762432321: New client connected from 127.0.0.1 as InitMgr_LIB_LOG_20370 (p2, c1, k60).
2025-11-06T12:32:01.95253 timer.c:147 timer_server_init [20370] INFO:success to create pthread[548655041184]
2025-11-06T12:32:01.95619 1762432321: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:01.95620 1762432321: New client connected from 127.0.0.1 as mosq-d1fj3dSEQaaUGNxgKU (p2, c1, k60).
2025-11-06T12:32:01.96883 hal_platform_get_encrypted_info get SkipDownloadingMAPPDisplay in /etc/intsetting.fo failed
2025-11-06T12:32:01.96894 hal_platform_get_encrypted_info get SkipDownloadingMAPPDisplay in /etc/intsetting.fo failed
2025-11-06T12:32:01.96902 hal_platform_get_intsetting_value get value by hwindex fail key SkipDownloadingMAPPDisplay rc = -1 
2025-11-06T12:32:01.96960 hal_platform_get_encrypted_info get SkipDownloadingMAPPDisplay in /etc/intsetting.fo failed
2025-11-06T12:32:01.96961 hal_platform_get_encrypted_info get SkipDownloadingMAPPDisplay in /etc/intsetting.fo failed
2025-11-06T12:32:01.96962 hal_platform_get_intsetting_value get value by Default fail key SkipDownloadingMAPPDisplay rc = -1 
2025-11-06T12:32:01.98747 uci: Entry not found
2025-11-06T12:32:01.99358 pcd: Rule service_DiagAgent: Success (Process /usr/bin/DiagAgent (20597)).
2025-11-06T12:32:01.99359 pcd: Rule service_SWMAgent: Success (Process /usr/bin/SWMAgent (20595)).
2025-11-06T12:32:01.99573 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:02.00483 [ndbus][dbus][20214: 0x7fa533cf88][39.087197][wa][wifihostd][ndbusMainLoop:559]Main thread errno address:0x7fa533cfc4
2025-11-06T12:32:02.00593 [ndbus][dbus][20214: 0x7fa48bcaa0][39.088373][wa][wifihostd][thread_entry:463]Child thread errno address:0x7fa48bcadc
2025-11-06T12:32:02.04360 uci: Entry not found
2025-11-06T12:32:02.04744 1762432322: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:02.04745 1762432322: New client connected from 127.0.0.1 as mosq-O3fa3zGbqqEQD84217 (p2, c1, k60).
2025-11-06T12:32:02.07745 uci: Entry not found
2025-11-06T12:32:02.10904 uci: Entry not found
2025-11-06T12:32:02.14160 uci: Entry not found
2025-11-06T12:32:02.14305 Conf file /etc/debug.ini open success
2025-11-06T12:32:02.15332 uci: Entry not found
2025-11-06T12:32:02.15520 1762432322: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:02.15692 1762432322: New client connected from 127.0.0.1 as SWMAgent_LIB_LOG_20595 (p2, c1, k60).
2025-11-06T12:32:02.15713 Start a new thread
2025-11-06T12:32:02.15918 Start a new thread success! tid=548317407904
2025-11-06T12:32:02.16571 uci: Entry not found
2025-11-06T12:32:02.17146 uci: Entry not found
2025-11-06T12:32:02.18016 uci: Entry not found
2025-11-06T12:32:02.18923 uci: Entry not found
2025-11-06T12:32:02.19427 pcd: Rule service_InitMgr: Success (Process /usr/bin/InitMgr (20370)).
2025-11-06T12:32:02.19428 uci: Entry not found
2025-11-06T12:32:02.19920 uci: Entry not found
2025-11-06T12:32:02.20347 timer.c:229 timer_server_inserttimer [20215] INFO:add timerfd=13
2025-11-06T12:32:02.20348 
2025-11-06T12:32:02.20349 timer.c:257 timer_server_inserttimer [20215] INFO:timer start success and add in table
2025-11-06T12:32:02.20349 timer.c:147 timer_server_init [20215] INFO:success to create pthread[548353583776]
2025-11-06T12:32:02.20550 connected as 654a1471
2025-11-06T12:32:02.23701 Conf file /etc/debug.ini open success
2025-11-06T12:32:02.25053 1762432322: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:02.25055 1762432322: New client connected from 127.0.0.1 as DiagAgent_LIB_LOG_20597 (p2, c1, k60).
2025-11-06T12:32:02.25366 1762432322: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:02.25372 1762432322: New client connected from 127.0.0.1 as mosq/DiagAgent (p2, c1, k60).
2025-11-06T12:32:02.59417 pcd: Rule service_rgwd: Success (Process /usr/bin/rgwd (20215)).
2025-11-06T12:32:02.63881 pcd: Rule service_SysEventHandler: Success (Process /bin/syseventhandler.sh (20216)).
2025-11-06T12:32:02.63883 pcd: Starting process /bin/start_cfgmgr.sh (Rule service_CfgMgr).
2025-11-06T12:32:03.01323 1762432323: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:03.01330 1762432323: New client connected from 127.0.0.1 as cfgmgr_LIB_LOG_21383 (p2, c1, k60).
2025-11-06T12:32:03.16362 1762432323: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:03.16363 1762432323: New client connected from 127.0.0.1 as mosq-x0reDDJLTumiiLPpXG (p2, c1, k60).
2025-11-06T12:32:03.17265 hal_swm_get_permanent_info:<<ret=0, read value[Committed] 
2025-11-06T12:32:03.17267 hal_swm_get_active_partition_group: step into
2025-11-06T12:32:03.17267 hal_swm_read_permanent_info:step in.key[ActivePartitionGroup],value[]
2025-11-06T12:32:03.17268 hal_swm_read_permanent_info:get lock.
2025-11-06T12:32:03.17268 mtd_is_exist:NOT find NAND env partition[BootConfig],Errno[0,No error information]
2025-11-06T12:32:03.17269 swm_get_device_type:find EMMC env partition[/dev/block/BootConfig]
2025-11-06T12:32:03.17408 swm_emmc_read_env:find ok. ActivePartitionGroup=0
2025-11-06T12:32:03.17409 swm_emmc_read_env:step out.key[ActivePartitionGroup],value[0],ret[0]
2025-11-06T12:32:03.17410 hal_swm_read_permanent_info:unlock.
2025-11-06T12:32:03.17969 hal_swm_get_permanent_info:<<ret=0, read value[5GGW3-OMNI-1_R220200BhgT0301E0287] 
2025-11-06T12:32:03.19762 hal_swm_get_permanent_info:<<ret=0, read value[5GGW3-OMNI-1_R220200BhgT0301E0287] 
2025-11-06T12:32:03.20076 hal_swm_save_permanent_info:>>key[OngoingOperation]value[None],SWMENV_READ_FILE_EXPIRED[5000000 us],SWMENV_READ_FILE_INTERVAL[10000 us] max_retry[500]
2025-11-06T12:32:03.21538 hal_swm_save_permanent_info:<<key[OngoingOperation] value[None] 0*10000 us,max_retry[500]
2025-11-06T12:32:04.99824 [33m[2025/11/06 12:32:01:   smi_util.cpp:  29][0m INFO: "Create thread = 548654754464 successfully."
2025-11-06T12:32:04.99825 [33m[2025/11/06 12:32:01:   smi_tr69.cpp: 505][0m INFO: "Create listenThread thread successfully, threadID=548654754464"
2025-11-06T12:32:04.99826 [46;31m[2025/11/06 12:32:01:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 1\n"
2025-11-06T12:32:04.99827 [46;31m[2025/11/06 12:32:01:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:04.99828 [46;31m[2025/11/06 12:32:02:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 2\n"
2025-11-06T12:32:04.99828 [46;31m[2025/11/06 12:32:02:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:04.99829 [46;31m[2025/11/06 12:32:03:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 3\n"
2025-11-06T12:32:04.99830 [46;31m[2025/11/06 12:32:03:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:04.99832 [46;31m[2025/11/06 12:32:04:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 4\n"
2025-11-06T12:32:04.99835 [46;31m[2025/11/06 12:32:04:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directoryuci: Entry not found
2025-11-06T12:32:07.81637 ifconfig: SIOCSIFNETMASK: Address not available
2025-11-06T12:32:07.93993 killall: lanhostd: no process killed
2025-11-06T12:32:08.76143 Failed to find nf_conntrack_proto_gre. Maybe it is a built in module ?
2025-11-06T12:32:08.76750 Failed to find nf_nat_proto_gre. Maybe it is a built in module ?
2025-11-06T12:32:09.00042 Command failed: Not found
2025-11-06T12:32:09.02377 killall: lanhostd: no process killed
2025-11-06T12:32:09.90414 Failed to find nf_conntrack_proto_gre. Maybe it is a built in module ?
2025-11-06T12:32:09.91065 Failed to find nf_nat_proto_gre. Maybe it is a built in module ?
2025-11-06T12:32:11.00134 )"
2025-11-06T12:32:11.00135 [46;31m[2025/11/06 12:32:05:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 5\n"
2025-11-06T12:32:11.00136 [46;31m[2025/11/06 12:32:05:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:11.00136 [46;31m[2025/11/06 12:32:07:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 6\n"
2025-11-06T12:32:11.00137 [46;31m[2025/11/06 12:32:07:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:11.00137 [46;31m[2025/11/06 12:32:08:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 7\n"
2025-11-06T12:32:11.00138 [46;31m[2025/11/06 12:32:08:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:11.00138 [46;31m[2025/11/06 12:32:09:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 8\n"
2025-11-06T12:32:11.00139 [46;31m[2025/11/06 12:32:09:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:11.00141 [46;31m[2025/11/06 12:32:10:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 9\n"
2025-11-06T12:32:11.00143 [46;31m[2025/11/06 12:32:10:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:12.04150 [46;31m[acquire connection(0x55812ac6c0)(0x55812ac700)
2025-11-06T12:32:12.04160 nwa_notifyWlanChange nokia.nwfa.ussa.notifyWlanChange success
2025-11-06T12:32:12.05295 sh: /usr/exe/whw/bin/aicli: not found
2025-11-06T12:32:12.05663 Interface doesn't accept private ioctl...
2025-11-06T12:32:12.05665 set (8BE2): Network is down
2025-11-06T12:32:12.06056 Interface doesn't accept private ioctl...
2025-11-06T12:32:12.06058 set (8BE2): Network is down
2025-11-06T12:32:12.11138 ra4       no private ioctls.
2025-11-06T12:32:12.11139 
2025-11-06T12:32:12.13918 ra4       no private ioctls.
2025-11-06T12:32:12.13919 
2025-11-06T12:32:12.17620 sh: scan_initial: not found
2025-11-06T12:32:12.18318 sh: /usr/exe/whw/bin/aicli: not found
2025-11-06T12:32:16.00379 2025/11/06 12:32:11:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 10\n"
2025-11-06T12:32:16.00382 [46;31m[2025/11/06 12:32:11:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:16.00384 [46;31m[2025/11/06 12:32:12:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 11\n"
2025-11-06T12:32:16.00387 [46;31m[2025/11/06 12:32:12:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:16.00389 [46;31m[2025/11/06 12:32:13:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 12\n"
2025-11-06T12:32:16.00391 [46;31m[2025/11/06 12:32:13:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:16.00393 [46;31m[2025/11/06 12:32:14:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 13\n"
2025-11-06T12:32:16.00395 [46;31m[2025/11/06 12:32:14:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:16.00397 [46;31m[2025/11/06 12:32:15:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 14\n"
2025-11-06T12:32:16.00406 [46;31m[2025/11/06 12:32:15:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:18.44945 [46;31m[2025/11/06 12:32:16Interface doesn't accept private ioctl...
2025-11-06T12:32:18.44946 set (8BE2): Network is down
2025-11-06T12:32:18.55315 Interface doesn't accept private ioctl...
2025-11-06T12:32:18.55316 set (8BE2): Network is down
2025-11-06T12:32:18.69984 rai4      no private ioctls.
2025-11-06T12:32:18.69985 
2025-11-06T12:32:18.81705 rai4      no private ioctls.
2025-11-06T12:32:18.81707 
2025-11-06T12:32:21.00621 :   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 15\n"
2025-11-06T12:32:21.00623 [46;31m[2025/11/06 12:32:16:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:21.00623 [46;31m[2025/11/06 12:32:17:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 16\n"
2025-11-06T12:32:21.00624 [46;31m[2025/11/06 12:32:17:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:21.00624 [46;31m[2025/11/06 12:32:18:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 17\n"
2025-11-06T12:32:21.00625 [46;31m[2025/11/06 12:32:18:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:21.00625 [46;31m[2025/11/06 12:32:19:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 18\n"
2025-11-06T12:32:21.00626 [46;31m[2025/11/06 12:32:19:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:21.00626 [46;31m[2025/11/06 12:32:20:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 19\n"
2025-11-06T12:32:21.00628 [46;31m[2025/11/06 12:32:20:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:21.00631 [46;31m[2025/11/06 12:32:21:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 20\n"
2025-11-06T12:32:26.02559 [46;31m[2025/11/06 12:32:21:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:26.02560 [46;31m[2025/11/06 12:32:22:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 21\n"
2025-11-06T12:32:26.02561 [46;31m[2025/11/06 12:32:22:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:26.02561 [46;31m[2025/11/06 12:32:23:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 22\n"
2025-11-06T12:32:26.02562 [46;31m[2025/11/06 12:32:23:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:26.02562 [46;31m[2025/11/06 12:32:24:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 23\n"
2025-11-06T12:32:26.02563 [46;31m[2025/11/06 12:32:24:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:26.02563 [46;31m[2025/11/06 12:32:25:   smi_tr69.cpp: 166][0m ERROR: "connect error! try again,count is 24\n"
2025-11-06T12:32:26.02566 [46;31m[2025/11/06 12:32:25:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:26.02568 [46;31m[2025/11/06 12:32:26:   smi_tr69.cpp: 1661762432346: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:26.64725 1762432346: New client connected from 127.0.0.1 as mosq-zV7D3vTTcF2N5adp33 (p2, c1, k60).
2025-11-06T12:32:27.10099 ][0m ERROR: "connect error! try again,count is 25\n"
2025-11-06T12:32:27.10101 [46;31m[2025/11/06 12:32:26:   smi_tr69.cpp: 167][0m ERROR: "errno = 2(No such file or directory)"
2025-11-06T12:32:27.10101 [33m[2025/11/06 12:32:27:   smi_tr69.cpp: 551][0m INFO: "Register all OID Callback success by App: 'InitMgr_20370_608_Socket', start loop\n"
2025-11-06T12:32:27.11888 timer.c:147 timer_server_init [20370] INFO:success to create pthread[548654480032]
2025-11-06T12:32:27.28755 pcd: Rule service_CfgMgr: Success (Process /bin/start_cfgmgr.sh (21383)).
2025-11-06T12:32:27.28757 pcd: Starting process /bin/updatedb.sh (Rule service_updatedb).
2025-11-06T12:32:27.28757 pcd: Starting process /bin/start_otaagent.sh (Rule service_otaagent).
2025-11-06T12:32:27.28758 pcd: Starting process /bin/start_lsyncd.sh (Rule service_lsyncd).
2025-11-06T12:32:27.28758 pcd: Starting process /bin/init_conf.sh (Rule service_init_conf).
2025-11-06T12:32:27.28759 pcd: Starting process /bin/start_dsp.sh (Rule service_dsp).
2025-11-06T12:32:27.28759 pcd: Starting process /usr/bin/WebSocketServer (Rule service_WebSocketServer).
2025-11-06T12:32:27.28760 pcd: Starting process /usr/bin/VoiceMgr (Rule service_VoiceMgr).
2025-11-06T12:32:27.28760 pcd: Starting process /usr/bin/ussa (Rule service_USSA).
2025-11-06T12:32:27.28761 pcd: Starting process /usr/bin/SyncMgr (Rule service_SyncMgr).
2025-11-06T12:32:27.28761 pcd: Starting process /bin/start_swmgr.sh (Rule service_SWMgr).
2025-11-06T12:32:27.28761 pcd: Starting process /usr/bin/HAMgr (Rule service_HAMgr).
2025-11-06T12:32:27.28765 pcd: Starting process /usr/bin/FirewallMgr (Rule service_FirewallMgr).
2025-11-06T12:32:27.28765 pcd: Starting process /usr/bin/EventMgr (Rule service_EventMgr).
2025-11-06T12:32:27.28766 pcd: Starting process /usr/bin/EthWanMgr (Rule service_EthWanMgr).
2025-11-06T12:32:27.28768 pcd: Starting process /usr/bin/DMMgr (Rule service_DMMgr).
2025-11-06T12:32:27.28769 pcd: Starting process /usr/bin/ContainerMgr (Rule service_ContainerMgr).
2025-11-06T12:32:27.28769 pcd: Starting process /usr/bin/ConnectionMgr (Rule service_ConnectionMgr).
2025-11-06T12:32:27.42607 Conf file /etc/debug.ini open success
2025-11-06T12:32:27.45440 Conf file /etc/debug.ini open success
2025-11-06T12:32:27.46566 1762432347: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:27.46714 1762432347: New client connected from 127.0.0.1 as EthWanMgr_LIB_LOG_3239 (p2, c1, k60).
2025-11-06T12:32:27.48374 pcd: Rule service_ConnectionMgr: Success (Process /usr/bin/ConnectionMgr (3242)).
2025-11-06T12:32:27.48375 pcd: Rule service_ContainerMgr: Success (Process /usr/bin/ContainerMgr (3241)).
2025-11-06T12:32:27.48375 pcd: Rule service_DMMgr: Success (Process /usr/bin/DMMgr (3240)).
2025-11-06T12:32:27.48376 pcd: Rule service_EthWanMgr: Success (Process /usr/bin/EthWanMgr (3239)).
2025-11-06T12:32:27.48376 pcd: Rule service_EventMgr: Success (Process /usr/bin/EventMgr (3238)).
2025-11-06T12:32:27.48377 pcd: Rule service_FirewallMgr: Success (Process /usr/bin/FirewallMgr (3237)).
2025-11-06T12:32:27.48377 pcd: Rule service_HAMgr: Success (Process /usr/bin/HAMgr (3236)).
2025-11-06T12:32:27.48378 pcd: Rule service_SyncMgr: Success (Process /usr/bin/SyncMgr (3234)).
2025-11-06T12:32:27.48378 pcd: Rule service_USSA: Success (Process /usr/bin/ussa (3233)).
2025-11-06T12:32:27.48379 pcd: Rule service_VoiceMgr: Success (Process /usr/bin/VoiceMgr (3232)).
2025-11-06T12:32:27.48379 pcd: Rule service_WebSocketServer: Success (Process /usr/bin/WebSocketServer (3230)).
2025-11-06T12:32:27.48382 pcd: Rule service_dsp: Success (Process /bin/start_dsp.sh (3229)).
2025-11-06T12:32:27.48382 pcd: Rule service_lsyncd: Success (Process /bin/start_lsyncd.sh (3226)).
2025-11-06T12:32:27.48384 pcd: Rule service_otaagent: Success (Process /bin/start_otaagent.sh (3225)).
2025-11-06T12:32:27.48398 pcd: Starting process /bin/start_voip.sh (Rule service_voip).
2025-11-06T12:32:27.56511 1762432347: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:27.56512 1762432347: New client connected from 127.0.0.1 as HAMgr_LIB_LOG_3236 (p2, c1, k60).
2025-11-06T12:32:27.64028 Ussa is starting ... 
2025-11-06T12:32:27.68446 pcd: Rule service_voip: Success (Process /bin/start_voip.sh (3346)).
2025-11-06T12:32:27.68447 pcd: Starting process /usr/bin/AppMgr (Rule service_AppMgr).
2025-11-06T12:32:27.68849 InternetGatewayDevice.X_ALU-COM_Wifi.X_ALU-COM_SwMgnt.X_ALU-COM_Enable=false
2025-11-06T12:32:27.75840 Conf file /etc/debug.ini open success
2025-11-06T12:32:27.84280 1762432347: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:27.88347 1762432347: New client connected from 127.0.0.1 as ussa_LIB_LOG_3233 (p2, c1, k60).
2025-11-06T12:32:27.88475 pcd: Rule service_AppMgr: Success (Process /usr/bin/AppMgr (3474)).
2025-11-06T12:32:27.96996 numid=89,iface=MIXER,name='ETDM_PB_CH1 DL1_CH1'
2025-11-06T12:32:27.96997   ; type=BOOLEAN,access=rw------,values=1
2025-11-06T12:32:27.96998   : values=on
2025-11-06T12:32:28.05189 numid=90,iface=MIXER,name='ETDM_PB_CH1 DL1_CH2'
2025-11-06T12:32:28.05190   ; type=BOOLEAN,access=rw------,values=1
2025-11-06T12:32:28.05190   : values=on
2025-11-06T12:32:28.09315 numid=12,iface=MIXER,name='ETDM_HD_Mux'
2025-11-06T12:32:28.09316   ; type=ENUMERATED,access=rw------,values=1,items=2
2025-11-06T12:32:28.09317   ; Item #0 'Normal'
2025-11-06T12:32:28.09317   ; Item #1 'Low_Jitter'
2025-11-06T12:32:28.09318   : values=1
2025-11-06T12:32:28.10012 ra0 ra1 ra2 ra3 ra4 apcli0 rai0 rai1 rai2 rai3 rai4 apclii0 
2025-11-06T12:32:28.13359 numid=96,iface=MIXER,name='ETDM_PCM1_MUX'
2025-11-06T12:32:28.13786   ; type=ENUMERATED,access=rw------,values=1,items=2
2025-11-06T12:32:28.13787   ; Item #0 'Off'
2025-11-06T12:32:28.13788   ; Item #1 'PCM'
2025-11-06T12:32:28.13788   : values=1
2025-11-06T12:32:28.16749 12:32:28 Normal: --- Startup ---
2025-11-06T12:32:28.22213 numid=27,iface=MIXER,name='UL1_CH1 ETDM_CAP_CH1'
2025-11-06T12:32:28.22214   ; type=BOOLEAN,access=rw------,values=1
2025-11-06T12:32:28.22215   : values=on
2025-11-06T12:32:28.22572 12:32:28 Normal: recursive startup rsync: /configs/ -> /swr/configs_backup/
2025-11-06T12:32:28.30980 numid=29,iface=MIXER,name='UL1_CH2 ETDM_CAP_CH1'
2025-11-06T12:32:28.30981   ; type=BOOLEAN,access=rw------,values=1
2025-11-06T12:32:28.30982   : values=on
2025-11-06T12:32:28.37043 numid=12,iface=MIXER,name='ETDM_HD_Mux'
2025-11-06T12:32:28.37330   ; type=ENUMERATED,access=rw------,values=1,items=2
2025-11-06T12:32:28.37331   ; Item #0 'Normal'
2025-11-06T12:32:28.37332   ; Item #1 'Low_Jitter'
2025-11-06T12:32:28.37332   : values=1
2025-11-06T12:32:28.43575 numid=95,iface=MIXER,name='ETDM_PCM0_MUX'
2025-11-06T12:32:28.43617   ; type=ENUMERATED,access=rw------,values=1,items=2
2025-11-06T12:32:28.43618   ; Item #0 'Off'
2025-11-06T12:32:28.43618   ; Item #1 'PCM'
2025-11-06T12:32:28.43619   : values=1
2025-11-06T12:32:28.70034 12:32:28 Normal: Startup of "/configs/" finished: 0
2025-11-06T12:32:29.58469 Conf file /etc/debug.ini open success
2025-11-06T12:32:29.62553 1762432349: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:29.63374 1762432349: New client connected from 127.0.0.1 as mosq-cOlAZymt7SzKdc72qk (p2, c1, k60).
2025-11-06T12:32:29.63712 timer.c:147 timer_server_init [3239] INFO:success to create pthread[548308736672]
2025-11-06T12:32:29.64281 1762432349: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:29.64918 1762432349: New client connected from 127.0.0.1 as mosq-SdJOI9C91axjmxlv6N (p2, c1, k60).
2025-11-06T12:32:29.70036 acquire connection(0x55b9b987e0)(0x55b9b98820)
2025-11-06T12:32:29.70164 1762432349: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:29.70179 1762432349: New client connected from 127.0.0.1 as EventMgr_LIB_LOG_3238 (p2, c1, k60).
2025-11-06T12:32:29.71945 
2025-11-06T12:32:29.71946              D2 Technologies, Inc.
2025-11-06T12:32:29.71946       _   _  __                           
2025-11-06T12:32:29.71947      / | '/  /_  _  /_ _  _  /_  _  ._   _
2025-11-06T12:32:29.71947     /_.'/_  //_'/_ / // //_///_//_///_'_\ 
2025-11-06T12:32:29.71948                                 _/        
2025-11-06T12:32:29.71948 
2025-11-06T12:32:29.71948         Unified Communication Products
2025-11-06T12:32:29.71949                www.d2tech.com
2025-11-06T12:32:29.71949         +D2Tech+ VTSP_RT FIN3_R_2_4_2.11_Rev516:60771
2025-11-06T12:32:29.75516 timer.c:147 timer_server_init [3236] INFO:success to create pthread[548580194976]
2025-11-06T12:32:29.77749 Conf file /etc/debug.ini open success
2025-11-06T12:32:29.78512 1762432349: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:29.78758 1762432349: New client connected from 127.0.0.1 as mosq/HAMgr (p2, c1, k60).
2025-11-06T12:32:29.84138 Conf file /etc/debug.ini open success
2025-11-06T12:32:29.88041 1762432349: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:29.88109 1762432349: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:29.88123 1762432349: New client connected from 127.0.0.1 as SyncMgr_LIB_LOG_3234 (p2, c1, k60).
2025-11-06T12:32:29.88407 1762432349: New client connected from 127.0.0.1 as ConnectionMgr_LIB_LOG_3242 (p2, c1, k60).
2025-11-06T12:32:29.88617 Get POTS.NUMS = 1
2025-11-06T12:32:29.88630 1762432349: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:29.88635 initMemoryMngt(): potsNum = 1, adjust_syssemi_size = 692224, adjust_sysheap_size = 614400
2025-11-06T12:32:29.88843 
2025-11-06T12:32:29.88864  common_pools: need 169728 bytes memory1762432349: New client connected from 127.0.0.1 as mosq/SyncMgr (p2, c1, k60).
2025-11-06T12:32:29.90678 
2025-11-06T12:32:29.90678  msgbuf_pool_appl: need 117584 bytes memoryConf file /etc/debug.ini open success
2025-11-06T12:32:29.91188 Conf file /etc/debug.ini open success
2025-11-06T12:32:29.91538 timer.c:147 timer_server_init [3242] INFO:success to create pthread[548056820384]
2025-11-06T12:32:29.91634 Conf file /etc/debug.ini open success
2025-11-06T12:32:29.91726 1762432349: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:29.91833 1762432349: New client connected from 127.0.0.1 as mosq-Tq8b83Kj23VyGC5xPR (p2, c1, k60).
2025-11-06T12:32:29.93612 nr_commands=0,max_links=200
2025-11-06T12:32:29.93613 redirect_mode_set 140 mode=2
2025-11-06T12:32:29.93779 nr_commands=1,max_links=200
2025-11-06T12:32:29.93780 nr_commands=2,max_links=200
2025-11-06T12:32:29.93781 nr_commands=3,max_links=200
2025-11-06T12:32:29.96246 1762432349: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:29.96247 1762432349: New client connected from 127.0.0.1 as SWMgr_LIB_LOG_3235 (p2, c1, k60).
2025-11-06T12:32:29.96248 timer.c:147 timer_server_init [3235] INFO:success to create pthread[548589189792]
2025-11-06T12:32:29.96593 Start a new thread
2025-11-06T12:32:29.96594 Start a new thread success! tid=548589046432
2025-11-06T12:32:29.96595 Start a new thread
2025-11-06T12:32:29.96595 Start a new thread success! tid=548588903072
2025-11-06T12:32:29.96598 Get POTS.NUMS = 1
2025-11-06T12:32:29.96599 Get POTS.0.SOLUTION = Microsemi
2025-11-06T12:32:29.96600 SipwStartup, fetched maxPrtZips=1 
2025-11-06T12:32:29.96640 nr_commands=4,max_links=200
2025-11-06T12:32:29.96641 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:29.96642 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.96642 === MsgHandler::initTable : partNumber =3TG01797AHAA ===
2025-11-06T12:32:29.96643 enter getCurrentLineMap...
2025-11-06T12:32:29.96643 nr_commands=5,max_links=200
2025-11-06T12:32:29.97132 Get POTS.NUMS = 1
2025-11-06T12:32:29.97133 Get POTS.0.SOLUTION = Microsemi
2025-11-06T12:32:29.97133 
2025-11-06T12:32:29.97133  GVHW initialization, current onu_maxlines 1 is 
2025-11-06T12:32:29.97159 Get POTS.NUMS = 1
2025-11-06T12:32:29.97160 Get POTS.0.SOLUTION = Microsemi
2025-11-06T12:32:29.97160 nr_commands=6,max_links=200
2025-11-06T12:32:29.97161 Get POTS.0.SOLUTION = Microsemi
2025-11-06T12:32:29.97296 Create sipwQ =2
2025-11-06T12:32:29.97309 nr_commands=7,max_links=200
2025-11-06T12:32:29.97825 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97826 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97827 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97827 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97831 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97831 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97832 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97832 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97832 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97833 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97833 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97834 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97834 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97835 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97836 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97837 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97837 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97837 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97838 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97838 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97839 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97839 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97840 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97841 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97841 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97842 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97842 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97843 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97843 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97844 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97844 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97847 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97847 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97848 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97848 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97848 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97849 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97849 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97850 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97850 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97851 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97852 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97852 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97853 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97853 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97854 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97854 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97855 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97855 Conf file /etc/debug.ini open success
2025-11-06T12:32:29.97855 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97856 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97857 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97858 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97858 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97859 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97859 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97859 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97860 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97860 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97861 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97862 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97863 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97863 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97863 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97864 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97864 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97865 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97865 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97866 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97867 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97867 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97868 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97868 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97869 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97869 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97870 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97871 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97871 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97872 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97872 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97873 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97873 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97874 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97875 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97875 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97876 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97876 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97877 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97877 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97878 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97879 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97879 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97880 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97880 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97880 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97881 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97882 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97883 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97883 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97884 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97884 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97884 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97886 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97886 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97887 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97887 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.97888 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:29.98191 Remove led config file: No such file or directory
2025-11-06T12:32:29.98192 2025-11-06 12:32:29.979 [crit][vtsp]VTSP_init 1538
2025-11-06T12:32:29.98192 1762432349: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:29.98661 1762432349: New client connected from 127.0.0.1 as ContainerMgr_LIB_LOG_3241 (p2, c1, k60).
2025-11-06T12:32:30.02188 2025-11-06 12:32:30.019 [info][vtsp]VTSP_init 1642 maxCore:1
2025-11-06T12:32:30.02189 2025-11-06 12:32:30.019 [debug][vtsp]_VTSP_arbiterAlloc 327 G711U:500, G.711A:500 G.726: 500 G.729:500 
2025-11-06T12:32:30.02190 nr_commands=8,max_links=200
2025-11-06T12:32:30.02190 
2025-11-06T12:32:30.02190 #sipcommon_root start 
2025-11-06T12:32:30.02191 nr_commands=9,max_links=200
2025-11-06T12:32:30.02191 
2025-11-06T12:32:30.02192 #InitCommon start 
2025-11-06T12:32:30.02192 nr_commands=10,max_links=200
2025-11-06T12:32:30.02193 nr_commands=11,max_links=200
2025-11-06T12:32:30.02395 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.02396 1762432350: New client connected from 127.0.0.1 as FirewallMgr_LIB_LOG_3237 (p2, c1, k60).
2025-11-06T12:32:30.03240 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.03241 1762432350: New client connected from 127.0.0.1 as WebSocketServer_LIB_LOG_3230 (p2, c1, k60).
2025-11-06T12:32:30.03242 timer.c:453 unifytimer_server_init [3230] INFO:success to create pthread[548450761376]
2025-11-06T12:32:30.04172 nr_commands=12,max_links=200
2025-11-06T12:32:30.04221 [sys] yapi registerContainer(cid): 4
2025-11-06T12:32:30.04240 leave tm_event()
2025-11-06T12:32:30.04570 
2025-11-06T12:32:30.04571 #pmc start 
2025-11-06T12:32:30.04572 nr_commands=13,max_links=200
2025-11-06T12:32:30.04639 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:30.05419 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:30.05574 Conf file /etc/debug.ini open success
2025-11-06T12:32:30.06866 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.06887 1762432350: New client connected from 127.0.0.1 as AppMgr_LIB_LOG_3474 (p2, c1, k60).
2025-11-06T12:32:30.07176 
2025-11-06T12:32:30.07384 #vm start 
2025-11-06T12:32:30.07385 nr_commands=14,max_links=200
2025-11-06T12:32:30.07503 
2025-11-06T12:32:30.07504 #linetest start 
2025-11-06T12:32:30.07504 
2025-11-06T12:32:30.07505 SLID EnabledStart a new thread
2025-11-06T12:32:30.07505 nr_commands=15,max_links=200
2025-11-06T12:32:30.07506 Start a new thread success! tid=548467505824
2025-11-06T12:32:30.07506 Start a new thread
2025-11-06T12:32:30.07506 Start a new thread success! tid=548467362464
2025-11-06T12:32:30.08581 Conf file /etc/debug.ini open success
2025-11-06T12:32:30.08582 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.08622 1762432350: New client connected from 127.0.0.1 as mosq-kBlrjo1EkYSb4DKPLC (p2, c1, k60).
2025-11-06T12:32:30.08680 Conf file /etc/debug.ini open success
2025-11-06T12:32:30.09153 nr_commands=16,max_links=200
2025-11-06T12:32:30.09154 1762432350: Client mosq-kBlrjo1EkYSb4DKPLC disconnected.
2025-11-06T12:32:30.09594 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.11417 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.11418 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.11437 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.11438 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.11441 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.11822 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.11841 1762432350: New client connected from 127.0.0.1 as DMMgr_LIB_LOG_3240 (p2, c1, k60).
2025-11-06T12:32:30.14430 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.14432 1762432350: New client connected from 127.0.0.1 as VoiceMgr_LIB_LOG_3232 (p2, c1, k60).
2025-11-06T12:32:30.15789 hal_platform_get_encrypted_info get VoiceSolution in /etc/intsetting.fo failed
2025-11-06T12:32:30.15796 hal_platform_get_encrypted_info get VoiceSolution in /etc/intsetting.fo failed
2025-11-06T12:32:30.15800 hal_platform_get_intsetting_value get value by hwindex fail key VoiceSolution rc = -1 
2025-11-06T12:32:30.15822 hal_platform_get_encrypted_info get VoiceSolution in /etc/intsetting.fo failed
2025-11-06T12:32:30.15828 hal_platform_get_encrypted_info get VoiceSolution in /etc/intsetting.fo failed
2025-11-06T12:32:30.15832 hal_platform_get_intsetting_value get value by Default fail key VoiceSolution rc = -1 
2025-11-06T12:32:30.18187 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.18221 1762432350: New client connected from 127.0.0.1 as VoiceMgr (p2, c1, k60).
2025-11-06T12:32:30.19407 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T12:32:30.19408 
2025-11-06T12:32:30.19415 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T12:32:30.19425 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=16
2025-11-06T12:32:30.19425 
2025-11-06T12:32:30.19433 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T12:32:30.20485 1762432350: Client mosq-O3fa3zGbqqEQD84217 disconnected.
2025-11-06T12:32:30.24007 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.24023 1762432350: New client connected from 127.0.0.1 as mosq-EwyWd95PPk6LhU5dvY (p2, c1, k60).
2025-11-06T12:32:30.30092 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.30093 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.30094 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.30094 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.30095 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.30095 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.34429 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.34665 1762432350: New client connected from 127.0.0.1 as mosq-dcDXKnITqvdO2dPPXc (p2, c1, k60).
2025-11-06T12:32:30.35314 iptables v1.8.7 (legacy): Couldn't load target `TCP_MSS':No such file or directory
2025-11-06T12:32:30.35315 
2025-11-06T12:32:30.35315 Try `iptables -h' or 'iptables --help' for more information.
2025-11-06T12:32:30.35823 ip6tables v1.8.7 (legacy): Couldn't load target `TCP_MSS':No such file or directory
2025-11-06T12:32:30.35824 
2025-11-06T12:32:30.35825 Try `ip6tables -h' or 'ip6tables --help' for more information.
2025-11-06T12:32:30.36492 iptables: No chain/target/match by that name.
2025-11-06T12:32:30.37833 ip6tables: No chain/target/match by that name.
2025-11-06T12:32:30.39284 iptables: No chain/target/match by that name.
2025-11-06T12:32:30.41443 ip6tables: No chain/target/match by that name.
2025-11-06T12:32:30.45597 pcd: Rule service_init_conf: Success (Process /bin/init_conf.sh (3227)).
2025-11-06T12:32:30.45598 pcd: Starting process /webs/config/lighttpd (Rule service_lighttpd).
2025-11-06T12:32:30.58537 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.58539 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.58539 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.58593 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.58594 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.58594 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.63034 iptables: No chain/target/match by that name.
2025-11-06T12:32:30.63347 iptables: No chain/target/match by that name.
2025-11-06T12:32:30.63804 iptables: No chain/target/match by that name.
2025-11-06T12:32:30.64404 iptables: No chain/target/match by that name.
2025-11-06T12:32:30.64784 iptables: No chain/target/match by that name.
2025-11-06T12:32:30.65596 pcd: Rule service_lighttpd: Success (Process /webs/config/lighttpd (5058)).
2025-11-06T12:32:30.68002 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.68010 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.68020 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.68085 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.68092 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.68097 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.70949 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.70974 1762432350: New client connected from 127.0.0.1 as mosq-AXnNEafau2GjTb9pBQ (p2, c1, k60).
2025-11-06T12:32:30.82278 1762432350: Client mosq-EwyWd95PPk6LhU5dvY disconnected.
2025-11-06T12:32:30.82577 mosquitto:5358:<Message_Bus_Connect_Thread> begin to connect, address is tcp:host=127.0.0.1,port=5001,family=ipv4
2025-11-06T12:32:30.82921 mosquitto:5358:<Message_Bus_Connect_Thread> succeed to connect to dbus-daemon (tcp:host=127.0.0.1,port=5001,family=ipv4)
2025-11-06T12:32:30.82931 mosquitto:5358: <Message_Bus_Connect_Thread> connect thread finished
2025-11-06T12:32:30.83184 mosquitto:5367:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:30.83185 mosquitto:5367:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:30.86469 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.86471 1762432350: New client connected from 127.0.0.1 as mosq-TYIOyNltjALlCwzyuD (p2, c1, k60).
2025-11-06T12:32:30.88234 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.88236 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.88236 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.88353 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.88355 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.88355 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.90246 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.90247 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.90248 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.90262 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.90263 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.90265 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.96081 iptables: Bad rule (does a matching rule exist in that chain?).
2025-11-06T12:32:30.97121 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.97122 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:30.97122 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.97123 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.97133 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.97134 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:30.97135 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:30.97609 mosquitto:5488:<Message_Bus_Connect_Thread> begin to connect, address is tcp:host=127.0.0.1,port=5001,family=ipv4
2025-11-06T12:32:30.97676 iptables: No chain/target/match by that name.
2025-11-06T12:32:30.97882 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:30.98097 mosquitto:5488:<Message_Bus_Connect_Thread> succeed to connect to dbus-daemon (tcp:host=127.0.0.1,port=5001,family=ipv4)
2025-11-06T12:32:30.98098 mosquitto:5488: <Message_Bus_Connect_Thread> connect thread finished
2025-11-06T12:32:30.98098 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:30.98099 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:30.98128 mosquitto:5493:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:30.98150 mosquitto:5493:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:30.98750 1762432350: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:30.98780 1762432350: New client connected from 127.0.0.1 as mosq-rVdhcUwte9ElbTvN1S (p2, c1, k60).
2025-11-06T12:32:31.00151 hal_swm_get_permanent_info:read /configs/SWMState failed! ret=-1, read value[] 
2025-11-06T12:32:31.00401 ip6tables: No chain/target/match by that name.
2025-11-06T12:32:31.01568 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:31.01569 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:31.01569 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:31.01570 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:31.01570 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:31.01571 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:31.01847 hal_swm_get_permanent_info:<<read /configs/ModemSWMState  failed! ret=-1, read value[] 
2025-11-06T12:32:31.01886 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:31.01893 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:31.01897 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:31.01918 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:31.01919 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:31.01921 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:31.03369 hal_swm_get_permanent_info:<<ret=0, read value[False] 
2025-11-06T12:32:31.03556 hal_swm_get_active_partition_group: step into
2025-11-06T12:32:31.03562 hal_swm_read_permanent_info:step in.key[ActivePartitionGroup],value[]
2025-11-06T12:32:31.03571 hal_swm_read_permanent_info:get lock.
2025-11-06T12:32:31.03580 mtd_is_exist:NOT find NAND env partition[BootConfig],Errno[0,No error information]
2025-11-06T12:32:31.03589 swm_get_device_type:find EMMC env partition[/dev/block/BootConfig]
2025-11-06T12:32:31.03655 swm_emmc_read_env:find ok. ActivePartitionGroup=0
2025-11-06T12:32:31.03658 swm_emmc_read_env:step out.key[ActivePartitionGroup],value[0],ret[0]
2025-11-06T12:32:31.03660 hal_swm_read_permanent_info:unlock.
2025-11-06T12:32:31.05568 hal_swm_get_permanent_info:<<ret=0, read value[5GGW3-OMNI-1_R220200BhgT0301E0287] 
2025-11-06T12:32:31.06698 hal_swm_get_permanent_info:<<ret=0, read value[5GGW3-OMNI-1_R220200BhgT0301E0287] 
2025-11-06T12:32:31.07696 1762432351: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:31.07715 1762432351: New client connected from 127.0.0.1 as mosq-xjQcmP780SDxBvfXpg (p2, c1, k60).
2025-11-06T12:32:31.08125 hal_swm_get_permanent_info:<<ret=0, read value[Committed] 
2025-11-06T12:32:31.08621 timer.c:147 timer_server_init [3474] INFO:success to create pthread[548466932384]
2025-11-06T12:32:31.08913 1762432351: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:31.08930 1762432351: New client connected from 127.0.0.1 as mosq-y7HKazjXQhnrvMeZM9 (p2, c1, k60).
2025-11-06T12:32:31.10063 hal_swm_get_permanent_info:<<ret=0, read value[5GGW3-OMNI-1_R220200BhgT0301E0287] 
2025-11-06T12:32:31.12466 hal_swm_get_permanent_info:<<ret=0, read value[A] 
2025-11-06T12:32:31.13438 hal_swm_get_permanent_info:<<ret=0, read value[A] 
2025-11-06T12:32:31.13644 date: unrecognized option: k
2025-11-06T12:32:31.13902 BusyBox v1.34.1 (2022-05-07 04:54:22 UTC) multi-call binary.
2025-11-06T12:32:31.13903 
2025-11-06T12:32:31.13903 Usage: date [OPTIONS] [+FMT] [[-s] TIME]
2025-11-06T12:32:31.13904 
2025-11-06T12:32:31.13904 Display time (using +FMT), or set time
2025-11-06T12:32:31.13905 
2025-11-06T12:32:31.13905 	-u		Work in UTC (don't convert to local time)
2025-11-06T12:32:31.13906 	[-s] TIME	Set time to TIME
2025-11-06T12:32:31.13906 	-d TIME		Display TIME, not 'now'
2025-11-06T12:32:31.13906 	-D FMT		FMT (strptime format) for -s/-d TIME conversion
2025-11-06T12:32:31.13907 	-r FILE		Display last modification time of FILE
2025-11-06T12:32:31.13907 	-R		Output RFC-2822 date
2025-11-06T12:32:31.13908 	-I[SPEC]	Output ISO-8601 date
2025-11-06T12:32:31.13908 			SPEC=date (default), hours, minutes, seconds or ns
2025-11-06T12:32:31.13909 
2025-11-06T12:32:31.13909 Recognized TIME formats:
2025-11-06T12:32:31.13909 	@seconds_since_1970
2025-11-06T12:32:31.13910 	hh:mm[:ss]
2025-11-06T12:32:31.13910 	[YYYY.]MM.DD-hh:mm[:ss]
2025-11-06T12:32:31.13912 	YYYY-MM-DD hh:mm[:ss]
2025-11-06T12:32:31.13912 	[[[[[YY]YY]MM]DD]hh]mm[.ss]
2025-11-06T12:32:31.14375 pcd: Rule service_updatedb: Success (Process /bin/updatedb.sh (3224)).
2025-11-06T12:32:31.14586 hal_swm_get_permanent_info:<<ret=0, read value[False] 
2025-11-06T12:32:31.16151 hal_swm_get_permanent_info:<<ret=0, read value[Disable] 
2025-11-06T12:32:31.16652 hal_swm_get_permanent_info:<<ret=0, read value[NULL] 
2025-11-06T12:32:31.17470 hal_swm_get_permanent_info:read /configs/SWMState failed! ret=-1, read value[] 
2025-11-06T12:32:31.19535 hal_swm_get_permanent_info:<<read /configs/ModemSWMState  failed! ret=-1, read value[] 
2025-11-06T12:32:31.19553 hal_swm_read_permanent_info:step in.key[ActivatingAlternativePartition],value[]
2025-11-06T12:32:31.19567 hal_swm_read_permanent_info:get lock.
2025-11-06T12:32:31.19723 swm_emmc_read_env:find ok. ActivatingAlternativePartition=false
2025-11-06T12:32:31.19727 swm_emmc_read_env:step out.key[ActivatingAlternativePartition],value[false],ret[0]
2025-11-06T12:32:31.19746 hal_swm_read_permanent_info:unlock.
2025-11-06T12:32:31.21312 hal_swm_get_permanent_info:<<ret=0, read value[True] 
2025-11-06T12:32:31.24803 hal_swm_get_permanent_info:<<ret=0, read value[NULL] 
2025-11-06T12:32:31.25902 hal_swm_get_permanent_info:<<ret=0, read value[False] 
2025-11-06T12:32:31.27431 hal_swm_get_permanent_info:<<ret=0, read value[NULL] 
2025-11-06T12:32:31.29747 hal_swm_get_permanent_info:<<ret=0, read value[False] 
2025-11-06T12:32:31.30925 hal_swm_get_permanent_info:<<ret=0, read value[False] 
2025-11-06T12:32:31.31075 [33m[2025/11/06 12:32:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548467075744 successfully."
2025-11-06T12:32:31.31076 [33m[2025/11/06 12:32:31:   smi_tr69.cpp: 505][0m INFO: "Create listenThread thread successfully, threadID=548467075744"
2025-11-06T12:32:31.31077 [33m[2025/11/06 12:32:31:   smi_tr69.cpp: 551][0m INFO: "Register all OID Callback success by App: 'AppMgr_3474_847_Socket', start loop\n"
2025-11-06T12:32:31.31077 [debug] CFGMQTT cfg_mqtt_init Init mosuqittio begin
2025-11-06T12:32:31.31078 [info] CFGMQTT l_host = 127.0.0.1, l_port = 1883 
2025-11-06T12:32:31.31078 [info] CFGMQTT  oid =47, type=3, l_oidPath=/M47
2025-11-06T12:32:31.31078 [info] CFGMQTT connect mqtt server success
2025-11-06T12:32:31.32602 hal_swm_get_permanent_info:<<ret=0, read value[NULL] 
2025-11-06T12:32:31.34481 pcd: Starting process /usr/bin/raccess (Rule service_raccess).
2025-11-06T12:32:31.34482 pcd: Starting process /usr/bin/ddm (Rule service_ddm).
2025-11-06T12:32:31.34483 pcd: Starting process /usr/bin/WifiMgr (Rule service_WifiMgr).
2025-11-06T12:32:31.34483 pcd: Starting process /usr/bin/modemAgt (Rule service_ModemAgent).
2025-11-06T12:32:31.34484 pcd: Starting process /usr/bin/ha_board (Rule service_HABoard).
2025-11-06T12:32:31.34484 pcd: Starting process /bin/em_auto_startup_check.sh (Rule service_EM_FLAG).
2025-11-06T12:32:31.35726 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:31.38541 pcd: Rule service_EM_FLAG: Success (Process /bin/em_auto_startup_check.sh (5926)).
2025-11-06T12:32:31.38542 pcd: Rule service_HABoard: Success (Process /usr/bin/ha_board (5925)).
2025-11-06T12:32:31.38543 pcd: Rule service_ModemAgent: Success (Process /usr/bin/modemAgt (5923)).
2025-11-06T12:32:31.38543 pcd: Rule service_WifiMgr: Success (Process /usr/bin/WifiMgr (5922)).
2025-11-06T12:32:31.38544 pcd: Rule service_ddm: Success (Process /usr/bin/ddm (5921)).
2025-11-06T12:32:31.38544 pcd: Rule service_raccess: Success (Process /usr/bin/raccess (5920)).
2025-11-06T12:32:31.38545 pcd: Starting process /usr/bin/run_nva.sh (Rule service_NVA).
2025-11-06T12:32:31.40477 hal_swm_get_permanent_info:read /configs/SWMState failed! ret=-1, read value[] 
2025-11-06T12:32:31.43640 hal_swm_get_permanent_info:<<read /configs/ModemSWMState  failed! ret=-1, read value[] 
2025-11-06T12:32:31.48775 hal_swm_get_permanent_info:read /configs/SWMState failed! ret=-1, read value[] 
2025-11-06T12:32:31.52762 hal_swm_get_permanent_info:<<read /configs/ModemSWMState  failed! ret=-1, read value[] 
2025-11-06T12:32:31.53409 iptables v1.8.7 (legacy): Couldn't load target `SUB_DOS_PROT_IGMP':No such file or directory
2025-11-06T12:32:31.53411 
2025-11-06T12:32:31.53411 Try `iptables -h' or 'iptables --help' for more information.
2025-11-06T12:32:31.56791 raccess pid's Count [1]
2025-11-06T12:32:31.56831 iptables: No chain/target/match by that name.
2025-11-06T12:32:31.56999 hal_swm_get_permanent_info:<<ret=0, read value[False] 
2025-11-06T12:32:31.58615 pcd: Rule service_NVA: Success (Process /usr/bin/run_nva.sh (5938)).
2025-11-06T12:32:31.58616 pcd: Starting process /usr/bin/lanhostd (Rule service_lanhostd).
2025-11-06T12:32:31.58616 pcd: Starting process /usr/bin/run_aiagent.sh (Rule service_ai-agent).
2025-11-06T12:32:31.59345 1762432351: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:31.59356 1762432351: New client connected from 127.0.0.1 as raccess_LIB_LOG_5920 (p2, c1, k60).
2025-11-06T12:32:31.60772 hal_swm_get_permanent_info:<<ret=0, read value[S01] 
2025-11-06T12:32:31.61276 iptables: No chain/target/match by that name.
2025-11-06T12:32:31.64772 hal_swm_get_permanent_info:read /configs/SWMState failed! ret=-1, read value[] 
2025-11-06T12:32:31.69036 hal_swm_get_permanent_info:<<read /configs/ModemSWMState  failed! ret=-1, read value[] 
2025-11-06T12:32:31.74257 hal_swm_get_permanent_info:read /configs/SWMState failed! ret=-1, read value[] 
2025-11-06T12:32:31.75377 [33m[2025/11/06 13:32:31:   smi_util.cpp:  29][0m INFO: "Create thread = 547604892320 successfully."
2025-11-06T12:32:31.75378 [33m[2025/11/06 13:32:31:   smi_tr69.cpp: 505][0m INFO: "Create listenThread thread successfully, threadID=547604892320"
2025-11-06T12:32:31.75378 [33m[2025/11/06 13:32:31:   smi_tr69.cpp: 551][0m INFO: "Register all OID Callback success by App: 'VoiceMgr_3232_203_Socket', start loop\n"
2025-11-06T12:32:31.75385 [33m[2025/11/06 13:32:31:   smi_tr69.cpp:pidof command =pidof ddm | wc -w
2025-11-06T12:32:31.78667 hal_swm_get_permanent_info:<<read /configs/ModemSWMState  failed! ret=-1, read value[] 
2025-11-06T12:32:31.78900 pcd: Rule service_ai-agent: Success (Process /usr/bin/run_aiagent.sh (6051)).
2025-11-06T12:32:31.78901 pcd: Rule service_lanhostd: Success (Process /usr/bin/lanhostd (6050)).
2025-11-06T12:32:31.78901 pcd: Starting process /usr/bin/ecd (Rule service_ECD).
2025-11-06T12:32:31.83236 hal_swm_get_permanent_info:<<ret=0, read value[NULL] 
2025-11-06T12:32:31.89351 1762432351: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:31.89352 1762432351: New client connected from 127.0.0.1 as ddm_LIB_LOG_5921 (p2, c1, k60).
2025-11-06T12:32:31.89392 Conf file /etc/debug.ini open success
2025-11-06T12:32:31.89532 hal_swm_get_permanent_info:<<ret=0, read value[NULL] 
2025-11-06T12:32:31.90524 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:31.91103 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:31.91370 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:31.91378 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:31.92676 1762432351: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:31.92783 1762432351: New client connected from 127.0.0.1 as nva_LIB_LOG_5938 (p2, c1, k60).
2025-11-06T12:32:31.93241 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:31.95419 /etc/ssh/sshd_config_ext line 30: Deprecated option UsePrivilegeSeparation
2025-11-06T12:32:31.95420 /etc/ssh/sshd_config_ext line 32: Unsupported option PrintLastLog
2025-11-06T12:32:31.95423 /etc/ssh/sshd_config_ext line 37: Deprecated option RhostsRSAAuthentication
2025-11-06T12:32:31.98107 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:31.98410 Sorry, rule does not exist.
2025-11-06T12:32:31.98675 ActivePartitionGroup=0
2025-11-06T12:32:31.98676 ActivatingAlternativePartition=false
2025-11-06T12:32:31.98676 Start a new thread
2025-11-06T12:32:31.98810 Start a new thread success! tid=548588616352
2025-11-06T12:32:31.98811 Start a new thread
2025-11-06T12:32:31.98811 Start a new thread success! tid=548588472992
2025-11-06T12:32:31.98815 sal_dmmgr_setServiceManageCfg set initial ssh object
2025-11-06T12:32:31.98815 enable:1 ,port :22, idletime :900 
2025-11-06T12:32:31.98816 count = 1
2025-11-06T12:32:31.98816 [33m[2025/11/06 13:32:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548618070688 successfully."
2025-11-06T12:32:31.98817 [33m[2025/11/06 13:32:31:   smi_tr69.cpp: 505][0m INFO: "Create listenThread thread successfully, threadID=548618070688"
2025-11-06T12:32:31.98820 [33m[2025/11/06 13:32:31:   smi_tr69.cpp: 551][0m INFO: "Register all OID Callback success by App: 'DMMgr_3240_431_Socket', start loop\n"
2025-11-06T12:32:31.98821 [debug] CFGMQTT cfg_mqtt_init Init mosuqittio begin
2025-11-06T12:32:31.98821 timer.c:147 timer_server_init [3240] INFO:success to create pthread[548617927328]
2025-11-06T12:32:31.99077 pcd: Rule service_ECD: Success (Process /usr/bin/ecd (6215)).
2025-11-06T12:32:31.99077 pcd: Starting process /usr/bin/run_aicontroller.sh (Rule service_ai_controller).
2025-11-06T12:32:31.99242 1762432351: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:31.99243 1762432351: New client connected from 127.0.0.1 as mosq-S7H95vFhO6b43ccdwn (p2, c1, k60).
2025-11-06T12:32:32.00560 hal_swm_save_permanent_info:>>key[SWMState]value[Committed],SWMENV_READ_FILE_EXPIRED[5000000 us],SWMENV_READ_FILE_INTERVAL[10000 us] max_retry[500]
2025-11-06T12:32:32.00659 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.00660 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.00661 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:32.00661 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.00662 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.00662 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:32.00757 hal_platform_get_encrypted_info get SavePasswordInSysCfgDB in /etc/intsecurity.fo failed
2025-11-06T12:32:32.00759 hal_platform_get_encrypted_info get SavePasswordInSysCfgDB in /etc/intsecurity.fo failed
2025-11-06T12:32:32.01436 [33m[2025/11/06 13:32:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:32.01436 [33m[2025/11/06 13:32:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:32.01437 [33m[2025/11/06 13:32:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:32.01437 [33m[2025/11/06 13:32:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:32.01438 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:32.01678 hal_platform_translate_sw_version input_sw_version=5GGW3-OMNI-1_R220200BhgT0301E0287
2025-11-06T12:32:32.01690 hal_platform_translate_sw_version SWVersionPattern=$LOADTYPE{1}.$RELEASE{2}$MAJOR{2}.$MINOR{2}.$EDITION{4}
2025-11-06T12:32:32.01702 hal_platform_translate_sw_version output_sw_version=1.2202.00.0287
2025-11-06T12:32:32.04658 Sorry, rule does not exist.
2025-11-06T12:32:32.05396 run nwhed...
2025-11-06T12:32:32.07147 hal_swm_save_permanent_info:<<key[SWMState] value[Committed] 0*10000 us,max_retry[500]
2025-11-06T12:32:32.07511 hal_platform_translate_sw_version input_sw_version=5GGW3-OMNI-1_R220200BhgT0301E0287
2025-11-06T12:32:32.07512 hal_platform_translate_sw_version SWVersionPattern=$LOADTYPE{1}.$RELEASE{2}$MAJOR{2}.$MINOR{2}.$EDITION{4}
2025-11-06T12:32:32.07513 hal_platform_translate_sw_version output_sw_version=1.2202.00.0287
2025-11-06T12:32:32.07605 hal_swm_save_permanent_info:>>key[LastState]value[S01],SWMENV_READ_FILE_EXPIRED[5000000 us],SWMENV_READ_FILE_INTERVAL[10000 us] max_retry[500]
2025-11-06T12:32:32.07795 Unable to load host key: /etc/ssh/ssh_host_ecdsa_key
2025-11-06T12:32:32.08492 cmd is vopm gmi reg
2025-11-06T12:32:32.08493 
2025-11-06T12:32:32.08909 Sorry, rule does not exist.
2025-11-06T12:32:32.08977 Creating preload dispatch table
2025-11-06T12:32:32.11084 cmd is vopm gmi xml /configs/alcatel/config/ftpprofile.xml
2025-11-06T12:32:32.11085 
2025-11-06T12:32:32.12296 hal_swm_save_permanent_info:<<key[LastState] value[S01] 0*10000 us,max_retry[500]
2025-11-06T12:32:32.12662 hal_platform_translate_sw_version input_sw_version=5GGW3-OMNI-1_R220200BhgT0301E0287
2025-11-06T12:32:32.12674 hal_platform_translate_sw_version SWVersionPattern=$LOADTYPE{1}.$RELEASE{2}$MAJOR{2}.$MINOR{2}.$EDITION{4}
2025-11-06T12:32:32.12686 hal_platform_translate_sw_version output_sw_version=1.2202.00.0287
2025-11-06T12:32:32.14682 Adding preload dispatch entry for /1/admin-blacklist
2025-11-06T12:32:32.14683 Adding preload dispatch entry for /1/admin-blacklist
2025-11-06T12:32:32.14684 Adding preload dispatch entry for /debug/ap_capabilities
2025-11-06T12:32:32.14684 Adding preload dispatch entry for /1/aps/*/*/*/*/*/*/*/*
2025-11-06T12:32:32.14684 Adding preload dispatch entry for /debug/cac_request
2025-11-06T12:32:32.14685 Adding preload dispatch entry for /debug/cac_termination
2025-11-06T12:32:32.14685 Adding preload dispatch entry for /debug/ch_scan_request
2025-11-06T12:32:32.14686 Adding preload dispatch entry for /debug/ch_scan_report
2025-11-06T12:32:32.14686 Adding preload dispatch entry for /debug/aps
2025-11-06T12:32:32.14687 Adding preload dispatch entry for /debug/ap_remove
2025-11-06T12:32:32.14687 Adding preload dispatch entry for /debug/backhaul-steer-enable
2025-11-06T12:32:32.14688 Adding preload dispatch entry for /debug/backhaul-steer-enable
2025-11-06T12:32:32.14688 Adding preload dispatch entry for /debug/backhaul-steer
2025-11-06T12:32:32.14690 Adding preload dispatch entry for /debug/backhaul-steer
2025-11-06T12:32:32.14691 Adding preload dispatch entry for /debug/current-op-channel
2025-11-06T12:32:32.14691 Adding preload dispatch entry for /debug/cac_data
2025-11-06T12:32:32.14692 Adding preload dispatch entry for /debug/steering
2025-11-06T12:32:32.14692 Adding preload dispatch entry for /debug/global_steer_state
2025-11-06T12:32:32.14695 Adding preload dispatch entry for /debug/single_ap_steer_state
2025-11-06T12:32:32.14696 Adding preload dispatch entry for /debug/backoff_state
2025-11-06T12:32:32.14696 Adding preload dispatch entry for /debug/free_roaming_state
2025-11-06T12:32:32.14697 Adding preload dispatch entry for /debug/rssi_threshold_dbm
2025-11-06T12:32:32.14697 Adding preload dispatch entry for /debug/multi_ap_steer_state
2025-11-06T12:32:32.14698 Adding preload dispatch entry for /debug/roaming_margin
2025-11-06T12:32:32.14698 Adding preload dispatch entry for /debug/idle_steer_state
2025-11-06T12:32:32.14699 Adding preload dispatch entry for /debug/idle_threshold
2025-11-06T12:32:32.14699 Adding preload dispatch entry for /debug/btm_disassoc_timer
2025-11-06T12:32:32.14699 Adding preload dispatch entry for /debug/free_roaming_time
2025-11-06T12:32:32.14700 Adding preload dispatch entry for /debug/steer_sys_reset
2025-11-06T12:32:32.14700 Adding preload dispatch entry for /debug/free_roaming_threshold
2025-11-06T12:32:32.14701 Adding preload dispatch entry for /debug/ping_pong
2025-11-06T12:32:32.14702 Adding preload dispatch entry for /debug/ping_pong_offset_cal
2025-11-06T12:32:32.14702 Adding preload dispatch entry for /debug/bsteer_decision_window
2025-11-06T12:32:32.14702 Adding preload dispatch entry for /debug/bsteer_decision_chance
2025-11-06T12:32:32.14704 Adding preload dispatch entry for /debug/roaming_back_check
2025-11-06T12:32:32.14704 Adding preload dispatch entry for /debug/min_safe_rssi_2g
2025-11-06T12:32:32.14705 Adding preload dispatch entry for /debug/ping_pong_check_5g
2025-11-06T12:32:32.16813 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.16847 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.16848 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:32.16849 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.16849 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.16850 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:32.17864 Adding preload dispatch entry for /debug/ping_pong_check_2g
2025-11-06T12:32:32.17865 Adding preload dispatch entry for /debug/nva_steering
2025-11-06T12:32:32.17866 Adding preload dispatch entry for /debug/steering_cat
2025-11-06T12:32:32.17866 Adding preload dispatch entry for /debug/msteer_5g_rssi
2025-11-06T12:32:32.17867 Adding preload dispatch entry for /debug/rrm_en
2025-11-06T12:32:32.17867 Adding preload dispatch entry for /debug/configdb
2025-11-06T12:32:32.17868 Adding preload dispatch entry for /debug/configdb
2025-11-06T12:32:32.17868 Adding preload dispatch entry for /debug/fronthaul-management
2025-11-06T12:32:32.17868 Adding preload dispatch entry for /debug/fronthaul-management
2025-11-06T12:32:32.17869 Adding preload dispatch entry for /debug/graph
2025-11-06T12:32:32.17869 Adding preload dispatch entry for /debug/port_state
2025-11-06T12:32:32.17870 Adding preload dispatch entry for /debug/unassoc-metrics
2025-11-06T12:32:32.17870 Adding preload dispatch entry for /debug/unassoc-metrics
2025-11-06T12:32:32.17872 Adding preload dispatch entry for /debug/ap_metrics_data
2025-11-06T12:32:32.17872 Adding preload dispatch entry for /debug/ap_metrics_query
2025-11-06T12:32:32.17873 Adding preload dispatch entry for /debug/map-cfg
2025-11-06T12:32:32.17873 Adding preload dispatch entry for /debug/ch_scan_policy
2025-11-06T12:32:32.17874 Adding preload dispatch entry for /debug/nvamgmt
2025-11-06T12:32:32.17875 Adding preload dispatch entry for /1/log-config
2025-11-06T12:32:32.19077 pcd: Rule service_SWMgr: Success (Process /bin/start_swmgr.sh (3235)).
2025-11-06T12:32:32.19078 pcd: Rule service_ai_controller: Success (Process /usr/bin/run_aicontroller.sh (6336)).
2025-11-06T12:32:32.22137 1762432352: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:32.22392 1762432352: New client connected from 127.0.0.1 as ecd_LIB_LOG_6215 (p2, c1, k60).
2025-11-06T12:32:32.29017 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:32.29666 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:32.29947 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:32.29957 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:32.30832 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:32.35063 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:32.39077 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.39078 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.39079 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:32.39092 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.39203 pcd: Starting process /usr/bin/CtrlDeviceMgr (Rule service_CtrlDeviceMgr).
2025-11-06T12:32:32.39204 pcd: Starting process /usr/bin/CellularMgr (Rule service_CellularMgr).
2025-11-06T12:32:32.39205 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:32.39205 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:32.40468 1762432352: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:32.40469 1762432352: New client connected from 127.0.0.1 as rgwd_LIB_LOG_20607 (p2, c1, k60).
2025-11-06T12:32:32.42733 [33m[2025/11/06 13:32:32:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:32.42733 [33m[2025/11/06 13:32:32:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:32.42734 [33m[2025/11/06 13:32:32:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:32.42734 [33m[2025/11/06 13:32:32:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:32.42735 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:32.42851 [33m[2025/11/06 13:32:32:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:32.43881 Conf file /etc/debug.ini open success
2025-11-06T12:32:32.44095 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:32.44184 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:32.44194 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:32.44749 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:32.46626 modem agent starting ... 
2025-11-06T12:32:32.46873 1762432352: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:32.46874 1762432352: New client connected from 127.0.0.1 as modemAgt_LIB_LOG_5923 (p2, c1, k60).
2025-11-06T12:32:32.48602 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:32.54295 timer.c:147 timer_server_init [5923] INFO:success to create pthread[548543089312]
2025-11-06T12:32:32.59339 pcd: Rule service_CtrlDeviceMgr: Success (Process /usr/bin/CtrlDeviceMgr (6673)).
2025-11-06T12:32:32.59341 pcd: Starting process /usr/bin/homeagent (Rule service_HomeAgent).
2025-11-06T12:32:32.62669 pcd: Rule service_HomeAgent: Success (Process /usr/bin/homeagent (6796)).
2025-11-06T12:32:32.64422 22, path \n"
2025-11-06T12:32:32.64423 [33m[2025/11/06 13:32:32:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:32.64423 [33m[2025/11/06 13:32:32:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:32.64424 [33m[2025/11/06 13:32:32:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:32.64424 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:32.64425 [33m[2025/11/06 13:32:32:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:32.64426 [33m[2025/11/06 13:32:32:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:32.64426 [33m[2025/11/06 13:32:32:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:32.64427 [33m[2025/11/06 13:32:32:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:32.64431 [33m[2025/11/06 13:32:32:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:32.66886 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:32.66985 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:32.67130 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:32.67157 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:32.67163 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:32.67329 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:32.67558 13:32:32 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:32.68010 Conf file /etc/debug.ini open success
2025-11-06T12:32:32.70029 1762432352: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:32.70030 1762432352: New client connected from 127.0.0.1 as lanhostd_LIB_LOG_6050 (p2, c1, k60).
2025-11-06T12:32:32.70536 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T12:32:32.70537 13:32:32 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:32.70980 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:32.72303 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T12:32:32.77844 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T12:32:32.77908 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T12:32:32.98882 UploadMgr::UploadMgr 31
2025-11-06T12:32:32.98948 Start a new thread
2025-11-06T12:32:32.98949 Start a new thread success! tid=548588329632
2025-11-06T12:32:32.98949 Start a new thread
2025-11-06T12:32:32.98950 Start a new thread success! tid=548588186272
2025-11-06T12:32:33.02731 13:32:33 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:33.03235 cp: can't stat '/configs//SWMStateBpOeng': No such file or directory
2025-11-06T12:32:33.03589 /bin/cp -p -- /configs//SWMStateBpOeng /swr/configs_backup//
2025-11-06T12:32:33.04916 cp: can't stat '/configs//SWMStateBpOeng': No such file or directory
2025-11-06T12:32:33.06142 Conf file /etc/debug.ini open success
2025-11-06T12:32:33.09701 1762432353: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:33.09726 1762432353: New client connected from 127.0.0.1 as CtrlDeviceMgr_LIB_LOG_6673 (p2, c1, k60).
2025-11-06T12:32:33.17103 1762432353: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:33.17142 1762432353: New client connected from 127.0.0.1 as mosq-RYTYuWHT8LQTCDDaO0 (p2, c1, k60).
2025-11-06T12:32:33.17436 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.18750 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.18750 13:32:33 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:33.18751 Conf file /etc/debug.ini open success
2025-11-06T12:32:33.18751 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:33.18752 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:33.18752 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.18753 /bin/cp -p -- /configs//easymesh/ecd_dbg_db.json /swr/configs_backup//easymesh/
2025-11-06T12:32:33.19345 1762432353: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:33.19386 1762432353: New client connected from 127.0.0.1 as CellularMgr_LIB_LOG_6674 (p2, c1, k60).
2025-11-06T12:32:33.19429 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T12:32:33.19430 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T12:32:33.20104 /bin/fsync /swr/configs_backup//easymesh/ecd_dbg_db.json
2025-11-06T12:32:33.20149 timer.c:147 timer_server_init [6674] INFO:success to create pthread[547905530528]
2025-11-06T12:32:33.20241 1762432353: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:33.20338 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:33.20339 22, path \n"
2025-11-06T12:32:33.20340 [33m[2025/11/06 13:32:32:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:33.20340 [33m[2025/11/06 13:32:32:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:33.20341 [33m[2025/11/06 13:32:32:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:33.20341 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:33.20342 [33m[2025/11/06 13:32:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:33.20343 [33m[2025/11/06 13:32:33:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:33.20343 [33m[2025/11/06 13:32:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:33.20346 [33m[2025/11/06 13:32:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:33.20347 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:33.20347 1762432353: New client connected from 127.0.0.1 as mosq-eOilwikOpY58TFfYBM (p2, c1, k60).
2025-11-06T12:32:33.20687 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.21106 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.21664 hal_platform_get_encrypted_info get VoiceSolution in /etc/intsetting.fo failed
2025-11-06T12:32:33.21665 hal_platform_get_encrypted_info get VoiceSolution in /etc/intsetting.fo failed
2025-11-06T12:32:33.21665 hal_platform_get_intsetting_value get value by hwindex fail key VoiceSolution rc = -1 
2025-11-06T12:32:33.21679 hal_platform_get_encrypted_info get VoiceSolution in /etc/intsetting.fo failed
2025-11-06T12:32:33.21679 hal_platform_get_encrypted_info get VoiceSolution in /etc/intsetting.fo failed
2025-11-06T12:32:33.21681 hal_platform_get_intsetting_value get value by Default fail key VoiceSolution rc = -1 
2025-11-06T12:32:33.23216 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.23398 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.23497 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:33.23498 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:33.23916 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.24536 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:33.25626 Adding preload dispatch entry for /1/log-level
2025-11-06T12:32:33.25627 Adding preload dispatch entry for /1/log-path
2025-11-06T12:32:33.25627 Adding preload dispatch entry for /debug/context
2025-11-06T12:32:33.25628 Adding preload dispatch entry for /1/topology
2025-11-06T12:32:33.25628 Adding preload dispatch entry for /1/version
2025-11-06T12:32:33.25629 Conf file /etc/debug.ini open success
2025-11-06T12:32:33.25798 timer.c:147 timer_server_init [6673] INFO:success to create pthread[548644506272]
2025-11-06T12:32:33.29451 13:32:33 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:33.29584 cp: can't stat '/configs//SWMStatekkCIAH': No such file or directory
2025-11-06T12:32:33.29726 /bin/cp -p -- /configs//SWMStatekkCIAH /swr/configs_backup//
2025-11-06T12:32:33.30682 cp: can't stat '/configs//SWMStatekkCIAH': No such file or directory
2025-11-06T12:32:33.31664 /bin/cp -p -- /configs//SWMState /swr/configs_backup//
2025-11-06T12:32:33.32828 /bin/fsync /swr/configs_backup//SWMState
2025-11-06T12:32:33.33736 [33m[2025/11/06 13:32:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:33.33736 [33m[2025/11/06 13:32:33:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:33.33737 [33m[2025/11/06 13:32:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:33.33737 [33m[2025/11/06 13:32:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:33.33738 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:33.33766 [33m[2025/11/06 13:32:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:33.33767 [33m[2025/11/06 13:32:33:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:33.33770 [33m[2025/11/06 13:32:33:   smi_tr69.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.34129 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.34223 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:33.34224 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:33.34603 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.35427 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:33.38412 1762432353: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:33.38451 1762432353: New client connected from 127.0.0.1 as mosq/LanhostMgr (p2, c1, k60).
2025-11-06T12:32:33.41628 rgwd:20607:<Message_Bus_Connect_Thread> begin to connect, address is tcp:host=127.0.0.1,port=5001,family=ipv4
2025-11-06T12:32:33.42434 rgwd:20607:<Message_Bus_Connect_Thread> succeed to connect to dbus-daemon (tcp:host=127.0.0.1,port=5001,family=ipv4)
2025-11-06T12:32:33.42435 rgwd:20607: <Message_Bus_Connect_Thread> connect thread finished
2025-11-06T12:32:33.42527 rgwd:7386:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:33.42540 rgwd:7386:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:33.43688 1762432353: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:33.43704 1762432353: New client connected from 127.0.0.1 as mosq-Z8yTjaS6IgkfyLjNs2 (p2, c1, k60).
2025-11-06T12:32:33.51057 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.51233 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.51329 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:33.51330 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:33.51746 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.52529 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:33.52540 :  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:33.52541 [33m[2025/11/06 13:32:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:33.52541 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:33.52542 [33m[2025/11/06 13:32:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:33.52543 [33m[2025/11/06 13:32:33:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:33.52543 [33m[2025/11/06 13:32:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:33.52544 [33m[2025/11/06 13:32:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:33.52544 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:33.66139 1762432353: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:33.66140 1762432353: New client connected from 127.0.0.1 as mosq-3RIdjN2UsFtTa29JmY (p2, c1, k60).
2025-11-06T12:32:33.66141 [debug] CFGMQTT cfg_mqtt_init Init mosuqittio begin
2025-11-06T12:32:33.66142 [info] CFGMQTT l_host = 127.0.0.1, l_port = 1883 
2025-11-06T12:32:33.66142 [info] CFGMQTT  oid =102, type=3, l_oidPath=/M102
2025-11-06T12:32:33.66143 [info] CFGMQTT  oid =392, type=3, l_oidPath=/M392
2025-11-06T12:32:33.66143 [info] CFGMQTT  oid =430, type=3, l_oidPath=/M430
2025-11-06T12:32:33.66144 [info] CFGMQTT  oid =399, type=3, l_oidPath=/M399
2025-11-06T12:32:33.66144 [info] CFGMQTT connect mqtt server success
2025-11-06T12:32:33.66144 [debug] CFGMQTT Mod cb, oid = 102
2025-11-06T12:32:33.66650 uci: Entry not found
2025-11-06T12:32:33.67008 uci: Entry not found
2025-11-06T12:32:33.67383 uci: Entry not found
2025-11-06T12:32:33.67993 uci: Entry not found
2025-11-06T12:32:33.68126 [33m[2025/11/06 13:32:33:   smi_util.cpp:  29][0m INFO: "Create thread = 547905243808 successfully."
2025-11-06T12:32:33.68127 [33m[2025/11/06 13:32:33:   smi_tr69.cpp: 505][0m INFO: "Create listenThread thread successfully, threadID=547905243808"
2025-11-06T12:32:33.68127 [33m[2025/11/06 13:32:33:   smi_tr69.cpp: 551][0m INFO: "Register all OID Callback success by App: 'CellularMgr_6674_566_Socket', start loop\n"
2025-11-06T12:32:33.68518 [debug] CfgMgrhal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.68783 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.68785 uci: Entry not found
2025-11-06T12:32:33.68860 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:33.68861 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:33.69364 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.69890 uci: Entry not found
2025-11-06T12:32:33.70423 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:33.70466 uci: Entry not found
2025-11-06T12:32:33.70783 uci: Entry not found
2025-11-06T12:32:33.71541 uci: Entry not found
2025-11-06T12:32:33.72475 uci: Entry not found
2025-11-06T12:32:33.73751 uci: Entry not found
2025-11-06T12:32:33.73824 uci: Entry not found
2025-11-06T12:32:33.74122 uci: Entry not found
2025-11-06T12:32:33.74910 uci: Entry not found
2025-11-06T12:32:33.74960 DDM_MAIN
2025-11-06T12:32:33.74961 Conf file /etc/debug.ini open success
2025-11-06T12:32:33.74961 initDdmDefaultConfig	52
2025-11-06T12:32:33.74962 initDdmDefaultConfig	58
2025-11-06T12:32:33.74962 initDdmDefaultConfig	60
2025-11-06T12:32:33.74964 initDdmDefaultConfig	136
2025-11-06T12:32:33.74964 initDdmDefaultConfig	143
2025-11-06T12:32:33.74964 initDdmDefaultConfig	145
2025-11-06T12:32:33.74965 initDdmDefaultConfig	147
2025-11-06T12:32:33.74965 initDdmDefaultConfig	149
2025-11-06T12:32:33.74966 initDdmDefaultConfig	159
2025-11-06T12:32:33.74966 initDdmDefaultConfig	168
2025-11-06T12:32:33.74967 initDdmDefaultConfig	170
2025-11-06T12:32:33.74967 initDdmDefaultConfig	172
2025-11-06T12:32:33.74967 initDdmDefaultConfig	174
2025-11-06T12:32:33.74968 initDdmDefaultConfig	177
2025-11-06T12:32:33.74968 initDdmDefaultConfig	179
2025-11-06T12:32:33.75720 uci: Entry not found
2025-11-06T12:32:33.76607 uci: Entry not found
2025-11-06T12:32:33.76968 uci: Entry not found
2025-11-06T12:32:33.77286 uci: Entry not found
2025-11-06T12:32:33.77944 uci: Entry not found
2025-11-06T12:32:33.78570 uci: Entry not found
2025-11-06T12:32:33.79950 uci: Entry not found
2025-11-06T12:32:33.80192 uci: Entry not found
2025-11-06T12:32:33.80493 uci: Entry not found
2025-11-06T12:32:33.81312 uci: Entry not found
2025-11-06T12:32:33.81962 1762432353: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:33.81963 1762432353: New client connected from 127.0.0.1 as mosq-kKvRDN3YwwLvD8S9on (p2, c1, k60).
2025-11-06T12:32:33.82250 1762432353: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:33.82280 1762432353: New client connected from 127.0.0.1 as mosq-nW9ht9DdydFXG7XIg3 (p2, c1, k60).
2025-11-06T12:32:33.82619 uci: Entry not found
2025-11-06T12:32:33.84055 uci: Entry not found
2025-11-06T12:32:33.84369 uci: Entry not found
2025-11-06T12:32:33.84640 uci: Entry not found
2025-11-06T12:32:33.85343 uci: Entry not found
2025-11-06T12:32:33.85975 uci: Entry not found
2025-11-06T12:32:33.86798 [33m[2025/11/06 13:32:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:33.86799 [33m[2025/11/06 13:32:33:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:33.86799 [33m[2025/11/06 13:32:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:33.86800 [33m[2025/11/06 13:32:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:33.86800 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:33.86801 [33m[2025/11/06 13:32:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:33.86802 [33m[2025/11/06 13:32:33:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:33.86802 [33m[2025/11/06 13:32:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:33.86805 [33m[2025/11/06 13:32:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:33.87026 uci: Entry not found
2025-11-06T12:32:33.87243 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.87333 uci: Entry not found
2025-11-06T12:32:33.87570 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.87603 uci: Entry not found
2025-11-06T12:32:33.87742 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:33.87752 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:33.88192 uci: Entry not found
2025-11-06T12:32:33.88292 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:33.89174 uci: Entry not found
2025-11-06T12:32:33.89625 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:33.90564 uci: Entry not found
2025-11-06T12:32:33.90852 uci: Entry not found
2025-11-06T12:32:33.91194 uci: Entry not found
2025-11-06T12:32:33.91737 uci: Entry not found
2025-11-06T12:32:33.92751 uci: Entry not found
2025-11-06T12:32:33.93802 uci: Entry not found
2025-11-06T12:32:33.94204 uci: Entry not found
2025-11-06T12:32:33.94453 uci: Entry not found
2025-11-06T12:32:33.95444 uci: Entry not found
2025-11-06T12:32:33.96019 uci: Entry not found
2025-11-06T12:32:33.97962 uci: Entry not found
2025-11-06T12:32:33.98223 uci: Entry not found
2025-11-06T12:32:33.98489 uci: Entry not found
2025-11-06T12:32:33.99099 TrafficMgr::TrafficMgr 25
2025-11-06T12:32:33.99100 uci: Entry not found
2025-11-06T12:32:33.99790 uci: Entry not found
2025-11-06T12:32:34.00949 uci: Entry not found
2025-11-06T12:32:34.01627 uci: Entry not found
2025-11-06T12:32:34.02397 uci: Entry not found
2025-11-06T12:32:34.02987 uci: Entry not found
2025-11-06T12:32:34.03482 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.03755 pcd: Starting process /bin/start_udhcpc.sh (Rule service_udhcpc1).
2025-11-06T12:32:34.03772 uci: Entry not found
2025-11-06T12:32:34.03808 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.04083 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:34.04085 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:34.04479 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.05387 logger: unrecognized option: i
2025-11-06T12:32:34.05391 BusyBox v1.34.1 (2022-05-07 04:54:22 UTC) multi-call binary.
2025-11-06T12:32:34.05391 
2025-11-06T12:32:34.05392 Usage: logger [-s] [-t TAG] [-p PRIO] [MESSAGE]
2025-11-06T12:32:34.05392 
2025-11-06T12:32:34.05393 Write MESSAGE (or stdin) to syslog
2025-11-06T12:32:34.05393 
2025-11-06T12:32:34.05393 	-s	Log to stderr as well as the system log
2025-11-06T12:32:34.05394 	-t TAG	Log using the specified tag (defaults to user name)
2025-11-06T12:32:34.05394 	-p PRIO	Priority (number or FACILITY.LEVEL pair)
2025-11-06T12:32:34.05669 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:34.06015 uci: Entry not found
2025-11-06T12:32:34.06617 uci: Entry not found
2025-11-06T12:32:34.07299 uci: Entry not found
2025-11-06T12:32:34.08102 uci: Entry not found
2025-11-06T12:32:34.10286 uci: Entry not found
2025-11-06T12:32:34.11703 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:34.11705 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:34.11705 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:34.11706 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:34.11706 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:34.11707 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:34.11708 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:34.11710 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.12055 uci: Entry not found
2025-11-06T12:32:34.12483 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.12484 uci: Entry not found
2025-11-06T12:32:34.12661 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:34.12662 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:34.12929 uci: Entry not found
2025-11-06T12:32:34.13447 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.13875 uci: Entry not found
2025-11-06T12:32:34.14724 uci: Entry not found
2025-11-06T12:32:34.15297 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:34.17288 uci: Entry not found
2025-11-06T12:32:34.17561 uci: Entry not found
2025-11-06T12:32:34.18728 uci: Entry not found
2025-11-06T12:32:34.19079 udhcpc: started, v1.34.1
2025-11-06T12:32:34.19910 uci: Entry not found
2025-11-06T12:32:34.20695 uci: Entry not found
2025-11-06T12:32:34.20903 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.21204 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.21337 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:34.21338 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:34.21824 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.22029 uci: Entry not found
2025-11-06T12:32:34.22297 uci: Entry not found
2025-11-06T12:32:34.22693 uci: Entry not found
2025-11-06T12:32:34.23196 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:34.23214 548654336672 successfully."
2025-11-06T12:32:34.23215 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:34.23215 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:34.23216 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:34.23217 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:34.23217 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:34.23218 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:34.23218 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:34.23219 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:34.23786 pcd: Warning: Got READY event, but rule end condition is different.
2025-11-06T12:32:34.23787 pcd: Rule service_udhcpc1: Success (Process /bin/start_udhcpc.sh (7942)).
2025-11-06T12:32:34.24022 uci: Entry not found
2025-11-06T12:32:34.24673 uci: Entry not found
2025-11-06T12:32:34.26093 uci: Entry not found
2025-11-06T12:32:34.26371 uci: Entry not found
2025-11-06T12:32:34.27094 uci: Entry not found
2025-11-06T12:32:34.27867 uci: Entry not found
2025-11-06T12:32:34.28505 uci: Entry not found
2025-11-06T12:32:34.33660 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.34023 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.34139 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:34.34140 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:34.34719 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.36405 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:34.37788 udhcpc: broadcasting discover
2025-11-06T12:32:34.42295 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:34.42296 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:34.42296 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:34.42297 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:34.42297 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:34.42298 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:34.42299 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:34.42299 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:34.42302 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:34.42482 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.42730 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.42856 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:34.42878 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:34.43292 uci: Entry not found
2025-11-06T12:32:34.43416 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.44143 pcd: Rule service_CellularMgr: Success (Process /usr/bin/CellularMgr (6674)).
2025-11-06T12:32:34.44144 pcd: Starting process /usr/bin/PerfMgr (Rule service_PerfMgr).
2025-11-06T12:32:34.44145 pcd: Starting process /usr/bin/DiagMgr (Rule service_DiagMgr).
2025-11-06T12:32:34.44192 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:34.48780 udhcpc: broadcasting select for 192.168.0.175, server 192.168.0.205
2025-11-06T12:32:34.50643 chmod: /tmp/.meshGwInfo.txt: No such file or directory
2025-11-06T12:32:34.52022 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=18, path \n"
2025-11-06T12:32:34.52023 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = 547905100448 successfully."
2025-11-06T12:32:34.52023 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547905100448\n"
2025-11-06T12:32:34.52024 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:34.52025 [46;31m[2025/11/06 13:32:34:   smi_tr69.cpp:  38][0m ERROR: "cfgRpc_handle returns error, terminate!\n"
2025-11-06T12:32:34.52029 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  84hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.53930 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.54745 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:34.54746 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:34.55727 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.58639 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:34.63933 pcd: Rule service_DiagMgr: Success (Process /usr/bin/DiagMgr (8397)).
2025-11-06T12:32:34.63934 pcd: Rule service_PerfMgr: Success (Process /usr/bin/PerfMgr (8396)).
2025-11-06T12:32:34.63934 pcd: Starting process /usr/bin/StatMgr (Rule service_StatMgr).
2025-11-06T12:32:34.64824 udhcpc: lease of 192.168.0.175 obtained from 192.168.0.205, lease time 43200
2025-11-06T12:32:34.69089 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:34.69091 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:34.69091 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:34.69092 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:34.69092 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:34.69093 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:34.69094 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:34.69097 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.73129 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.73223 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:34.73229 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:34.73891 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.77286 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:34.80754 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.82962 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.83063 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:34.83070 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:34.83601 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.83958 pcd: Rule service_StatMgr: Success (Process /usr/bin/StatMgr (8528)).
2025-11-06T12:32:34.85615 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:34.85616 548654336672 successfully."
2025-11-06T12:32:34.85617 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:34.85617 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:34.85618 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:34.85619 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:34.85619 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:34.85620 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:34.85620 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:34.85625 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:34.92979 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.93093 [ndbus][dbus][5921: 0x7fbc5dd600][72.013434][fa][ddm][ndbusTransmit:104]an error occurred on (0x55b12baae0) when nokia.ecd.application:ecd_getextenderinfo_rpc, ms=15000 : The name nokia.ecdd was not provided by any .service files
2025-11-06T12:32:34.93149 initDdmDefaultConfig exited [initDdmDefaultConfig] 
2025-11-06T12:32:34.93149 entered readconfig [readconfig] 
2025-11-06T12:32:34.93154 DDM_NAL
2025-11-06T12:32:34.93155 DDM INIT1
2025-11-06T12:32:34.93155 DDM_INIT
2025-11-06T12:32:34.93158 Establishing handler for signal 35
2025-11-06T12:32:34.93177 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.93310 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:34.93329 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:34.93923 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:34.97585 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:34.98652 timer.c:147 timer_server_init [3237] INFO:success to create pthread[547854330528]
2025-11-06T12:32:34.98653 1762432354: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:34.99029 1762432354: New client connected from 127.0.0.1 as mosq-5JB65gRjABj4CqhaLa (p2, c1, k60).
2025-11-06T12:32:35.03989 perfMgr start... Conf file /etc/debug.ini open success
2025-11-06T12:32:35.05537 1762432355: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:35.05564 1762432355: New client connected from 127.0.0.1 as PerfMgr_LIB_LOG_8396 (p2, c1, k60).
2025-11-06T12:32:35.06062 1762432355: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:35.06065 1762432355: New client connected from 127.0.0.1 as PerfMgr (p2, c1, k60).
2025-11-06T12:32:35.09200 [ndbus][dbus][5921: 0x7fbc276a88][72.174421][wa][ddm][ndbusMainLoop:559]Main thread errno address:0x7fbc276ac4
2025-11-06T12:32:35.09800 [ndbus][dbus][5921: 0x7fbc1c7a88][72.180407][wa][ddm][thread_entry:463]Child thread errno address:0x7fbc1c7ac4
2025-11-06T12:32:35.09951 ][0m INFO: "accept   client_fd=18, path \n"
2025-11-06T12:32:35.09952 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = 547905100448 successfully."
2025-11-06T12:32:35.09952 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547905100448\n"
2025-11-06T12:32:35.09953 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:35.09954 [46;31m[2025/11/06 13:32:34:   smi_tr69.cpp:  38][0m ERROR: "cfgRpc_handle returns error, terminate!\n"
2025-11-06T12:32:35.09958 timer.c:147 timer_server_init [20215] INFO:success to create pthread[548352436896]
2025-11-06T12:32:35.12259 Illegal target name 'WebAccess'.
2025-11-06T12:32:35.12345 Conf file /etc/debug.ini open success
2025-11-06T12:32:35.16551 1762432355: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:35.16819 1762432355: New client connected from 127.0.0.1 as DiagMgr_LIB_LOG_8397 (p2, c1, k60).
2025-11-06T12:32:35.16820 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.16820 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.16821 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:35.16821 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.16822 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.16822 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:35.16823 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = 547854473888 successfully."
2025-11-06T12:32:35.16823 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 505][0m INFO: "Create listenThread thread successfully, threadID=547854473888"
2025-11-06T12:32:35.16826 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 551][0m INFO: "Register all OID Callback success by App: 'FirewallMgr_3237_153_Socket', start loop\n"
2025-11-06T12:32:35.16829 [debug] CFGMQTT cfg_mqtt_init Init mosuqittio begin
2025-11-06T12:32:35.16829 [info] CFGMQTT l_host = 127.0.0.1, l_port = 1883 
2025-11-06T12:32:35.16830 [info] CFGMQTT  oid =399, type=3, l_oidPath=/M399
2025-11-06T12:32:35.16830 [info] CFGMQTT  oid =399, type=1, l_oidPath=/A399
2025-11-06T12:32:35.16831 [info] CFGMQTT  oid =399, type=2, l_oidPath=/D399
2025-11-06T12:32:35.16831 [info] CFGMQTT  oid =187, type=3, l_oidPath=/M187
2025-11-06T12:32:35.16832 [info] CFGMQTT  oid =102, type=3, l_oidPath=/M102
2025-11-06T12:32:35.16832 [info] CFGMQTT  oid =70, type=3, l_oidPath=/M70
2025-11-06T12:32:35.16833 [info] CFGMQTT connect mqtt server success
2025-11-06T12:32:35.18745 sh: can't create /etc/umdns/mqtt.json: nonexistent directory
2025-11-06T12:32:35.18746 Conf file /etc/debug.ini open success
2025-11-06T12:32:35.18747 Conf file /etc/debug.ini open success
2025-11-06T12:32:35.18747 [33m[2025/11/06 13:32:33:   smi_util.cpp:  29][0m INFO: "Create thread = 548352866976 successfully."
2025-11-06T12:32:35.18748 [33m[2025/11/06 13:32:33:   smi_tr69.cpp: 505][0m INFO: "Create listenThread thread successfully, threadID=548352866976"
2025-11-06T12:32:35.18748 [33m[2025/11/06 13:32:33:   smi_tr69.cpp: 551][0m INFO: "Register all OID Callback success by App: 'rgwd_20607_210_Socket', start loop\n"
2025-11-06T12:32:35.18749 port_name is not eth0 or eth1!
2025-11-06T12:32:35.22525 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.22526 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.22527 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:35.22527 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.22528 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.22528 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:35.24651 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:35.24652 [33m[2025/11/06 13:32:34:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:35.24652 [33m[2025/11/06 13:32:34:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:35.24653 [33m[2025/11/06 13:32:34:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:35.24664 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:35.24665 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:35.24666 [33m[2025/11/06 13:32:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:35.24666 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:35.24670 [33m[2025/11/06 13:32:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:35.24913 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.25104 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.25218 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:35.25219 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:35.25712 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.27066 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:35.30132 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.30390 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.30726 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:35.30727 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:35.31638 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.33355 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:35.33903 Conf file /etc/debug.ini open success
2025-11-06T12:32:35.35079 timer.c:318 timer_stop [6674] ERROR:timer_stop failed, cannot find timerfd=0
2025-11-06T12:32:35.35584 1762432355: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:35.35726 1762432355: New client connected from 127.0.0.1 as StatMgr_LIB_LOG_8528 (p2, c1, k60).
2025-11-06T12:32:35.39086 1762432355: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:35.39102 1762432355: New client connected from 127.0.0.1 as mosq-z6KIe7GsMbninmq9Q6 (p2, c1, k60).
2025-11-06T12:32:35.39292 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.39293 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.39294 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:35.39294 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.39295 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.39295 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:35.39808 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.39817 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.39818 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:35.39833 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.39835 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:35.39835 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:35.40021 1762432355: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:35.40022 1762432355: New client connected from 127.0.0.1 as mosq-dvhgaJYUtiKarvpQaW (p2, c1, k60).
2025-11-06T12:32:35.40198 mosquitto:9057:<Message_Bus_Connect_Thread> begin to connect, address is tcp:host=127.0.0.1,port=5001,family=ipv4
2025-11-06T12:32:35.40559 mosquitto:9057:<Message_Bus_Connect_Thread> succeed to connect to dbus-daemon (tcp:host=127.0.0.1,port=5001,family=ipv4)
2025-11-06T12:32:35.40561 mosquitto:9057: <Message_Bus_Connect_Thread> connect thread finished
2025-11-06T12:32:35.40677 mosquitto:9060:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:35.40678 mosquitto:9060:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:35.42265 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=18, path \n"
2025-11-06T12:32:35.42266 [33m[2025/11/06 13:32:35:   smi_util.cpp:  29][0m INFO: "Create thread = 547905100448 successfully."
2025-11-06T12:32:35.42266 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547905100448\n"
2025-11-06T12:32:35.42267 [33m[2025/11/06 13:32:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:35.42267 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=18, path \n"
2025-11-06T12:32:35.42270 [33m[2025/11/06 13:32:35:   smi_util.cpp:  29][0m INFO: "Create thread = 547905100448 successfully."
2025-11-06T12:32:35.50073 [33m[2025/11/06 13:32:35[debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:35.50075 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:35.50075 [33m[2025/11/06 13:32:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:35.50076 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:35.50076 [33m[2025/11/06 13:32:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:35.50077 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:35.50080 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:35.50402 [33m[2025/11/06 13:32:35:   smi_util.cpp:  29][0m INFO: "Create thread = hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.50589 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.50690 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:35.50691 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:35.51108 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.52109 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:35.56395 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.56607 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.56681 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:35.56682 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:35.57106 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.57867 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:35.57876 548654336672 successfully."
2025-11-06T12:32:35.57876 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:35.57877 [33m[2025/11/06 13:32:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:35.57877 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:35.57878 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:35.57879 [33m[2025/11/06 13:32:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:35.57879 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:35.57880 [33m[2025/11/06 13:32:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:35.57880 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:35.58688 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.58900 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.59002 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:35.59003 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:35.59422 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:35.60212 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:35.60612 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:35.60613 [33m[2025/11/06 13:32:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:35.60613 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:35.60614 [33m[2025/11/06 13:32:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:35.60614 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:35.60615 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:35.60616 [33m[2025/11/06 13:32:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:35.60616 [33m[2025/11/06 13:32:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:35.60621 [33m[2025/11/06 13:32:35:   smi_tr69.cpp: 344][0m INFO: "Receive set message"
2025-11-06T12:32:35.73028 uci: Entry not found
2025-11-06T12:32:35.80253 ip: RTNETLINK answers: No such process
2025-11-06T12:32:35.81142 uci: Entry not found
2025-11-06T12:32:35.82430 uci: Entry not found
2025-11-06T12:32:36.27860 radio_id[0]:is_radio_freq_unsupported_by_ctrl == 0
2025-11-06T12:32:36.27862 radio_id[0]:is_radio_on == 1
2025-11-06T12:32:36.44298 Command failed: Not found
2025-11-06T12:32:36.51070 1762432356: Socket error on client mosq/LanhostMgr, disconnecting.
2025-11-06T12:32:36.51287 1762432356: Socket error on client lanhostd_LIB_LOG_6050, disconnecting.
2025-11-06T12:32:36.64617 [ndbus][dbus][6215: 0x7f98e2aaa0][73.727965][wa][ecd][ndbusMainLoop:559]Main thread errno address:0x7f98e2aadc
2025-11-06T12:32:36.64630 [ndbus][dbus][6215: 0x7f98e07aa0][73.728722][wa][ecd][thread_entry:463]Child thread errno address:0x7f98e07adc
2025-11-06T12:32:36.71327 pcd: Error: Process /usr/bin/lanhostd (6050) exited unexpectedly (Rule service_lanhostd).
2025-11-06T12:32:36.71332 pcd: Info: Status:0
2025-11-06T12:32:36.71332 ModuleID:_
2025-11-06T12:32:36.71333 Start/Restart Status.
2025-11-06T12:32:36.71333 pcd: Info: Status:1
2025-11-06T12:32:36.71334 ModuleID:_
2025-11-06T12:32:36.71335 Start/Restart.
2025-11-06T12:32:36.84340 nr_commands=17,max_links=200
2025-11-06T12:32:36.88216 
2025-11-06T12:32:36.88218 *********************Error Print****************************
2025-11-06T12:32:36.88218 Type      :547843330128
2025-11-06T12:32:36.88218 Class     :0
2025-11-06T12:32:36.88219 Function  :SipPfl
2025-11-06T12:32:36.88219 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88220 Line      :411
2025-11-06T12:32:36.88220 Call Stack:
2025-11-06T12:32:36.88221 
2025-11-06T12:32:36.88221 Error Info:String is same to previous line
2025-11-06T12:32:36.88222 
2025-11-06T12:32:36.88222 ***********************************************************
2025-11-06T12:32:36.88240 
2025-11-06T12:32:36.88241 *********************Error Print****************************
2025-11-06T12:32:36.88241 Type      :547843330128
2025-11-06T12:32:36.88243 Class     :0
2025-11-06T12:32:36.88243 Function  :SipPfl
2025-11-06T12:32:36.88244 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88244 Line      :411
2025-11-06T12:32:36.88245 Call Stack:
2025-11-06T12:32:36.88245 
2025-11-06T12:32:36.88246 Error Info:String is same to previous line
2025-11-06T12:32:36.88246 
2025-11-06T12:32:36.88247 ***********************************************************
2025-11-06T12:32:36.88260 
2025-11-06T12:32:36.88261 *********************Error Print****************************
2025-11-06T12:32:36.88261 Type      :547843330128
2025-11-06T12:32:36.88263 Class     :0
2025-11-06T12:32:36.88263 Function  :SipPfl
2025-11-06T12:32:36.88263 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88264 Line      :411
2025-11-06T12:32:36.88264 Call Stack:
2025-11-06T12:32:36.88265 
2025-11-06T12:32:36.88265 Error Info:String is same to previous line
2025-11-06T12:32:36.88266 
2025-11-06T12:32:36.88266 ***********************************************************
2025-11-06T12:32:36.88277 
2025-11-06T12:32:36.88278 *********************Error Print****************************
2025-11-06T12:32:36.88278 Type      :547843330128
2025-11-06T12:32:36.88280 Class     :0
2025-11-06T12:32:36.88280 Function  :SipPfl
2025-11-06T12:32:36.88281 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88281 Line      :411
2025-11-06T12:32:36.88282 Call Stack:
2025-11-06T12:32:36.88282 
2025-11-06T12:32:36.88283 Error Info:String is same to previous line
2025-11-06T12:32:36.88283 
2025-11-06T12:32:36.88283 ***********************************************************
2025-11-06T12:32:36.88294 
2025-11-06T12:32:36.88294 *********************Error Print****************************
2025-11-06T12:32:36.88295 Type      :547843330128
2025-11-06T12:32:36.88297 Class     :0
2025-11-06T12:32:36.88297 Function  :SipPfl
2025-11-06T12:32:36.88297 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88298 Line      :411
2025-11-06T12:32:36.88298 Call Stack:
2025-11-06T12:32:36.88299 
2025-11-06T12:32:36.88299 Error Info:String is same to previous line
2025-11-06T12:32:36.88300 
2025-11-06T12:32:36.88300 ***********************************************************
2025-11-06T12:32:36.88309 
2025-11-06T12:32:36.88310 *********************Error Print****************************
2025-11-06T12:32:36.88310 Type      :547843330128
2025-11-06T12:32:36.88312 Class     :0
2025-11-06T12:32:36.88312 Function  :SipPfl
2025-11-06T12:32:36.88313 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88313 Line      :411
2025-11-06T12:32:36.88313 Call Stack:
2025-11-06T12:32:36.88314 
2025-11-06T12:32:36.88314 Error Info:String is same to previous line
2025-11-06T12:32:36.88315 
2025-11-06T12:32:36.88315 ***********************************************************
2025-11-06T12:32:36.88334 
2025-11-06T12:32:36.88334 *********************Error Print****************************
2025-11-06T12:32:36.88335 Type      :547843330128
2025-11-06T12:32:36.88336 Class     :0
2025-11-06T12:32:36.88337 Function  :SipPfl
2025-11-06T12:32:36.88337 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88338 Line      :411
2025-11-06T12:32:36.88338 Call Stack:
2025-11-06T12:32:36.88338 
2025-11-06T12:32:36.88339 Error Info:String is same to previous line
2025-11-06T12:32:36.88339 
2025-11-06T12:32:36.88340 ***********************************************************
2025-11-06T12:32:36.88350 
2025-11-06T12:32:36.88351 *********************Error Print****************************
2025-11-06T12:32:36.88351 Type      :547843330128
2025-11-06T12:32:36.88353 Class     :0
2025-11-06T12:32:36.88353 Function  :SipPfl
2025-11-06T12:32:36.88354 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88354 Line      :411
2025-11-06T12:32:36.88354 Call Stack:
2025-11-06T12:32:36.88355 
2025-11-06T12:32:36.88355 Error Info:String is same to previous line
2025-11-06T12:32:36.88356 
2025-11-06T12:32:36.88356 ***********************************************************
2025-11-06T12:32:36.88365 
2025-11-06T12:32:36.88366 *********************Error Print****************************
2025-11-06T12:32:36.88366 Type      :547843330128
2025-11-06T12:32:36.88368 Class     :0
2025-11-06T12:32:36.88369 Function  :SipPfl
2025-11-06T12:32:36.88369 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88370 Line      :411
2025-11-06T12:32:36.88370 Call Stack:
2025-11-06T12:32:36.88371 
2025-11-06T12:32:36.88371 Error Info:String is same to previous line
2025-11-06T12:32:36.88372 
2025-11-06T12:32:36.88372 ***********************************************************
2025-11-06T12:32:36.88379 
2025-11-06T12:32:36.88380 *********************Error Print****************************
2025-11-06T12:32:36.88380 Type      :547843330128
2025-11-06T12:32:36.88382 Class     :0
2025-11-06T12:32:36.88382 Function  :SipPfl
2025-11-06T12:32:36.88383 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88383 Line      :411
2025-11-06T12:32:36.88384 Call Stack:
2025-11-06T12:32:36.88384 
2025-11-06T12:32:36.88384 Error Info:String is same to previous line
2025-11-06T12:32:36.88385 
2025-11-06T12:32:36.88385 ***********************************************************
2025-11-06T12:32:36.88393 
2025-11-06T12:32:36.88393 *********************Error Print****************************
2025-11-06T12:32:36.88394 Type      :547843330128
2025-11-06T12:32:36.88396 Class     :0
2025-11-06T12:32:36.88396 Function  :SipPfl
2025-11-06T12:32:36.88396 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88397 Line      :411
2025-11-06T12:32:36.88397 Call Stack:
2025-11-06T12:32:36.88398 
2025-11-06T12:32:36.88398 Error Info:String is same to previous line
2025-11-06T12:32:36.88399 
2025-11-06T12:32:36.88399 ***********************************************************
2025-11-06T12:32:36.88407 
2025-11-06T12:32:36.88408 *********************Error Print****************************
2025-11-06T12:32:36.88408 Type      :547843330128
2025-11-06T12:32:36.88410 Class     :0
2025-11-06T12:32:36.88410 Function  :SipPfl
2025-11-06T12:32:36.88410 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88411 Line      :411
2025-11-06T12:32:36.88411 Call Stack:
2025-11-06T12:32:36.88412 
2025-11-06T12:32:36.88412 Error Info:String is same to previous line
2025-11-06T12:32:36.88413 
2025-11-06T12:32:36.88413 ***********************************************************
2025-11-06T12:32:36.88422 
2025-11-06T12:32:36.88423 *********************Error Print****************************
2025-11-06T12:32:36.88423 Type      :547843330128
2025-11-06T12:32:36.88425 Class     :0
2025-11-06T12:32:36.88425 Function  :SipPfl
2025-11-06T12:32:36.88426 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88426 Line      :411
2025-11-06T12:32:36.88427 Call Stack:
2025-11-06T12:32:36.88427 
2025-11-06T12:32:36.88428 Error Info:String is same to previous line
2025-11-06T12:32:36.88428 
2025-11-06T12:32:36.88428 ***********************************************************
2025-11-06T12:32:36.88436 
2025-11-06T12:32:36.88437 *********************Error Print****************************
2025-11-06T12:32:36.88437 Type      :547843330128
2025-11-06T12:32:36.88439 Class     :0
2025-11-06T12:32:36.88439 Function  :SipPfl
2025-11-06T12:32:36.88440 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88440 Line      :411
2025-11-06T12:32:36.88441 Call Stack:
2025-11-06T12:32:36.88441 
2025-11-06T12:32:36.88442 Error Info:String is same to previous line
2025-11-06T12:32:36.88442 
2025-11-06T12:32:36.88442 ***********************************************************
2025-11-06T12:32:36.88450 
2025-11-06T12:32:36.88451 *********************Error Print****************************
2025-11-06T12:32:36.88451 Type      :547843330128
2025-11-06T12:32:36.88453 Class     :0
2025-11-06T12:32:36.88453 Function  :SipPfl
2025-11-06T12:32:36.88454 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88454 Line      :411
2025-11-06T12:32:36.88455 Call Stack:
2025-11-06T12:32:36.88455 
2025-11-06T12:32:36.88456 Error Info:String is same to previous line
2025-11-06T12:32:36.88456 
2025-11-06T12:32:36.88456 ***********************************************************
2025-11-06T12:32:36.88464 
2025-11-06T12:32:36.88465 *********************Error Print****************************
2025-11-06T12:32:36.88465 Type      :547843330128
2025-11-06T12:32:36.88467 Class     :0
2025-11-06T12:32:36.88467 Function  :SipPfl
2025-11-06T12:32:36.88468 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88468 Line      :411
2025-11-06T12:32:36.88468 Call Stack:
2025-11-06T12:32:36.88469 
2025-11-06T12:32:36.88469 Error Info:String is same to previous line
2025-11-06T12:32:36.88470 
2025-11-06T12:32:36.88470 ***********************************************************
2025-11-06T12:32:36.88479 
2025-11-06T12:32:36.88479 *********************Error Print****************************
2025-11-06T12:32:36.88479 Type      :547843330128
2025-11-06T12:32:36.88481 Class     :0
2025-11-06T12:32:36.88482 Function  :SipPfl
2025-11-06T12:32:36.88482 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88482 Line      :411
2025-11-06T12:32:36.88483 Call Stack:
2025-11-06T12:32:36.88483 
2025-11-06T12:32:36.88484 Error Info:String is same to previous line
2025-11-06T12:32:36.88484 
2025-11-06T12:32:36.88485 ***********************************************************
2025-11-06T12:32:36.88492 
2025-11-06T12:32:36.88493 *********************Error Print****************************
2025-11-06T12:32:36.88493 Type      :547843330128
2025-11-06T12:32:36.88495 Class     :0
2025-11-06T12:32:36.88495 Function  :SipPfl
2025-11-06T12:32:36.88496 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88496 Line      :411
2025-11-06T12:32:36.88497 Call Stack:
2025-11-06T12:32:36.88497 
2025-11-06T12:32:36.88497 Error Info:String is same to previous line
2025-11-06T12:32:36.88498 
2025-11-06T12:32:36.88498 ***********************************************************
2025-11-06T12:32:36.88506 
2025-11-06T12:32:36.88507 *********************Error Print****************************
2025-11-06T12:32:36.88507 Type      :547843330128
2025-11-06T12:32:36.88509 Class     :0
2025-11-06T12:32:36.88509 Function  :SipPfl
2025-11-06T12:32:36.88510 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88510 Line      :411
2025-11-06T12:32:36.88511 Call Stack:
2025-11-06T12:32:36.88511 
2025-11-06T12:32:36.88511 Error Info:String is same to previous line
2025-11-06T12:32:36.88512 
2025-11-06T12:32:36.88512 ***********************************************************
2025-11-06T12:32:36.88520 
2025-11-06T12:32:36.88520 *********************Error Print****************************
2025-11-06T12:32:36.88521 Type      :547843330128
2025-11-06T12:32:36.88523 Class     :0
2025-11-06T12:32:36.88524 Function  :SipPfl
2025-11-06T12:32:36.88524 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88525 Line      :411
2025-11-06T12:32:36.88525 Call Stack:
2025-11-06T12:32:36.88525 
2025-11-06T12:32:36.88526 Error Info:String is same to previous line
2025-11-06T12:32:36.88526 
2025-11-06T12:32:36.88527 ***********************************************************
2025-11-06T12:32:36.88534 
2025-11-06T12:32:36.88535 *********************Error Print****************************
2025-11-06T12:32:36.88535 Type      :547843330128
2025-11-06T12:32:36.88537 Class     :0
2025-11-06T12:32:36.88537 Function  :SipPfl
2025-11-06T12:32:36.88538 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88538 Line      :411
2025-11-06T12:32:36.88539 Call Stack:
2025-11-06T12:32:36.88539 
2025-11-06T12:32:36.88540 Error Info:String is same to previous line
2025-11-06T12:32:36.88540 
2025-11-06T12:32:36.88540 ***********************************************************
2025-11-06T12:32:36.88548 
2025-11-06T12:32:36.88549 *********************Error Print****************************
2025-11-06T12:32:36.88549 Type      :547843330128
2025-11-06T12:32:36.88551 Class     :0
2025-11-06T12:32:36.88551 Function  :SipPfl
2025-11-06T12:32:36.88552 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88552 Line      :411
2025-11-06T12:32:36.88553 Call Stack:
2025-11-06T12:32:36.88553 
2025-11-06T12:32:36.88553 Error Info:String is same to previous line
2025-11-06T12:32:36.88554 
2025-11-06T12:32:36.88554 ***********************************************************
2025-11-06T12:32:36.88562 
2025-11-06T12:32:36.88563 *********************Error Print****************************
2025-11-06T12:32:36.88563 Type      :547843330128
2025-11-06T12:32:36.88565 Class     :0
2025-11-06T12:32:36.88565 Function  :SipPfl
2025-11-06T12:32:36.88565 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88566 Line      :411
2025-11-06T12:32:36.88566 Call Stack:
2025-11-06T12:32:36.88567 
2025-11-06T12:32:36.88567 Error Info:String is same to previous line
2025-11-06T12:32:36.88568 
2025-11-06T12:32:36.88568 ***********************************************************
2025-11-06T12:32:36.88581 
2025-11-06T12:32:36.88582 *********************Error Print****************************
2025-11-06T12:32:36.88583 Type      :547843330128
2025-11-06T12:32:36.88584 Class     :0
2025-11-06T12:32:36.88584 Function  :SipPfl
2025-11-06T12:32:36.88585 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88585 Line      :411
2025-11-06T12:32:36.88586 Call Stack:
2025-11-06T12:32:36.88586 
2025-11-06T12:32:36.88586 Error Info:String is same to previous line
2025-11-06T12:32:36.88587 
2025-11-06T12:32:36.88587 ***********************************************************
2025-11-06T12:32:36.88597 
2025-11-06T12:32:36.88597 *********************Error Print****************************
2025-11-06T12:32:36.88598 Type      :547843330128
2025-11-06T12:32:36.88599 Class     :0
2025-11-06T12:32:36.88600 Function  :SipPfl
2025-11-06T12:32:36.88600 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88601 Line      :411
2025-11-06T12:32:36.88601 Call Stack:
2025-11-06T12:32:36.88602 
2025-11-06T12:32:36.88602 Error Info:String is same to previous line
2025-11-06T12:32:36.88602 
2025-11-06T12:32:36.88603 ***********************************************************
2025-11-06T12:32:36.88611 
2025-11-06T12:32:36.88611 *********************Error Print****************************
2025-11-06T12:32:36.88612 Type      :547843330128
2025-11-06T12:32:36.88613 Class     :0
2025-11-06T12:32:36.88614 Function  :SipPfl
2025-11-06T12:32:36.88614 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88615 Line      :411
2025-11-06T12:32:36.88615 Call Stack:
2025-11-06T12:32:36.88616 
2025-11-06T12:32:36.88616 Error Info:String is same to previous line
2025-11-06T12:32:36.88617 
2025-11-06T12:32:36.88617 ***********************************************************
2025-11-06T12:32:36.88625 
2025-11-06T12:32:36.88625 *********************Error Print****************************
2025-11-06T12:32:36.88626 Type      :547843330128
2025-11-06T12:32:36.88627 Class     :0
2025-11-06T12:32:36.88628 Function  :SipPfl
2025-11-06T12:32:36.88628 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88629 Line      :411
2025-11-06T12:32:36.88629 Call Stack:
2025-11-06T12:32:36.88629 
2025-11-06T12:32:36.88630 Error Info:String is same to previous line
2025-11-06T12:32:36.88630 
2025-11-06T12:32:36.88631 ***********************************************************
2025-11-06T12:32:36.88639 
2025-11-06T12:32:36.88639 *********************Error Print****************************
2025-11-06T12:32:36.88640 Type      :547843330128
2025-11-06T12:32:36.88641 Class     :0
2025-11-06T12:32:36.88642 Function  :SipPfl
2025-11-06T12:32:36.88642 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88643 Line      :411
2025-11-06T12:32:36.88643 Call Stack:
2025-11-06T12:32:36.88644 
2025-11-06T12:32:36.88644 Error Info:String is same to previous line
2025-11-06T12:32:36.88644 
2025-11-06T12:32:36.88645 ***********************************************************
2025-11-06T12:32:36.88653 
2025-11-06T12:32:36.88654 *********************Error Print****************************
2025-11-06T12:32:36.88654 Type      :547843330128
2025-11-06T12:32:36.88656 Class     :0
2025-11-06T12:32:36.88656 Function  :SipPfl
2025-11-06T12:32:36.88657 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88657 Line      :411
2025-11-06T12:32:36.88658 Call Stack:
2025-11-06T12:32:36.88658 
2025-11-06T12:32:36.88658 Error Info:String is same to previous line
2025-11-06T12:32:36.88659 
2025-11-06T12:32:36.88659 ***********************************************************
2025-11-06T12:32:36.88667 
2025-11-06T12:32:36.88668 *********************Error Print****************************
2025-11-06T12:32:36.88668 Type      :547843330128
2025-11-06T12:32:36.88670 Class     :0
2025-11-06T12:32:36.88670 Function  :SipPfl
2025-11-06T12:32:36.88671 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88671 Line      :411
2025-11-06T12:32:36.88672 Call Stack:
2025-11-06T12:32:36.88672 
2025-11-06T12:32:36.88672 Error Info:String is same to previous line
2025-11-06T12:32:36.88673 
2025-11-06T12:32:36.88673 ***********************************************************
2025-11-06T12:32:36.88681 
2025-11-06T12:32:36.88681 *********************Error Print****************************
2025-11-06T12:32:36.88682 Type      :547843330128
2025-11-06T12:32:36.88684 Class     :0
2025-11-06T12:32:36.88684 Function  :SipPfl
2025-11-06T12:32:36.88684 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88685 Line      :411
2025-11-06T12:32:36.88685 Call Stack:
2025-11-06T12:32:36.88686 
2025-11-06T12:32:36.88686 Error Info:String is same to previous line
2025-11-06T12:32:36.88687 
2025-11-06T12:32:36.88687 ***********************************************************
2025-11-06T12:32:36.88695 
2025-11-06T12:32:36.88695 *********************Error Print****************************
2025-11-06T12:32:36.88696 Type      :547843330128
2025-11-06T12:32:36.88697 Class     :0
2025-11-06T12:32:36.88698 Function  :SipPfl
2025-11-06T12:32:36.88698 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88699 Line      :411
2025-11-06T12:32:36.88699 Call Stack:
2025-11-06T12:32:36.88699 
2025-11-06T12:32:36.88700 Error Info:String is same to previous line
2025-11-06T12:32:36.88700 
2025-11-06T12:32:36.88701 ***********************************************************
2025-11-06T12:32:36.88709 
2025-11-06T12:32:36.88709 *********************Error Print****************************
2025-11-06T12:32:36.88710 Type      :547843330128
2025-11-06T12:32:36.88711 Class     :0
2025-11-06T12:32:36.88712 Function  :SipPfl
2025-11-06T12:32:36.88712 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88713 Line      :411
2025-11-06T12:32:36.88713 Call Stack:
2025-11-06T12:32:36.88714 
2025-11-06T12:32:36.88714 Error Info:String is same to previous line
2025-11-06T12:32:36.88715 
2025-11-06T12:32:36.88715 ***********************************************************
2025-11-06T12:32:36.88723 
2025-11-06T12:32:36.88724 *********************Error Print****************************
2025-11-06T12:32:36.88724 Type      :547843330128
2025-11-06T12:32:36.88726 Class     :0
2025-11-06T12:32:36.88726 Function  :SipPfl
2025-11-06T12:32:36.88726 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88727 Line      :411
2025-11-06T12:32:36.88727 Call Stack:
2025-11-06T12:32:36.88728 
2025-11-06T12:32:36.88728 Error Info:String is same to previous line
2025-11-06T12:32:36.88729 
2025-11-06T12:32:36.88729 ***********************************************************
2025-11-06T12:32:36.88737 
2025-11-06T12:32:36.88738 *********************Error Print****************************
2025-11-06T12:32:36.88742 Type      :547843330128
2025-11-06T12:32:36.88744 Class     :0
2025-11-06T12:32:36.88745 Function  :SipPfl
2025-11-06T12:32:36.88745 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88746 Line      :411
2025-11-06T12:32:36.88746 Call Stack:
2025-11-06T12:32:36.88747 
2025-11-06T12:32:36.88747 Error Info:String is same to previous line
2025-11-06T12:32:36.88748 
2025-11-06T12:32:36.88748 ***********************************************************
2025-11-06T12:32:36.88758 
2025-11-06T12:32:36.88759 *********************Error Print****************************
2025-11-06T12:32:36.88759 Type      :547843330128
2025-11-06T12:32:36.88760 Class     :0
2025-11-06T12:32:36.88760 Function  :SipPfl
2025-11-06T12:32:36.88761 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88761 Line      :411
2025-11-06T12:32:36.88762 Call Stack:
2025-11-06T12:32:36.88762 
2025-11-06T12:32:36.88762 Error Info:String is same to previous line
2025-11-06T12:32:36.88763 
2025-11-06T12:32:36.88763 ***********************************************************
2025-11-06T12:32:36.88772 
2025-11-06T12:32:36.88773 *********************Error Print****************************
2025-11-06T12:32:36.88773 Type      :547843330128
2025-11-06T12:32:36.88775 Class     :0
2025-11-06T12:32:36.88775 Function  :SipPfl
2025-11-06T12:32:36.88776 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88776 Line      :411
2025-11-06T12:32:36.88777 Call Stack:
2025-11-06T12:32:36.88777 
2025-11-06T12:32:36.88778 Error Info:String is same to previous line
2025-11-06T12:32:36.88778 
2025-11-06T12:32:36.88778 ***********************************************************
2025-11-06T12:32:36.88786 
2025-11-06T12:32:36.88787 *********************Error Print****************************
2025-11-06T12:32:36.88787 Type      :547843330128
2025-11-06T12:32:36.88789 Class     :0
2025-11-06T12:32:36.88789 Function  :SipPfl
2025-11-06T12:32:36.88790 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88790 Line      :411
2025-11-06T12:32:36.88791 Call Stack:
2025-11-06T12:32:36.88791 
2025-11-06T12:32:36.88792 Error Info:String is same to previous line
2025-11-06T12:32:36.88792 
2025-11-06T12:32:36.88792 ***********************************************************
2025-11-06T12:32:36.88800 
2025-11-06T12:32:36.88801 *********************Error Print****************************
2025-11-06T12:32:36.88801 Type      :547843330128
2025-11-06T12:32:36.88803 Class     :0
2025-11-06T12:32:36.88803 Function  :SipPfl
2025-11-06T12:32:36.88804 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88804 Line      :411
2025-11-06T12:32:36.88805 Call Stack:
2025-11-06T12:32:36.88805 
2025-11-06T12:32:36.88805 Error Info:String is same to previous line
2025-11-06T12:32:36.88806 
2025-11-06T12:32:36.88806 ***********************************************************
2025-11-06T12:32:36.88814 
2025-11-06T12:32:36.88815 *********************Error Print****************************
2025-11-06T12:32:36.88815 Type      :547843330128
2025-11-06T12:32:36.88817 Class     :0
2025-11-06T12:32:36.88817 Function  :SipPfl
2025-11-06T12:32:36.88817 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88818 Line      :411
2025-11-06T12:32:36.88818 Call Stack:
2025-11-06T12:32:36.88819 
2025-11-06T12:32:36.88819 Error Info:String is same to previous line
2025-11-06T12:32:36.88820 
2025-11-06T12:32:36.88820 ***********************************************************
2025-11-06T12:32:36.88834 
2025-11-06T12:32:36.88834 *********************Error Print****************************
2025-11-06T12:32:36.88835 Type      :547843330128
2025-11-06T12:32:36.88836 Class     :0
2025-11-06T12:32:36.88837 Function  :SipPfl
2025-11-06T12:32:36.88837 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88838 Line      :411
2025-11-06T12:32:36.88838 Call Stack:
2025-11-06T12:32:36.88839 
2025-11-06T12:32:36.88839 Error Info:String is same to previous line
2025-11-06T12:32:36.88840 
2025-11-06T12:32:36.88840 ***********************************************************
2025-11-06T12:32:36.88849 
2025-11-06T12:32:36.88849 *********************Error Print****************************
2025-11-06T12:32:36.88850 Type      :547843330128
2025-11-06T12:32:36.88851 Class     :0
2025-11-06T12:32:36.88852 Function  :SipPfl
2025-11-06T12:32:36.88852 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88853 Line      :411
2025-11-06T12:32:36.88853 Call Stack:
2025-11-06T12:32:36.88854 
2025-11-06T12:32:36.88854 Error Info:String is same to previous line
2025-11-06T12:32:36.88854 
2025-11-06T12:32:36.88855 ***********************************************************
2025-11-06T12:32:36.88863 
2025-11-06T12:32:36.88863 *********************Error Print****************************
2025-11-06T12:32:36.88863 Type      :547843330128
2025-11-06T12:32:36.88865 Class     :0
2025-11-06T12:32:36.88865 Function  :SipPfl
2025-11-06T12:32:36.88866 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88866 Line      :411
2025-11-06T12:32:36.88867 Call Stack:
2025-11-06T12:32:36.88867 
2025-11-06T12:32:36.88868 Error Info:String is same to previous line
2025-11-06T12:32:36.88868 
2025-11-06T12:32:36.88869 ***********************************************************
2025-11-06T12:32:36.88876 
2025-11-06T12:32:36.88877 *********************Error Print****************************
2025-11-06T12:32:36.88877 Type      :547843330128
2025-11-06T12:32:36.88879 Class     :0
2025-11-06T12:32:36.88879 Function  :SipPfl
2025-11-06T12:32:36.88880 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88880 Line      :411
2025-11-06T12:32:36.88881 Call Stack:
2025-11-06T12:32:36.88881 
2025-11-06T12:32:36.88881 Error Info:String is same to previous line
2025-11-06T12:32:36.88882 
2025-11-06T12:32:36.88882 ***********************************************************
2025-11-06T12:32:36.88891 
2025-11-06T12:32:36.88891 *********************Error Print****************************
2025-11-06T12:32:36.88892 Type      :547843330128
2025-11-06T12:32:36.88893 Class     :0
2025-11-06T12:32:36.88894 Function  :SipPfl
2025-11-06T12:32:36.88894 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88895 Line      :411
2025-11-06T12:32:36.88895 Call Stack:
2025-11-06T12:32:36.88895 
2025-11-06T12:32:36.88896 Error Info:String is same to previous line
2025-11-06T12:32:36.88896 
2025-11-06T12:32:36.88897 ***********************************************************
2025-11-06T12:32:36.88905 
2025-11-06T12:32:36.88905 *********************Error Print****************************
2025-11-06T12:32:36.88905 Type      :547843330128
2025-11-06T12:32:36.88907 Class     :0
2025-11-06T12:32:36.88908 Function  :SipPfl
2025-11-06T12:32:36.88908 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88908 Line      :411
2025-11-06T12:32:36.88909 Call Stack:
2025-11-06T12:32:36.88909 
2025-11-06T12:32:36.88910 Error Info:String is same to previous line
2025-11-06T12:32:36.88910 
2025-11-06T12:32:36.88911 ***********************************************************
2025-11-06T12:32:36.88919 
2025-11-06T12:32:36.88919 *********************Error Print****************************
2025-11-06T12:32:36.88920 Type      :547843330128
2025-11-06T12:32:36.88921 Class     :0
2025-11-06T12:32:36.88922 Function  :SipPfl
2025-11-06T12:32:36.88922 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88922 Line      :411
2025-11-06T12:32:36.88923 Call Stack:
2025-11-06T12:32:36.88923 
2025-11-06T12:32:36.88924 Error Info:String is same to previous line
2025-11-06T12:32:36.88924 
2025-11-06T12:32:36.88925 ***********************************************************
2025-11-06T12:32:36.88932 
2025-11-06T12:32:36.88933 *********************Error Print****************************
2025-11-06T12:32:36.88933 Type      :547843330128
2025-11-06T12:32:36.88935 Class     :0
2025-11-06T12:32:36.88936 Function  :SipPfl
2025-11-06T12:32:36.88936 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88937 Line      :411
2025-11-06T12:32:36.88937 Call Stack:
2025-11-06T12:32:36.88937 
2025-11-06T12:32:36.88938 Error Info:String is same to previous line
2025-11-06T12:32:36.88938 
2025-11-06T12:32:36.88939 ***********************************************************
2025-11-06T12:32:36.88947 
2025-11-06T12:32:36.88948 *********************Error Print****************************
2025-11-06T12:32:36.88948 Type      :547843330128
2025-11-06T12:32:36.88950 Class     :0
2025-11-06T12:32:36.88950 Function  :SipPfl
2025-11-06T12:32:36.88951 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88951 Line      :411
2025-11-06T12:32:36.88952 Call Stack:
2025-11-06T12:32:36.88952 
2025-11-06T12:32:36.88952 Error Info:String is same to previous line
2025-11-06T12:32:36.88953 
2025-11-06T12:32:36.88953 ***********************************************************
2025-11-06T12:32:36.88961 
2025-11-06T12:32:36.88962 *********************Error Print****************************
2025-11-06T12:32:36.88962 Type      :547843330128
2025-11-06T12:32:36.88964 Class     :0
2025-11-06T12:32:36.88964 Function  :SipPfl
2025-11-06T12:32:36.88965 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88965 Line      :411
2025-11-06T12:32:36.88966 Call Stack:
2025-11-06T12:32:36.88966 
2025-11-06T12:32:36.88967 Error Info:String is same to previous line
2025-11-06T12:32:36.88967 
2025-11-06T12:32:36.88967 ***********************************************************
2025-11-06T12:32:36.88975 
2025-11-06T12:32:36.88976 *********************Error Print****************************
2025-11-06T12:32:36.88976 Type      :547843330128
2025-11-06T12:32:36.88978 Class     :0
2025-11-06T12:32:36.88978 Function  :SipPfl
2025-11-06T12:32:36.88978 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88979 Line      :411
2025-11-06T12:32:36.88979 Call Stack:
2025-11-06T12:32:36.88980 
2025-11-06T12:32:36.88980 Error Info:String is same to previous line
2025-11-06T12:32:36.88981 
2025-11-06T12:32:36.88981 ***********************************************************
2025-11-06T12:32:36.88989 
2025-11-06T12:32:36.88989 *********************Error Print****************************
2025-11-06T12:32:36.88990 Type      :547843330128
2025-11-06T12:32:36.88991 Class     :0
2025-11-06T12:32:36.88992 Function  :SipPfl
2025-11-06T12:32:36.88992 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.88993 Line      :411
2025-11-06T12:32:36.88993 Call Stack:
2025-11-06T12:32:36.88994 
2025-11-06T12:32:36.88994 Error Info:String is same to previous line
2025-11-06T12:32:36.88994 
2025-11-06T12:32:36.88995 ***********************************************************
2025-11-06T12:32:36.89003 
2025-11-06T12:32:36.89003 *********************Error Print****************************
2025-11-06T12:32:36.89004 Type      :547843330128
2025-11-06T12:32:36.89005 Class     :0
2025-11-06T12:32:36.89006 Function  :SipPfl
2025-11-06T12:32:36.89006 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89007 Line      :411
2025-11-06T12:32:36.89007 Call Stack:
2025-11-06T12:32:36.89008 
2025-11-06T12:32:36.89008 Error Info:String is same to previous line
2025-11-06T12:32:36.89008 
2025-11-06T12:32:36.89009 ***********************************************************
2025-11-06T12:32:36.89017 
2025-11-06T12:32:36.89017 *********************Error Print****************************
2025-11-06T12:32:36.89018 Type      :547843330128
2025-11-06T12:32:36.89019 Class     :0
2025-11-06T12:32:36.89020 Function  :SipPfl
2025-11-06T12:32:36.89020 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89020 Line      :411
2025-11-06T12:32:36.89021 Call Stack:
2025-11-06T12:32:36.89021 
2025-11-06T12:32:36.89022 Error Info:String is same to previous line
2025-11-06T12:32:36.89022 
2025-11-06T12:32:36.89023 ***********************************************************
2025-11-06T12:32:36.89030 
2025-11-06T12:32:36.89031 *********************Error Print****************************
2025-11-06T12:32:36.89031 Type      :547843330128
2025-11-06T12:32:36.89033 Class     :0
2025-11-06T12:32:36.89033 Function  :SipPfl
2025-11-06T12:32:36.89034 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89034 Line      :411
2025-11-06T12:32:36.89035 Call Stack:
2025-11-06T12:32:36.89035 
2025-11-06T12:32:36.89036 Error Info:String is same to previous line
2025-11-06T12:32:36.89036 
2025-11-06T12:32:36.89036 ***********************************************************
2025-11-06T12:32:36.89044 
2025-11-06T12:32:36.89045 *********************Error Print****************************
2025-11-06T12:32:36.89045 Type      :547843330128
2025-11-06T12:32:36.89047 Class     :0
2025-11-06T12:32:36.89047 Function  :SipPfl
2025-11-06T12:32:36.89048 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89048 Line      :411
2025-11-06T12:32:36.89049 Call Stack:
2025-11-06T12:32:36.89049 
2025-11-06T12:32:36.89049 Error Info:String is same to previous line
2025-11-06T12:32:36.89050 
2025-11-06T12:32:36.89050 ***********************************************************
2025-11-06T12:32:36.89058 
2025-11-06T12:32:36.89059 *********************Error Print****************************
2025-11-06T12:32:36.89059 Type      :547843330128
2025-11-06T12:32:36.89061 Class     :0
2025-11-06T12:32:36.89061 Function  :SipPfl
2025-11-06T12:32:36.89062 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89062 Line      :411
2025-11-06T12:32:36.89063 Call Stack:
2025-11-06T12:32:36.89063 
2025-11-06T12:32:36.89064 Error Info:String is same to previous line
2025-11-06T12:32:36.89064 
2025-11-06T12:32:36.89064 ***********************************************************
2025-11-06T12:32:36.89077 
2025-11-06T12:32:36.89077 *********************Error Print****************************
2025-11-06T12:32:36.89078 Type      :547843330128
2025-11-06T12:32:36.89079 Class     :0
2025-11-06T12:32:36.89080 Function  :SipPfl
2025-11-06T12:32:36.89080 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89081 Line      :411
2025-11-06T12:32:36.89081 Call Stack:
2025-11-06T12:32:36.89082 
2025-11-06T12:32:36.89082 Error Info:String is same to previous line
2025-11-06T12:32:36.89083 
2025-11-06T12:32:36.89083 ***********************************************************
2025-11-06T12:32:36.89091 
2025-11-06T12:32:36.89092 *********************Error Print****************************
2025-11-06T12:32:36.89092 Type      :547843330128
2025-11-06T12:32:36.89094 Class     :0
2025-11-06T12:32:36.89095 Function  :SipPfl
2025-11-06T12:32:36.89095 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89095 Line      :411
2025-11-06T12:32:36.89096 Call Stack:
2025-11-06T12:32:36.89096 
2025-11-06T12:32:36.89097 Error Info:String is same to previous line
2025-11-06T12:32:36.89097 
2025-11-06T12:32:36.89098 ***********************************************************
2025-11-06T12:32:36.89105 
2025-11-06T12:32:36.89106 *********************Error Print****************************
2025-11-06T12:32:36.89106 Type      :547843330128
2025-11-06T12:32:36.89108 Class     :0
2025-11-06T12:32:36.89108 Function  :SipPfl
2025-11-06T12:32:36.89109 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89109 Line      :411
2025-11-06T12:32:36.89110 Call Stack:
2025-11-06T12:32:36.89110 
2025-11-06T12:32:36.89111 Error Info:String is same to previous line
2025-11-06T12:32:36.89111 
2025-11-06T12:32:36.89112 ***********************************************************
2025-11-06T12:32:36.89119 
2025-11-06T12:32:36.89120 *********************Error Print****************************
2025-11-06T12:32:36.89120 Type      :547843330128
2025-11-06T12:32:36.89122 Class     :0
2025-11-06T12:32:36.89122 Function  :SipPfl
2025-11-06T12:32:36.89123 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89123 Line      :411
2025-11-06T12:32:36.89124 Call Stack:
2025-11-06T12:32:36.89124 
2025-11-06T12:32:36.89124 Error Info:String is same to previous line
2025-11-06T12:32:36.89125 
2025-11-06T12:32:36.89125 ***********************************************************
2025-11-06T12:32:36.89133 
2025-11-06T12:32:36.89134 *********************Error Print****************************
2025-11-06T12:32:36.89134 Type      :547843330128
2025-11-06T12:32:36.89136 Class     :0
2025-11-06T12:32:36.89136 Function  :SipPfl
2025-11-06T12:32:36.89137 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89137 Line      :411
2025-11-06T12:32:36.89138 Call Stack:
2025-11-06T12:32:36.89138 
2025-11-06T12:32:36.89138 Error Info:String is same to previous line
2025-11-06T12:32:36.89139 
2025-11-06T12:32:36.89139 ***********************************************************
2025-11-06T12:32:36.89147 
2025-11-06T12:32:36.89148 *********************Error Print****************************
2025-11-06T12:32:36.89148 Type      :547843330128
2025-11-06T12:32:36.89150 Class     :0
2025-11-06T12:32:36.89150 Function  :SipPfl
2025-11-06T12:32:36.89151 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89151 Line      :411
2025-11-06T12:32:36.89152 Call Stack:
2025-11-06T12:32:36.89152 
2025-11-06T12:32:36.89153 Error Info:String is same to previous line
2025-11-06T12:32:36.89153 
2025-11-06T12:32:36.89153 ***********************************************************
2025-11-06T12:32:36.89162 
2025-11-06T12:32:36.89163 *********************Error Print****************************
2025-11-06T12:32:36.89163 Type      :547843330128
2025-11-06T12:32:36.89165 Class     :0
2025-11-06T12:32:36.89165 Function  :SipPfl
2025-11-06T12:32:36.89166 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89166 Line      :411
2025-11-06T12:32:36.89166 Call Stack:
2025-11-06T12:32:36.89167 
2025-11-06T12:32:36.89167 Error Info:String is same to previous line
2025-11-06T12:32:36.89168 
2025-11-06T12:32:36.89168 ***********************************************************
2025-11-06T12:32:36.89176 
2025-11-06T12:32:36.89176 *********************Error Print****************************
2025-11-06T12:32:36.89177 Type      :547843330128
2025-11-06T12:32:36.89178 Class     :0
2025-11-06T12:32:36.89179 Function  :SipPfl
2025-11-06T12:32:36.89179 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89180 Line      :411
2025-11-06T12:32:36.89180 Call Stack:
2025-11-06T12:32:36.89181 
2025-11-06T12:32:36.89181 Error Info:String is same to previous line
2025-11-06T12:32:36.89181 
2025-11-06T12:32:36.89182 ***********************************************************
2025-11-06T12:32:36.89190 
2025-11-06T12:32:36.89190 *********************Error Print****************************
2025-11-06T12:32:36.89191 Type      :547843330128
2025-11-06T12:32:36.89192 Class     :0
2025-11-06T12:32:36.89193 Function  :SipPfl
2025-11-06T12:32:36.89193 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89194 Line      :411
2025-11-06T12:32:36.89194 Call Stack:
2025-11-06T12:32:36.89194 
2025-11-06T12:32:36.89195 Error Info:String is same to previous line
2025-11-06T12:32:36.89195 
2025-11-06T12:32:36.89196 ***********************************************************
2025-11-06T12:32:36.89204 
2025-11-06T12:32:36.89204 *********************Error Print****************************
2025-11-06T12:32:36.89205 Type      :547843330128
2025-11-06T12:32:36.89206 Class     :0
2025-11-06T12:32:36.89207 Function  :SipPfl
2025-11-06T12:32:36.89207 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89208 Line      :411
2025-11-06T12:32:36.89208 Call Stack:
2025-11-06T12:32:36.89208 
2025-11-06T12:32:36.89209 Error Info:String is same to previous line
2025-11-06T12:32:36.89209 
2025-11-06T12:32:36.89210 ***********************************************************
2025-11-06T12:32:36.89217 
2025-11-06T12:32:36.89218 *********************Error Print****************************
2025-11-06T12:32:36.89218 Type      :547843330128
2025-11-06T12:32:36.89220 Class     :0
2025-11-06T12:32:36.89220 Function  :SipPfl
2025-11-06T12:32:36.89221 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89221 Line      :411
2025-11-06T12:32:36.89222 Call Stack:
2025-11-06T12:32:36.89222 
2025-11-06T12:32:36.89223 Error Info:String is same to previous line
2025-11-06T12:32:36.89223 
2025-11-06T12:32:36.89223 ***********************************************************
2025-11-06T12:32:36.89231 
2025-11-06T12:32:36.89232 *********************Error Print****************************
2025-11-06T12:32:36.89232 Type      :547843330128
2025-11-06T12:32:36.89234 Class     :0
2025-11-06T12:32:36.89235 Function  :SipPfl
2025-11-06T12:32:36.89235 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89236 Line      :411
2025-11-06T12:32:36.89236 Call Stack:
2025-11-06T12:32:36.89237 
2025-11-06T12:32:36.89237 Error Info:String is same to previous line
2025-11-06T12:32:36.89238 
2025-11-06T12:32:36.89238 ***********************************************************
2025-11-06T12:32:36.89245 
2025-11-06T12:32:36.89246 *********************Error Print****************************
2025-11-06T12:32:36.89246 Type      :547843330128
2025-11-06T12:32:36.89248 Class     :0
2025-11-06T12:32:36.89248 Function  :SipPfl
2025-11-06T12:32:36.89249 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89249 Line      :411
2025-11-06T12:32:36.89250 Call Stack:
2025-11-06T12:32:36.89250 
2025-11-06T12:32:36.89250 Error Info:String is same to previous line
2025-11-06T12:32:36.89251 
2025-11-06T12:32:36.89251 ***********************************************************
2025-11-06T12:32:36.89259 
2025-11-06T12:32:36.89260 *********************Error Print****************************
2025-11-06T12:32:36.89260 Type      :547843330128
2025-11-06T12:32:36.89262 Class     :0
2025-11-06T12:32:36.89262 Function  :SipPfl
2025-11-06T12:32:36.89262 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89263 Line      :411
2025-11-06T12:32:36.89263 Call Stack:
2025-11-06T12:32:36.89264 
2025-11-06T12:32:36.89264 Error Info:String is same to previous line
2025-11-06T12:32:36.89265 
2025-11-06T12:32:36.89265 ***********************************************************
2025-11-06T12:32:36.89274 
2025-11-06T12:32:36.89275 *********************Error Print****************************
2025-11-06T12:32:36.89275 Type      :547843330128
2025-11-06T12:32:36.89277 Class     :0
2025-11-06T12:32:36.89277 Function  :SipPfl
2025-11-06T12:32:36.89278 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89278 Line      :411
2025-11-06T12:32:36.89279 Call Stack:
2025-11-06T12:32:36.89279 
2025-11-06T12:32:36.89280 Error Info:String is same to previous line
2025-11-06T12:32:36.89280 
2025-11-06T12:32:36.89280 ***********************************************************
2025-11-06T12:32:36.89289 
2025-11-06T12:32:36.89289 *********************Error Print****************************
2025-11-06T12:32:36.89289 Type      :547843330128
2025-11-06T12:32:36.89291 Class     :0
2025-11-06T12:32:36.89291 Function  :SipPfl
2025-11-06T12:32:36.89292 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89292 Line      :411
2025-11-06T12:32:36.89293 Call Stack:
2025-11-06T12:32:36.89293 
2025-11-06T12:32:36.89294 Error Info:String is same to previous line
2025-11-06T12:32:36.89294 
2025-11-06T12:32:36.89295 ***********************************************************
2025-11-06T12:32:36.89302 
2025-11-06T12:32:36.89303 *********************Error Print****************************
2025-11-06T12:32:36.89303 Type      :547843330128
2025-11-06T12:32:36.89305 Class     :0
2025-11-06T12:32:36.89305 Function  :SipPfl
2025-11-06T12:32:36.89306 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89306 Line      :411
2025-11-06T12:32:36.89307 Call Stack:
2025-11-06T12:32:36.89307 
2025-11-06T12:32:36.89308 Error Info:String is same to previous line
2025-11-06T12:32:36.89308 
2025-11-06T12:32:36.89308 ***********************************************************
2025-11-06T12:32:36.89321 
2025-11-06T12:32:36.89321 *********************Error Print****************************
2025-11-06T12:32:36.89322 Type      :547843330128
2025-11-06T12:32:36.89323 Class     :0
2025-11-06T12:32:36.89324 Function  :SipPfl
2025-11-06T12:32:36.89324 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89325 Line      :411
2025-11-06T12:32:36.89325 Call Stack:
2025-11-06T12:32:36.89326 
2025-11-06T12:32:36.89326 Error Info:String is same to previous line
2025-11-06T12:32:36.89327 
2025-11-06T12:32:36.89327 ***********************************************************
2025-11-06T12:32:36.89335 
2025-11-06T12:32:36.89336 *********************Error Print****************************
2025-11-06T12:32:36.89336 Type      :547843330128
2025-11-06T12:32:36.89338 Class     :0
2025-11-06T12:32:36.89338 Function  :SipPfl
2025-11-06T12:32:36.89339 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89339 Line      :411
2025-11-06T12:32:36.89340 Call Stack:
2025-11-06T12:32:36.89340 
2025-11-06T12:32:36.89341 Error Info:String is same to previous line
2025-11-06T12:32:36.89341 
2025-11-06T12:32:36.89341 ***********************************************************
2025-11-06T12:32:36.89349 
2025-11-06T12:32:36.89350 *********************Error Print****************************
2025-11-06T12:32:36.89350 Type      :547843330128
2025-11-06T12:32:36.89352 Class     :0
2025-11-06T12:32:36.89352 Function  :SipPfl
2025-11-06T12:32:36.89353 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89353 Line      :411
2025-11-06T12:32:36.89354 Call Stack:
2025-11-06T12:32:36.89354 
2025-11-06T12:32:36.89355 Error Info:String is same to previous line
2025-11-06T12:32:36.89355 
2025-11-06T12:32:36.89355 ***********************************************************
2025-11-06T12:32:36.89363 
2025-11-06T12:32:36.89364 *********************Error Print****************************
2025-11-06T12:32:36.89364 Type      :547843330128
2025-11-06T12:32:36.89366 Class     :0
2025-11-06T12:32:36.89366 Function  :SipPfl
2025-11-06T12:32:36.89367 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89367 Line      :411
2025-11-06T12:32:36.89368 Call Stack:
2025-11-06T12:32:36.89368 
2025-11-06T12:32:36.89369 Error Info:String is same to previous line
2025-11-06T12:32:36.89369 
2025-11-06T12:32:36.89369 ***********************************************************
2025-11-06T12:32:36.89377 
2025-11-06T12:32:36.89378 *********************Error Print****************************
2025-11-06T12:32:36.89378 Type      :547843330128
2025-11-06T12:32:36.89380 Class     :0
2025-11-06T12:32:36.89380 Function  :SipPfl
2025-11-06T12:32:36.89381 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89381 Line      :411
2025-11-06T12:32:36.89382 Call Stack:
2025-11-06T12:32:36.89382 
2025-11-06T12:32:36.89383 Error Info:String is same to previous line
2025-11-06T12:32:36.89383 
2025-11-06T12:32:36.89383 ***********************************************************
2025-11-06T12:32:36.89391 
2025-11-06T12:32:36.89392 *********************Error Print****************************
2025-11-06T12:32:36.89392 Type      :547843330128
2025-11-06T12:32:36.89395 Class     :0
2025-11-06T12:32:36.89396 Function  :SipPfl
2025-11-06T12:32:36.89396 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89397 Line      :411
2025-11-06T12:32:36.89397 Call Stack:
2025-11-06T12:32:36.89397 
2025-11-06T12:32:36.89398 Error Info:String is same to previous line
2025-11-06T12:32:36.89398 
2025-11-06T12:32:36.89399 ***********************************************************
2025-11-06T12:32:36.89405 
2025-11-06T12:32:36.89406 *********************Error Print****************************
2025-11-06T12:32:36.89406 Type      :547843330128
2025-11-06T12:32:36.89408 Class     :0
2025-11-06T12:32:36.89408 Function  :SipPfl
2025-11-06T12:32:36.89409 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89409 Line      :411
2025-11-06T12:32:36.89410 Call Stack:
2025-11-06T12:32:36.89410 
2025-11-06T12:32:36.89410 Error Info:String is same to previous line
2025-11-06T12:32:36.89411 
2025-11-06T12:32:36.89411 ***********************************************************
2025-11-06T12:32:36.89419 
2025-11-06T12:32:36.89419 *********************Error Print****************************
2025-11-06T12:32:36.89420 Type      :547843330128
2025-11-06T12:32:36.89421 Class     :0
2025-11-06T12:32:36.89422 Function  :SipPfl
2025-11-06T12:32:36.89422 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89423 Line      :411
2025-11-06T12:32:36.89423 Call Stack:
2025-11-06T12:32:36.89424 
2025-11-06T12:32:36.89424 Error Info:String is same to previous line
2025-11-06T12:32:36.89425 
2025-11-06T12:32:36.89425 ***********************************************************
2025-11-06T12:32:36.89433 
2025-11-06T12:32:36.89433 *********************Error Print****************************
2025-11-06T12:32:36.89434 Type      :547843330128
2025-11-06T12:32:36.89435 Class     :0
2025-11-06T12:32:36.89436 Function  :SipPfl
2025-11-06T12:32:36.89436 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89437 Line      :411
2025-11-06T12:32:36.89437 Call Stack:
2025-11-06T12:32:36.89437 
2025-11-06T12:32:36.89438 Error Info:String is same to previous line
2025-11-06T12:32:36.89438 
2025-11-06T12:32:36.89439 ***********************************************************
2025-11-06T12:32:36.89622 
2025-11-06T12:32:36.89622 *********************Error Print****************************
2025-11-06T12:32:36.89624 Type      :547843330128
2025-11-06T12:32:36.89624 Class     :0
2025-11-06T12:32:36.89625 Function  :SipPfl
2025-11-06T12:32:36.89625 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89626 Line      :411
2025-11-06T12:32:36.89626 Call Stack:
2025-11-06T12:32:36.89627 
2025-11-06T12:32:36.89627 Error Info:String is same to previous line
2025-11-06T12:32:36.89628 
2025-11-06T12:32:36.89628 ***********************************************************
2025-11-06T12:32:36.89641 
2025-11-06T12:32:36.89641 *********************Error Print****************************
2025-11-06T12:32:36.89641 Type      :547843330128
2025-11-06T12:32:36.89643 Class     :0
2025-11-06T12:32:36.89644 Function  :SipPfl
2025-11-06T12:32:36.89644 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89645 Line      :411
2025-11-06T12:32:36.89645 Call Stack:
2025-11-06T12:32:36.89645 
2025-11-06T12:32:36.89646 Error Info:String is same to previous line
2025-11-06T12:32:36.89646 
2025-11-06T12:32:36.89647 ***********************************************************
2025-11-06T12:32:36.89655 
2025-11-06T12:32:36.89656 *********************Error Print****************************
2025-11-06T12:32:36.89656 Type      :547843330128
2025-11-06T12:32:36.89658 Class     :0
2025-11-06T12:32:36.89658 Function  :SipPfl
2025-11-06T12:32:36.89659 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89659 Line      :411
2025-11-06T12:32:36.89660 Call Stack:
2025-11-06T12:32:36.89660 
2025-11-06T12:32:36.89660 Error Info:String is same to previous line
2025-11-06T12:32:36.89661 
2025-11-06T12:32:36.89661 ***********************************************************
2025-11-06T12:32:36.89669 
2025-11-06T12:32:36.89670 *********************Error Print****************************
2025-11-06T12:32:36.89670 Type      :547843330128
2025-11-06T12:32:36.89672 Class     :0
2025-11-06T12:32:36.89672 Function  :SipPfl
2025-11-06T12:32:36.89673 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89673 Line      :411
2025-11-06T12:32:36.89674 Call Stack:
2025-11-06T12:32:36.89674 
2025-11-06T12:32:36.89674 Error Info:String is same to previous line
2025-11-06T12:32:36.89675 
2025-11-06T12:32:36.89675 ***********************************************************
2025-11-06T12:32:36.89683 
2025-11-06T12:32:36.89684 *********************Error Print****************************
2025-11-06T12:32:36.89684 Type      :547843330128
2025-11-06T12:32:36.89686 Class     :0
2025-11-06T12:32:36.89686 Function  :SipPfl
2025-11-06T12:32:36.89687 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89687 Line      :411
2025-11-06T12:32:36.89688 Call Stack:
2025-11-06T12:32:36.89688 
2025-11-06T12:32:36.89689 Error Info:String is same to previous line
2025-11-06T12:32:36.89689 
2025-11-06T12:32:36.89689 ***********************************************************
2025-11-06T12:32:36.89700 
2025-11-06T12:32:36.89700 *********************Error Print****************************
2025-11-06T12:32:36.89701 Type      :547843330128
2025-11-06T12:32:36.89702 Class     :0
2025-11-06T12:32:36.89703 Function  :SipPfl
2025-11-06T12:32:36.89703 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89704 Line      :411
2025-11-06T12:32:36.89704 Call Stack:
2025-11-06T12:32:36.89705 
2025-11-06T12:32:36.89705 Error Info:String is same to previous line
2025-11-06T12:32:36.89706 
2025-11-06T12:32:36.89706 ***********************************************************
2025-11-06T12:32:36.89714 
2025-11-06T12:32:36.89715 *********************Error Print****************************
2025-11-06T12:32:36.89715 Type      :547843330128
2025-11-06T12:32:36.89717 Class     :0
2025-11-06T12:32:36.89717 Function  :SipPfl
2025-11-06T12:32:36.89718 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89718 Line      :411
2025-11-06T12:32:36.89718 Call Stack:
2025-11-06T12:32:36.89719 
2025-11-06T12:32:36.89719 Error Info:String is same to previous line
2025-11-06T12:32:36.89720 
2025-11-06T12:32:36.89720 ***********************************************************
2025-11-06T12:32:36.89728 
2025-11-06T12:32:36.89729 *********************Error Print****************************
2025-11-06T12:32:36.89729 Type      :547843330128
2025-11-06T12:32:36.89731 Class     :0
2025-11-06T12:32:36.89731 Function  :SipPfl
2025-11-06T12:32:36.89732 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89732 Line      :411
2025-11-06T12:32:36.89733 Call Stack:
2025-11-06T12:32:36.89733 
2025-11-06T12:32:36.89734 Error Info:String is same to previous line
2025-11-06T12:32:36.89734 
2025-11-06T12:32:36.89735 ***********************************************************
2025-11-06T12:32:36.89752 
2025-11-06T12:32:36.89752 *********************Error Print****************************
2025-11-06T12:32:36.89753 Type      :547843330128
2025-11-06T12:32:36.89755 Class     :0
2025-11-06T12:32:36.89755 Function  :SipPfl
2025-11-06T12:32:36.89755 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89756 Line      :411
2025-11-06T12:32:36.89756 Call Stack:
2025-11-06T12:32:36.89757 
2025-11-06T12:32:36.89757 Error Info:String is same to previous line
2025-11-06T12:32:36.89758 
2025-11-06T12:32:36.89758 ***********************************************************
2025-11-06T12:32:36.89767 
2025-11-06T12:32:36.89767 *********************Error Print****************************
2025-11-06T12:32:36.89768 Type      :547843330128
2025-11-06T12:32:36.89769 Class     :0
2025-11-06T12:32:36.89770 Function  :SipPfl
2025-11-06T12:32:36.89770 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89771 Line      :411
2025-11-06T12:32:36.89771 Call Stack:
2025-11-06T12:32:36.89772 
2025-11-06T12:32:36.89772 Error Info:String is same to previous line
2025-11-06T12:32:36.89773 
2025-11-06T12:32:36.89773 ***********************************************************
2025-11-06T12:32:36.89781 
2025-11-06T12:32:36.89781 *********************Error Print****************************
2025-11-06T12:32:36.89782 Type      :547843330128
2025-11-06T12:32:36.89784 Class     :0
2025-11-06T12:32:36.89784 Function  :SipPfl
2025-11-06T12:32:36.89784 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89785 Line      :411
2025-11-06T12:32:36.89785 Call Stack:
2025-11-06T12:32:36.89786 
2025-11-06T12:32:36.89786 Error Info:String is same to previous line
2025-11-06T12:32:36.89787 
2025-11-06T12:32:36.89787 ***********************************************************
2025-11-06T12:32:36.89795 
2025-11-06T12:32:36.89796 *********************Error Print****************************
2025-11-06T12:32:36.89796 Type      :547843330128
2025-11-06T12:32:36.89798 Class     :0
2025-11-06T12:32:36.89798 Function  :SipPfl
2025-11-06T12:32:36.89799 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89799 Line      :411
2025-11-06T12:32:36.89800 Call Stack:
2025-11-06T12:32:36.89800 
2025-11-06T12:32:36.89800 Error Info:String is same to previous line
2025-11-06T12:32:36.89801 
2025-11-06T12:32:36.89801 ***********************************************************
2025-11-06T12:32:36.89810 
2025-11-06T12:32:36.89811 *********************Error Print****************************
2025-11-06T12:32:36.89811 Type      :547843330128
2025-11-06T12:32:36.89813 Class     :0
2025-11-06T12:32:36.89813 Function  :SipPfl
2025-11-06T12:32:36.89814 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89814 Line      :411
2025-11-06T12:32:36.89815 Call Stack:
2025-11-06T12:32:36.89815 
2025-11-06T12:32:36.89816 Error Info:String is same to previous line
2025-11-06T12:32:36.89816 
2025-11-06T12:32:36.89816 ***********************************************************
2025-11-06T12:32:36.89833 
2025-11-06T12:32:36.89834 *********************Error Print****************************
2025-11-06T12:32:36.89835 Type      :547843330128
2025-11-06T12:32:36.89836 Class     :0
2025-11-06T12:32:36.89836 Function  :SipPfl
2025-11-06T12:32:36.89837 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89837 Line      :411
2025-11-06T12:32:36.89838 Call Stack:
2025-11-06T12:32:36.89838 
2025-11-06T12:32:36.89838 Error Info:String is same to previous line
2025-11-06T12:32:36.89839 
2025-11-06T12:32:36.89839 ***********************************************************
2025-11-06T12:32:36.89848 
2025-11-06T12:32:36.89848 *********************Error Print****************************
2025-11-06T12:32:36.89849 Type      :547843330128
2025-11-06T12:32:36.89850 Class     :0
2025-11-06T12:32:36.89851 Function  :SipPfl
2025-11-06T12:32:36.89851 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89852 Line      :411
2025-11-06T12:32:36.89852 Call Stack:
2025-11-06T12:32:36.89853 
2025-11-06T12:32:36.89853 Error Info:String is same to previous line
2025-11-06T12:32:36.89853 
2025-11-06T12:32:36.89854 ***********************************************************
2025-11-06T12:32:36.89862 
2025-11-06T12:32:36.89862 *********************Error Print****************************
2025-11-06T12:32:36.89863 Type      :547843330128
2025-11-06T12:32:36.89864 Class     :0
2025-11-06T12:32:36.89865 Function  :SipPfl
2025-11-06T12:32:36.89865 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89866 Line      :411
2025-11-06T12:32:36.89866 Call Stack:
2025-11-06T12:32:36.89866 
2025-11-06T12:32:36.89867 Error Info:String is same to previous line
2025-11-06T12:32:36.89867 
2025-11-06T12:32:36.89868 ***********************************************************
2025-11-06T12:32:36.89876 
2025-11-06T12:32:36.89876 *********************Error Print****************************
2025-11-06T12:32:36.89877 Type      :547843330128
2025-11-06T12:32:36.89878 Class     :0
2025-11-06T12:32:36.89879 Function  :SipPfl
2025-11-06T12:32:36.89879 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89880 Line      :411
2025-11-06T12:32:36.89880 Call Stack:
2025-11-06T12:32:36.89880 
2025-11-06T12:32:36.89881 Error Info:String is same to previous line
2025-11-06T12:32:36.89881 
2025-11-06T12:32:36.89882 ***********************************************************
2025-11-06T12:32:36.89889 
2025-11-06T12:32:36.89890 *********************Error Print****************************
2025-11-06T12:32:36.89890 Type      :547843330128
2025-11-06T12:32:36.89892 Class     :0
2025-11-06T12:32:36.89892 Function  :SipPfl
2025-11-06T12:32:36.89893 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89893 Line      :411
2025-11-06T12:32:36.89894 Call Stack:
2025-11-06T12:32:36.89894 
2025-11-06T12:32:36.89894 Error Info:String is same to previous line
2025-11-06T12:32:36.89895 
2025-11-06T12:32:36.89895 ***********************************************************
2025-11-06T12:32:36.89906 
2025-11-06T12:32:36.89906 *********************Error Print****************************
2025-11-06T12:32:36.89907 Type      :547843330128
2025-11-06T12:32:36.89908 Class     :0
2025-11-06T12:32:36.89909 Function  :SipPfl
2025-11-06T12:32:36.89909 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89910 Line      :411
2025-11-06T12:32:36.89910 Call Stack:
2025-11-06T12:32:36.89910 
2025-11-06T12:32:36.89911 Error Info:String is same to previous line
2025-11-06T12:32:36.89911 
2025-11-06T12:32:36.89912 ***********************************************************
2025-11-06T12:32:36.89920 
2025-11-06T12:32:36.89920 *********************Error Print****************************
2025-11-06T12:32:36.89921 Type      :547843330128
2025-11-06T12:32:36.89922 Class     :0
2025-11-06T12:32:36.89923 Function  :SipPfl
2025-11-06T12:32:36.89923 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89924 Line      :411
2025-11-06T12:32:36.89924 Call Stack:
2025-11-06T12:32:36.89924 
2025-11-06T12:32:36.89925 Error Info:String is same to previous line
2025-11-06T12:32:36.89925 
2025-11-06T12:32:36.89926 ***********************************************************
2025-11-06T12:32:36.89933 
2025-11-06T12:32:36.89934 *********************Error Print****************************
2025-11-06T12:32:36.89934 Type      :547843330128
2025-11-06T12:32:36.89936 Class     :0
2025-11-06T12:32:36.89936 Function  :SipPfl
2025-11-06T12:32:36.89937 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89937 Line      :411
2025-11-06T12:32:36.89938 Call Stack:
2025-11-06T12:32:36.89938 
2025-11-06T12:32:36.89939 Error Info:String is same to previous line
2025-11-06T12:32:36.89939 
2025-11-06T12:32:36.89939 ***********************************************************
2025-11-06T12:32:36.89947 
2025-11-06T12:32:36.89948 *********************Error Print****************************
2025-11-06T12:32:36.89948 Type      :547843330128
2025-11-06T12:32:36.89950 Class     :0
2025-11-06T12:32:36.89950 Function  :SipPfl
2025-11-06T12:32:36.89951 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89951 Line      :411
2025-11-06T12:32:36.89952 Call Stack:
2025-11-06T12:32:36.89952 
2025-11-06T12:32:36.89952 Error Info:String is same to previous line
2025-11-06T12:32:36.89953 
2025-11-06T12:32:36.89953 ***********************************************************
2025-11-06T12:32:36.89961 
2025-11-06T12:32:36.89962 *********************Error Print****************************
2025-11-06T12:32:36.89962 Type      :547843330128
2025-11-06T12:32:36.89964 Class     :0
2025-11-06T12:32:36.89964 Function  :SipPfl
2025-11-06T12:32:36.89964 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89965 Line      :411
2025-11-06T12:32:36.89965 Call Stack:
2025-11-06T12:32:36.89966 
2025-11-06T12:32:36.89966 Error Info:String is same to previous line
2025-11-06T12:32:36.89967 
2025-11-06T12:32:36.89967 ***********************************************************
2025-11-06T12:32:36.89975 
2025-11-06T12:32:36.89975 *********************Error Print****************************
2025-11-06T12:32:36.89976 Type      :547843330128
2025-11-06T12:32:36.89978 Class     :0
2025-11-06T12:32:36.89978 Function  :SipPfl
2025-11-06T12:32:36.89978 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89979 Line      :411
2025-11-06T12:32:36.89979 Call Stack:
2025-11-06T12:32:36.89980 
2025-11-06T12:32:36.89980 Error Info:String is same to previous line
2025-11-06T12:32:36.89981 
2025-11-06T12:32:36.89981 ***********************************************************
2025-11-06T12:32:36.89989 
2025-11-06T12:32:36.89989 *********************Error Print****************************
2025-11-06T12:32:36.89990 Type      :547843330128
2025-11-06T12:32:36.89991 Class     :0
2025-11-06T12:32:36.89992 Function  :SipPfl
2025-11-06T12:32:36.89992 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.89993 Line      :411
2025-11-06T12:32:36.89993 Call Stack:
2025-11-06T12:32:36.89994 
2025-11-06T12:32:36.89994 Error Info:String is same to previous line
2025-11-06T12:32:36.89995 
2025-11-06T12:32:36.89995 ***********************************************************
2025-11-06T12:32:36.90008 
2025-11-06T12:32:36.90008 *********************Error Print****************************
2025-11-06T12:32:36.90009 Type      :547843330128
2025-11-06T12:32:36.90010 Class     :0
2025-11-06T12:32:36.90011 Function  :SipPfl
2025-11-06T12:32:36.90011 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90012 Line      :411
2025-11-06T12:32:36.90012 Call Stack:
2025-11-06T12:32:36.90013 
2025-11-06T12:32:36.90013 Error Info:String is same to previous line
2025-11-06T12:32:36.90013 
2025-11-06T12:32:36.90014 ***********************************************************
2025-11-06T12:32:36.90022 
2025-11-06T12:32:36.90023 *********************Error Print****************************
2025-11-06T12:32:36.90023 Type      :547843330128
2025-11-06T12:32:36.90025 Class     :0
2025-11-06T12:32:36.90025 Function  :SipPfl
2025-11-06T12:32:36.90026 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90026 Line      :411
2025-11-06T12:32:36.90027 Call Stack:
2025-11-06T12:32:36.90027 
2025-11-06T12:32:36.90027 Error Info:String is same to previous line
2025-11-06T12:32:36.90028 
2025-11-06T12:32:36.90028 ***********************************************************
2025-11-06T12:32:36.90041 
2025-11-06T12:32:36.90041 *********************Error Print****************************
2025-11-06T12:32:36.90043 Type      :547843330128
2025-11-06T12:32:36.90043 Class     :0
2025-11-06T12:32:36.90044 Function  :SipPfl
2025-11-06T12:32:36.90044 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90045 Line      :411
2025-11-06T12:32:36.90045 Call Stack:
2025-11-06T12:32:36.90045 
2025-11-06T12:32:36.90046 Error Info:String is same to previous line
2025-11-06T12:32:36.90046 
2025-11-06T12:32:36.90047 ***********************************************************
2025-11-06T12:32:36.90055 
2025-11-06T12:32:36.90055 *********************Error Print****************************
2025-11-06T12:32:36.90056 Type      :547843330128
2025-11-06T12:32:36.90057 Class     :0
2025-11-06T12:32:36.90058 Function  :SipPfl
2025-11-06T12:32:36.90058 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90059 Line      :411
2025-11-06T12:32:36.90059 Call Stack:
2025-11-06T12:32:36.90060 
2025-11-06T12:32:36.90060 Error Info:String is same to previous line
2025-11-06T12:32:36.90060 
2025-11-06T12:32:36.90061 ***********************************************************
2025-11-06T12:32:36.90069 
2025-11-06T12:32:36.90069 *********************Error Print****************************
2025-11-06T12:32:36.90070 Type      :547843330128
2025-11-06T12:32:36.90071 Class     :0
2025-11-06T12:32:36.90072 Function  :SipPfl
2025-11-06T12:32:36.90072 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90073 Line      :411
2025-11-06T12:32:36.90073 Call Stack:
2025-11-06T12:32:36.90074 
2025-11-06T12:32:36.90074 Error Info:String is same to previous line
2025-11-06T12:32:36.90074 
2025-11-06T12:32:36.90075 ***********************************************************
2025-11-06T12:32:36.90083 
2025-11-06T12:32:36.90083 *********************Error Print****************************
2025-11-06T12:32:36.90084 Type      :547843330128
2025-11-06T12:32:36.90085 Class     :0
2025-11-06T12:32:36.90086 Function  :SipPfl
2025-11-06T12:32:36.90086 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90087 Line      :411
2025-11-06T12:32:36.90087 Call Stack:
2025-11-06T12:32:36.90088 
2025-11-06T12:32:36.90088 Error Info:String is same to previous line
2025-11-06T12:32:36.90088 
2025-11-06T12:32:36.90089 ***********************************************************
2025-11-06T12:32:36.90097 
2025-11-06T12:32:36.90097 *********************Error Print****************************
2025-11-06T12:32:36.90098 Type      :547843330128
2025-11-06T12:32:36.90099 Class     :0
2025-11-06T12:32:36.90100 Function  :SipPfl
2025-11-06T12:32:36.90100 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90101 Line      :411
2025-11-06T12:32:36.90101 Call Stack:
2025-11-06T12:32:36.90101 
2025-11-06T12:32:36.90102 Error Info:String is same to previous line
2025-11-06T12:32:36.90102 
2025-11-06T12:32:36.90103 ***********************************************************
2025-11-06T12:32:36.90112 
2025-11-06T12:32:36.90113 *********************Error Print****************************
2025-11-06T12:32:36.90113 Type      :547843330128
2025-11-06T12:32:36.90115 Class     :0
2025-11-06T12:32:36.90115 Function  :SipPfl
2025-11-06T12:32:36.90116 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90116 Line      :411
2025-11-06T12:32:36.90117 Call Stack:
2025-11-06T12:32:36.90117 
2025-11-06T12:32:36.90117 Error Info:String is same to previous line
2025-11-06T12:32:36.90118 
2025-11-06T12:32:36.90118 ***********************************************************
2025-11-06T12:32:36.90127 
2025-11-06T12:32:36.90127 *********************Error Print****************************
2025-11-06T12:32:36.90128 Type      :547843330128
2025-11-06T12:32:36.90129 Class     :0
2025-11-06T12:32:36.90130 Function  :SipPfl
2025-11-06T12:32:36.90130 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90131 Line      :411
2025-11-06T12:32:36.90131 Call Stack:
2025-11-06T12:32:36.90131 
2025-11-06T12:32:36.90132 Error Info:String is same to previous line
2025-11-06T12:32:36.90132 
2025-11-06T12:32:36.90133 ***********************************************************
2025-11-06T12:32:36.90140 
2025-11-06T12:32:36.90141 *********************Error Print****************************
2025-11-06T12:32:36.90141 Type      :547843330128
2025-11-06T12:32:36.90144 Class     :0
2025-11-06T12:32:36.90144 Function  :SipPfl
2025-11-06T12:32:36.90145 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90145 Line      :411
2025-11-06T12:32:36.90146 Call Stack:
2025-11-06T12:32:36.90146 
2025-11-06T12:32:36.90146 Error Info:String is same to previous line
2025-11-06T12:32:36.90147 
2025-11-06T12:32:36.90147 ***********************************************************
2025-11-06T12:32:36.90154 
2025-11-06T12:32:36.90155 *********************Error Print****************************
2025-11-06T12:32:36.90155 Type      :547843330128
2025-11-06T12:32:36.90157 Class     :0
2025-11-06T12:32:36.90157 Function  :SipPfl
2025-11-06T12:32:36.90158 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90158 Line      :411
2025-11-06T12:32:36.90159 Call Stack:
2025-11-06T12:32:36.90159 
2025-11-06T12:32:36.90160 Error Info:String is same to previous line
2025-11-06T12:32:36.90160 
2025-11-06T12:32:36.90160 ***********************************************************
2025-11-06T12:32:36.90168 
2025-11-06T12:32:36.90169 *********************Error Print****************************
2025-11-06T12:32:36.90169 Type      :547843330128
2025-11-06T12:32:36.90171 Class     :0
2025-11-06T12:32:36.90171 Function  :SipPfl
2025-11-06T12:32:36.90172 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90172 Line      :411
2025-11-06T12:32:36.90173 Call Stack:
2025-11-06T12:32:36.90173 
2025-11-06T12:32:36.90173 Error Info:String is same to previous line
2025-11-06T12:32:36.90174 
2025-11-06T12:32:36.90174 ***********************************************************
2025-11-06T12:32:36.90182 
2025-11-06T12:32:36.90183 *********************Error Print****************************
2025-11-06T12:32:36.90183 Type      :547843330128
2025-11-06T12:32:36.90185 Class     :0
2025-11-06T12:32:36.90185 Function  :SipPfl
2025-11-06T12:32:36.90186 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90186 Line      :411
2025-11-06T12:32:36.90186 Call Stack:
2025-11-06T12:32:36.90187 
2025-11-06T12:32:36.90187 Error Info:String is same to previous line
2025-11-06T12:32:36.90188 
2025-11-06T12:32:36.90188 ***********************************************************
2025-11-06T12:32:36.90196 
2025-11-06T12:32:36.90196 *********************Error Print****************************
2025-11-06T12:32:36.90197 Type      :547843330128
2025-11-06T12:32:36.90198 Class     :0
2025-11-06T12:32:36.90199 Function  :SipPfl
2025-11-06T12:32:36.90199 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90200 Line      :411
2025-11-06T12:32:36.90200 Call Stack:
2025-11-06T12:32:36.90201 
2025-11-06T12:32:36.90201 Error Info:String is same to previous line
2025-11-06T12:32:36.90202 
2025-11-06T12:32:36.90202 ***********************************************************
2025-11-06T12:32:36.90210 
2025-11-06T12:32:36.90211 *********************Error Print****************************
2025-11-06T12:32:36.90211 Type      :547843330128
2025-11-06T12:32:36.90213 Class     :0
2025-11-06T12:32:36.90213 Function  :SipPfl
2025-11-06T12:32:36.90213 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90214 Line      :411
2025-11-06T12:32:36.90214 Call Stack:
2025-11-06T12:32:36.90215 
2025-11-06T12:32:36.90215 Error Info:String is same to previous line
2025-11-06T12:32:36.90216 
2025-11-06T12:32:36.90216 ***********************************************************
2025-11-06T12:32:36.90224 
2025-11-06T12:32:36.90225 *********************Error Print****************************
2025-11-06T12:32:36.90225 Type      :547843330128
2025-11-06T12:32:36.90227 Class     :0
2025-11-06T12:32:36.90227 Function  :SipPfl
2025-11-06T12:32:36.90228 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90228 Line      :411
2025-11-06T12:32:36.90229 Call Stack:
2025-11-06T12:32:36.90229 
2025-11-06T12:32:36.90229 Error Info:String is same to previous line
2025-11-06T12:32:36.90230 
2025-11-06T12:32:36.90230 ***********************************************************
2025-11-06T12:32:36.90242 
2025-11-06T12:32:36.90243 *********************Error Print****************************
2025-11-06T12:32:36.90245 Type      :547843330128
2025-11-06T12:32:36.90245 Class     :0
2025-11-06T12:32:36.90246 Function  :SipPfl
2025-11-06T12:32:36.90246 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90246 Line      :411
2025-11-06T12:32:36.90247 Call Stack:
2025-11-06T12:32:36.90247 
2025-11-06T12:32:36.90248 Error Info:String is same to previous line
2025-11-06T12:32:36.90248 
2025-11-06T12:32:36.90249 ***********************************************************
2025-11-06T12:32:36.90262 
2025-11-06T12:32:36.90262 *********************Error Print****************************
2025-11-06T12:32:36.90263 Type      :547843330128
2025-11-06T12:32:36.90264 Class     :0
2025-11-06T12:32:36.90265 Function  :SipPfl
2025-11-06T12:32:36.90265 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90266 Line      :411
2025-11-06T12:32:36.90266 Call Stack:
2025-11-06T12:32:36.90267 
2025-11-06T12:32:36.90267 Error Info:String is same to previous line
2025-11-06T12:32:36.90267 
2025-11-06T12:32:36.90268 ***********************************************************
2025-11-06T12:32:36.90276 
2025-11-06T12:32:36.90277 *********************Error Print****************************
2025-11-06T12:32:36.90277 Type      :547843330128
2025-11-06T12:32:36.90279 Class     :0
2025-11-06T12:32:36.90279 Function  :SipPfl
2025-11-06T12:32:36.90279 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90280 Line      :411
2025-11-06T12:32:36.90280 Call Stack:
2025-11-06T12:32:36.90281 
2025-11-06T12:32:36.90281 Error Info:String is same to previous line
2025-11-06T12:32:36.90282 
2025-11-06T12:32:36.90282 ***********************************************************
2025-11-06T12:32:36.90290 
2025-11-06T12:32:36.90291 *********************Error Print****************************
2025-11-06T12:32:36.90291 Type      :547843330128
2025-11-06T12:32:36.90293 Class     :0
2025-11-06T12:32:36.90293 Function  :SipPfl
2025-11-06T12:32:36.90294 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90294 Line      :411
2025-11-06T12:32:36.90295 Call Stack:
2025-11-06T12:32:36.90295 
2025-11-06T12:32:36.90295 Error Info:String is same to previous line
2025-11-06T12:32:36.90296 
2025-11-06T12:32:36.90296 ***********************************************************
2025-11-06T12:32:36.90304 
2025-11-06T12:32:36.90305 *********************Error Print****************************
2025-11-06T12:32:36.90305 Type      :547843330128
2025-11-06T12:32:36.90307 Class     :0
2025-11-06T12:32:36.90308 Function  :SipPfl
2025-11-06T12:32:36.90308 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90309 Line      :411
2025-11-06T12:32:36.90309 Call Stack:
2025-11-06T12:32:36.90310 
2025-11-06T12:32:36.90310 Error Info:String is same to previous line
2025-11-06T12:32:36.90310 
2025-11-06T12:32:36.90311 ***********************************************************
2025-11-06T12:32:36.90320 
2025-11-06T12:32:36.90321 *********************Error Print****************************
2025-11-06T12:32:36.90322 Type      :547843330128
2025-11-06T12:32:36.90323 Class     :0
2025-11-06T12:32:36.90323 Function  :SipPfl
2025-11-06T12:32:36.90324 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90324 Line      :411
2025-11-06T12:32:36.90325 Call Stack:
2025-11-06T12:32:36.90325 
2025-11-06T12:32:36.90325 Error Info:String is same to previous line
2025-11-06T12:32:36.90326 
2025-11-06T12:32:36.90326 ***********************************************************
2025-11-06T12:32:36.90334 
2025-11-06T12:32:36.90335 *********************Error Print****************************
2025-11-06T12:32:36.90335 Type      :547843330128
2025-11-06T12:32:36.90337 Class     :0
2025-11-06T12:32:36.90337 Function  :SipPfl
2025-11-06T12:32:36.90338 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90338 Line      :411
2025-11-06T12:32:36.90339 Call Stack:
2025-11-06T12:32:36.90339 
2025-11-06T12:32:36.90340 Error Info:String is same to previous line
2025-11-06T12:32:36.90340 
2025-11-06T12:32:36.90340 ***********************************************************
2025-11-06T12:32:36.90348 
2025-11-06T12:32:36.90349 *********************Error Print****************************
2025-11-06T12:32:36.90349 Type      :547843330128
2025-11-06T12:32:36.90351 Class     :0
2025-11-06T12:32:36.90351 Function  :SipPfl
2025-11-06T12:32:36.90352 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90352 Line      :411
2025-11-06T12:32:36.90353 Call Stack:
2025-11-06T12:32:36.90353 
2025-11-06T12:32:36.90353 Error Info:String is same to previous line
2025-11-06T12:32:36.90354 
2025-11-06T12:32:36.90354 ***********************************************************
2025-11-06T12:32:36.90362 
2025-11-06T12:32:36.90362 *********************Error Print****************************
2025-11-06T12:32:36.90363 Type      :547843330128
2025-11-06T12:32:36.90364 Class     :0
2025-11-06T12:32:36.90365 Function  :SipPfl
2025-11-06T12:32:36.90365 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90366 Line      :411
2025-11-06T12:32:36.90366 Call Stack:
2025-11-06T12:32:36.90367 
2025-11-06T12:32:36.90367 Error Info:String is same to previous line
2025-11-06T12:32:36.90368 
2025-11-06T12:32:36.90368 ***********************************************************
2025-11-06T12:32:36.90376 
2025-11-06T12:32:36.90376 *********************Error Print****************************
2025-11-06T12:32:36.90377 Type      :547843330128
2025-11-06T12:32:36.90378 Class     :0
2025-11-06T12:32:36.90379 Function  :SipPfl
2025-11-06T12:32:36.90379 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90380 Line      :411
2025-11-06T12:32:36.90380 Call Stack:
2025-11-06T12:32:36.90380 
2025-11-06T12:32:36.90381 Error Info:String is same to previous line
2025-11-06T12:32:36.90381 
2025-11-06T12:32:36.90382 ***********************************************************
2025-11-06T12:32:36.90390 
2025-11-06T12:32:36.90390 *********************Error Print****************************
2025-11-06T12:32:36.90391 Type      :547843330128
2025-11-06T12:32:36.90392 Class     :0
2025-11-06T12:32:36.90393 Function  :SipPfl
2025-11-06T12:32:36.90393 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90394 Line      :411
2025-11-06T12:32:36.90394 Call Stack:
2025-11-06T12:32:36.90394 
2025-11-06T12:32:36.90395 Error Info:String is same to previous line
2025-11-06T12:32:36.90395 
2025-11-06T12:32:36.90396 ***********************************************************
2025-11-06T12:32:36.90405 
2025-11-06T12:32:36.90405 *********************Error Print****************************
2025-11-06T12:32:36.90406 Type      :547843330128
2025-11-06T12:32:36.90407 Class     :0
2025-11-06T12:32:36.90408 Function  :SipPfl
2025-11-06T12:32:36.90408 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90409 Line      :411
2025-11-06T12:32:36.90409 Call Stack:
2025-11-06T12:32:36.90410 
2025-11-06T12:32:36.90410 Error Info:String is same to previous line
2025-11-06T12:32:36.90411 
2025-11-06T12:32:36.90411 ***********************************************************
2025-11-06T12:32:36.90419 
2025-11-06T12:32:36.90420 *********************Error Print****************************
2025-11-06T12:32:36.90421 Type      :547843330128
2025-11-06T12:32:36.90422 Class     :0
2025-11-06T12:32:36.90422 Function  :SipPfl
2025-11-06T12:32:36.90423 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90423 Line      :411
2025-11-06T12:32:36.90424 Call Stack:
2025-11-06T12:32:36.90424 
2025-11-06T12:32:36.90424 Error Info:String is same to previous line
2025-11-06T12:32:36.90425 
2025-11-06T12:32:36.90425 ***********************************************************
2025-11-06T12:32:36.90433 
2025-11-06T12:32:36.90434 *********************Error Print****************************
2025-11-06T12:32:36.90434 Type      :547843330128
2025-11-06T12:32:36.90436 Class     :0
2025-11-06T12:32:36.90436 Function  :SipPfl
2025-11-06T12:32:36.90437 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90437 Line      :411
2025-11-06T12:32:36.90438 Call Stack:
2025-11-06T12:32:36.90438 
2025-11-06T12:32:36.90438 Error Info:String is same to previous line
2025-11-06T12:32:36.90439 
2025-11-06T12:32:36.90439 ***********************************************************
2025-11-06T12:32:36.90453 
2025-11-06T12:32:36.90454 *********************Error Print****************************
2025-11-06T12:32:36.90455 Type      :547843330128
2025-11-06T12:32:36.90456 Class     :0
2025-11-06T12:32:36.90456 Function  :SipPfl
2025-11-06T12:32:36.90457 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90457 Line      :411
2025-11-06T12:32:36.90457 Call Stack:
2025-11-06T12:32:36.90458 
2025-11-06T12:32:36.90458 Error Info:String is same to previous line
2025-11-06T12:32:36.90459 
2025-11-06T12:32:36.90459 ***********************************************************
2025-11-06T12:32:36.90468 
2025-11-06T12:32:36.90468 *********************Error Print****************************
2025-11-06T12:32:36.90469 Type      :547843330128
2025-11-06T12:32:36.90470 Class     :0
2025-11-06T12:32:36.90471 Function  :SipPfl
2025-11-06T12:32:36.90471 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90472 Line      :411
2025-11-06T12:32:36.90472 Call Stack:
2025-11-06T12:32:36.90473 
2025-11-06T12:32:36.90473 Error Info:String is same to previous line
2025-11-06T12:32:36.90473 
2025-11-06T12:32:36.90474 ***********************************************************
2025-11-06T12:32:36.90482 
2025-11-06T12:32:36.90482 *********************Error Print****************************
2025-11-06T12:32:36.90483 Type      :547843330128
2025-11-06T12:32:36.90484 Class     :0
2025-11-06T12:32:36.90485 Function  :SipPfl
2025-11-06T12:32:36.90485 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90486 Line      :411
2025-11-06T12:32:36.90486 Call Stack:
2025-11-06T12:32:36.90486 
2025-11-06T12:32:36.90487 Error Info:String is same to previous line
2025-11-06T12:32:36.90487 
2025-11-06T12:32:36.90488 ***********************************************************
2025-11-06T12:32:36.90496 
2025-11-06T12:32:36.90496 *********************Error Print****************************
2025-11-06T12:32:36.90496 Type      :547843330128
2025-11-06T12:32:36.90498 Class     :0
2025-11-06T12:32:36.90499 Function  :SipPfl
2025-11-06T12:32:36.90499 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90499 Line      :411
2025-11-06T12:32:36.90500 Call Stack:
2025-11-06T12:32:36.90500 
2025-11-06T12:32:36.90501 Error Info:String is same to previous line
2025-11-06T12:32:36.90501 
2025-11-06T12:32:36.90502 ***********************************************************
2025-11-06T12:32:36.90514 
2025-11-06T12:32:36.90515 *********************Error Print****************************
2025-11-06T12:32:36.90515 Type      :547843330128
2025-11-06T12:32:36.90517 Class     :0
2025-11-06T12:32:36.90517 Function  :SipPfl
2025-11-06T12:32:36.90518 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90518 Line      :411
2025-11-06T12:32:36.90519 Call Stack:
2025-11-06T12:32:36.90519 
2025-11-06T12:32:36.90519 Error Info:String is same to previous line
2025-11-06T12:32:36.90520 
2025-11-06T12:32:36.90520 ***********************************************************
2025-11-06T12:32:36.90529 
2025-11-06T12:32:36.90529 *********************Error Print****************************
2025-11-06T12:32:36.90530 Type      :547843330128
2025-11-06T12:32:36.90531 Class     :0
2025-11-06T12:32:36.90532 Function  :SipPfl
2025-11-06T12:32:36.90532 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90533 Line      :411
2025-11-06T12:32:36.90533 Call Stack:
2025-11-06T12:32:36.90534 
2025-11-06T12:32:36.90534 Error Info:String is same to previous line
2025-11-06T12:32:36.90534 
2025-11-06T12:32:36.90535 ***********************************************************
2025-11-06T12:32:36.90543 
2025-11-06T12:32:36.90543 *********************Error Print****************************
2025-11-06T12:32:36.90544 Type      :547843330128
2025-11-06T12:32:36.90545 Class     :0
2025-11-06T12:32:36.90546 Function  :SipPfl
2025-11-06T12:32:36.90546 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90547 Line      :411
2025-11-06T12:32:36.90547 Call Stack:
2025-11-06T12:32:36.90547 
2025-11-06T12:32:36.90548 Error Info:String is same to previous line
2025-11-06T12:32:36.90548 
2025-11-06T12:32:36.90549 ***********************************************************
2025-11-06T12:32:36.90557 
2025-11-06T12:32:36.90557 *********************Error Print****************************
2025-11-06T12:32:36.90558 Type      :547843330128
2025-11-06T12:32:36.90559 Class     :0
2025-11-06T12:32:36.90560 Function  :SipPfl
2025-11-06T12:32:36.90560 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90561 Line      :411
2025-11-06T12:32:36.90561 Call Stack:
2025-11-06T12:32:36.90561 
2025-11-06T12:32:36.90562 Error Info:String is same to previous line
2025-11-06T12:32:36.90562 
2025-11-06T12:32:36.90563 ***********************************************************
2025-11-06T12:32:36.90570 
2025-11-06T12:32:36.90571 *********************Error Print****************************
2025-11-06T12:32:36.90571 Type      :547843330128
2025-11-06T12:32:36.90573 Class     :0
2025-11-06T12:32:36.90573 Function  :SipPfl
2025-11-06T12:32:36.90574 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90574 Line      :411
2025-11-06T12:32:36.90575 Call Stack:
2025-11-06T12:32:36.90575 
2025-11-06T12:32:36.90575 Error Info:String is same to previous line
2025-11-06T12:32:36.90576 
2025-11-06T12:32:36.90576 ***********************************************************
2025-11-06T12:32:36.90584 
2025-11-06T12:32:36.90585 *********************Error Print****************************
2025-11-06T12:32:36.90585 Type      :547843330128
2025-11-06T12:32:36.90587 Class     :0
2025-11-06T12:32:36.90587 Function  :SipPfl
2025-11-06T12:32:36.90588 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90588 Line      :411
2025-11-06T12:32:36.90588 Call Stack:
2025-11-06T12:32:36.90589 
2025-11-06T12:32:36.90589 Error Info:String is same to previous line
2025-11-06T12:32:36.90590 
2025-11-06T12:32:36.90590 ***********************************************************
2025-11-06T12:32:36.90598 
2025-11-06T12:32:36.90599 *********************Error Print****************************
2025-11-06T12:32:36.90599 Type      :547843330128
2025-11-06T12:32:36.90601 Class     :0
2025-11-06T12:32:36.90601 Function  :SipPfl
2025-11-06T12:32:36.90601 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90602 Line      :411
2025-11-06T12:32:36.90602 Call Stack:
2025-11-06T12:32:36.90603 
2025-11-06T12:32:36.90603 Error Info:String is same to previous line
2025-11-06T12:32:36.90604 
2025-11-06T12:32:36.90604 ***********************************************************
2025-11-06T12:32:36.90612 
2025-11-06T12:32:36.90612 *********************Error Print****************************
2025-11-06T12:32:36.90613 Type      :547843330128
2025-11-06T12:32:36.90614 Class     :0
2025-11-06T12:32:36.90615 Function  :SipPfl
2025-11-06T12:32:36.90615 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90616 Line      :411
2025-11-06T12:32:36.90616 Call Stack:
2025-11-06T12:32:36.90617 
2025-11-06T12:32:36.90617 Error Info:String is same to previous line
2025-11-06T12:32:36.90618 
2025-11-06T12:32:36.90618 ***********************************************************
2025-11-06T12:32:36.90626 
2025-11-06T12:32:36.90626 *********************Error Print****************************
2025-11-06T12:32:36.90627 Type      :547843330128
2025-11-06T12:32:36.90628 Class     :0
2025-11-06T12:32:36.90629 Function  :SipPfl
2025-11-06T12:32:36.90629 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90630 Line      :411
2025-11-06T12:32:36.90630 Call Stack:
2025-11-06T12:32:36.90631 
2025-11-06T12:32:36.90631 Error Info:String is same to previous line
2025-11-06T12:32:36.90631 
2025-11-06T12:32:36.90632 ***********************************************************
2025-11-06T12:32:36.90640 
2025-11-06T12:32:36.90640 *********************Error Print****************************
2025-11-06T12:32:36.90641 Type      :547843330128
2025-11-06T12:32:36.90642 Class     :0
2025-11-06T12:32:36.90643 Function  :SipPfl
2025-11-06T12:32:36.90643 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90644 Line      :411
2025-11-06T12:32:36.90644 Call Stack:
2025-11-06T12:32:36.90645 
2025-11-06T12:32:36.90645 Error Info:String is same to previous line
2025-11-06T12:32:36.90645 
2025-11-06T12:32:36.90646 ***********************************************************
2025-11-06T12:32:36.90654 
2025-11-06T12:32:36.90654 *********************Error Print****************************
2025-11-06T12:32:36.90655 Type      :547843330128
2025-11-06T12:32:36.90656 Class     :0
2025-11-06T12:32:36.90657 Function  :SipPfl
2025-11-06T12:32:36.90657 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90658 Line      :411
2025-11-06T12:32:36.90658 Call Stack:
2025-11-06T12:32:36.90658 
2025-11-06T12:32:36.90659 Error Info:String is same to previous line
2025-11-06T12:32:36.90659 
2025-11-06T12:32:36.90660 ***********************************************************
2025-11-06T12:32:36.90671 
2025-11-06T12:32:36.90671 *********************Error Print****************************
2025-11-06T12:32:36.90673 Type      :547843330128
2025-11-06T12:32:36.90673 Class     :0
2025-11-06T12:32:36.90674 Function  :SipPfl
2025-11-06T12:32:36.90674 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90675 Line      :411
2025-11-06T12:32:36.90675 Call Stack:
2025-11-06T12:32:36.90675 
2025-11-06T12:32:36.90676 Error Info:String is same to previous line
2025-11-06T12:32:36.90676 
2025-11-06T12:32:36.90677 ***********************************************************
2025-11-06T12:32:36.90685 
2025-11-06T12:32:36.90686 *********************Error Print****************************
2025-11-06T12:32:36.90686 Type      :547843330128
2025-11-06T12:32:36.90688 Class     :0
2025-11-06T12:32:36.90688 Function  :SipPfl
2025-11-06T12:32:36.90689 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90689 Line      :411
2025-11-06T12:32:36.90690 Call Stack:
2025-11-06T12:32:36.90690 
2025-11-06T12:32:36.90690 Error Info:String is same to previous line
2025-11-06T12:32:36.90691 
2025-11-06T12:32:36.90691 ***********************************************************
2025-11-06T12:32:36.90699 
2025-11-06T12:32:36.90700 *********************Error Print****************************
2025-11-06T12:32:36.90700 Type      :547843330128
2025-11-06T12:32:36.90702 Class     :0
2025-11-06T12:32:36.90702 Function  :SipPfl
2025-11-06T12:32:36.90703 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90703 Line      :411
2025-11-06T12:32:36.90703 Call Stack:
2025-11-06T12:32:36.90704 
2025-11-06T12:32:36.90704 Error Info:String is same to previous line
2025-11-06T12:32:36.90705 
2025-11-06T12:32:36.90705 ***********************************************************
2025-11-06T12:32:36.90713 
2025-11-06T12:32:36.90713 *********************Error Print****************************
2025-11-06T12:32:36.90714 Type      :547843330128
2025-11-06T12:32:36.90716 Class     :0
2025-11-06T12:32:36.90716 Function  :SipPfl
2025-11-06T12:32:36.90716 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90717 Line      :411
2025-11-06T12:32:36.90717 Call Stack:
2025-11-06T12:32:36.90718 
2025-11-06T12:32:36.90718 Error Info:String is same to previous line
2025-11-06T12:32:36.90719 
2025-11-06T12:32:36.90719 ***********************************************************
2025-11-06T12:32:36.90727 
2025-11-06T12:32:36.90727 *********************Error Print****************************
2025-11-06T12:32:36.90728 Type      :547843330128
2025-11-06T12:32:36.90729 Class     :0
2025-11-06T12:32:36.90730 Function  :SipPfl
2025-11-06T12:32:36.90730 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90731 Line      :411
2025-11-06T12:32:36.90731 Call Stack:
2025-11-06T12:32:36.90732 
2025-11-06T12:32:36.90732 Error Info:String is same to previous line
2025-11-06T12:32:36.90733 
2025-11-06T12:32:36.90733 ***********************************************************
2025-11-06T12:32:36.90743 
2025-11-06T12:32:36.90744 *********************Error Print****************************
2025-11-06T12:32:36.90744 Type      :547843330128
2025-11-06T12:32:36.90746 Class     :0
2025-11-06T12:32:36.90746 Function  :SipPfl
2025-11-06T12:32:36.90747 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90747 Line      :411
2025-11-06T12:32:36.90748 Call Stack:
2025-11-06T12:32:36.90748 
2025-11-06T12:32:36.90748 Error Info:String is same to previous line
2025-11-06T12:32:36.90749 
2025-11-06T12:32:36.90749 ***********************************************************
2025-11-06T12:32:36.90762 
2025-11-06T12:32:36.90763 *********************Error Print****************************
2025-11-06T12:32:36.90763 Type      :547843330128
2025-11-06T12:32:36.90765 Class     :0
2025-11-06T12:32:36.90765 Function  :SipPfl
2025-11-06T12:32:36.90766 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90766 Line      :411
2025-11-06T12:32:36.90767 Call Stack:
2025-11-06T12:32:36.90767 
2025-11-06T12:32:36.90767 Error Info:String is same to previous line
2025-11-06T12:32:36.90768 
2025-11-06T12:32:36.90768 ***********************************************************
2025-11-06T12:32:36.90777 
2025-11-06T12:32:36.90777 *********************Error Print****************************
2025-11-06T12:32:36.90778 Type      :547843330128
2025-11-06T12:32:36.90779 Class     :0
2025-11-06T12:32:36.90780 Function  :SipPfl
2025-11-06T12:32:36.90780 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90781 Line      :411
2025-11-06T12:32:36.90781 Call Stack:
2025-11-06T12:32:36.90782 
2025-11-06T12:32:36.90782 Error Info:String is same to previous line
2025-11-06T12:32:36.90782 
2025-11-06T12:32:36.90783 ***********************************************************
2025-11-06T12:32:36.90791 
2025-11-06T12:32:36.90791 *********************Error Print****************************
2025-11-06T12:32:36.90792 Type      :547843330128
2025-11-06T12:32:36.90792 Class     :0
2025-11-06T12:32:36.90793 Function  :SipPfl
2025-11-06T12:32:36.90794 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90795 Line      :411
2025-11-06T12:32:36.90795 Call Stack:
2025-11-06T12:32:36.90796 
2025-11-06T12:32:36.90796 Error Info:String is same to previous line
2025-11-06T12:32:36.90796 
2025-11-06T12:32:36.90797 ***********************************************************
2025-11-06T12:32:36.90804 
2025-11-06T12:32:36.90804 *********************Error Print****************************
2025-11-06T12:32:36.90805 Type      :547843330128
2025-11-06T12:32:36.90807 Class     :0
2025-11-06T12:32:36.90807 Function  :SipPfl
2025-11-06T12:32:36.90807 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90808 Line      :411
2025-11-06T12:32:36.90808 Call Stack:
2025-11-06T12:32:36.90809 
2025-11-06T12:32:36.90809 Error Info:String is same to previous line
2025-11-06T12:32:36.90810 
2025-11-06T12:32:36.90810 ***********************************************************
2025-11-06T12:32:36.90818 
2025-11-06T12:32:36.90818 *********************Error Print****************************
2025-11-06T12:32:36.90819 Type      :547843330128
2025-11-06T12:32:36.90820 Class     :0
2025-11-06T12:32:36.90821 Function  :SipPfl
2025-11-06T12:32:36.90821 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90822 Line      :411
2025-11-06T12:32:36.90822 Call Stack:
2025-11-06T12:32:36.90823 
2025-11-06T12:32:36.90823 Error Info:String is same to previous line
2025-11-06T12:32:36.90824 
2025-11-06T12:32:36.90824 ***********************************************************
2025-11-06T12:32:36.90832 
2025-11-06T12:32:36.90832 *********************Error Print****************************
2025-11-06T12:32:36.90833 Type      :547843330128
2025-11-06T12:32:36.90834 Class     :0
2025-11-06T12:32:36.90835 Function  :SipPfl
2025-11-06T12:32:36.90835 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90836 Line      :411
2025-11-06T12:32:36.90836 Call Stack:
2025-11-06T12:32:36.90837 
2025-11-06T12:32:36.90837 Error Info:String is same to previous line
2025-11-06T12:32:36.90837 
2025-11-06T12:32:36.90838 ***********************************************************
2025-11-06T12:32:36.90846 
2025-11-06T12:32:36.90846 *********************Error Print****************************
2025-11-06T12:32:36.90847 Type      :547843330128
2025-11-06T12:32:36.90849 Class     :0
2025-11-06T12:32:36.90849 Function  :SipPfl
2025-11-06T12:32:36.90849 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90850 Line      :411
2025-11-06T12:32:36.90850 Call Stack:
2025-11-06T12:32:36.90851 
2025-11-06T12:32:36.90851 Error Info:String is same to previous line
2025-11-06T12:32:36.90852 
2025-11-06T12:32:36.90852 ***********************************************************
2025-11-06T12:32:36.90860 
2025-11-06T12:32:36.90860 *********************Error Print****************************
2025-11-06T12:32:36.90861 Type      :547843330128
2025-11-06T12:32:36.90863 Class     :0
2025-11-06T12:32:36.90864 Function  :SipPfl
2025-11-06T12:32:36.90864 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90865 Line      :411
2025-11-06T12:32:36.90865 Call Stack:
2025-11-06T12:32:36.90865 
2025-11-06T12:32:36.90866 Error Info:String is same to previous line
2025-11-06T12:32:36.90866 
2025-11-06T12:32:36.90867 ***********************************************************
2025-11-06T12:32:36.90874 
2025-11-06T12:32:36.90874 *********************Error Print****************************
2025-11-06T12:32:36.90875 Type      :547843330128
2025-11-06T12:32:36.90876 Class     :0
2025-11-06T12:32:36.90877 Function  :SipPfl
2025-11-06T12:32:36.90877 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90878 Line      :411
2025-11-06T12:32:36.90878 Call Stack:
2025-11-06T12:32:36.90879 
2025-11-06T12:32:36.90879 Error Info:String is same to previous line
2025-11-06T12:32:36.90880 
2025-11-06T12:32:36.90880 ***********************************************************
2025-11-06T12:32:36.90888 
2025-11-06T12:32:36.90888 *********************Error Print****************************
2025-11-06T12:32:36.90892 Type      :547843330128
2025-11-06T12:32:36.90894 Class     :0
2025-11-06T12:32:36.90894 Function  :SipPfl
2025-11-06T12:32:36.90895 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90895 Line      :411
2025-11-06T12:32:36.90896 Call Stack:
2025-11-06T12:32:36.90896 
2025-11-06T12:32:36.90897 Error Info:String is same to previous line
2025-11-06T12:32:36.90897 
2025-11-06T12:32:36.90897 ***********************************************************
2025-11-06T12:32:36.90902 
2025-11-06T12:32:36.90902 *********************Error Print****************************
2025-11-06T12:32:36.90903 Type      :547843330128
2025-11-06T12:32:36.90904 Class     :0
2025-11-06T12:32:36.90905 Function  :SipPfl
2025-11-06T12:32:36.90905 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90906 Line      :411
2025-11-06T12:32:36.90906 Call Stack:
2025-11-06T12:32:36.90907 
2025-11-06T12:32:36.90907 Error Info:String is same to previous line
2025-11-06T12:32:36.90907 
2025-11-06T12:32:36.90908 ***********************************************************
2025-11-06T12:32:36.90916 
2025-11-06T12:32:36.90916 *********************Error Print****************************
2025-11-06T12:32:36.90917 Type      :547843330128
2025-11-06T12:32:36.90918 Class     :0
2025-11-06T12:32:36.90919 Function  :SipPfl
2025-11-06T12:32:36.90919 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90920 Line      :411
2025-11-06T12:32:36.90920 Call Stack:
2025-11-06T12:32:36.90921 
2025-11-06T12:32:36.90921 Error Info:String is same to previous line
2025-11-06T12:32:36.90921 
2025-11-06T12:32:36.90922 ***********************************************************
2025-11-06T12:32:36.90930 
2025-11-06T12:32:36.90930 *********************Error Print****************************
2025-11-06T12:32:36.90931 Type      :547843330128
2025-11-06T12:32:36.90932 Class     :0
2025-11-06T12:32:36.90933 Function  :SipPfl
2025-11-06T12:32:36.90933 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90934 Line      :411
2025-11-06T12:32:36.90934 Call Stack:
2025-11-06T12:32:36.90934 
2025-11-06T12:32:36.90935 Error Info:String is same to previous line
2025-11-06T12:32:36.90935 
2025-11-06T12:32:36.90936 ***********************************************************
2025-11-06T12:32:36.90944 
2025-11-06T12:32:36.90944 *********************Error Print****************************
2025-11-06T12:32:36.90945 Type      :547843330128
2025-11-06T12:32:36.90946 Class     :0
2025-11-06T12:32:36.90947 Function  :SipPfl
2025-11-06T12:32:36.90947 File      :/ca_fwaci_repo/ca_fwaci/5GGW3-OMNI-1hg/BBD_SDK_MT68XX/openwrt/build_dir/target-aarch64_cortex-a55+neon-vfpv4_musl/voip-1/dsl/source13/VoiceComPack/SIP_PFL/pfl_mapper.c
2025-11-06T12:32:36.90948 Line      :411
2025-11-06T12:32:36.90948 Call Stack:
2025-11-06T12:32:36.90948 
2025-11-06T12:32:36.90949 Error Info:String is same to previous line
2025-11-06T12:32:36.90949 
2025-11-06T12:32:36.90950 ***********************************************************
2025-11-06T12:32:36.91355 pcd: Warning: Cannot stop process, no process is associated with rule service_TR069Agent.
2025-11-06T12:32:36.91697 PM :: ERROR TRACE : In Function extractVoipGenericData [containerExtraction.cc:445] :  XML param autoServerFoTimer not found. Set to  default value 86400 
2025-11-06T12:32:36.91698 
2025-11-06T12:32:36.92791 iptables: No chain/target/match by that name.
2025-11-06T12:32:36.93171 ip6tables: No chain/target/match by that name.
2025-11-06T12:32:36.95034 iptables: Bad rule (does a matching rule exist in that chain?).
2025-11-06T12:32:36.95412 ip6tables: Bad rule (does a matching rule exist in that chain?).
2025-11-06T12:32:37.11472 pcd: Starting process /bin/start_tragent.sh (Rule service_TR069Agent).
2025-11-06T12:32:37.15000 killall: tr_agent: no process killed
2025-11-06T12:32:37.21287 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.21294 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.21298 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.21323 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.21328 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.21332 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.21675 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.21682 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.21687 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.21710 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.21715 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.21720 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.22444 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.22455 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.22459 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.22497 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.22502 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.22507 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.23173 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.23180 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.23197 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.23228 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.23233 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.23238 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.26836 timer.c:318 timer_stop [6674] ERROR:timer_stop failed, cannot find timerfd=0
2025-11-06T12:32:37.31527 pcd: Warning: Cannot stop process, no process is associated with rule service_xmppc.
2025-11-06T12:32:37.31528 pcd: Rule service_TR069Agent: Success (Process /bin/start_tragent.sh (10415)).
2025-11-06T12:32:37.36829 Command failed: Not found
2025-11-06T12:32:37.37192 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.37199 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.37203 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.37226 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.37231 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.37236 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.38800 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.38807 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.38812 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.38833 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.38838 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.38842 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.40157 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.40164 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.40169 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.40190 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.40195 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:37.40199 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:37.60289 1762432357: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:37.60298 1762432357: New client connected from 127.0.0.1 as tr_agent_LIB_LOG_10415 (p2, c1, k60).
2025-11-06T12:32:37.62728 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.62959 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.63128 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:37.63134 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:37.63546 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.63922 13:32:37 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:37.63976 13:32:37 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:37.64042 13:32:37 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:37.64210 /bin/cp -p -- /configs//easymesh/ecd_dbg_db.json /swr/configs_backup//easymesh/
2025-11-06T12:32:37.64343 /bin/cp -p -- /configs//easymesh/ecd_config_db.json /swr/configs_backup//easymesh/
2025-11-06T12:32:37.64598 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:37.64661 /bin/cp -p -- /configs//easymesh/ecd_node_info_db.json /swr/configs_backup//easymesh/
2025-11-06T12:32:37.65621 1762432357: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:37.65630 1762432357: New client connected from 127.0.0.1 as mosq-xqLkmLo0ySMKpVUfVJ (p2, c1, k60).
2025-11-06T12:32:37.66394 /bin/fsync /swr/configs_backup//easymesh/ecd_config_db.json
2025-11-06T12:32:37.66458 /bin/fsync /swr/configs_backup//easymesh/ecd_dbg_db.json
2025-11-06T12:32:37.66775 /bin/fsync /swr/configs_backup//easymesh/ecd_node_info_db.json
2025-11-06T12:32:37.69107 rm: can't remove '/tmp/beacon_is_online': No such file or directory
2025-11-06T12:32:37.70672 [ndbus][dbus][5938: 0x7faf604aa0][74.789128][wa][nva][ndbusMainLoop:559]Main thread errno address:0x7faf604adc
2025-11-06T12:32:37.70769 cp: can't stat '/configs/easymesh/nva_bh_config.bak': No such file or directory
2025-11-06T12:32:37.71025 rm: can't remove '/configs/easymesh/nva_bh_config': No such file or directory
2025-11-06T12:32:37.71325 [ndbus][dbus][5938: 0x7faf5e1aa0][74.795634][wa][nva][thread_entry:463]Child thread errno address:0x7faf5e1adc
2025-11-06T12:32:37.71372 [33m[2025/11/06 13:32:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:37.71373 [33m[2025/11/06 13:32:37:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:37.71373 [33m[2025/11/06 13:32:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:37.71374 [33m[2025/11/06 13:32:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:37.71374 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:37.71375 [33m[2025/11/06 13:32:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:37.71376 [33m[2025/11/06 13:32:37:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:37.71376 [33m[2025/11/06 13:32:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:37.71378 [33m[2025/11/06 13:32:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:37.71570 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.71726 rm: can't remove '/tmp/zero_waiting': No such file or directory
2025-11-06T12:32:37.71857 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.71995 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:37.72055 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:37.72214 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.73470 /usr/bin/onboarding_init.sh: .: line 8: can't open '/lib/functions/whc-debug.sh': No such file or directory
2025-11-06T12:32:37.73762 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:37.77337 onboarding minder run!
2025-11-06T12:32:37.77461 [debug] CfgMgr:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547905100448\n"
2025-11-06T12:32:37.77462 [33m[2025/11/06 13:32:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:37.77462 [46;31m[2025/11/06 13:32:35:   smi_tr69.cpp:  38][0m ERROR: "cfgRpc_handle returns error, terminate!\n"
2025-11-06T12:32:37.80700 brctl: bridge br-lan: Invalid argument
2025-11-06T12:32:37.82762 [ndbus][dbus][6336: 0x7fa36dcf88][74.909942][wa][ai_controller][ndbusMainLoop:559]Main thread errno address:0x7fa36dcfc4
2025-11-06T12:32:37.83491 [ndbus][dbus][6336: 0x7fa2b13aa0][74.917295][wa][ai_controller][thread_entry:463]Child thread errno address:0x7fa2b13adc
2025-11-06T12:32:37.83576 killall: nwsl: no process killed
2025-11-06T12:32:37.85234 [main](79):smart_link: work mode = 3
2025-11-06T12:32:37.85827 [33m[2025/11/06 13:32:35:   smi_util.cpp:  29][0m INFO: "Create thread = 547713362592 successfully."
2025-11-06T12:32:37.85828 [33m[2025/11/06 13:32:35:   smi_tr69.cpp: 505][0m INFO: "Create listenThread thread successfully, threadID=547713362592"
2025-11-06T12:32:37.85828 [33m[2025/11/06 13:32:35:   smi_tr69.cpp: 551][0m INFO: "Register all OID Callback success by App: 'StatMgr_8528_539_Socket', start loop\n"
2025-11-06T12:32:37.88963 port_name is not eth0 or eth1!
2025-11-06T12:32:37.88964 port_name is not eth0 or eth1!
2025-11-06T12:32:37.88967 port_name is not eth0 or eth1!
2025-11-06T12:32:37.90750 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.90919 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.91005 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:37.91007 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:37.91379 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.92030 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:37.95241 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:37.95242 [33m[2025/11/06 13:32:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:37.95243 [33m[2025/11/06 13:32:37:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:37.95243 [33m[2025/11/06 13:32:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:37.95244 [33m[2025/11/06 13:32:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:37.95244 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:37.95245 [33m[2025/11/06 13:32:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:37.95248 [33m[2025/11/06 13:32:37:   smi_util.cpp:  29][0m INFO: "Create thread = hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.95595 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.95679 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:37.95681 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:37.96051 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:37.96623 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:37.99045 timer.c:147 timer_server_init [20215] INFO:success to create pthread[548352293536]
2025-11-06T12:32:37.99292 1762432357: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:37.99309 1762432357: New client connected from 127.0.0.1 as mosq-KiDhKvp57QApdJ71al (p2, c1, k60).
2025-11-06T12:32:38.08085 Interface doesn't accept private ioctl...
2025-11-06T12:32:38.08086 set (8BE2): Network is down
2025-11-06T12:32:38.08296 Interface doesn't accept private ioctl...
2025-11-06T12:32:38.08297 set (8BE2): Invalid argument
2025-11-06T12:32:38.08579 Interface doesn't accept private ioctl...
2025-11-06T12:32:38.08583 set (8BE2): Network is down
2025-11-06T12:32:38.08952 [ndbus][dbus][10617: 0x7f884e7f88][75.171957][wa][nwsl][ndbusMainLoop:559]Main thread errno address:0x7f884e7fc4
2025-11-06T12:32:38.09008 [ndbus][dbus][10617: 0x7f87916aa0][75.172578][wa][nwsl][thread_entry:463]Child thread errno address:0x7f87916adc
2025-11-06T12:32:38.24302 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=18, path \n"
2025-11-06T12:32:38.24302 [33m[2025/11/06 13:32:38:   smi_util.cpp:  29][0m INFO: "Create thread = 547905100448 successfully."
2025-11-06T12:32:38.24303 [33m[2025/11/06 13:32:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:38.24305 [33m[2025/11/06 13:32:38:   smi_tr69.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:38.39069 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:38.39159 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:38.39161 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:38.39530 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:38.40167 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:38.40177 548654336672 successfully."
2025-11-06T12:32:38.40177 [33m[2025/11/06 13:32:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:38.40178 [33m[2025/11/06 13:32:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:38.40178 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:38.40179 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:38.40180 [33m[2025/11/06 13:32:38:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:38.40180 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:38.40181 [33m[2025/11/06 13:32:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:38.40181 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:38.47816 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:38.47823 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:38.47828 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:38.47851 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:38.47856 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:38.47861 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:38.48573 sh: /etc/config/network: Permission denied
2025-11-06T12:32:38.54128 :  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547905100448\n"
2025-11-06T12:32:38.54129 [46;31m[2025/11/06 13:32:38:   smi_tr69.cpp:  38][0m ERROR: "cfgRpc_handle returns error, terminate!\n"
2025-11-06T12:32:38.54130 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=18, path \n"
2025-11-06T12:32:38.54131 [33m[2025/11/06 13:32:38:   smi_util.cpp:  29][0m INFO: "Create thread = 547905100448 successfully."
2025-11-06T12:32:38.54131 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547905100448\n"
2025-11-06T12:32:38.54132 [33m[2025/11/06 13:32:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:38.54132 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=19, path \n"
2025-11-06T12:32:38.54136 [33m[2025/11/06 13:32:38:   smi_util.cpp:  29][0m INFO: "Create thread = 547905100448 successfully."
2025-11-06T12:32:38.57182 1762432358: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:38.57183 1762432358: New client connected from 127.0.0.1 as mosq-kPvARDfbobd7OaPfbq (p2, c1, k60).
2025-11-06T12:32:38.57209 1762432358: Client mosq-kPvARDfbobd7OaPfbq disconnected.
2025-11-06T12:32:38.63724 brctl delif br-lan apclii0
2025-11-06T12:32:38.65206 13:32:38 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:38.65207 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T12:32:38.66053 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T12:32:38.66504 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:38.67520 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:38.67735 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:38.67744 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:38.67765 13:32:38 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:38.67864 13:32:38 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:38.68094 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T12:32:38.68095 /bin/cp -p -- /configs//easymesh/nva_node_info /swr/configs_backup//easymesh/
2025-11-06T12:32:38.68211 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:38.68790 /bin/fsync /swr/configs_backup//easymesh/nva_node_info
2025-11-06T12:32:38.69363 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:38.69403 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T12:32:38.75992 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:38.75993 [33m[2025/11/06 13:32:38:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:38.75994 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:38.75994 [33m[2025/11/06 13:32:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:38.75995 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:38.75996 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:38.75996 [33m[2025/11/06 13:32:38:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:38.75997 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:38.75999 [33m[2025/11/06 13:32:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:38.76289 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:38.76457 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:38.76545 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:38.76546 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:38.76920 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:38.77556 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:38.82831 radio_id[0]:is_radio_freq_unsupported_by_ctrl == 0
2025-11-06T12:32:38.82832 radio_id[0]:is_radio_on == 1
2025-11-06T12:32:38.82833 radio_id[0]:is_radio_freq_supported == 1
2025-11-06T12:32:38.82833 radio_id[0]:is_radio_configured == 0
2025-11-06T12:32:38.82834 radio_id[0]:is_m1.wsc_frame == null
2025-11-06T12:32:38.98702 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:38.98704 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:38.98704 [33m[2025/11/06 13:32:38:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:38.98705 [33m[2025/11/06 13:32:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:38.98706 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:38.98707 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:38.98707 [33m[2025/11/06 13:32:38:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:38.98708 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:38.98712 [33m[2025/11/06 13:32:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:38.98918 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:38.99118 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:38.99213 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:38.99215 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:38.99609 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:39.00257 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:39.04049 [debug] CFGMQTT cfg_mqtt_init Init mosuqittio begin
2025-11-06T12:32:39.04050 [info] CFGMQTT l_host = 127.0.0.1, l_port = 1883 
2025-11-06T12:32:39.04050 [info] CFGMQTT  oid =404, type=3, l_oidPath=/M404
2025-11-06T12:32:39.04051 [info] CFGMQTT connect mqtt server success
2025-11-06T12:32:39.08266 [debug] CfgMgrhal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:39.08438 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:39.08526 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:39.08528 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:39.08936 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:39.10519 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:39.16340 timer.c:453 unifytimer_server_init [8528] INFO:success to create pthread[547712944800]
2025-11-06T12:32:39.16341 timer.c:453 unifytimer_server_init [8528] INFO:success to create pthread[547712514720]
2025-11-06T12:32:39.21080 timer.c:147 timer_server_init [8528] INFO:success to create pthread[547712371360]
2025-11-06T12:32:39.21310 1762432359: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:39.21327 1762432359: New client connected from 127.0.0.1 as mosq-B0SmJHcL4qcF9Vo345 (p2, c1, k60).
2025-11-06T12:32:39.33763 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547905100448\n"
2025-11-06T12:32:39.33764 [33m[2025/11/06 13:32:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:39.62967 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:39.63092 timer.c:229 timer_server_inserttimer [6674] INFO:add timerfd=18
2025-11-06T12:32:39.63093 
2025-11-06T12:32:39.63094 timer.c:257 timer_server_inserttimer [6674] INFO:timer start success and add in table
2025-11-06T12:32:39.63248 libtrm_init.
2025-11-06T12:32:39.75135 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:39.75548 hal_platform_get_encrypted_info get USIMSlotNbr in /etc/intsetting.fo failed
2025-11-06T12:32:39.75549 hal_platform_get_encrypted_info get USIMSlotNbr in /etc/intsetting.fo failed
2025-11-06T12:32:39.75549 hal_platform_get_intsetting_value get value by hwindex fail key USIMSlotNbr rc = -1 
2025-11-06T12:32:39.75561 hal_platform_get_encrypted_info get USIMSlotNbr in /etc/intsetting.fo failed
2025-11-06T12:32:39.75749 hal_platform_get_encrypted_info get ESIMSlotNbr in /etc/intsetting.fo failed
2025-11-06T12:32:39.75750 hal_platform_get_encrypted_info get ESIMSlotNbr in /etc/intsetting.fo failed
2025-11-06T12:32:39.75751 hal_platform_get_intsetting_value get value by hwindex fail key ESIMSlotNbr rc = -1 
2025-11-06T12:32:39.75763 hal_platform_get_encrypted_info get ESIMSlotNbr in /etc/intsetting.fo failed
2025-11-06T12:32:39.75938 hal_platform_get_encrypted_info get SIMConfig in /etc/intsetting.fo failed
2025-11-06T12:32:39.75939 hal_platform_get_encrypted_info get SIMConfig in /etc/intsetting.fo failed
2025-11-06T12:32:39.75942 hal_platform_get_intsetting_value get value by hwindex fail key SIMConfig rc = -1 
2025-11-06T12:32:39.75952 hal_platform_get_encrypted_info get SIMConfig in /etc/intsetting.fo failed
2025-11-06T12:32:40.00351 
2025-11-06T12:32:40.00372 getVppEventQid:  VPP EVENT message queue [4] has been created2025-11-06 13:32:40.003 [debug][vtsp]VTSP_configTone() 
2025-11-06T12:32:40.00380 2025-11-06 13:32:40.003 [debug][vtsp]VTSP_config 239 For runtime templateCode: 5 templateId: 1 configuration.
2025-11-06T12:32:40.00389 2025-11-06 13:32:40.003 [debug][vtsp]VTSP_config 515 f1:425 f2:0 p1:0 p2: 0 
2025-11-06T12:32:40.00397 2025-11-06 13:32:40.003 [debug][vtsp]VTSP_configTone() 
2025-11-06T12:32:40.00402 2025-11-06 13:32:40.003 [debug][vtsp]VTSP_config 239 For runtime templateCode: 5 templateId: 2 configuration.
2025-11-06T12:32:40.00408 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_config 515 f1:425 f2:0 p1:-2 p2: 0 
2025-11-06T12:32:40.00415 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_configTone() 
2025-11-06T12:32:40.00420 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_config 239 For runtime templateCode: 5 templateId: 3 configuration.
2025-11-06T12:32:40.00428 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_config 515 f1:425 f2:0 p1:-2 p2: 0 
2025-11-06T12:32:40.00434 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_configTone() 
2025-11-06T12:32:40.00439 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_config 239 For runtime templateCode: 5 templateId: 4 configuration.
2025-11-06T12:32:40.00444 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_config 515 f1:425 f2:0 p1:-2 p2: 0 
2025-11-06T12:32:40.00451 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_configTone() 
2025-11-06T12:32:40.00456 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_config 239 For runtime templateCode: 5 templateId: 5 configuration.
2025-11-06T12:32:40.00461 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_config 515 f1:950 f2:0 p1:-2 p2: 0 
2025-11-06T12:32:40.00470 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_configTone() 
2025-11-06T12:32:40.00475 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_config 239 For runtime templateCode: 5 templateId: 6 configuration.
2025-11-06T12:32:40.00481 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_config 515 f1:1400 f2:0 p1:-2 p2: 0 
2025-11-06T12:32:40.00487 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_configTone() 
2025-11-06T12:32:40.00492 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_config 239 For runtime templateCode: 5 templateId: 7 configuration.
2025-11-06T12:32:40.00497 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_config 515 f1:1800 f2:0 p1:-2 p2: 0 
2025-11-06T12:32:40.00504 2025-11-06 13:32:40.004 [debug][vtsp]VTSP_configTone() 
2025-11-06T12:32:40.00509 2025-11-06 13:32:40.005 [debug][vtsp]VTSP_config 239 For runtime templateCode: 5 templateId: 8 configuration.
2025-11-06T12:32:40.00514 2025-11-06 13:32:40.005 [debug][vtsp]VTSP_config 515 f1:425 f2:0 p1:-2 p2: 0 
2025-11-06T12:32:40.00521 2025-11-06 13:32:40.005 [debug][vtsp]VTSP_configTone() 
2025-11-06T12:32:40.00526 2025-11-06 13:32:40.005 [debug][vtsp]VTSP_config 239 For runtime templateCode: 5 templateId: 9 configuration.
2025-11-06T12:32:40.00531 2025-11-06 13:32:40.005 [debug][vtsp]VTSP_config 515 f1:425 f2:0 p1:-8 p2: 0 
2025-11-06T12:32:40.00535 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00536 Get OperatorID = CHSR
2025-11-06T12:32:40.00537 Get POTS.0.SOLUTION = Microsemi
2025-11-06T12:32:40.00538 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:40.00539 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00540 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00540 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00540 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00542 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00542 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00543 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00614 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:40.00615 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00616 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00616 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00617 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00618 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00619 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00619 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00682 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:40.00683 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00685 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00685 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00686 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00686 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00687 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.00687 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01918 enable_t38_same_with_voice 0
2025-11-06T12:32:40.01922 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:40.01924 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01924 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01925 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01925 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01927 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01927 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01928 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01928 Get Mnemonic = 5GGW3-OMNI-1
2025-11-06T12:32:40.01931 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01932 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01932 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01933 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01933 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01934 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.01943 Get PartNumber = 3TG01797AHAA
2025-11-06T12:32:40.09206 nr_commands=18,max_links=200
2025-11-06T12:32:40.55033 [debug] CfgMgrtimer.c:318 timer_stop [6674] ERROR:timer_stop failed, cannot find timerfd=0
2025-11-06T12:32:40.55036 timer.c:229 timer_server_inserttimer [6674] INFO:add timerfd=20
2025-11-06T12:32:40.55037 
2025-11-06T12:32:40.55037 timer.c:257 timer_server_inserttimer [6674] INFO:timer start success and add in table
2025-11-06T12:32:40.55109 timer.c:229 timer_server_inserttimer [6674] INFO:add timerfd=21
2025-11-06T12:32:40.55110 
2025-11-06T12:32:40.55110 timer.c:257 timer_server_inserttimer [6674] INFO:timer start success and add in table
2025-11-06T12:32:40.55112 timer.c:229 timer_server_inserttimer [6674] INFO:add timerfd=22
2025-11-06T12:32:40.55113 
2025-11-06T12:32:40.55113 timer.c:257 timer_server_inserttimer [6674] INFO:timer start success and add in table
2025-11-06T12:32:40.55154 CellularMgr:10757:<Message_Bus_Connect_Thread> begin to connect, address is tcp:host=127.0.0.1,port=5001,family=ipv4
2025-11-06T12:32:40.55396 CellularMgr:10757:<Message_Bus_Connect_Thread> succeed to connect to dbus-daemon (tcp:host=127.0.0.1,port=5001,family=ipv4)
2025-11-06T12:32:40.55397 CellularMgr:10757: <Message_Bus_Connect_Thread> connect thread finished
2025-11-06T12:32:40.55416 CellularMgr:10760:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:40.55425 CellularMgr:10760:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:40.69138 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:40.69139 [33m[2025/11/06 13:32:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:40.69140 [33m[2025/11/06 13:32:39:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:40.69140 [33m[2025/11/06 13:32:39:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:40.69141 [33m[2025/11/06 13:32:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:40.69141 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:40.69144 [33m[2025/11/06 13:32:40:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:40.69546 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:40.69629 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:40.69631 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:40.70021 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:40.70676 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:40.73536 [info] CFGMQTT l_host = 127.0.0.1, l_port = 1883 
2025-11-06T12:32:40.73537 [info] CFGMQTT  oid =47, type=3, l_oidPath=/M47
2025-11-06T12:32:40.73538 [info] CFGMQTT connect mqtt server success
2025-11-06T12:32:40.73538 [debug] CFGMQTT Mod cb, oid = 47
2025-11-06T12:32:40.73538 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:32:40.73539 [33m[2025/11/06 13:32:38:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:32:40.73539 [33m[2025/11/06 13:32:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:40.73540 [33m[2025/11/06 13:32:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:32:40.73540 [33m[2025/11/06 13:32:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:32:40.73541 [33m[2025/11/06 13:32:39:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:32:40.73544 [33m[2025/11/06 13:32:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:40.73544 [33m[2025/11/06 13:32:39:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:32:40.73546 [debug] CFGMQTT Mod cb, oid = 47
2025-11-06T12:32:40.73716 [debug] CFGMQTThal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:40.73886 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:40.73978 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:40.73979 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:40.74356 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:40.74991 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:40.75001 22, path \n"
2025-11-06T12:32:40.75002 [33m[2025/11/06 13:32:40:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:40.75002 [33m[2025/11/06 13:32:40:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:40.75003 [33m[2025/11/06 13:32:40:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:40.75003 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:40.75004 [33m[2025/11/06 13:32:40:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:40.75005 [33m[2025/11/06 13:32:40:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:40.75005 [33m[2025/11/06 13:32:40:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:40.75006 [33m[2025/11/06 13:32:40:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:40.75008 [debug] CfgMgr rpc_socketCreate:63 CFGRPC::createSocket, connect successful, socket_fd 23
2025-11-06T12:32:40.90779 [debug1762432360: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:40.90834 timer.c:147 timer_server_init [8397] INFO:success to create pthread[547858872992]
2025-11-06T12:32:40.90875 1762432360: New client connected from 127.0.0.1 as mosq/DiagMgr (p2, c1, k60).
2025-11-06T12:32:40.92280 [libmodemLog] hal_modem_log.c hal_modem_disable_log:279 HAL: No need disable, log not enabled before
2025-11-06T12:32:40.92895 sh: /etc/d/rsyslogd: not found
2025-11-06T12:32:40.94216 sh: /etc/d/rsyslogd: not found
2025-11-06T12:32:40.95180 1762432360: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:40.95199 1762432360: New client connected from 127.0.0.1 as mosq-XAH1CAvMwecDMHJBt1 (p2, c1, k60).
2025-11-06T12:32:40.95384 sh: /etc/d/rsyslogd: not found
2025-11-06T12:32:40.95506 mosquitto:10795:<Message_Bus_Connect_Thread> begin to connect, address is tcp:host=127.0.0.1,port=5001,family=ipv4
2025-11-06T12:32:40.95830 mosquitto:10795:<Message_Bus_Connect_Thread> succeed to connect to dbus-daemon (tcp:host=127.0.0.1,port=5001,family=ipv4)
2025-11-06T12:32:40.95831 mosquitto:10795: <Message_Bus_Connect_Thread> connect thread finished
2025-11-06T12:32:40.95875 mosquitto:10796:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:40.95876 mosquitto:10796:<filter_func>: receive a message , type is 4!,interface is org.freedesktop.DBus,member is NameAcquired
2025-11-06T12:32:40.96074 killall: rtty: no process killed
2025-11-06T12:32:41.44857 killall: websocket: no process killed
2025-11-06T12:32:41.58248 killall: websocket: no process killed
2025-11-06T12:32:41.60518 Server: 		Started
2025-11-06T12:32:41.60541 Port: 			8099
2025-11-06T12:32:41.60544 Socket: 		Initialized
2025-11-06T12:32:41.60544 Reuse Port 8099: 	Enabled
2025-11-06T12:32:41.60545 Ip Address: 		192.168.1.1
2025-11-06T12:32:41.60547 Binding: 		Success
2025-11-06T12:32:41.60548 Listen: 		Success
2025-11-06T12:32:41.60548 
2025-11-06T12:32:41.60549 Server is now waiting for clients to connect ...
2025-11-06T12:32:41.60549 
2025-11-06T12:32:41.77074 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.77075 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.77075 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.77087 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.77088 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.77089 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.77383 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.77384 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.77384 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.77400 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.77401 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.77402 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.78102 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.78103 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.78104 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.78111 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.78113 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.78114 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.78705 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.78706 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.78706 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.78717 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.78718 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.78720 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.87965 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.87966 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.87966 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.87977 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.87978 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.87980 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.89048 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.89049 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.89050 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.89063 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.89064 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.89068 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.90093 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.90094 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.90094 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.90106 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.90107 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:41.90108 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:41.91910 pcd: Starting process /usr/bin/lanhostd (Rule service_lanhostd).
2025-11-06T12:32:41.95511 timer.c:147 timer_server_init [8397] INFO:success to create pthread[547857582752]
2025-11-06T12:32:41.95519 timer.c:229 timer_server_inserttimer [8397] INFO:add timerfd=22
2025-11-06T12:32:41.95519 
2025-11-06T12:32:41.95525 timer.c:257 timer_server_inserttimer [8397] INFO:timer start success and add in table
2025-11-06T12:32:41.95530 timer.c:229 timer_server_inserttimer [8397] INFO:add timerfd=23
2025-11-06T12:32:41.95531 
2025-11-06T12:32:41.95536 timer.c:257 timer_server_inserttimer [8397] INFO:timer start success and add in table
2025-11-06T12:32:41.95541 timer.c:229 timer_server_inserttimer [8397] INFO:add timerfd=24
2025-11-06T12:32:41.95542 
2025-11-06T12:32:41.95547 timer.c:257 timer_server_inserttimer [8397] INFO:timer start success and add in table
2025-11-06T12:32:42.11935 pcd: Rule service_lanhostd: Success (Process /usr/bin/lanhostd (10854)).
2025-11-06T12:32:42.14942 netstat: showing only processes with your user ID
2025-11-06T12:32:42.24200 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.24201 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.24202 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.24213 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.24213 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.24215 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.24789 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.24790 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.24791 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.24791 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.24792 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.24792 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.27085 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.27086 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.27087 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.27098 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.27099 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.27101 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.29007 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.29008 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.29008 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.29021 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.29022 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.29024 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.32896 Conf file /etc/debug.ini open success
2025-11-06T12:32:42.34161 1762432362: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:42.34189 1762432362: New client connected from 127.0.0.1 as lanhostd_LIB_LOG_10854 (p2, c1, k60).
2025-11-06T12:32:42.40126 uci: Entry not found
2025-11-06T12:32:42.40363 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.40371 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.40376 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.40399 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.40405 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.40409 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.42337 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.42338 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.42339 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.42352 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.42353 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.42354 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.43385 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.43386 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.43387 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:42.43400 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.43401 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:42.43401 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.21695 Command failed: Not found
2025-11-06T12:32:43.31284 1762432363: Socket error on client lanhostd_LIB_LOG_10854, disconnecting.
2025-11-06T12:32:43.44154 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.44155 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.44155 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.44166 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.44168 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.44168 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.44496 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.44497 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.44497 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.44508 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.44510 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.44511 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.45281 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.45282 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.45286 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.45296 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.45298 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.45298 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.46201 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.46208 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.46212 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.46234 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.46240 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.46244 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.46591 timer.c:318 timer_stop [6674] ERROR:timer_stop failed, cannot find timerfd=0
2025-11-06T12:32:43.51334 pcd: Error: Process /usr/bin/lanhostd (10854) exited unexpectedly (Rule service_lanhostd).
2025-11-06T12:32:43.51347 pcd: Info: Status:0
2025-11-06T12:32:43.51347 ModuleID:_
2025-11-06T12:32:43.51348 Start/Restart Status.
2025-11-06T12:32:43.51348 pcd: Info: Status:1
2025-11-06T12:32:43.51349 ModuleID:_
2025-11-06T12:32:43.51349 Start/Restart.
2025-11-06T12:32:43.56416 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.56417 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.56418 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.56430 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.56431 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.56433 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.57678 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.57685 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.57691 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.57704 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.57706 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.57706 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.58732 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.58797 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.58803 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.58824 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.58830 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:32:43.58834 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:32:43.70870 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:43.71163 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:44.86094 1762432364: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:44.86103 1762432364: New client connected from 127.0.0.1 as mosq-CfH56paebeBLbyKIy0 (p2, c1, k60).
2025-11-06T12:32:44.89895 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:44.90058 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:44.90141 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:44.90143 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:44.90501 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:44.91139 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:45.04743 [33m[2025/11/06 13:32:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:45.04744 [33m[2025/11/06 13:32:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:45.04744 [33m[2025/11/06 13:32:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:45.04745 [33m[2025/11/06 13:32:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:45.04745 [33m[2025/11/06 13:32:45:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:32:45.04746 [33m[2025/11/06 13:32:45:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:32:45.04746 [33m[2025/11/06 13:32:45:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:32:45.04747 [33m[2025/11/06 13:32:45:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:32:45.04750 [33m[2025/11/06 13:32:45:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:45.05136 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:45.05224 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:32:45.05226 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:32:45.05602 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:32:45.06273 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:32:45.07014 [33m[2025/11/06 13:32:45:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:32:45.07017 [33m[2025/11/06 13:32:45:   smi_util.cpp:  29][0m INFO: "Create thread = timer.c:147 timer_server_init [3235] INFO:success to create pthread[548587899552]
2025-11-06T12:32:45.22566 1762432365: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:45.22582 1762432365: New client connected from 127.0.0.1 as mosq-6hh0DE086sD19K8C4U (p2, c1, k60).
2025-11-06T12:32:45.22714 timer.c:229 timer_server_inserttimer [3235] INFO:add timerfd=21
2025-11-06T12:32:45.22715 
2025-11-06T12:32:45.22717 timer.c:257 timer_server_inserttimer [3235] INFO:timer start success and add in table
2025-11-06T12:32:45.26036 1762432365: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:45.26046 1762432365: New client connected from 127.0.0.1 as mosq-8DHbI9H7BUFkXO7mgJ (p2, c1, k60).
2025-11-06T12:32:45.26054 [debug] CFGMQTT cfg_mqtt_init Init mosuqittio begin
2025-11-06T12:32:45.26066 timer.c:147 timer_server_init [6673] INFO:success to create pthread[548644076192]
2025-11-06T12:32:45.26263 [info] CFGMQTT l_host = 127.0.0.1, l_port = 1883 
2025-11-06T12:32:45.26296 1762432365: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:45.26305 1762432365: New client connected from 127.0.0.1 as mosq-yI58Y6IF1bbRnkhjKH (p2, c1, k60).
2025-11-06T12:32:45.26336 [info] CFGMQTT  oid =47, type=3, l_oidPath=/M47
2025-11-06T12:32:45.26338 [info] CFGMQTT connect mqtt server success
2025-11-06T12:32:45.26420 [info] CFGMQTT handle_informEvent_topic_message: /Device/Controller/State/ACSConnection.
2025-11-06T12:32:46.22180 /bin/cp -p -- /configs//nonpersistant/alarm_inform_parameter_file /swr/configs_backup//nonpersistant/
2025-11-06T12:32:46.22778 /bin/fsync /swr/configs_backup//nonpersistant/alarm_inform_parameter_file
2025-11-06T12:32:46.22893 /bin/cp -p -- /configs//nonpersistant/events /swr/configs_backup//nonpersistant/
2025-11-06T12:32:46.23472 /bin/fsync /swr/configs_backup//nonpersistant/events
2025-11-06T12:32:48.71772 pcd: Starting process /usr/bin/lanhostd (Rule service_lanhostd).
2025-11-06T12:32:48.84548 13:32:48 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:48.86076 13:32:48 Warn: ignored an event of type "Attrib"
2025-11-06T12:32:48.86253 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T12:32:48.87127 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T12:32:48.87789 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T12:32:48.88998 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T12:32:48.91789 pcd: Rule service_lanhostd: Success (Process /usr/bin/lanhostd (11776)).
2025-11-06T12:32:49.04449 Conf file /etc/debug.ini open success
2025-11-06T12:32:49.05910 1762432369: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:49.05921 1762432369: New client connected from 127.0.0.1 as lanhostd_LIB_LOG_11776 (p2, c1, k60).
2025-11-06T12:32:49.38156 1762432369: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:32:49.38168 1762432369: New client connected from 127.0.0.1 as mosq/LanhostMgr (p2, c1, k60).
2025-11-06T12:32:50.40949 chmod: /tmp/.meshinfo: No such file or directory
2025-11-06T12:32:57.79262 [ndbus][dbus][6051: 0x7f8af94f88][93.956399][wa][ai-agent][ndbusMainLoop:559]Main thread errno address:0x7f8af94fc4
2025-11-06T12:32:57.79309 [ndbus][dbus][6051: 0x7f8a3cbaa0][93.956832][wa][ai-agent][thread_entry:463]Child thread errno address:0x7f8a3cbadc
2025-11-06T12:33:37.88818 p=74
2025-11-06T12:33:37.88819 p=F5
2025-11-06T12:33:37.88820 p=72
2025-11-06T12:33:37.88820 p=0A
2025-11-06T12:33:37.88820 p=AF
2025-11-06T12:33:37.88821 p=74
2025-11-06T12:33:37.88821 p=F5
2025-11-06T12:33:37.88822 p=72
2025-11-06T12:33:37.88822 p=0A
2025-11-06T12:33:37.88822 p=AF
2025-11-06T12:33:37.88823 
2025-11-06T12:33:37.88823  wrq.ifr_name = rai0
2025-11-06T12:33:37.88824 
2025-11-06T12:33:37.88824  wrq.ifr_name = rai0
2025-11-06T12:33:37.88824 
2025-11-06T12:33:37.88825  wrq.ifr_name = rai4
2025-11-06T12:33:37.88825 
2025-11-06T12:33:37.88826  wrq.ifr_name = rai0
2025-11-06T12:33:37.88826 
2025-11-06T12:33:37.88826  wrq.ifr_name = rai0
2025-11-06T12:33:37.88827 
2025-11-06T12:33:37.88827  wrq.ifr_name = rai0
2025-11-06T12:33:37.88828 
2025-11-06T12:33:37.88828  wrq.ifr_name = rai0
2025-11-06T12:33:37.88828 
2025-11-06T12:33:37.88829  wrq.ifr_name = rai0
2025-11-06T12:33:37.88829 
2025-11-06T12:33:37.88830  wrq.ifr_name = rai4
2025-11-06T12:33:37.88830 
2025-11-06T12:33:37.88830  wrq.ifr_name = rai0
2025-11-06T12:33:37.88832 
2025-11-06T12:33:37.88832  wrq.ifr_name = rai0
2025-11-06T12:33:37.88833 
2025-11-06T12:33:37.88833  wrq.ifr_name = rai0
2025-11-06T12:33:37.88834 
2025-11-06T12:33:37.88834  wrq.ifr_name = rai4
2025-11-06T12:33:37.88834 
2025-11-06T12:33:37.88835  wrq.ifr_name = rai0
2025-11-06T12:33:37.88835 
2025-11-06T12:33:37.88836  wrq.ifr_name = rai0
2025-11-06T12:33:37.88836 
2025-11-06T12:33:37.88836  wrq.ifr_name = rai4
2025-11-06T12:33:37.88837 
2025-11-06T12:33:37.88837  wrq.ifr_name = rai0
2025-11-06T12:33:37.88838 
2025-11-06T12:33:37.88838  wrq.ifr_name = rai0
2025-11-06T12:33:37.88838 
2025-11-06T12:33:37.88839  wrq.ifr_name = rai4
2025-11-06T12:33:37.88839 
2025-11-06T12:33:37.88840  wrq.ifr_name = rai0
2025-11-06T12:33:37.88840 
2025-11-06T12:33:37.88840  wrq.ifr_name = rai0
2025-11-06T12:33:37.88841 
2025-11-06T12:33:37.88841  wrq.ifr_name = rai4
2025-11-06T12:33:37.88842 
2025-11-06T12:33:37.88842  wrq.ifr_name = rai0
2025-11-06T12:33:37.88842 
2025-11-06T12:33:37.88843  wrq.ifr_name = rai0
2025-11-06T12:33:37.88844 
2025-11-06T12:33:37.88844  wrq.ifr_name = rai4
2025-11-06T12:33:37.88844 
2025-11-06T12:33:37.88845  wrq.ifr_name = rai0
2025-11-06T12:33:37.88845 
2025-11-06T12:33:37.88846  wrq.ifr_name = rai0
2025-11-06T12:33:37.88846 
2025-11-06T12:33:37.88846  wrq.ifr_name = rai0
2025-11-06T12:33:37.88847 
2025-11-06T12:33:37.88847  wrq.ifr_name = rai0
2025-11-06T12:33:37.88848 
2025-11-06T12:33:37.88848  wrq.ifr_name = rai0
2025-11-06T12:33:37.88848 
2025-11-06T12:33:37.88849  wrq.ifr_name = rai4
2025-11-06T12:33:37.88849 
2025-11-06T12:33:37.88850  wrq.ifr_name = rai0
2025-11-06T12:33:37.88850 
2025-11-06T12:33:37.88850  wrq.ifr_name = rai0
2025-11-06T12:33:37.88851 
2025-11-06T12:33:37.88851  wrq.ifr_name = rai0
2025-11-06T12:33:37.88852 
2025-11-06T12:33:37.88852  wrq.ifr_name = rai4
2025-11-06T12:33:37.88852 
2025-11-06T12:33:37.88853  wrq.ifr_name = rai0
2025-11-06T12:33:37.88853 
2025-11-06T12:33:37.88854  wrq.ifr_name = rai0
2025-11-06T12:33:37.88854 
2025-11-06T12:33:37.88854  wrq.ifr_name = rai4
2025-11-06T12:33:37.88857 
2025-11-06T12:33:37.88857  wrq.ifr_name = rai0
2025-11-06T12:33:37.88857 
2025-11-06T12:33:37.88858  wrq.ifr_name = rai0
2025-11-06T12:33:37.88858 
2025-11-06T12:33:37.88859  wrq.ifr_name = rai4
2025-11-06T12:33:37.88859 
2025-11-06T12:33:37.88859  wrq.ifr_name = rai0
2025-11-06T12:33:37.88860 
2025-11-06T12:33:37.88860  wrq.ifr_name = rai0
2025-11-06T12:33:37.88861 
2025-11-06T12:33:37.88863  wrq.ifr_name = rai4
2025-11-06T12:33:37.88863 
2025-11-06T12:36:22.79434  wrq.ifr_name = rai0
2025-11-06T12:36:22.79434 
2025-11-06T12:36:22.79435  wrq.ifr_name = rai0
2025-11-06T12:36:22.79435 
2025-11-06T12:36:22.79436  wrq.ifr_name = rai4
2025-11-06T12:36:22.79436 
2025-11-06T12:36:22.79437  wrq.ifr_name = rai0
2025-11-06T12:36:22.79437 
2025-11-06T12:36:22.79437  wrq.ifr_name = rai0
2025-11-06T12:36:22.79438 
2025-11-06T12:36:22.79438  wrq.ifr_name = rai4
2025-11-06T12:36:22.79439 
2025-11-06T12:36:22.79439  wrq.ifr_name = rai0
2025-11-06T12:36:22.79439 
2025-11-06T12:36:22.79440  wrq.ifr_name = rai0
2025-11-06T12:36:22.79440 
2025-11-06T12:36:22.79441  wrq.ifr_name = rai4
2025-11-06T12:36:22.79441 
2025-11-06T12:36:22.79441  wrq.ifr_name = rai0
2025-11-06T12:36:22.79442 
2025-11-06T12:36:22.79442  wrq.ifr_name = rai0
2025-11-06T12:36:22.79443 
2025-11-06T12:36:22.79443  wrq.ifr_name = rai4
2025-11-06T12:36:22.79443 
2025-11-06T12:36:22.79444  wrq.ifr_name = rai0
2025-11-06T12:36:22.79444 
2025-11-06T12:36:22.79445  wrq.ifr_name = rai0
2025-11-06T12:36:22.79445 
2025-11-06T12:36:22.79447  wrq.ifr_name = rai4
2025-11-06T12:36:22.79447 
2025-11-06T12:36:22.79447  wrq.ifr_name = rai0
2025-11-06T12:36:22.79448 
2025-11-06T12:36:22.79448  wrq.ifr_name = rai0
2025-11-06T12:36:22.79449 
2025-11-06T12:36:22.79449  wrq.ifr_name = rai4
2025-11-06T12:36:22.79449 
2025-11-06T12:36:22.79450  wrq.ifr_name = rai0
2025-11-06T12:36:22.79450 
2025-11-06T12:36:22.79451  wrq.ifr_name = rai0
2025-11-06T12:36:22.79451 
2025-11-06T12:36:22.79451  wrq.ifr_name = rai4
2025-11-06T12:36:22.79452 
2025-11-06T12:36:22.79452  wrq.ifr_name = rai0
2025-11-06T12:36:22.79453 
2025-11-06T12:36:22.79453  wrq.ifr_name = rai0
2025-11-06T12:36:22.79453 
2025-11-06T12:36:22.79454  wrq.ifr_name = rai4
2025-11-06T12:36:22.79454 
2025-11-06T12:36:22.79455  wrq.ifr_name = rai0
2025-11-06T12:36:22.79455 
2025-11-06T12:36:22.79455  wrq.ifr_name = rai0
2025-11-06T12:36:22.79456 
2025-11-06T12:36:22.79456  wrq.ifr_name = rai4
2025-11-06T12:36:22.79457 
2025-11-06T12:36:22.79457  wrq.ifr_name = rai0
2025-11-06T12:36:22.79457 
2025-11-06T12:36:22.79458  wrq.ifr_name = rai0
2025-11-06T12:36:22.79459 
2025-11-06T12:36:22.79459  wrq.ifr_name = rai4
2025-11-06T12:36:22.79459 
2025-11-06T12:36:22.79460  wrq.ifr_name = rai0
2025-11-06T12:36:22.79460 
2025-11-06T12:36:22.79461  wrq.ifr_name = rai0
2025-11-06T12:36:22.79461 
2025-11-06T12:36:22.79461  wrq.ifr_name = rai4
2025-11-06T12:36:22.79462 
2025-11-06T12:36:22.79462  wrq.ifr_name = rai0
2025-11-06T12:36:22.79463 
2025-11-06T12:36:22.79463  wrq.ifr_name = rai0
2025-11-06T12:36:22.79463 
2025-11-06T12:36:22.79464  wrq.ifr_name = rai4
2025-11-06T12:36:22.79464 
2025-11-06T12:36:22.79465  wrq.ifr_name = rai0
2025-11-06T12:36:22.79465 
2025-11-06T12:36:22.79465  wrq.ifr_name = rai0
2025-11-06T12:36:22.79466 
2025-11-06T12:36:22.79466  wrq.ifr_name = rai4
2025-11-06T12:36:22.79467 
2025-11-06T12:36:22.79467  wrq.ifr_name = rai0
2025-11-06T12:36:22.79467 
2025-11-06T12:36:22.79468  wrq.ifr_name = rai0
2025-11-06T12:36:22.79468 
2025-11-06T12:36:22.79468  wrq.ifr_name = rai4
2025-11-06T12:36:22.79469 
2025-11-06T12:36:22.79471  wrq.ifr_name = rai0
2025-11-06T12:36:22.79472 
2025-11-06T12:36:22.79472  wrq.ifr_name = rai0
2025-11-06T12:36:22.79473 
2025-11-06T12:36:22.79473  wrq.ifr_name = rai4
2025-11-06T12:36:22.79473 
2025-11-06T12:36:22.79475  wrq.ifr_name = rai0
2025-11-06T12:36:22.79476 
2025-11-06T12:36:22.79476  wrq.ifr_name = rai0
2025-11-06T12:36:22.79477 
2025-11-06T12:37:31.11361  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T12:37:31.11364 
2025-11-06T12:37:31.11366 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T12:37:31.11774 1762432651: Client mosq-TYIOyNltjALlCwzyuD disconnected.
2025-11-06T12:37:31.15498 1762432651: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:37:31.15511 1762432651: New client connected from 127.0.0.1 as mosq-eHfo5MZcw96JecJCmn (p2, c1, k60).
2025-11-06T12:37:34.11372 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T12:37:34.11376 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T12:38:52.79989 rai4
2025-11-06T12:38:52.79990 
2025-11-06T12:38:52.79991  wrq.ifr_name = rai0
2025-11-06T12:38:52.79991 
2025-11-06T12:38:52.79991  wrq.ifr_name = rai0
2025-11-06T12:38:52.79992 
2025-11-06T12:38:52.79992  wrq.ifr_name = rai4
2025-11-06T12:38:52.79993 
2025-11-06T12:38:52.79993  wrq.ifr_name = rai0
2025-11-06T12:38:52.79994 
2025-11-06T12:38:52.79994  wrq.ifr_name = rai0
2025-11-06T12:38:52.79994 
2025-11-06T12:38:52.79995  wrq.ifr_name = rai4
2025-11-06T12:38:52.79995 
2025-11-06T12:38:52.79996  wrq.ifr_name = rai0
2025-11-06T12:38:52.79996 
2025-11-06T12:38:52.79996  wrq.ifr_name = rai0
2025-11-06T12:38:52.79997 
2025-11-06T12:38:52.79997  wrq.ifr_name = rai4
2025-11-06T12:38:52.79998 
2025-11-06T12:38:52.79998  wrq.ifr_name = rai0
2025-11-06T12:38:52.79998 
2025-11-06T12:38:52.79999  wrq.ifr_name = rai0
2025-11-06T12:38:52.79999 
2025-11-06T12:38:52.80000  wrq.ifr_name = rai4
2025-11-06T12:38:52.80000 
2025-11-06T12:38:52.80000  wrq.ifr_name = rai0
2025-11-06T12:38:52.80001 
2025-11-06T12:38:52.80001  wrq.ifr_name = rai0
2025-11-06T12:38:52.80003 
2025-11-06T12:38:52.80003  wrq.ifr_name = rai4
2025-11-06T12:38:52.80004 
2025-11-06T12:38:52.80004  wrq.ifr_name = rai0
2025-11-06T12:38:52.80004 
2025-11-06T12:38:52.80005  wrq.ifr_name = rai0
2025-11-06T12:38:52.80005 
2025-11-06T12:38:52.80006  wrq.ifr_name = rai4
2025-11-06T12:38:52.80006 
2025-11-06T12:38:52.80006  wrq.ifr_name = rai0
2025-11-06T12:38:52.80007 
2025-11-06T12:38:52.80007  wrq.ifr_name = rai0
2025-11-06T12:38:52.80008 
2025-11-06T12:38:52.80008  wrq.ifr_name = rai4
2025-11-06T12:38:52.80008 
2025-11-06T12:38:52.80009  wrq.ifr_name = rai0
2025-11-06T12:38:52.80009 
2025-11-06T12:38:52.80010  wrq.ifr_name = rai0
2025-11-06T12:38:52.80010 
2025-11-06T12:38:52.80010  wrq.ifr_name = rai4
2025-11-06T12:38:52.80011 
2025-11-06T12:38:52.80011  wrq.ifr_name = rai0
2025-11-06T12:38:52.80012 
2025-11-06T12:38:52.80012  wrq.ifr_name = rai0
2025-11-06T12:38:52.80012 
2025-11-06T12:38:52.80013  wrq.ifr_name = rai4
2025-11-06T12:38:52.80013 
2025-11-06T12:38:52.80014  wrq.ifr_name = rai0
2025-11-06T12:38:52.80014 
2025-11-06T12:38:52.80015  wrq.ifr_name = rai0
2025-11-06T12:38:52.80015 
2025-11-06T12:38:52.80016  wrq.ifr_name = rai4
2025-11-06T12:38:52.80016 
2025-11-06T12:38:52.80016  wrq.ifr_name = rai0
2025-11-06T12:38:52.80017 
2025-11-06T12:38:52.80017  wrq.ifr_name = rai0
2025-11-06T12:38:52.80018 
2025-11-06T12:38:52.80018  wrq.ifr_name = rai4
2025-11-06T12:38:52.80018 
2025-11-06T12:38:52.80019  wrq.ifr_name = rai0
2025-11-06T12:38:52.80019 
2025-11-06T12:38:52.80020  wrq.ifr_name = rai0
2025-11-06T12:38:52.80020 
2025-11-06T12:38:52.80020  wrq.ifr_name = rai4
2025-11-06T12:38:52.80021 
2025-11-06T12:38:52.80021  wrq.ifr_name = rai0
2025-11-06T12:38:52.80022 
2025-11-06T12:38:52.80022  wrq.ifr_name = rai0
2025-11-06T12:38:52.80022 
2025-11-06T12:38:52.80023  wrq.ifr_name = rai4
2025-11-06T12:38:52.80023 
2025-11-06T12:38:52.80024  wrq.ifr_name = rai0
2025-11-06T12:38:52.80024 
2025-11-06T12:38:52.80024  wrq.ifr_name = rai0
2025-11-06T12:38:52.80025 
2025-11-06T12:38:52.80025  wrq.ifr_name = rai4
2025-11-06T12:38:52.80028 
2025-11-06T12:38:52.80028  wrq.ifr_name = rai0
2025-11-06T12:38:52.80028 
2025-11-06T12:38:52.80029  wrq.ifr_name = rai0
2025-11-06T12:38:52.80029 
2025-11-06T12:38:52.80030  wrq.ifr_name = rai4
2025-11-06T12:38:52.80030 
2025-11-06T12:38:52.80032  wrq.ifr_name = rai0
2025-11-06T12:38:52.80033 
2025-11-06T12:41:22.09972  wrq.ifr_name = /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T12:41:22.10754 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T12:41:37.68009 rai0
2025-11-06T12:41:37.68010 
2025-11-06T12:41:37.68010  wrq.ifr_name = rai4
2025-11-06T12:41:37.68011 
2025-11-06T12:41:37.68011  wrq.ifr_name = rai0
2025-11-06T12:41:37.68012 
2025-11-06T12:41:37.68012  wrq.ifr_name = rai0
2025-11-06T12:41:37.68013 
2025-11-06T12:41:37.68013  wrq.ifr_name = rai4
2025-11-06T12:41:37.68013 
2025-11-06T12:41:37.68014  wrq.ifr_name = rai0
2025-11-06T12:41:37.68014 
2025-11-06T12:41:37.68015  wrq.ifr_name = rai0
2025-11-06T12:41:37.68015 
2025-11-06T12:41:37.68015  wrq.ifr_name = rai4
2025-11-06T12:41:37.68016 
2025-11-06T12:41:37.68016  wrq.ifr_name = rai0
2025-11-06T12:41:37.68017 
2025-11-06T12:41:37.68017  wrq.ifr_name = rai0
2025-11-06T12:41:37.68017 
2025-11-06T12:41:37.68018  wrq.ifr_name = rai4
2025-11-06T12:41:37.68018 
2025-11-06T12:41:37.68019  wrq.ifr_name = rai0
2025-11-06T12:41:37.68019 
2025-11-06T12:41:37.68019  wrq.ifr_name = rai0
2025-11-06T12:41:37.68020 
2025-11-06T12:41:37.68020  wrq.ifr_name = rai4
2025-11-06T12:41:37.68021 
2025-11-06T12:41:37.68021  wrq.ifr_name = rai0
2025-11-06T12:41:37.68022 
2025-11-06T12:41:37.68023  wrq.ifr_name = rai0
2025-11-06T12:41:37.68023 
2025-11-06T12:41:37.68024  wrq.ifr_name = rai4
2025-11-06T12:41:37.68024 
2025-11-06T12:41:37.68024  wrq.ifr_name = rai0
2025-11-06T12:41:37.68025 
2025-11-06T12:41:37.68025  wrq.ifr_name = rai0
2025-11-06T12:41:37.68026 
2025-11-06T12:41:37.68026  wrq.ifr_name = rai4
2025-11-06T12:41:37.68026 
2025-11-06T12:41:37.68027  wrq.ifr_name = rai0
2025-11-06T12:41:37.68027 
2025-11-06T12:41:37.68028  wrq.ifr_name = rai0
2025-11-06T12:41:37.68028 
2025-11-06T12:41:37.68028  wrq.ifr_name = rai4
2025-11-06T12:41:37.68029 
2025-11-06T12:41:37.68029  wrq.ifr_name = rai0
2025-11-06T12:41:37.68030 
2025-11-06T12:41:37.68030  wrq.ifr_name = rai0
2025-11-06T12:41:37.68030 
2025-11-06T12:41:37.68031  wrq.ifr_name = rai4
2025-11-06T12:41:37.68031 
2025-11-06T12:41:37.68032  wrq.ifr_name = rai0
2025-11-06T12:41:37.68032 
2025-11-06T12:41:37.68032  wrq.ifr_name = rai0
2025-11-06T12:41:37.68033 
2025-11-06T12:41:37.68033  wrq.ifr_name = rai4
2025-11-06T12:41:37.68034 
2025-11-06T12:41:37.68034  wrq.ifr_name = rai0
2025-11-06T12:41:37.68035 
2025-11-06T12:41:37.68035  wrq.ifr_name = rai0
2025-11-06T12:41:37.68036 
2025-11-06T12:41:37.68036  wrq.ifr_name = rai4
2025-11-06T12:41:37.68036 
2025-11-06T12:41:37.68037  wrq.ifr_name = rai0
2025-11-06T12:41:37.68037 
2025-11-06T12:41:37.68038  wrq.ifr_name = rai0
2025-11-06T12:41:37.68038 
2025-11-06T12:41:37.68038  wrq.ifr_name = rai4
2025-11-06T12:41:37.68039 
2025-11-06T12:41:37.68039  wrq.ifr_name = rai0
2025-11-06T12:41:37.68040 
2025-11-06T12:41:37.68040  wrq.ifr_name = rai0
2025-11-06T12:41:37.68040 
2025-11-06T12:41:37.68041  wrq.ifr_name = rai4
2025-11-06T12:41:37.68041 
2025-11-06T12:41:37.68042  wrq.ifr_name = rai0
2025-11-06T12:41:37.68042 
2025-11-06T12:41:37.68042  wrq.ifr_name = rai0
2025-11-06T12:41:37.68043 
2025-11-06T12:41:37.68043  wrq.ifr_name = rai4
2025-11-06T12:41:37.68044 
2025-11-06T12:41:37.68044  wrq.ifr_name = rai0
2025-11-06T12:41:37.68044 
2025-11-06T12:41:37.68045  wrq.ifr_name = rai0
2025-11-06T12:41:37.68045 
2025-11-06T12:41:37.68046  wrq.ifr_name = rai4
2025-11-06T12:41:37.68046 
2025-11-06T12:41:37.68047  wrq.ifr_name = rai0
2025-11-06T12:41:37.68047 
2025-11-06T12:41:37.68047  wrq.ifr_name = rai0
2025-11-06T12:41:37.68048 
2025-11-06T12:41:37.68051  wrq.ifr_name = rai4
2025-11-06T12:41:37.68052 
2025-11-06T12:42:31.11362  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T12:42:31.11365 
2025-11-06T12:42:31.11367 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T12:42:31.11773 1762432951: Socket error on client mosq-eHfo5MZcw96JecJCmn, disconnecting.
2025-11-06T12:42:31.15397 1762432951: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:42:31.15402 1762432951: New client connected from 127.0.0.1 as mosq-J6QzGSMvVsdv98s2aE (p2, c1, k60).
2025-11-06T12:42:34.11362 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T12:42:34.11363 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T12:44:07.81827 rai0
2025-11-06T12:44:07.81828 
2025-11-06T12:44:07.81828  wrq.ifr_name = rai0
2025-11-06T12:44:07.81829 
2025-11-06T12:44:07.81829  wrq.ifr_name = rai4
2025-11-06T12:44:07.81830 
2025-11-06T12:44:07.81830  wrq.ifr_name = rai0
2025-11-06T12:44:07.81830 
2025-11-06T12:44:07.81831  wrq.ifr_name = rai0
2025-11-06T12:44:07.81831 
2025-11-06T12:44:07.81832  wrq.ifr_name = rai4
2025-11-06T12:44:07.81832 
2025-11-06T12:44:07.81832  wrq.ifr_name = rai0
2025-11-06T12:44:07.81833 
2025-11-06T12:44:07.81833  wrq.ifr_name = rai0
2025-11-06T12:44:07.81834 
2025-11-06T12:44:07.81834  wrq.ifr_name = rai4
2025-11-06T12:44:07.81834 
2025-11-06T12:44:07.81835  wrq.ifr_name = rai0
2025-11-06T12:44:07.81835 
2025-11-06T12:44:07.81836  wrq.ifr_name = rai0
2025-11-06T12:44:07.81836 
2025-11-06T12:44:07.81836  wrq.ifr_name = rai4
2025-11-06T12:44:07.81837 
2025-11-06T12:44:07.81837  wrq.ifr_name = rai0
2025-11-06T12:44:07.81838 
2025-11-06T12:44:07.81838  wrq.ifr_name = rai0
2025-11-06T12:44:07.81839 
2025-11-06T12:44:07.81839  wrq.ifr_name = rai4
2025-11-06T12:44:07.81840 
2025-11-06T12:44:07.81841  wrq.ifr_name = rai0
2025-11-06T12:44:07.81841 
2025-11-06T12:44:07.81842  wrq.ifr_name = rai0
2025-11-06T12:44:07.81842 
2025-11-06T12:44:07.81842  wrq.ifr_name = rai4
2025-11-06T12:44:07.81843 
2025-11-06T12:44:07.81843  wrq.ifr_name = rai0
2025-11-06T12:44:07.81844 
2025-11-06T12:44:07.81844  wrq.ifr_name = rai0
2025-11-06T12:44:07.81844 
2025-11-06T12:44:07.81845  wrq.ifr_name = rai4
2025-11-06T12:44:07.81845 
2025-11-06T12:44:07.81846  wrq.ifr_name = rai0
2025-11-06T12:44:07.81846 
2025-11-06T12:44:07.81846  wrq.ifr_name = rai0
2025-11-06T12:44:07.81847 
2025-11-06T12:44:07.81847  wrq.ifr_name = rai4
2025-11-06T12:44:07.81848 
2025-11-06T12:44:07.81848  wrq.ifr_name = rai0
2025-11-06T12:44:07.81849 
2025-11-06T12:44:07.81849  wrq.ifr_name = rai0
2025-11-06T12:44:07.81849 
2025-11-06T12:44:07.81850  wrq.ifr_name = rai4
2025-11-06T12:44:07.81850 
2025-11-06T12:44:07.81851  wrq.ifr_name = rai0
2025-11-06T12:44:07.81851 
2025-11-06T12:44:07.81851  wrq.ifr_name = rai0
2025-11-06T12:44:07.81852 
2025-11-06T12:44:07.81853  wrq.ifr_name = rai4
2025-11-06T12:44:07.81853 
2025-11-06T12:44:07.81853  wrq.ifr_name = rai0
2025-11-06T12:44:07.81854 
2025-11-06T12:44:07.81854  wrq.ifr_name = rai0
2025-11-06T12:44:07.81855 
2025-11-06T12:44:07.81855  wrq.ifr_name = rai4
2025-11-06T12:44:07.81855 
2025-11-06T12:44:07.81856  wrq.ifr_name = rai0
2025-11-06T12:44:07.81856 
2025-11-06T12:44:07.81857  wrq.ifr_name = rai0
2025-11-06T12:44:07.81857 
2025-11-06T12:44:07.81857  wrq.ifr_name = rai4
2025-11-06T12:44:07.81858 
2025-11-06T12:44:07.81858  wrq.ifr_name = rai0
2025-11-06T12:44:07.81859 
2025-11-06T12:44:07.81859  wrq.ifr_name = rai0
2025-11-06T12:44:07.81859 
2025-11-06T12:44:07.81860  wrq.ifr_name = rai4
2025-11-06T12:44:07.81860 
2025-11-06T12:44:07.81861  wrq.ifr_name = rai0
2025-11-06T12:44:07.81861 
2025-11-06T12:44:07.81861  wrq.ifr_name = rai0
2025-11-06T12:44:07.81862 
2025-11-06T12:44:07.81862  wrq.ifr_name = rai4
2025-11-06T12:44:07.81863 
2025-11-06T12:44:07.81863  wrq.ifr_name = rai0
2025-11-06T12:44:07.81864 
2025-11-06T12:44:07.81864  wrq.ifr_name = rai0
2025-11-06T12:44:07.81865 
2025-11-06T12:44:07.81865  wrq.ifr_name = rai4
2025-11-06T12:44:07.81866 
2025-11-06T12:44:07.81866  wrq.ifr_name = rai0
2025-11-06T12:44:07.81866 
2025-11-06T12:44:07.81870  wrq.ifr_name = rai0
2025-11-06T12:44:07.81870 
2025-11-06T12:45:00.94593  wrq.ifr_name = port_name is not eth0 or eth1!
2025-11-06T12:45:00.94594 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94594 [info] CFGMQTT handle_informEvent_topic_message: /Device/Controller/State/ACSConnection.
2025-11-06T12:45:00.94595 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94596 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94596 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94597 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94597 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94598 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94598 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94598 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94599 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94599 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94600 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94600 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94601 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94601 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94603 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94603 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94603 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94604 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94604 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94605 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94605 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94606 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94610 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94611 port_name is not eth0 or eth1!
2025-11-06T12:45:00.94613 port_name is not eth0 or eth1!
2025-11-06T12:46:37.98430 rgw_getWanStats wan_name=rai4
2025-11-06T12:46:37.98431 
2025-11-06T12:46:37.98432  wrq.ifr_name = rai0
2025-11-06T12:46:37.98432 
2025-11-06T12:46:37.98432  wrq.ifr_name = rai0
2025-11-06T12:46:37.98433 
2025-11-06T12:46:37.98433  wrq.ifr_name = rai4
2025-11-06T12:46:37.98434 
2025-11-06T12:46:37.98434  wrq.ifr_name = rai0
2025-11-06T12:46:37.98434 
2025-11-06T12:46:37.98435  wrq.ifr_name = rai0
2025-11-06T12:46:37.98435 
2025-11-06T12:46:37.98436  wrq.ifr_name = rai4
2025-11-06T12:46:37.98436 
2025-11-06T12:46:37.98436  wrq.ifr_name = rai0
2025-11-06T12:46:37.98437 
2025-11-06T12:46:37.98437  wrq.ifr_name = rai0
2025-11-06T12:46:37.98438 
2025-11-06T12:46:37.98438  wrq.ifr_name = rai4
2025-11-06T12:46:37.98438 
2025-11-06T12:46:37.98439  wrq.ifr_name = rai0
2025-11-06T12:46:37.98439 
2025-11-06T12:46:37.98440  wrq.ifr_name = rai0
2025-11-06T12:46:37.98440 
2025-11-06T12:46:37.98440  wrq.ifr_name = rai4
2025-11-06T12:46:37.98441 
2025-11-06T12:46:37.98441  wrq.ifr_name = rai0
2025-11-06T12:46:37.98442 
2025-11-06T12:46:37.98443  wrq.ifr_name = rai0
2025-11-06T12:46:37.98444 
2025-11-06T12:46:37.98444  wrq.ifr_name = rai4
2025-11-06T12:46:37.98444 
2025-11-06T12:46:37.98445  wrq.ifr_name = rai0
2025-11-06T12:46:37.98445 
2025-11-06T12:46:37.98446  wrq.ifr_name = rai0
2025-11-06T12:46:37.98446 
2025-11-06T12:46:37.98446  wrq.ifr_name = rai4
2025-11-06T12:46:37.98447 
2025-11-06T12:46:37.98447  wrq.ifr_name = rai0
2025-11-06T12:46:37.98448 
2025-11-06T12:46:37.98448  wrq.ifr_name = rai0
2025-11-06T12:46:37.98448 
2025-11-06T12:46:37.98449  wrq.ifr_name = rai4
2025-11-06T12:46:37.98449 
2025-11-06T12:46:37.98450  wrq.ifr_name = rai0
2025-11-06T12:46:37.98450 
2025-11-06T12:46:37.98450  wrq.ifr_name = rai0
2025-11-06T12:46:37.98451 
2025-11-06T12:46:37.98451  wrq.ifr_name = rai4
2025-11-06T12:46:37.98452 
2025-11-06T12:46:37.98452  wrq.ifr_name = rai0
2025-11-06T12:46:37.98452 
2025-11-06T12:46:37.98453  wrq.ifr_name = rai0
2025-11-06T12:46:37.98453 
2025-11-06T12:46:37.98454  wrq.ifr_name = rai4
2025-11-06T12:46:37.98454 
2025-11-06T12:46:37.98455  wrq.ifr_name = rai0
2025-11-06T12:46:37.98455 
2025-11-06T12:46:37.98456  wrq.ifr_name = rai0
2025-11-06T12:46:37.98456 
2025-11-06T12:46:37.98456  wrq.ifr_name = rai4
2025-11-06T12:46:37.98457 
2025-11-06T12:46:37.98457  wrq.ifr_name = rai0
2025-11-06T12:46:37.98458 
2025-11-06T12:46:37.98458  wrq.ifr_name = rai0
2025-11-06T12:46:37.98458 
2025-11-06T12:46:37.98459  wrq.ifr_name = rai4
2025-11-06T12:46:37.98459 
2025-11-06T12:46:37.98460  wrq.ifr_name = rai0
2025-11-06T12:46:37.98460 
2025-11-06T12:46:37.98460  wrq.ifr_name = rai0
2025-11-06T12:46:37.98461 
2025-11-06T12:46:37.98461  wrq.ifr_name = rai4
2025-11-06T12:46:37.98462 
2025-11-06T12:46:37.98462  wrq.ifr_name = rai0
2025-11-06T12:46:37.98462 
2025-11-06T12:46:37.98463  wrq.ifr_name = rai0
2025-11-06T12:46:37.98463 
2025-11-06T12:46:37.98464  wrq.ifr_name = rai4
2025-11-06T12:46:37.98464 
2025-11-06T12:46:37.98464  wrq.ifr_name = rai0
2025-11-06T12:46:37.98465 
2025-11-06T12:46:37.98465  wrq.ifr_name = rai0
2025-11-06T12:46:37.98466 
2025-11-06T12:46:37.98468  wrq.ifr_name = rai4
2025-11-06T12:46:37.98468 
2025-11-06T12:46:37.98469  wrq.ifr_name = rai0
2025-11-06T12:46:37.98469 
2025-11-06T12:46:37.98470  wrq.ifr_name = rai0
2025-11-06T12:46:37.98470 
2025-11-06T12:46:37.98472  wrq.ifr_name = rai4
2025-11-06T12:46:37.98472 
2025-11-06T12:46:37.98473  wrq.ifr_name = rai0
2025-11-06T12:46:37.98473 
2025-11-06T12:46:50.61114  wrq.ifr_name = 13:46:50 Warn: ignored an event of type "Attrib"
2025-11-06T12:46:50.62442 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T12:46:50.62670 13:46:50 Warn: ignored an event of type "Attrib"
2025-11-06T12:46:50.63388 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T12:46:50.64001 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T12:46:50.65310 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T12:46:54.66453 hal_platform_get_accesscontrol_value get device_info_get_web_app.cgi failed
2025-11-06T12:46:54.66455 hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgihal_platform_get_accesscontrol_value get open_service_function_web_app.cgi failed
2025-11-06T12:46:54.66461  failed
2025-11-06T12:46:54.66857 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:46:54.67443 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T12:46:54.67450 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T12:46:54.67455 hal_platform_get_intsetting_value get value by hwindex fail key FirewallTranslation rc = -1 
2025-11-06T12:46:54.67475 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T12:46:54.67480 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T12:46:54.67484 hal_platform_get_intsetting_value get value by Default fail key FirewallTranslation rc = -1 
2025-11-06T12:46:54.67976 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:46:54.68133 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:46:54.68208 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:46:54.68209 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:46:54.68599 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:46:54.71150 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:46:54.71151 hal_platform_get_accesscontrol_value get overview_get_web_app.cgi failed
2025-11-06T12:46:54.73005 hal_platform_get_accesscontrol_value get dashboard_device_status_web_app.cgi failed
2025-11-06T12:46:54.76206 547904019104 successfully."
2025-11-06T12:46:54.76212 [33m[2025/11/06 13:32:45:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:46:54.76212 [33m[2025/11/06 13:32:45:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:46:54.76213 [33m[2025/11/06 13:32:45:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:46:54.76213 [33m[2025/11/06 13:32:45:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:46:54.76214 [33m[2025/11/06 13:32:45:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:46:54.76214 [33m[2025/11/06 13:32:45:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:46:54.76215 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:46:54.76215 [33m[2025/11/06 13:46:54:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:46:54.76219 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:46:54.76221 [33m[2025/11/06 13:46:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:46:54.79732 22, path \n"
2025-11-06T12:46:54.79733 [33m[2025/11/06 13:32:45:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:46:54.79733 [33m[2025/11/06 13:32:45:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:46:54.79734 [33m[2025/11/06 13:32:45:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:46:54.79734 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:46:54.79735 [33m[2025/11/06 13:46:54:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:46:54.79735 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:46:54.79736 [33m[2025/11/06 13:46:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:46:54.79736 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:46:54.79738 [33m[2025/11/06 13:46:54:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:46:54.79740 [33m[2025/11/06 13:46:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:46:54.82480 [33m[2025/11/06 13:46:54hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T12:46:54.83344 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:46:54.83516 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:46:54.83604 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:46:54.83608 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:46:54.83975 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:46:54.84569 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:47:00.04389 hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T12:47:00.05164 hal_platform_get_accesscontrol_value get dashboard_device_status_web_app.cgi failed
2025-11-06T12:47:00.05165 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:47:00.05166 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:47:00.05166 [33m[2025/11/06 13:46:54:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:47:00.05167 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:47:00.05167 [33m[2025/11/06 13:46:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:00.05168 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:47:00.05168 [33m[2025/11/06 13:46:54:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:47:00.05169 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:47:00.05172 [33m[2025/11/06 13:46:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:00.05174 [33m[2025/11/06 13:47:00:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:47:00.05391 [33m[2025/11/06 13:47:00hal_platform_get_accesscontrol_value get overview_get_web_app.cgi failed
2025-11-06T12:47:00.05475 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:00.05676 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:00.05783 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:47:00.05784 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:47:00.06165 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:00.06858 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:47:00.09010 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:00.09011 [33m[2025/11/06 13:46:54:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:00.09012 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:00.09012 [33m[2025/11/06 13:46:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:00.09013 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:00.09013 [33m[2025/11/06 13:46:54:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:00.09014 [33m[2025/11/06 13:46:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:00.09014 [33m[2025/11/06 13:46:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:00.09015 [33m[2025/11/06 13:47:00:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:00.09017 [33m[2025/11/06 13:47:00:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:00.09019 [33m[2025/11/06 13:47:00hal_platform_get_accesscontrol_value get login_web_app.cgi failed
2025-11-06T12:47:04.46878 hal_platform_get_accesscontrol_value get login_web_app.cgi failed
2025-11-06T12:47:04.47597 rm: can't remove '/tmp/cgi_session': No such file or directory
2025-11-06T12:47:04.47729  Mod cb, oid = 47
2025-11-06T12:47:04.47730 [33m[2025/11/06 13:32:41:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:04.47730 [33m[2025/11/06 13:32:41:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:04.47731 [33m[2025/11/06 13:32:41:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:04.47731 [33m[2025/11/06 13:32:41:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:04.47732 [33m[2025/11/06 13:32:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:04.47732 [33m[2025/11/06 13:32:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:04.47733 [33m[2025/11/06 13:32:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:04.47733 [33m[2025/11/06 13:32:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:04.47735 [info] CFGMQTT handle_informEvent_topic_message: /Device/Controller/State/ACSConnection.
2025-11-06T12:47:04.47737 [33m[2025/11/06 13:47:04:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:47:20.10880 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:47:20.14587 hal_platform_get_accesscontrol_value get lan_status_web_app.cgi failed
2025-11-06T12:47:20.15591 hal_platform_get_accesscontrol_value get volte_info_status_web_app.cgi failed
2025-11-06T12:47:20.15957 24, path \n"
2025-11-06T12:47:20.15958 [33m[2025/11/06 13:47:04:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:20.15959 [33m[2025/11/06 13:47:04:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:20.15959 [33m[2025/11/06 13:47:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.15960 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:20.15960 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:20.15961 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:20.15961 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.15962 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:20.15964 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T12:47:20.15965 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi?lan failed
2025-11-06T12:47:20.16175 hal_platform_get_accesscontrol_value get Default Group2-lan_status_web_app.cgi?lan failed
2025-11-06T12:47:20.16270 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi failed
2025-11-06T12:47:20.16338 hal_platform_get_accesscontrol_value get fastmile_statistics_status_web_app.cgi failed
2025-11-06T12:47:20.16372 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:20.16601 hal_platform_get_accesscontrol_value get status_get_web_app.cgi failed
2025-11-06T12:47:20.17127 hal_platform_get_accesscontrol_value get Group2-fastmile_statistics_status_web_app.cgihal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:47:20.17134  failed
2025-11-06T12:47:20.17172 hal_platform_get_accesscontrol_value get Group2-volte_info_status_web_app.cgi failed
2025-11-06T12:47:20.18745 548617497248\n"
2025-11-06T12:47:20.18745 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.18746 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:20.18746 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:20.18747 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:20.18747 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.18748 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:20.18748 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:20.18749 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.18749 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:20.18751 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:20.18753 [33m[2025/11/06 13:47:20:   smi_util.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:20.18941 :   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.18942 [33m[2025/11/06 13:47:00:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:20.18943 [33m[2025/11/06 13:47:00:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:20.18943 [33m[2025/11/06 13:47:00:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:20.18944 [33m[2025/11/06 13:47:00:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.18944 [33m[2025/11/06 13:47:00:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:20.18945 [33m[2025/11/06 13:47:00:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:20.18945 [33m[2025/11/06 13:47:00:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:20.18946 [33m[2025/11/06 13:47:00:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.18949 [33m[2025/11/06 13:47:00:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:20.18951 [33m[2025/11/06 13:47:20:   smi_tr69.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:20.19091 hal_platform_get_accesscontrol_value get Group2-status_get_web_app.cgi failed
2025-11-06T12:47:20.19348 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:47:20.19349 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:20.34747 <analyze_reply>: DbusSend error='org.freedesktop.DBus.Error.ServiceUnknown', msg='com.nokia.hb.voiceAgent'
2025-11-06T12:47:20.34775   84][0m INFO: "accept   client_fd=18, path \n"
2025-11-06T12:47:20.34776 [33m[2025/11/06 13:32:31:   smi_util.cpp:  29][0m INFO: "Create thread = 547604748960 successfully."
2025-11-06T12:47:20.34777 [33m[2025/11/06 13:32:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547604748960\n"
2025-11-06T12:47:20.34777 [33m[2025/11/06 13:32:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.34779 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=17, path \n"
2025-11-06T12:47:20.34780 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 547604748960 successfully."
2025-11-06T12:47:20.34780 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547604748960\n"
2025-11-06T12:47:20.34781 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.34783 [46;31m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:20.40482 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:20.40483 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:20.40483 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.40484 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:20.40484 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:20.40485 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.40485 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:20.40486 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:20.40487 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:20.40489 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:20.48352 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.48353 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:20.48353 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:20.48354 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:20.48354 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.48355 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:20.48355 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:20.48356 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:20.48359 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.48359 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:20.48361 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:20.72818 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.72818 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:20.72819 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:20.72819 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:20.72820 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:20.72820 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:20.72821 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:20.72821 [33m[2025/11/06 13:47:20:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:20.72823 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:20.72825 [33m[2025/11/06 13:47:20:   Enter wdev_btm_resp_event_process
2025-11-06T12:47:30.16995 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:47:31.11325 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T12:47:31.11326 
2025-11-06T12:47:31.11327 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T12:47:31.11412 1762433251: Socket error on client mosq-J6QzGSMvVsdv98s2aE, disconnecting.
2025-11-06T12:47:31.15189 1762433251: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:47:31.15194 1762433251: New client connected from 127.0.0.1 as mosq-QrWYabBWaUE3w81GDb (p2, c1, k60).
2025-11-06T12:47:34.11343 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T12:47:34.11346 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T12:47:35.63732 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:47:35.65396 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:47:35.65535 hal_platform_get_accesscontrol_value get status_get_web_app.cgi failed
2025-11-06T12:47:35.65684 :  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:35.65685 [33m[2025/11/06 13:47:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:35.65685 [33m[2025/11/06 13:47:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:35.65686 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:35.65686 [33m[2025/11/06 13:47:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:35.65687 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:35.65687 [33m[2025/11/06 13:47:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:35.65688 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:35.65688 [33m[2025/11/06 13:47:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:35.65691 [33m[2025/11/06 13:47:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:35.65693 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:47:35.66237 hal_platform_get_accesscontrol_value get Group2-status_get_web_app.cgi failed
2025-11-06T12:47:35.68168 smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:35.68169 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:35.68169 [33m[2025/11/06 13:47:35:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:35.68170 [33m[2025/11/06 13:47:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:35.68170 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:35.68171 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:35.68171 [33m[2025/11/06 13:47:35:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:35.68172 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:35.68172 [33m[2025/11/06 13:47:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:35.68174 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:35.68176 [33m[2025/11/06 13:47:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:35.74565 [33m[2025/11/06 13:47:35:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:35.74566 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:35.74567 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:35.74568 [33m[2025/11/06 13:47:35:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:35.74569 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:47:35.74569 [33m[2025/11/06 13:47:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:35.74570 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:47:35.74570 [33m[2025/11/06 13:47:35:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:47:35.74572 [33m[2025/11/06 13:47:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:35.74575 [33m[2025/11/06 13:47:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:47:37.46648 hal_platform_get_accesscontrol_value get lan_status_web_app.cgi failed
2025-11-06T12:47:37.47300 hal_platform_get_accesscontrol_value get statistics_status_web_app.cgi failed
2025-11-06T12:47:37.47301 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi?lan failed
2025-11-06T12:47:37.47305 hal_platform_get_accesscontrol_value get Default Group2-lan_status_web_app.cgi?lan failed
2025-11-06T12:47:37.47528 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi failed
2025-11-06T12:47:37.47784 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:37.47875 hal_platform_get_accesscontrol_value get Group2-statistics_status_web_app.cgi failed
2025-11-06T12:47:37.48135 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:37.49790 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:37.50113 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:37.50447 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:37.71432 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:37.71533 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:47:37.71534 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:47:37.95148 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:37.95255 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:47:37.95265 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:47:38.23273 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:38.23369 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:47:38.23370 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:47:38.47928 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:38.48025 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:47:38.48026 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:47:38.96558 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:40.59633 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:47:40.61643 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:47:40.61789 548617640608\n"
2025-11-06T12:47:40.61790 [33m[2025/11/06 13:47:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:40.61791 [33m[2025/11/06 13:47:37:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:40.61792 [33m[2025/11/06 13:47:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:40.61792 [33m[2025/11/06 13:47:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:40.61793 [33m[2025/11/06 13:47:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:40.61793 [33m[2025/11/06 13:47:37:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:40.61794 [33m[2025/11/06 13:47:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:40.61795 [33m[2025/11/06 13:47:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:40.61796 [33m[2025/11/06 13:47:40:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:40.61798 [33m[2025/11/06 13:47:40:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:40.62348 [33m[2025/11/06 13:47:40hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:47:47.72086 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:47:47.73415 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:47:47.74056 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:47:48.04643 hal_platform_get_accesscontrol_value get wlan_config_status_web_app.cgi failed
2025-11-06T12:47:48.05907 hal_platform_get_accesscontrol_value get Group2-wlan_config_status_web_app.cgi failed
2025-11-06T12:47:50.56217 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:47:50.56332 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:50.56332 [33m[2025/11/06 13:47:40:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:50.56333 [33m[2025/11/06 13:47:47:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:50.56333 [33m[2025/11/06 13:47:47:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:50.56334 [33m[2025/11/06 13:47:47:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:50.56334 [33m[2025/11/06 13:47:47:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:50.56335 [33m[2025/11/06 13:47:48:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:50.56335 [33m[2025/11/06 13:47:48:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:50.56336 [33m[2025/11/06 13:47:48:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:50.56338 [33m[2025/11/06 13:47:48:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:50.56340 [33m[2025/11/06 13:47:50:   smi_tr69.cpphal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:47:50.85571 hal_platform_get_accesscontrol_value get wlan_config_status_web_app.cgi failed
2025-11-06T12:47:50.86286 hal_platform_get_accesscontrol_value get Group2-wlan_config_status_web_app.cgi?v=11ac failed
2025-11-06T12:47:51.07097 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:52.78365 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:47:52.78972 :  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:52.78973 [33m[2025/11/06 13:47:50:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:52.78974 [33m[2025/11/06 13:47:50:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:52.78974 [33m[2025/11/06 13:47:50:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:52.78975 [33m[2025/11/06 13:47:50:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:52.78975 [33m[2025/11/06 13:47:50:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:52.78975 [33m[2025/11/06 13:47:50:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:52.78976 [33m[2025/11/06 13:47:50:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:52.78976 [33m[2025/11/06 13:47:52:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:52.78978 [33m[2025/11/06 13:47:52:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:52.78980 [33m[2025/11/06 13:47:52:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:52.79545 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:47:53.08552 hal_platform_get_accesscontrol_value get wlan_config_status_web_app.cgi failed
2025-11-06T12:47:53.09212 hal_platform_get_accesscontrol_value get Group2-wlan_config_status_web_app.cgi failed
2025-11-06T12:47:54.82073 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:47:54.82792 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:47:55.11614 hal_platform_get_accesscontrol_value get wlan_config_status_web_app.cgi failed
2025-11-06T12:47:55.11734 [33m[2025/11/06 13:47:52:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:55.11735 [33m[2025/11/06 13:47:53:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:55.11736 [33m[2025/11/06 13:47:53:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:55.11736 [33m[2025/11/06 13:47:53:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:55.11737 [33m[2025/11/06 13:47:53:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:55.11737 [33m[2025/11/06 13:47:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:55.11738 [33m[2025/11/06 13:47:54:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:55.11739 [33m[2025/11/06 13:47:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:55.11739 [33m[2025/11/06 13:47:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:55.11743 [33m[2025/11/06 13:47:55:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:55.12320 hal_platform_get_accesscontrol_value get Group2-wlan_config_status_web_app.cgi?v=11ac failed
2025-11-06T12:47:55.35503 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:56.05401 hal_platform_get_accesscontrol_value get wifi_schedule_status_web_app.cgi failed
2025-11-06T12:47:56.05931 hal_platform_get_accesscontrol_value get command_no_refresh_web_app.cgi failed
2025-11-06T12:47:56.06060 [33m[2025/11/06 13:47:55:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:56.06061 [33m[2025/11/06 13:47:55:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:56.06062 [33m[2025/11/06 13:47:55:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:56.06062 [33m[2025/11/06 13:47:56:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:56.06063 [33m[2025/11/06 13:47:56:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:56.06063 [33m[2025/11/06 13:47:56:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:56.06064 [33m[2025/11/06 13:47:56:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:47:56.06064 [33m[2025/11/06 13:47:56:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:47:56.06065 [33m[2025/11/06 13:47:56:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:47:56.06066 [33m[2025/11/06 13:47:56:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:56.06068 [33m[2025/11/06 13:47:56:   smi_tr69.cpphal_platform_get_accesscontrol_value get Group2-wifi_schedule_status_web_app.cgi failed
2025-11-06T12:47:56.06500 hal_platform_get_accesscontrol_value get Group2-command_no_refresh_web_app.cgi?gettime failed
2025-11-06T12:47:56.06592 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:56.06622 :   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:47:56.06623 [33m[2025/11/06 13:47:00:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:47:56.06624 [33m[2025/11/06 13:47:00:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:56.06624 [33m[2025/11/06 13:47:00:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:47:56.06624 [33m[2025/11/06 13:47:00:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:47:56.06625 [33m[2025/11/06 13:47:00:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:47:56.06625 [33m[2025/11/06 13:47:00:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:47:56.06626 [33m[2025/11/06 13:47:56:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:47:56.06626 [33m[2025/11/06 13:47:56:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:47:56.06629 [33m[2025/11/06 13:47:56:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:47:56.06780 [33m[2025/11/06 13:47:56hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:56.06919 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:56.06920 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:56.07008 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:47:56.07009 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:47:56.07220 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:56.07363 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:47:56.08038 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:47:57.75910 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:48:04.39780 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:48:04.39820 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:48:04.40807 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:48:04.40948 :  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:48:04.40948 [33m[2025/11/06 13:48:04:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:48:04.40949 [33m[2025/11/06 13:48:04:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:48:04.40949 [33m[2025/11/06 13:48:04:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:48:04.40950 [33m[2025/11/06 13:48:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:04.40950 [33m[2025/11/06 13:48:04:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:48:04.40951 [33m[2025/11/06 13:48:04:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T12:48:04.40951 [33m[2025/11/06 13:48:04:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617497248\n"
2025-11-06T12:48:04.40952 [33m[2025/11/06 13:48:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:04.40953 [33m[2025/11/06 13:48:04:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:48:04.40955 [33m[2025/11/06 13:48:04:   smi_util.cpphal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:48:04.41417 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:48:04.41425 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:48:04.46694 \n"
2025-11-06T12:48:04.46695 [33m[2025/11/06 13:47:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:48:04.46696 [33m[2025/11/06 13:47:37:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:48:04.46696 [33m[2025/11/06 13:47:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:48:04.46696 [33m[2025/11/06 13:47:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:04.46697 [33m[2025/11/06 13:47:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:48:04.46698 [33m[2025/11/06 13:47:38:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:48:04.46698 [33m[2025/11/06 13:47:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:48:04.46698 [33m[2025/11/06 13:47:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:04.46701 [33m[2025/11/06 13:48:04:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:48:04.46703 [33m[2025/11/06 13:48:04:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:48:07.75962 [33m[2025/11/06 13:48:04hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:48:10.76502 hal_platform_get_accesscontrol_value get cell_management_get_web_app.cgi failed
2025-11-06T12:48:10.77199 hal_platform_get_accesscontrol_value get Group2-cell_management_get_web_app.cgi failed
2025-11-06T12:48:14.68264 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:48:14.68405 :  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:48:14.68406 [33m[2025/11/06 13:48:04:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:48:14.68406 [33m[2025/11/06 13:48:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:14.68407 [33m[2025/11/06 13:48:10:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:48:14.68407 [33m[2025/11/06 13:48:10:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:48:14.68408 [33m[2025/11/06 13:48:10:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:14.68408 [33m[2025/11/06 13:48:10:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:48:14.68409 [33m[2025/11/06 13:48:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:48:14.68409 [33m[2025/11/06 13:48:14:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:48:14.68411 [33m[2025/11/06 13:48:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:48:14.68413 [33m[2025/11/06 13:48:14:   hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:48:14.68946 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:48:14.69335 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:48:17.76662 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:48:27.76175 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:48:35.42561 hal_platform_get_accesscontrol_value get staticroute_get_web_app.cgi failed
2025-11-06T12:48:35.43181 hal_platform_get_accesscontrol_value get Group2-staticroute_get_web_app.cgi failed
2025-11-06T12:48:37.76024 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:48:37.90493 rai0
2025-11-06T12:48:37.90494 
2025-11-06T12:48:37.90495  wrq.ifr_name = rai4
2025-11-06T12:48:37.90495 
2025-11-06T12:48:37.90495  wrq.ifr_name = rai0
2025-11-06T12:48:37.90496 
2025-11-06T12:48:37.90496  wrq.ifr_name = rai0
2025-11-06T12:48:37.90497 
2025-11-06T12:48:37.90497  wrq.ifr_name = rai4
2025-11-06T12:48:37.90497 
2025-11-06T12:48:37.90498  wrq.ifr_name = rai0
2025-11-06T12:48:37.90498 
2025-11-06T12:48:37.90499  wrq.ifr_name = rai0
2025-11-06T12:48:37.90499 
2025-11-06T12:48:37.90499  wrq.ifr_name = rai4
2025-11-06T12:48:37.90500 
2025-11-06T12:48:37.90500  wrq.ifr_name = rai0
2025-11-06T12:48:37.90501 
2025-11-06T12:48:37.90501  wrq.ifr_name = rai0
2025-11-06T12:48:37.90502 
2025-11-06T12:48:37.90502  wrq.ifr_name = rai4
2025-11-06T12:48:37.90502 
2025-11-06T12:48:37.90503  wrq.ifr_name = rai4
2025-11-06T12:48:37.90503 
2025-11-06T12:48:37.90504  wrq.ifr_name = rai0
2025-11-06T12:48:37.90504 
2025-11-06T12:48:37.90504  wrq.ifr_name = rai0
2025-11-06T12:48:37.90505 
2025-11-06T12:48:37.90505  wrq.ifr_name = rai4
2025-11-06T12:48:37.90507 
2025-11-06T12:48:37.90507  wrq.ifr_name = rai0
2025-11-06T12:48:37.90507 
2025-11-06T12:48:37.90508  wrq.ifr_name = rai0
2025-11-06T12:48:37.90508 
2025-11-06T12:48:37.90509  wrq.ifr_name = rai0
2025-11-06T12:48:37.90509 
2025-11-06T12:48:37.90509  wrq.ifr_name = rai4
2025-11-06T12:48:37.90510 
2025-11-06T12:48:37.90510  wrq.ifr_name = rai0
2025-11-06T12:48:37.90511 
2025-11-06T12:48:37.90511  wrq.ifr_name = rai0
2025-11-06T12:48:37.90511 
2025-11-06T12:48:37.90512  wrq.ifr_name = rai0
2025-11-06T12:48:37.90512 
2025-11-06T12:48:37.90513  wrq.ifr_name = rai4
2025-11-06T12:48:37.90513 
2025-11-06T12:48:37.90513  wrq.ifr_name = rai4
2025-11-06T12:48:37.90514 
2025-11-06T12:48:37.90514  wrq.ifr_name = rai0
2025-11-06T12:48:37.90515 
2025-11-06T12:48:37.90515  wrq.ifr_name = rai4
2025-11-06T12:48:37.90515 
2025-11-06T12:48:37.90516  wrq.ifr_name = rai0
2025-11-06T12:48:37.90516 
2025-11-06T12:48:37.90517  wrq.ifr_name = rai0
2025-11-06T12:48:37.90517 
2025-11-06T12:48:37.90517  wrq.ifr_name = rai0
2025-11-06T12:48:37.90520 
2025-11-06T12:48:37.90520  wrq.ifr_name = rai0
2025-11-06T12:48:37.90521 
2025-11-06T12:48:37.90521  wrq.ifr_name = rai4
2025-11-06T12:48:37.90521 
2025-11-06T12:48:37.90522  wrq.ifr_name = rai0
2025-11-06T12:48:37.90522 
2025-11-06T12:48:37.90523  wrq.ifr_name = rai0
2025-11-06T12:48:37.90523 
2025-11-06T12:48:37.90523  wrq.ifr_name = rai4
2025-11-06T12:48:37.90524 
2025-11-06T12:48:37.90524  wrq.ifr_name = rai0
2025-11-06T12:48:37.90525 
2025-11-06T12:48:37.90525  wrq.ifr_name = rai0
2025-11-06T12:48:37.90525 
2025-11-06T12:48:37.90526  wrq.ifr_name = rai0
2025-11-06T12:48:37.90526 
2025-11-06T12:48:37.90527  wrq.ifr_name = rai4
2025-11-06T12:48:37.90527 
2025-11-06T12:48:37.90527  wrq.ifr_name = rai0
2025-11-06T12:48:37.90528 
2025-11-06T12:48:37.90528  wrq.ifr_name = rai0
2025-11-06T12:48:37.90529 
2025-11-06T12:48:37.90529  wrq.ifr_name = rai4
2025-11-06T12:48:37.90529 
2025-11-06T12:48:37.90530  wrq.ifr_name = rai0
2025-11-06T12:48:37.90530 
2025-11-06T12:48:37.90531  wrq.ifr_name = rai0
2025-11-06T12:48:37.90531 
2025-11-06T12:48:37.90532  wrq.ifr_name = rai4
2025-11-06T12:48:37.90532 
2025-11-06T12:48:37.90533  wrq.ifr_name = rai0
2025-11-06T12:48:37.90533 
2025-11-06T12:48:37.90533  wrq.ifr_name = rai0
2025-11-06T12:48:37.90534 
2025-11-06T12:48:37.90536  wrq.ifr_name = rai4
2025-11-06T12:48:37.90536 
2025-11-06T12:48:46.35121  wrq.ifr_name = hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:48:46.35122 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:48:46.35253 smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:46.35254 [33m[2025/11/06 13:48:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:48:46.35255 [33m[2025/11/06 13:48:14:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:48:46.35255 [33m[2025/11/06 13:48:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:46.35256 [33m[2025/11/06 13:48:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:48:46.35256 [33m[2025/11/06 13:48:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:48:46.35261 [33m[2025/11/06 13:48:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:48:46.35262 [33m[2025/11/06 13:48:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:46.35262 [33m[2025/11/06 13:48:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:48:46.35264 [33m[2025/11/06 13:48:46:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:48:46.35266 [33m[2025/11/06 13:48:46:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:48:46.35905 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:48:47.76141 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:48:57.58084 hal_platform_get_accesscontrol_value get staticroute_get_web_app.cgi failed
2025-11-06T12:48:57.58247  successfully."
2025-11-06T12:48:57.58249 [33m[2025/11/06 13:48:46:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:57.58249 [33m[2025/11/06 13:48:46:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:48:57.58250 [33m[2025/11/06 13:48:46:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:48:57.58251 [33m[2025/11/06 13:48:46:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:48:57.58251 [33m[2025/11/06 13:48:46:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:48:57.58252 [33m[2025/11/06 13:48:46:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:57.58253 [33m[2025/11/06 13:48:57:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:48:57.58253 [33m[2025/11/06 13:48:57:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:48:57.58257 [33m[2025/11/06 13:48:57:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:57.58259 [33m[2025/11/06 13:48:57:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608hal_platform_get_accesscontrol_value get Group2-staticroute_get_web_app.cgi failed
2025-11-06T12:48:57.60664 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:48:57.60665 [33m[2025/11/06 13:48:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:57.60665 [33m[2025/11/06 13:48:10:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:48:57.60666 [33m[2025/11/06 13:48:10:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:48:57.60666 [33m[2025/11/06 13:48:10:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:57.60667 [33m[2025/11/06 13:48:10:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:48:57.60667 [33m[2025/11/06 13:48:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:48:57.60668 [33m[2025/11/06 13:48:35:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:48:57.60668 [33m[2025/11/06 13:48:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:48:57.60670 [33m[2025/11/06 13:48:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:48:57.60672 [33m[2025/11/06 13:48:57:   smi_tr69.cpphal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:49:07.75802 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:49:07.80176 hal_platform_get_accesscontrol_value get lan_ipv4_status_web_app.cgi failed
2025-11-06T12:49:07.81385 hal_platform_get_accesscontrol_value get Group2-lan_ipv4_status_web_app.cgi failed
2025-11-06T12:49:08.06827 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:16.03626 hal_platform_get_accesscontrol_value get lan_ipv6_status_web_app.cgi failed
2025-11-06T12:49:16.04335 hal_platform_get_accesscontrol_value get Group2-lan_ipv6_status_web_app.cgi failed
2025-11-06T12:49:17.76287 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:49:23.11535 hal_platform_get_accesscontrol_value get tr69_status_web_app.cgi failed
2025-11-06T12:49:23.11683 \n"
2025-11-06T12:49:23.11684 [33m[2025/11/06 13:49:07:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:23.11685 [33m[2025/11/06 13:49:07:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:23.11686 [33m[2025/11/06 13:49:07:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:23.11686 [33m[2025/11/06 13:49:07:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:23.11687 [33m[2025/11/06 13:49:16:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:23.11687 [33m[2025/11/06 13:49:16:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:23.11688 [33m[2025/11/06 13:49:16:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:23.11689 [33m[2025/11/06 13:49:16:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:23.11692 [33m[2025/11/06 13:49:23:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:23.11694 [33m[2025/11/06 13:49:23:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:23.12242 [33m[2025/11/06 13:49:23hal_platform_get_accesscontrol_value get Group2-tr69_status_web_app.cgi failed
2025-11-06T12:49:27.75923 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:49:32.01168 hal_platform_get_accesscontrol_value get lan_status_web_app.cgi failed
2025-11-06T12:49:32.01841 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi?wlan failed
2025-11-06T12:49:32.01845 hal_platform_get_accesscontrol_value get Default Group2-lan_status_web_app.cgi?wlan failed
2025-11-06T12:49:32.02035 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi failed
2025-11-06T12:49:32.02274 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:32.04374 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:32.04692 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:32.04996 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:32.05302 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:32.29232 sh: /usr/sbin/ip: not found
2025-11-06T12:49:37.75664 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:49:39.88684 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:49:39.91931 hal_platform_get_accesscontrol_value get nat_glb_status_web_app.cgi failed
2025-11-06T12:49:39.92602 hal_platform_get_accesscontrol_value get Group2-nat_glb_status_web_app.cgi?v=vhost failed
2025-11-06T12:49:39.92880 [debug] CFGMQTT Mod cb, oid = 187
2025-11-06T12:49:39.92880 [debug] CFGMQTT Mod cb, oid = 187
2025-11-06T12:49:39.92881 [debug] CFGMQTT Mod cb, oid = 187
2025-11-06T12:49:39.92881 [debug] CFGMQTT Mod cb, oid = 399
2025-11-06T12:49:39.92882 [debug] CFGMQTT Mod cb, oid = 102
2025-11-06T12:49:39.92882 [debug] CFGMQTT Mod cb, oid = 399
2025-11-06T12:49:39.92882 [debug] CFGMQTT Mod cb, oid = 399
2025-11-06T12:49:39.92883 [debug] CFGMQTT Mod cb, oid = 399
2025-11-06T12:49:39.92883 [debug] CFGMQTT Mod cb, oid = 399
2025-11-06T12:49:39.92884 [debug] CFGMQTT Mod cb, oid = 187
2025-11-06T12:49:39.92884 [debug] CFGMQTT Mod cb, oid = 187
2025-11-06T12:49:39.92885 [debug] CFGMQTT Mod cb, oid = 187
2025-11-06T12:49:39.92890 [debug] CFGMQTT Mod cb, oid = 399
2025-11-06T12:49:39.92891 [info] CFGMQTT handle_informEvent_topic_message: /Device/Controller/State/ACSConnection.
2025-11-06T12:49:39.92892 [33m[2025/11/06 13:49:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:49:39.92892 [33m[2025/11/06 13:49:39:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:49:39.92894 [33m[2025/11/06 13:49:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:39.92896 [33m[2025/11/06 13:49:39:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get nat_glb_status_web_app.cgi failed
2025-11-06T12:49:43.85757 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:43.85759 [33m[2025/11/06 13:49:23:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:43.85759 [33m[2025/11/06 13:49:32:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:43.85760 [33m[2025/11/06 13:49:32:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:43.85760 [33m[2025/11/06 13:49:32:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:43.85761 [33m[2025/11/06 13:49:32:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:43.85762 [33m[2025/11/06 13:49:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:43.85762 [33m[2025/11/06 13:49:39:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:43.85763 [33m[2025/11/06 13:49:39:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:43.85766 [33m[2025/11/06 13:49:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:43.85768 [33m[2025/11/06 13:49:43:   smi_tr69.cpphal_platform_get_accesscontrol_value get Group2-nat_glb_status_web_app.cgi?v=thost failed
2025-11-06T12:49:47.36082 hal_platform_get_accesscontrol_value get command_no_refresh_web_app.cgi failed
2025-11-06T12:49:47.36756 hal_platform_get_accesscontrol_value get Group2-command_no_refresh_web_app.cgi?gettime failed
2025-11-06T12:49:47.36823 hal_platform_get_accesscontrol_value get sntp_status_web_app.cgi failed
2025-11-06T12:49:47.37115 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:47.37299 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:47.37391 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:49:47.37393 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:49:47.37767 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:47.38404 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:49:47.38832 :  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:47.38833 [33m[2025/11/06 13:49:43:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:47.38834 [33m[2025/11/06 13:49:43:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:47.38834 [33m[2025/11/06 13:49:43:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:47.38835 [33m[2025/11/06 13:49:47:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:47.38835 [33m[2025/11/06 13:49:47:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:47.38836 [33m[2025/11/06 13:49:47:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:47.38836 [33m[2025/11/06 13:49:47:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:47.38836 [33m[2025/11/06 13:49:47:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:47.38838 [33m[2025/11/06 13:49:47:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:47.38840 [33m[2025/11/06 13:49:47:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:47.39424 hal_platform_get_accesscontrol_value get Group2-sntp_status_web_app.cgi failed
2025-11-06T12:49:48.36010 hal_platform_get_accesscontrol_value get command_no_refresh_web_app.cgi failed
2025-11-06T12:49:48.36729 hal_platform_get_accesscontrol_value get Group2-command_no_refresh_web_app.cgi?gettime failed
2025-11-06T12:49:48.37025 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:48.37194 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:48.37283 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:49:48.37285 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:49:48.37686 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:48.38485 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:49:49.36058 hal_platform_get_accesscontrol_value get command_no_refresh_web_app.cgi failed
2025-11-06T12:49:49.36162 [33m[2025/11/06 13:49:47:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:49.36163 [33m[2025/11/06 13:49:47:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:49.36163 [33m[2025/11/06 13:49:47:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:49.36164 [33m[2025/11/06 13:49:47:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:49.36164 [33m[2025/11/06 13:49:47:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:49.36165 [33m[2025/11/06 13:49:48:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:49.36165 [33m[2025/11/06 13:49:48:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:49.36166 [33m[2025/11/06 13:49:48:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:49.36168 [33m[2025/11/06 13:49:48:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:49.36171 [33m[2025/11/06 13:49:49:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:49.36776 hal_platform_get_accesscontrol_value get Group2-command_no_refresh_web_app.cgi?gettime failed
2025-11-06T12:49:49.36913 :   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:49.36914 [33m[2025/11/06 13:49:47:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:49:49.36914 [33m[2025/11/06 13:49:47:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:49:49.36915 [33m[2025/11/06 13:49:47:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:49:49.36916 [33m[2025/11/06 13:49:47:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:49.36916 [33m[2025/11/06 13:49:48:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:49:49.36917 [33m[2025/11/06 13:49:48:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:49:49.36917 [33m[2025/11/06 13:49:48:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:49:49.36918 [33m[2025/11/06 13:49:48:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:49.36925 [33m[2025/11/06 13:49:49:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:49:49.36928 [33m[2025/11/06 13:49:49:   smi_util.cpp:  29][0m INFO: "Create thread = hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:49.37301 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:49.37385 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:49:49.37387 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:49:49.37760 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:49.38330 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:49:49.93129 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:49:50.36312 hal_platform_get_accesscontrol_value get command_no_refresh_web_app.cgi failed
2025-11-06T12:49:50.36995 hal_platform_get_accesscontrol_value get Group2-command_no_refresh_web_app.cgi?gettime failed
2025-11-06T12:49:50.37310 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:50.37479 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:50.37564 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:49:50.37566 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:49:50.37925 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:49:50.38553 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:49:50.65585 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:49:50.67961 hal_platform_get_accesscontrol_value get access_control_status_web_app.cgi failed
2025-11-06T12:49:50.68110 [33m[2025/11/06 13:49:49:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:50.68111 [33m[2025/11/06 13:49:49:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:50.68111 [33m[2025/11/06 13:49:49:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:50.68112 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:50.68112 [33m[2025/11/06 13:49:50:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:50.68113 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:49:50.68113 [33m[2025/11/06 13:49:50:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:50.68114 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:49:50.68114 [33m[2025/11/06 13:49:50:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:49:50.68117 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608hal_platform_get_accesscontrol_value get Group2-access_control_status_web_app.cgi failed
2025-11-06T12:49:50.70657 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.70659 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.70659 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:49:50.70671 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.70672 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.70673 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:49:50.72797 547853470368\n"
2025-11-06T12:49:50.72798 [33m[2025/11/06 13:49:43:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:49:50.72799 [33m[2025/11/06 13:49:43:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:49:50.72799 [33m[2025/11/06 13:49:43:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:50.72800 [33m[2025/11/06 13:49:43:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:49:50.72801 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:49:50.72802 [33m[2025/11/06 13:49:50:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:49:50.72802 [33m[2025/11/06 13:49:50:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:49:50.72803 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:49:50.72805 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:49:50.72808 [33m[2025/11/06 13:49:50:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:49:50.73025 [33m[2025/11/06 13:49:50hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.73028 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.73028 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:49:50.73044 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.73047 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.73048 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:49:50.75012 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.75013 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.75017 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:49:50.75028 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.75030 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:49:50.75031 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:50:00.68670 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:50:07.06554 hal_platform_get_accesscontrol_value get firewall_status_web_app.cgi failed
2025-11-06T12:50:07.07211 hal_platform_get_accesscontrol_value get Group2-firewall_status_web_app.cgi?fire failed
2025-11-06T12:50:07.07212 hal_platform_get_accesscontrol_value get Default Group2-firewall_status_web_app.cgi?fire failed
2025-11-06T12:50:07.07420 hal_platform_get_accesscontrol_value get Group2-firewall_status_web_app.cgi failed
2025-11-06T12:50:07.07591 :   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:07.07592 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:07.07592 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:07.07593 [33m[2025/11/06 13:49:50:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:07.07594 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:07.07594 [33m[2025/11/06 13:49:50:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:07.07595 [33m[2025/11/06 13:50:07:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:07.07595 [33m[2025/11/06 13:50:07:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:07.07596 [33m[2025/11/06 13:50:07:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:07.07597 [33m[2025/11/06 13:50:07:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:07.07600 [33m[2025/11/06 13:50:07:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:07.11152 [33m[2025/11/06 13:50:07:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:07.11153 [33m[2025/11/06 13:50:07:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:07.11154 [33m[2025/11/06 13:50:07:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:07.11155 [33m[2025/11/06 13:50:07:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:07.11156 [33m[2025/11/06 13:50:07:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:07.11156 [33m[2025/11/06 13:50:07:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:07.11157 [33m[2025/11/06 13:50:07:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:07.11158 [33m[2025/11/06 13:50:07:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:07.11160 [33m[2025/11/06 13:50:07:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:07.11163 [33m[2025/11/06 13:50:07:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:10.68760 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:50:13.19970 hal_platform_get_accesscontrol_value get firewall_web_app.cgi failed
2025-11-06T12:50:13.20595 hal_platform_get_accesscontrol_value get Group2-firewall_web_app.cgi?fire failed
2025-11-06T12:50:13.20596 hal_platform_get_accesscontrol_value get Default Group2-firewall_web_app.cgi?fire failed
2025-11-06T12:50:13.20832 hal_platform_get_accesscontrol_value get Group2-firewall_web_app.cgi failed
2025-11-06T12:50:13.21764 547853470368\n"
2025-11-06T12:50:13.21765 [33m[2025/11/06 13:50:07:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:13.21766 [33m[2025/11/06 13:50:13:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:13.21766 [33m[2025/11/06 13:50:13:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:13.21767 [33m[2025/11/06 13:50:13:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:13.21767 [33m[2025/11/06 13:50:13:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:13.21768 [33m[2025/11/06 13:50:13:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:13.21768 [33m[2025/11/06 13:50:13:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:13.21769 [33m[2025/11/06 13:50:13:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:13.21770 [33m[2025/11/06 13:50:13:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:13.21771 [33m[2025/11/06 13:50:13:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:13.21773 [33m[2025/11/06 13:50:13:   smi_util.cpphal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:50:13.22032 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:50:13.22035 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:50:13.22048 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:50:13.22049 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:50:13.22050 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:50:13.89868 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:50:13.89870 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:50:13.89874 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:50:13.89885 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:50:13.89885 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:50:13.89887 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:50:14.05000 iptables: No chain/target/match by that name.
2025-11-06T12:50:14.05239 ip6tables: No chain/target/match by that name.
2025-11-06T12:50:14.05620 iptables: No chain/target/match by that name.
2025-11-06T12:50:14.05923 ip6tables: No chain/target/match by that name.
2025-11-06T12:50:14.10818 :  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:14.10819 [33m[2025/11/06 13:50:13:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:14.10820 [33m[2025/11/06 13:50:13:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:14.10821 [33m[2025/11/06 13:50:13:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:14.10821 [33m[2025/11/06 13:50:13:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:14.10822 [33m[2025/11/06 13:50:13:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:14.10823 [33m[2025/11/06 13:50:13:   smi_tr69.cpp: 344][0m INFO: "Receive set message"
2025-11-06T12:50:14.10823 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:14.10824 [33m[2025/11/06 13:50:14:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:14.10828 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:14.10830 [33m[2025/11/06 13:50:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:14.11309 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:14.11310 [33m[2025/11/06 13:50:14:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:14.11311 [33m[2025/11/06 13:50:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:14.11312 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:14.11312 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:50:14.11313 [33m[2025/11/06 13:50:14:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:14.11314 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:14.11314 [33m[2025/11/06 13:50:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:14.11316 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:14.11319 [33m[2025/11/06 13:50:14:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368hal_platform_get_accesscontrol_value get firewall_status_web_app.cgi failed
2025-11-06T12:50:14.17464 \n"
2025-11-06T12:50:14.17465 [33m[2025/11/06 13:49:50:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:14.17466 [33m[2025/11/06 13:50:07:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:50:14.17466 [33m[2025/11/06 13:50:07:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:50:14.17467 [33m[2025/11/06 13:50:07:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:14.17467 [33m[2025/11/06 13:50:07:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:50:14.17468 [33m[2025/11/06 13:50:13:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:50:14.17468 [33m[2025/11/06 13:50:13:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:50:14.17469 [33m[2025/11/06 13:50:13:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:50:14.17471 [33m[2025/11/06 13:50:13:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:14.17471 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:50:14.17473 [33m[2025/11/06 13:50:14:   smi_util.cpp:  hal_platform_get_accesscontrol_value get Group2-firewall_status_web_app.cgi?fire failed
2025-11-06T12:50:14.18040 hal_platform_get_accesscontrol_value get Default Group2-firewall_status_web_app.cgi?fire failed
2025-11-06T12:50:14.18224 hal_platform_get_accesscontrol_value get Group2-firewall_status_web_app.cgi failed
2025-11-06T12:50:14.18402  successfully."
2025-11-06T12:50:14.18403 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:14.18404 [33m[2025/11/06 13:50:14:   smi_tr69.cpp: 344][0m INFO: "Receive set message"
2025-11-06T12:50:14.18404 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:14.18405 [33m[2025/11/06 13:50:14:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:14.18405 [33m[2025/11/06 13:50:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:14.18406 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:14.18406 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:14.18407 [33m[2025/11/06 13:50:14:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:14.18409 [33m[2025/11/06 13:50:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:14.18411 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:20.69202 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:50:20.96048 13:50:20 Warn: ignored an event of type "Attrib"
2025-11-06T12:50:20.97778 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T12:50:20.98633 13:50:20 Warn: ignored an event of type "Attrib"
2025-11-06T12:50:20.98696 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T12:50:20.99004 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T12:50:20.99943 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T12:50:22.70620 hal_platform_get_accesscontrol_value get ipfilter_status_web_app.cgi failed
2025-11-06T12:50:22.71484 hal_platform_get_accesscontrol_value get Group2-ipfilter_status_web_app.cgi failed
2025-11-06T12:50:22.71588 \n"
2025-11-06T12:50:22.71589 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:22.71589 [33m[2025/11/06 13:50:14:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:22.71590 [33m[2025/11/06 13:50:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:22.71590 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:22.71591 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:22.71591 [33m[2025/11/06 13:50:14:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:22.71592 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:22.71592 [33m[2025/11/06 13:50:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:22.71594 [33m[2025/11/06 13:50:22:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:22.71596 [33m[2025/11/06 13:50:22:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:22.73604 [33m[2025/11/06 13:50:22:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:22.73605 [33m[2025/11/06 13:50:22:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:22.73605 [33m[2025/11/06 13:50:22:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:22.73610 [33m[2025/11/06 13:50:22:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:22.73611 [33m[2025/11/06 13:50:22:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:22.73611 [33m[2025/11/06 13:50:22:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:22.73612 [33m[2025/11/06 13:50:22:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:50:22.73612 [33m[2025/11/06 13:50:22:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:50:22.73613 [33m[2025/11/06 13:50:22:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:50:22.73617 [33m[2025/11/06 13:50:22:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:29.00265 [33m[2025/11/06 13:50:22:   smi_tr69.cpphal_platform_get_accesscontrol_value get nat_glb_status_web_app.cgi failed
2025-11-06T12:50:29.00412 29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:50:29.00413 [33m[2025/11/06 13:50:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:29.00413 [33m[2025/11/06 13:50:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:50:29.00414 [33m[2025/11/06 13:50:22:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:50:29.00414 [33m[2025/11/06 13:50:22:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:50:29.00415 [33m[2025/11/06 13:50:22:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:50:29.00415 [33m[2025/11/06 13:50:22:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:29.00416 [33m[2025/11/06 13:50:29:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:50:29.00416 [33m[2025/11/06 13:50:29:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:50:29.00418 [33m[2025/11/06 13:50:29:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:29.00420 [33m[2025/11/06 13:50:29:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get Group2-nat_glb_status_web_app.cgi?v=alg failed
2025-11-06T12:50:30.68618 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:50:39.11862 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:50:39.14401 hal_platform_get_accesscontrol_value get log_status_web_app.cgi failed
2025-11-06T12:50:39.15083 hal_platform_get_accesscontrol_value get Group2-log_status_web_app.cgi?info failed
2025-11-06T12:50:39.15088 hal_platform_get_accesscontrol_value get Default Group2-log_status_web_app.cgi?info failed
2025-11-06T12:50:39.15285 hal_platform_get_accesscontrol_value get Group2-log_status_web_app.cgi failed
2025-11-06T12:50:39.15424 548654336672 successfully."
2025-11-06T12:50:39.15425 [33m[2025/11/06 13:49:49:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:39.15426 [33m[2025/11/06 13:49:49:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:50:39.15426 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:50:39.15427 [33m[2025/11/06 13:49:50:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:50:39.15427 [33m[2025/11/06 13:49:50:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:50:39.15428 [33m[2025/11/06 13:49:50:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:39.15429 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:50:39.15429 [33m[2025/11/06 13:50:39:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:50:39.15431 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:50:39.15433 [33m[2025/11/06 13:50:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:39.15604 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.15789 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.15887 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:50:39.15889 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:50:39.16256 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.16878 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:50:39.17396 [33m[2025/11/06 13:32:43:   smi_util.cpp:  29][0m INFO: "Create thread = 547857439392 successfully."
2025-11-06T12:50:39.17397 [33m[2025/11/06 13:32:43:   smi_tr69.cpp: 505][0m INFO: "Create listenThread thread successfully, threadID=547857439392"
2025-11-06T12:50:39.17397 [33m[2025/11/06 13:32:43:   smi_tr69.cpp: 551][0m INFO: "Register all OID Callback success by App: 'DiagMgr_10788_691_Socket', start loop\n"
2025-11-06T12:50:39.17398 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:50:39.17399 [33m[2025/11/06 13:50:39:   smi_util.cpp:  29][0m INFO: "Create thread = 547857296032 successfully."
2025-11-06T12:50:39.17400 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547857296032\n"
2025-11-06T12:50:39.17403 [33m[2025/11/06 13:50:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:39.17779 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.17990 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.18097 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:50:39.18100 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:50:39.18475 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.19108 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:50:39.23880 hal_platform_get_accesscontrol_value get log_status_web_app.cgi failed
2025-11-06T12:50:39.24632 hal_platform_get_accesscontrol_value get Group2-log_status_web_app.cgi?vlog_glb failed
2025-11-06T12:50:39.24636 hal_platform_get_accesscontrol_value get Default Group2-log_status_web_app.cgi?vlog_glb failed
2025-11-06T12:50:39.24842 hal_platform_get_accesscontrol_value get Group2-log_status_web_app.cgi failed
2025-11-06T12:50:39.25148 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.25309 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.25394 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:50:39.25396 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:50:39.25797 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.26501 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:50:39.26993 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:50:39.26994 [33m[2025/11/06 13:50:39:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:50:39.26995 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:50:39.26995 [33m[2025/11/06 13:50:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:39.26996 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:50:39.26996 [33m[2025/11/06 13:50:39:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:50:39.26997 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:50:39.26997 [33m[2025/11/06 13:50:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:50:39.26998 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:50:39.27000 [33m[2025/11/06 13:50:39:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:50:39.27002 [33m[2025/11/06 13:50:39hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.27416 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.27526 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:50:39.27530 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:50:39.27978 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:50:39.28694 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:50:49.16775 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:50:52.11734 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T12:50:52.12405 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T12:50:59.17235 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:51:07.83885 rai0
2025-11-06T12:51:07.83886 
2025-11-06T12:51:07.83886  wrq.ifr_name = rai0
2025-11-06T12:51:07.83887 
2025-11-06T12:51:07.83887  wrq.ifr_name = rai4
2025-11-06T12:51:07.83888 
2025-11-06T12:51:07.83888  wrq.ifr_name = rai0
2025-11-06T12:51:07.83889 
2025-11-06T12:51:07.83889  wrq.ifr_name = rai0
2025-11-06T12:51:07.83889 
2025-11-06T12:51:07.83890  wrq.ifr_name = rai4
2025-11-06T12:51:07.83890 
2025-11-06T12:51:07.83891  wrq.ifr_name = rai0
2025-11-06T12:51:07.83891 
2025-11-06T12:51:07.83891  wrq.ifr_name = rai0
2025-11-06T12:51:07.83892 
2025-11-06T12:51:07.83892  wrq.ifr_name = rai4
2025-11-06T12:51:07.83893 
2025-11-06T12:51:07.83893  wrq.ifr_name = rai0
2025-11-06T12:51:07.83894 
2025-11-06T12:51:07.83894  wrq.ifr_name = rai0
2025-11-06T12:51:07.83894 
2025-11-06T12:51:07.83895  wrq.ifr_name = rai4
2025-11-06T12:51:07.83895 
2025-11-06T12:51:07.83896  wrq.ifr_name = rai0
2025-11-06T12:51:07.83896 
2025-11-06T12:51:07.83896  wrq.ifr_name = rai0
2025-11-06T12:51:07.83897 
2025-11-06T12:51:07.83897  wrq.ifr_name = rai4
2025-11-06T12:51:07.83899 
2025-11-06T12:51:07.83899  wrq.ifr_name = rai4
2025-11-06T12:51:07.83900 
2025-11-06T12:51:07.83900  wrq.ifr_name = rai0
2025-11-06T12:51:07.83900 
2025-11-06T12:51:07.83901  wrq.ifr_name = rai0
2025-11-06T12:51:07.83901 
2025-11-06T12:51:07.83902  wrq.ifr_name = rai4
2025-11-06T12:51:07.83902 
2025-11-06T12:51:07.83903  wrq.ifr_name = rai0
2025-11-06T12:51:07.83903 
2025-11-06T12:51:07.83903  wrq.ifr_name = rai0
2025-11-06T12:51:07.83904 
2025-11-06T12:51:07.83904  wrq.ifr_name = rai4
2025-11-06T12:51:07.83905 
2025-11-06T12:51:07.83905  wrq.ifr_name = rai0
2025-11-06T12:51:07.83905 
2025-11-06T12:51:07.83906  wrq.ifr_name = rai0
2025-11-06T12:51:07.83906 
2025-11-06T12:51:07.83907  wrq.ifr_name = rai4
2025-11-06T12:51:07.83907 
2025-11-06T12:51:07.83907  wrq.ifr_name = rai0
2025-11-06T12:51:07.83908 
2025-11-06T12:51:07.83908  wrq.ifr_name = rai0
2025-11-06T12:51:07.83909 
2025-11-06T12:51:07.83909  wrq.ifr_name = rai4
2025-11-06T12:51:07.83909 
2025-11-06T12:51:07.83910  wrq.ifr_name = rai0
2025-11-06T12:51:07.83911 
2025-11-06T12:51:07.83911  wrq.ifr_name = rai0
2025-11-06T12:51:07.83911 
2025-11-06T12:51:07.83912  wrq.ifr_name = rai4
2025-11-06T12:51:07.83912 
2025-11-06T12:51:07.83913  wrq.ifr_name = rai0
2025-11-06T12:51:07.83913 
2025-11-06T12:51:07.83913  wrq.ifr_name = rai0
2025-11-06T12:51:07.83914 
2025-11-06T12:51:07.83914  wrq.ifr_name = rai4
2025-11-06T12:51:07.83915 
2025-11-06T12:51:07.83915  wrq.ifr_name = rai0
2025-11-06T12:51:07.83916 
2025-11-06T12:51:07.83916  wrq.ifr_name = rai0
2025-11-06T12:51:07.83916 
2025-11-06T12:51:07.83917  wrq.ifr_name = rai4
2025-11-06T12:51:07.83917 
2025-11-06T12:51:07.83918  wrq.ifr_name = rai0
2025-11-06T12:51:07.83918 
2025-11-06T12:51:07.83918  wrq.ifr_name = rai0
2025-11-06T12:51:07.83919 
2025-11-06T12:51:07.83919  wrq.ifr_name = rai4
2025-11-06T12:51:07.83920 
2025-11-06T12:51:07.83920  wrq.ifr_name = rai0
2025-11-06T12:51:07.83920 
2025-11-06T12:51:07.83921  wrq.ifr_name = rai0
2025-11-06T12:51:07.83921 
2025-11-06T12:51:07.83922  wrq.ifr_name = rai4
2025-11-06T12:51:07.83922 
2025-11-06T12:51:07.83923  wrq.ifr_name = rai0
2025-11-06T12:51:07.83923 
2025-11-06T12:51:07.83924  wrq.ifr_name = rai0
2025-11-06T12:51:07.83924 
2025-11-06T12:51:07.83924  wrq.ifr_name = rai4
2025-11-06T12:51:07.83925 
2025-11-06T12:51:07.83927  wrq.ifr_name = rai0
2025-11-06T12:51:07.83927 
2025-11-06T12:51:09.17277  wrq.ifr_name = hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:51:19.16427 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:51:29.16638 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:51:39.17166 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:51:49.17308 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:51:59.17365 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:52:09.17159 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:52:19.16646 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:52:29.16573 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:52:31.11325 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T12:52:31.11326 
2025-11-06T12:52:31.11327 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T12:52:31.11420 1762433551: Socket error on client mosq-QrWYabBWaUE3w81GDb, disconnecting.
2025-11-06T12:52:31.15127 1762433551: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:52:31.15132 1762433551: New client connected from 127.0.0.1 as mosq-2mH23nnCmN1BR2NcFf (p2, c1, k60).
2025-11-06T12:52:34.11358 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T12:52:34.11361 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T12:52:39.17309 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:52:49.16590 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:52:59.17307 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:53:09.17683 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:53:10.53737 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:53:10.53895 548617640608\n"
2025-11-06T12:53:10.53896 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:10.53897 [33m[2025/11/06 13:50:39:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:10.53897 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:10.53898 [33m[2025/11/06 13:50:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:10.53898 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:10.53899 [33m[2025/11/06 13:50:39:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:10.53899 [33m[2025/11/06 13:50:39:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:10.53900 [33m[2025/11/06 13:50:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:10.53901 [33m[2025/11/06 13:53:10:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:10.53903 [33m[2025/11/06 13:53:10:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:10.54601 [33m[2025/11/06 13:53:10hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:53:10.55250 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:53:10.55887 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:53:10.61957 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:53:10.62608 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:53:19.16508 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:53:21.55784 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:53:21.55887 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:21.55888 [33m[2025/11/06 13:53:10:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:21.55889 [33m[2025/11/06 13:53:10:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:21.55889 [33m[2025/11/06 13:53:10:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:21.55890 [33m[2025/11/06 13:53:10:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:21.55891 [33m[2025/11/06 13:53:10:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:21.55891 [33m[2025/11/06 13:53:10:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:21.55892 [33m[2025/11/06 13:53:10:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:21.55892 [33m[2025/11/06 13:53:10:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:21.55894 [33m[2025/11/06 13:53:10:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:21.55897 [33m[2025/11/06 13:53:21:   smi_tr69.cpphal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:53:21.66013 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:53:21.66014 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:53:21.66015 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:53:21.66026 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:53:21.66029 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:53:21.66029 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:53:22.64023 [2025-11-06 12:53:22.640] [error] Configuration - Cannot retrieve configuration document (403)
2025-11-06T12:53:22.64102 [2025-11-06 12:53:22.640] [error] ConfigurationError - Could not retrieve or read configuration (Configuration)
2025-11-06T12:53:22.64127 {"type":"log","timestamp":"2025-11-06T12:53:22Z","message":"Configuration - Could not retrieve or read configuration (ConfigurationError)","level":"error"}
2025-11-06T12:53:22.66557 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:53:22.66565 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:53:22.66571 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:53:22.66596 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:53:22.66601 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:53:22.66609 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:53:23.62603 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:53:23.63312 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:53:23.68689 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:53:23.68833 :  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:23.68835 [33m[2025/11/06 13:53:21:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:23.68835 [33m[2025/11/06 13:53:21:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:23.68836 [33m[2025/11/06 13:53:21:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:23.68836 [33m[2025/11/06 13:53:23:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:23.68837 [33m[2025/11/06 13:53:23:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:23.68837 [33m[2025/11/06 13:53:23:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:23.68838 [33m[2025/11/06 13:53:23:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:23.68839 [33m[2025/11/06 13:53:23:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:23.68842 [33m[2025/11/06 13:53:23:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:23.68844 [33m[2025/11/06 13:53:23:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:53:29.16370 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:53:31.31097 13:53:31 Warn: ignored an event of type "Attrib"
2025-11-06T12:53:31.32185 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T12:53:31.33026 13:53:31 Warn: ignored an event of type "Attrib"
2025-11-06T12:53:31.33091 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T12:53:31.34960 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T12:53:31.35959 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T12:53:31.45342 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:53:31.50695 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:53:31.50942 hal_platform_get_accesscontrol_value get traffic_control_status_web_app.cgi failed
2025-11-06T12:53:31.51140 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:53:31.51429 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:53:31.51474 hal_platform_get_accesscontrol_value get bluetooth_status_web_app.cgi failed
2025-11-06T12:53:31.51600 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:53:31.51936 548617640608\n"
2025-11-06T12:53:31.51937 [33m[2025/11/06 13:53:23:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:31.51937 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:31.51938 [33m[2025/11/06 13:53:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:31.51939 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:31.51939 [33m[2025/11/06 13:53:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:31.51939 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:31.51940 [33m[2025/11/06 13:53:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T12:53:31.51940 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617497248\n"
2025-11-06T12:53:31.51943 [33m[2025/11/06 13:53:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:31.51943 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:31.51945 [33m[2025/11/06 13:53:31:   smi_util.cpphal_platform_get_accesscontrol_value get Group2-traffic_control_status_web_app.cgi failed
2025-11-06T12:53:31.52692 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:53:31.52914 hal_platform_get_accesscontrol_value get led_management_status_web_app.cgi failed
2025-11-06T12:53:31.52915 :  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:31.52915 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:31.52916 [33m[2025/11/06 13:53:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:31.52916 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:31.52917 [33m[2025/11/06 13:53:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T12:53:31.52917 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617497248\n"
2025-11-06T12:53:31.52918 [33m[2025/11/06 13:53:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:31.52918 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:31.52922 [33m[2025/11/06 13:53:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:31.52924 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:31.53290 [33m[2025/11/06 13:53:31:   hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:31.53291 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:31.53292 hal_platform_get_accesscontrol_value get Group2-bluetooth_status_web_app.cgi failed
2025-11-06T12:53:31.53292 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:53:31.53293 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:53:31.53626 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:31.53943 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:53:31.54953 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:53:31.56259 hal_platform_get_accesscontrol_value get Group2-led_management_status_web_app.cgi failed
2025-11-06T12:53:31.56714 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:31.56772 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:53:31.56773 [33m[2025/11/06 13:50:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:31.56774 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:53:31.56774 [33m[2025/11/06 13:53:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:53:31.56775 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:53:31.56775 [33m[2025/11/06 13:53:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:31.56776 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:53:31.56776 [33m[2025/11/06 13:53:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:53:31.56776 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:53:31.56778 [33m[2025/11/06 13:53:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:31.56780 [33m[2025/11/06 13:53:31:   smi_tr69.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:31.57184 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:31.57185 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:53:31.57280 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:53:31.57282 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:53:31.57981 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:31.58725 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:53:31.59737 :  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:31.59738 [33m[2025/11/06 13:48:57:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:53:31.59738 [33m[2025/11/06 13:48:57:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:53:31.59739 [33m[2025/11/06 13:48:57:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:31.59739 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:31.59740 [33m[2025/11/06 13:53:31:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:53:31.59740 [33m[2025/11/06 13:53:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:31.59741 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:53:31.59741 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:31.59745 [33m[2025/11/06 13:53:31:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:53:31.59747 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:53:37.90684 rai0
2025-11-06T12:53:37.90685 
2025-11-06T12:53:37.90686  wrq.ifr_name = rai4
2025-11-06T12:53:37.90686 
2025-11-06T12:53:37.90687  wrq.ifr_name = rai0
2025-11-06T12:53:37.90687 
2025-11-06T12:53:37.90687  wrq.ifr_name = rai0
2025-11-06T12:53:37.90688 
2025-11-06T12:53:37.90688  wrq.ifr_name = rai4
2025-11-06T12:53:37.90689 
2025-11-06T12:53:37.90689  wrq.ifr_name = rai0
2025-11-06T12:53:37.90689 
2025-11-06T12:53:37.90690  wrq.ifr_name = rai0
2025-11-06T12:53:37.90690 
2025-11-06T12:53:37.90691  wrq.ifr_name = rai4
2025-11-06T12:53:37.90691 
2025-11-06T12:53:37.90692  wrq.ifr_name = rai0
2025-11-06T12:53:37.90692 
2025-11-06T12:53:37.90692  wrq.ifr_name = rai0
2025-11-06T12:53:37.90693 
2025-11-06T12:53:37.90693  wrq.ifr_name = rai4
2025-11-06T12:53:37.90694 
2025-11-06T12:53:37.90694  wrq.ifr_name = rai0
2025-11-06T12:53:37.90694 
2025-11-06T12:53:37.90695  wrq.ifr_name = rai0
2025-11-06T12:53:37.90695 
2025-11-06T12:53:37.90696  wrq.ifr_name = rai4
2025-11-06T12:53:37.90696 
2025-11-06T12:53:37.90696  wrq.ifr_name = rai0
2025-11-06T12:53:37.90698 
2025-11-06T12:53:37.90698  wrq.ifr_name = rai0
2025-11-06T12:53:37.90699 
2025-11-06T12:53:37.90699  wrq.ifr_name = rai4
2025-11-06T12:53:37.90700 
2025-11-06T12:53:37.90700  wrq.ifr_name = rai0
2025-11-06T12:53:37.90700 
2025-11-06T12:53:37.90701  wrq.ifr_name = rai0
2025-11-06T12:53:37.90701 
2025-11-06T12:53:37.90701  wrq.ifr_name = rai4
2025-11-06T12:53:37.90702 
2025-11-06T12:53:37.90702  wrq.ifr_name = rai0
2025-11-06T12:53:37.90703 
2025-11-06T12:53:37.90703  wrq.ifr_name = rai0
2025-11-06T12:53:37.90704 
2025-11-06T12:53:37.90704  wrq.ifr_name = rai4
2025-11-06T12:53:37.90704 
2025-11-06T12:53:37.90705  wrq.ifr_name = rai0
2025-11-06T12:53:37.90705 
2025-11-06T12:53:37.90706  wrq.ifr_name = rai0
2025-11-06T12:53:37.90706 
2025-11-06T12:53:37.90706  wrq.ifr_name = rai4
2025-11-06T12:53:37.90707 
2025-11-06T12:53:37.90707  wrq.ifr_name = rai0
2025-11-06T12:53:37.90708 
2025-11-06T12:53:37.90708  wrq.ifr_name = rai0
2025-11-06T12:53:37.90708 
2025-11-06T12:53:37.90709  wrq.ifr_name = rai4
2025-11-06T12:53:37.90709 
2025-11-06T12:53:37.90710  wrq.ifr_name = rai0
2025-11-06T12:53:37.90710 
2025-11-06T12:53:37.90711  wrq.ifr_name = rai0
2025-11-06T12:53:37.90711 
2025-11-06T12:53:37.90711  wrq.ifr_name = rai4
2025-11-06T12:53:37.90712 
2025-11-06T12:53:37.90712  wrq.ifr_name = rai0
2025-11-06T12:53:37.90713 
2025-11-06T12:53:37.90713  wrq.ifr_name = rai0
2025-11-06T12:53:37.90713 
2025-11-06T12:53:37.90714  wrq.ifr_name = rai4
2025-11-06T12:53:37.90714 
2025-11-06T12:53:37.90715  wrq.ifr_name = rai0
2025-11-06T12:53:37.90715 
2025-11-06T12:53:37.90715  wrq.ifr_name = rai0
2025-11-06T12:53:37.90716 
2025-11-06T12:53:37.90716  wrq.ifr_name = rai4
2025-11-06T12:53:37.90717 
2025-11-06T12:53:37.90717  wrq.ifr_name = rai0
2025-11-06T12:53:37.90717 
2025-11-06T12:53:37.90718  wrq.ifr_name = rai0
2025-11-06T12:53:37.90718 
2025-11-06T12:53:37.90719  wrq.ifr_name = rai4
2025-11-06T12:53:37.90719 
2025-11-06T12:53:37.90719  wrq.ifr_name = rai0
2025-11-06T12:53:37.90720 
2025-11-06T12:53:37.90720  wrq.ifr_name = rai0
2025-11-06T12:53:37.90722 
2025-11-06T12:53:37.90723  wrq.ifr_name = rai4
2025-11-06T12:53:37.90723 
2025-11-06T12:53:37.90724  wrq.ifr_name = rai0
2025-11-06T12:53:37.90724 
2025-11-06T12:53:37.90724  wrq.ifr_name = rai0
2025-11-06T12:53:37.90725 
2025-11-06T12:53:37.90727  wrq.ifr_name = rai4
2025-11-06T12:53:37.90727 
2025-11-06T12:53:38.65024  wrq.ifr_name = hal_platform_get_accesscontrol_value get device_name_status_web_app.cgi failed
2025-11-06T12:53:38.65151 smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:38.65152 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:38.65153 [33m[2025/11/06 13:53:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:38.65153 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:38.65154 [33m[2025/11/06 13:53:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:38.65154 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:38.65155 [33m[2025/11/06 13:53:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:38.65155 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:38.65156 [33m[2025/11/06 13:53:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:38.65157 [33m[2025/11/06 13:53:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:38.65159 [33m[2025/11/06 13:53:38:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608hal_platform_get_accesscontrol_value get Group2-device_name_status_web_app.cgi failed
2025-11-06T12:53:41.50021 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:53:49.51879 hal_platform_get_accesscontrol_value get led_management_status_web_app.cgi failed
2025-11-06T12:53:49.52556 hal_platform_get_accesscontrol_value get Group2-led_management_status_web_app.cgi failed
2025-11-06T12:53:49.52727 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:49.53101 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:49.53271 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:49.53360 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:53:49.53361 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:53:49.53750 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:49.54528 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:53:51.49640 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:53:57.82496 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:53:57.83455 hal_platform_get_accesscontrol_value get lan_status_web_app.cgi failed
2025-11-06T12:53:57.83854  successfully."
2025-11-06T12:53:57.83855 [33m[2025/11/06 13:53:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:57.83855 [33m[2025/11/06 13:53:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:57.83856 [33m[2025/11/06 13:53:49:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:57.83856 [33m[2025/11/06 13:53:49:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:57.83857 [33m[2025/11/06 13:53:49:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:57.83857 [33m[2025/11/06 13:53:49:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:57.83858 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:57.83858 [33m[2025/11/06 13:53:57:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:57.83861 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:57.83864 [33m[2025/11/06 13:53:57:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:57.84094 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:53:57.84248 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi?lan failed
2025-11-06T12:53:57.84249 hal_platform_get_accesscontrol_value get Default Group2-lan_status_web_app.cgi?lan failed
2025-11-06T12:53:57.84440 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi failed
2025-11-06T12:53:57.84513 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:57.84732 hal_platform_get_accesscontrol_value get status_get_web_app.cgi failed
2025-11-06T12:53:57.85107 hal_platform_get_accesscontrol_value get volte_info_status_web_app.cgi failed
2025-11-06T12:53:57.85524 hal_platform_get_accesscontrol_value get fastmile_statistics_status_web_app.cgi failed
2025-11-06T12:53:57.85650 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:53:57.87086 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:57.87336 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:57.87403 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:57.87404 [33m[2025/11/06 13:53:57:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T12:53:57.87404 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617497248\n"
2025-11-06T12:53:57.87405 [33m[2025/11/06 13:53:57:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:57.87405 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:57.87406 [33m[2025/11/06 13:53:57:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:57.87406 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:53:57.87407 [33m[2025/11/06 13:53:57:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:57.87407 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:53:57.87409 [33m[2025/11/06 13:53:57:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:53:57.87411 [33m[2025/11/06 13:53:57hal_platform_get_accesscontrol_value get Group2-status_get_web_app.cgi failed
2025-11-06T12:53:57.88041 hal_platform_get_accesscontrol_value get Group2-volte_info_status_web_app.cgi failed
2025-11-06T12:53:57.88052 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:53:57.88415 hal_platform_get_accesscontrol_value get Group2-fastmile_statistics_status_web_app.cgi failed
2025-11-06T12:53:57.95727 <analyze_reply>: DbusSend error='org.freedesktop.DBus.Error.ServiceUnknown', msg='com.nokia.hb.voiceAgent'
2025-11-06T12:53:58.09032 547904019104\n"
2025-11-06T12:53:58.09033 [33m[2025/11/06 13:53:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:58.09033 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:58.09034 [33m[2025/11/06 13:53:57:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:53:58.09034 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:53:58.09035 [33m[2025/11/06 13:53:57:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:58.09035 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:58.09036 [33m[2025/11/06 13:53:57:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:53:58.09036 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:53:58.09039 [33m[2025/11/06 13:53:57:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:58.09040 [33m[2025/11/06 13:53:58:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:58.09042 [33m[2025/11/06 13:53:58:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:53:58.12857 [33m[2025/11/06 13:53:58:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:53:58.12858 [33m[2025/11/06 13:53:58:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:58.12858 [33m[2025/11/06 13:53:58:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:58.12859 [33m[2025/11/06 13:53:58:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:53:58.12859 [33m[2025/11/06 13:53:58:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:58.12860 [33m[2025/11/06 13:53:58:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:53:58.12860 [33m[2025/11/06 13:53:58:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:58.12861 [33m[2025/11/06 13:53:58:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:53:58.12862 [33m[2025/11/06 13:53:58:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:58.12864 [33m[2025/11/06 13:53:58:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=eth0
2025-11-06T12:53:58.29355 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29356 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29356 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29357 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29357 rgw_getWanStats wan_name=eth0
2025-11-06T12:53:58.29358 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29358 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29358 rgw_getWanStats wan_name=eth0
2025-11-06T12:53:58.29359 rgw_getWanStats wan_name=eth0
2025-11-06T12:53:58.29359 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29360 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29360 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29361 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29361 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29361 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29362 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29363 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29364 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29364 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29365 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29365 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29365 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29366 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29366 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29367 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29367 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29368 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29368 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29368 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29369 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29369 port_name is not eth0 or eth1!
2025-11-06T12:53:58.29371 port_name is not eth0 or eth1!
2025-11-06T12:53:58.39385 rgw_getWanStats wan_name=547904019104\n"
2025-11-06T12:53:58.39386 [33m[2025/11/06 13:53:58:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:58.39386 [33m[2025/11/06 13:53:58:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:53:58.39387 [33m[2025/11/06 13:53:58:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:53:58.39387 [33m[2025/11/06 13:53:58:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:58.39388 [33m[2025/11/06 13:53:58:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:58.39388 [33m[2025/11/06 13:53:58:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:53:58.39389 [33m[2025/11/06 13:53:58:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:53:58.39389 [33m[2025/11/06 13:53:58:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:53:58.39392 [33m[2025/11/06 13:53:58:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:53:58.39394 [33m[2025/11/06 13:53:58:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:54:07.85858 [33m[2025/11/06 13:53:58hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:54:17.86732 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:54:18.69986 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:54:18.73160 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:54:18.73838 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:54:19.03334 hal_platform_get_accesscontrol_value get wlan_config_status_web_app.cgi failed
2025-11-06T12:54:19.03450 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:54:19.03451 [33m[2025/11/06 13:53:57:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:54:19.03452 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:54:19.03452 [33m[2025/11/06 13:53:57:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T12:54:19.03453 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617497248\n"
2025-11-06T12:54:19.03453 [33m[2025/11/06 13:53:57:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:54:19.03454 [33m[2025/11/06 13:54:18:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:54:19.03454 [33m[2025/11/06 13:54:18:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:54:19.03455 [33m[2025/11/06 13:54:18:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:54:19.03456 [33m[2025/11/06 13:54:18:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:54:19.03458 [33m[2025/11/06 13:54:19:   smi_tr69.cpphal_platform_get_accesscontrol_value get Group2-wlan_config_status_web_app.cgi failed
2025-11-06T12:54:21.27943 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:54:21.28346 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:54:21.28662 :  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:54:21.28663 [33m[2025/11/06 13:54:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:54:21.28664 [33m[2025/11/06 13:54:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:54:21.28664 [33m[2025/11/06 13:54:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:54:21.28665 [33m[2025/11/06 13:54:21:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:54:21.28665 [33m[2025/11/06 13:54:21:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:54:21.28666 [33m[2025/11/06 13:54:21:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:54:21.28666 [33m[2025/11/06 13:54:21:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:54:21.28667 [33m[2025/11/06 13:54:21:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:54:21.28670 [33m[2025/11/06 13:54:21:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:54:21.28672 [33m[2025/11/06 13:54:21:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:54:21.29064 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:54:21.29502 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:54:28.74885 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:54:38.74769 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:54:44.29357 hal_platform_get_accesscontrol_value get staticroute_get_web_app.cgi failed
2025-11-06T12:54:44.30045 hal_platform_get_accesscontrol_value get Group2-staticroute_get_web_app.cgi failed
2025-11-06T12:54:48.74798 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:54:50.32926 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:54:50.32930 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:54:50.33193 [33m[2025/11/06 13:54:21:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:54:50.33194 [33m[2025/11/06 13:54:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:54:50.33195 [33m[2025/11/06 13:54:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:54:50.33195 [33m[2025/11/06 13:54:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:54:50.33195 [33m[2025/11/06 13:54:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:54:50.33196 [33m[2025/11/06 13:54:50:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:54:50.33196 [33m[2025/11/06 13:54:50:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:54:50.33197 [33m[2025/11/06 13:54:50:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:54:50.33198 [33m[2025/11/06 13:54:50:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:54:50.33200 [33m[2025/11/06 13:54:50:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:54:50.33596 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:54:50.33770 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:54:58.74742 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:54:59.76886 hal_platform_get_accesscontrol_value get lan_ipv4_status_web_app.cgi failed
2025-11-06T12:54:59.77540 hal_platform_get_accesscontrol_value get Group2-lan_ipv4_status_web_app.cgi failed
2025-11-06T12:55:00.01306 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:55:08.75114 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:55:18.74797 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:55:28.74682 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:55:38.75167 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:55:48.75118 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:55:56.57270 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:55:56.57403 [33m[2025/11/06 13:54:50:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:55:56.57403 [33m[2025/11/06 13:54:50:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:55:56.57404 [33m[2025/11/06 13:54:50:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:55:56.57404 [33m[2025/11/06 13:54:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:55:56.57405 [33m[2025/11/06 13:54:59:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:55:56.57405 [33m[2025/11/06 13:54:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:55:56.57406 [33m[2025/11/06 13:54:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:55:56.57406 [33m[2025/11/06 13:55:56:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:55:56.57407 [33m[2025/11/06 13:55:56:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:55:56.57408 [33m[2025/11/06 13:55:56:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:55:56.57410 [33m[2025/11/06 13:55:56:   smi_tr69.cpphal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:55:56.87171 hal_platform_get_accesscontrol_value get wlan_config_status_web_app.cgi failed
2025-11-06T12:55:56.87902 hal_platform_get_accesscontrol_value get Group2-wlan_config_status_web_app.cgi?v=11ac failed
2025-11-06T12:55:57.11817 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:55:58.74559 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:56:07.85107 rai0
2025-11-06T12:56:07.85108 
2025-11-06T12:56:07.85109  wrq.ifr_name = rai0
2025-11-06T12:56:07.85109 
2025-11-06T12:56:07.85110  wrq.ifr_name = rai4
2025-11-06T12:56:07.85110 
2025-11-06T12:56:07.85110  wrq.ifr_name = rai0
2025-11-06T12:56:07.85111 
2025-11-06T12:56:07.85111  wrq.ifr_name = rai0
2025-11-06T12:56:07.85112 
2025-11-06T12:56:07.85112  wrq.ifr_name = rai4
2025-11-06T12:56:07.85113 
2025-11-06T12:56:07.85113  wrq.ifr_name = rai0
2025-11-06T12:56:07.85113 
2025-11-06T12:56:07.85114  wrq.ifr_name = rai0
2025-11-06T12:56:07.85114 
2025-11-06T12:56:07.85115  wrq.ifr_name = rai4
2025-11-06T12:56:07.85115 
2025-11-06T12:56:07.85115  wrq.ifr_name = rai4
2025-11-06T12:56:07.85116 
2025-11-06T12:56:07.85116  wrq.ifr_name = rai0
2025-11-06T12:56:07.85117 
2025-11-06T12:56:07.85117  wrq.ifr_name = rai0
2025-11-06T12:56:07.85117 
2025-11-06T12:56:07.85118  wrq.ifr_name = rai4
2025-11-06T12:56:07.85118 
2025-11-06T12:56:07.85119  wrq.ifr_name = rai0
2025-11-06T12:56:07.85119 
2025-11-06T12:56:07.85120  wrq.ifr_name = rai0
2025-11-06T12:56:07.85121 
2025-11-06T12:56:07.85121  wrq.ifr_name = rai4
2025-11-06T12:56:07.85122 
2025-11-06T12:56:07.85125  wrq.ifr_name = rai0
2025-11-06T12:56:07.85125 
2025-11-06T12:56:07.85126  wrq.ifr_name = rai0
2025-11-06T12:56:07.85126 
2025-11-06T12:56:07.85127  wrq.ifr_name = rai4
2025-11-06T12:56:07.85127 
2025-11-06T12:56:07.85127  wrq.ifr_name = rai0
2025-11-06T12:56:07.85128 
2025-11-06T12:56:07.85128  wrq.ifr_name = rai0
2025-11-06T12:56:07.85129 
2025-11-06T12:56:07.85129  wrq.ifr_name = rai4
2025-11-06T12:56:07.85129 
2025-11-06T12:56:07.85130  wrq.ifr_name = rai0
2025-11-06T12:56:07.85130 
2025-11-06T12:56:07.85131  wrq.ifr_name = rai0
2025-11-06T12:56:07.85131 
2025-11-06T12:56:07.85132  wrq.ifr_name = rai4
2025-11-06T12:56:07.85132 
2025-11-06T12:56:07.85132  wrq.ifr_name = rai0
2025-11-06T12:56:07.85133 
2025-11-06T12:56:07.85133  wrq.ifr_name = rai0
2025-11-06T12:56:07.85134 
2025-11-06T12:56:07.85134  wrq.ifr_name = rai4
2025-11-06T12:56:07.85134 
2025-11-06T12:56:07.85135  wrq.ifr_name = rai0
2025-11-06T12:56:07.85136 
2025-11-06T12:56:07.85136  wrq.ifr_name = rai0
2025-11-06T12:56:07.85136 
2025-11-06T12:56:07.85137  wrq.ifr_name = rai4
2025-11-06T12:56:07.85137 
2025-11-06T12:56:07.85138  wrq.ifr_name = rai0
2025-11-06T12:56:07.85138 
2025-11-06T12:56:07.85139  wrq.ifr_name = rai0
2025-11-06T12:56:07.85139 
2025-11-06T12:56:07.85139  wrq.ifr_name = rai4
2025-11-06T12:56:07.85140 
2025-11-06T12:56:07.85140  wrq.ifr_name = rai0
2025-11-06T12:56:07.85141 
2025-11-06T12:56:07.85141  wrq.ifr_name = rai0
2025-11-06T12:56:07.85141 
2025-11-06T12:56:07.85142  wrq.ifr_name = rai4
2025-11-06T12:56:07.85142 
2025-11-06T12:56:07.85143  wrq.ifr_name = rai0
2025-11-06T12:56:07.85143 
2025-11-06T12:56:07.85143  wrq.ifr_name = rai0
2025-11-06T12:56:07.85144 
2025-11-06T12:56:07.85144  wrq.ifr_name = rai4
2025-11-06T12:56:07.85145 
2025-11-06T12:56:07.85145  wrq.ifr_name = rai0
2025-11-06T12:56:07.85145 
2025-11-06T12:56:07.85146  wrq.ifr_name = rai0
2025-11-06T12:56:07.85146 
2025-11-06T12:56:07.85147  wrq.ifr_name = rai4
2025-11-06T12:56:07.85149 
2025-11-06T12:56:07.85150  wrq.ifr_name = rai0
2025-11-06T12:56:07.85150 
2025-11-06T12:56:07.85150  wrq.ifr_name = rai0
2025-11-06T12:56:07.85151 
2025-11-06T12:56:07.85151  wrq.ifr_name = rai4
2025-11-06T12:56:07.85152 
2025-11-06T12:56:07.85154  wrq.ifr_name = rai0
2025-11-06T12:56:07.85154 
2025-11-06T12:56:08.74662  wrq.ifr_name = hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:56:18.74601 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:56:20.75047 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:56:20.76279 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:56:20.77840 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:56:20.77976 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:56:20.78029 :  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:56:20.78030 [33m[2025/11/06 13:55:56:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:56:20.78030 [33m[2025/11/06 13:55:56:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:56:20.78031 [33m[2025/11/06 13:55:56:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.78031 [33m[2025/11/06 13:55:56:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:56:20.78032 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:56:20.78032 [33m[2025/11/06 13:56:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:56:20.78033 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:56:20.78033 [33m[2025/11/06 13:56:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.78035 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:56:20.78037 [33m[2025/11/06 13:56:20:   smi_util.cpphal_platform_get_accesscontrol_value get bluetooth_status_web_app.cgi failed
2025-11-06T12:56:20.78742 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:56:20.78743 hal_platform_get_accesscontrol_value get traffic_control_status_web_app.cgi failed
2025-11-06T12:56:20.78772 hal_platform_get_accesscontrol_value get led_management_status_web_app.cgi failed
2025-11-06T12:56:20.79128 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:56:20.79388 :  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:56:20.79389 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:56:20.79390 [33m[2025/11/06 13:56:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.79390 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:56:20.79391 [33m[2025/11/06 13:56:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:56:20.79391 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:56:20.79392 [33m[2025/11/06 13:56:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.79392 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:56:20.79393 [33m[2025/11/06 13:56:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T12:56:20.79396 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617497248\n"
2025-11-06T12:56:20.79398 [33m[2025/11/06 13:56:20:   hal_platform_get_accesscontrol_value get Group2-traffic_control_status_web_app.cgi failed
2025-11-06T12:56:20.79914 hal_platform_get_accesscontrol_value get Group2-led_management_status_web_app.cgi failed
2025-11-06T12:56:20.80126 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:20.80282 :  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:56:20.80283 [33m[2025/11/06 13:53:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:56:20.80284 [33m[2025/11/06 13:53:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:56:20.80284 [33m[2025/11/06 13:53:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.80285 [33m[2025/11/06 13:53:49:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:56:20.80285 [33m[2025/11/06 13:53:49:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:56:20.80286 [33m[2025/11/06 13:53:49:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:56:20.80286 [33m[2025/11/06 13:53:49:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.80287 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:56:20.80288 [33m[2025/11/06 13:56:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:56:20.80291 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:20.80546 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:20.80679 hal_platform_get_accesscontrol_value get Group2-bluetooth_status_web_app.cgi failed
2025-11-06T12:56:20.80871 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:56:20.81127 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:56:20.81128 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:56:20.81541 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:20.82474 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:56:20.83275 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:56:20.83276 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:20.83453 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:20.83554 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:56:20.83555 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:56:20.83932 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:20.84746 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:56:20.85769 smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.85770 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:56:20.85770 [33m[2025/11/06 13:56:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:56:20.85771 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:56:20.85771 [33m[2025/11/06 13:56:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.85772 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=26, path \n"
2025-11-06T12:56:20.85772 [33m[2025/11/06 13:56:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548617353888 successfully."
2025-11-06T12:56:20.85773 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617353888\n"
2025-11-06T12:56:20.85773 [33m[2025/11/06 13:56:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.85776 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:56:20.85778 [33m[2025/11/06 13:56:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:56:20.85897 [33m[2025/11/06 13:53:58:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.85898 [33m[2025/11/06 13:54:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:56:20.85899 [33m[2025/11/06 13:54:44:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:56:20.85899 [33m[2025/11/06 13:54:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.85900 [33m[2025/11/06 13:54:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:56:20.85900 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:56:20.85901 [33m[2025/11/06 13:56:20:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:56:20.85902 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:56:20.85903 [33m[2025/11/06 13:56:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:20.85905 [33m[2025/11/06 13:56:20:   smi_tr69.cpphal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:56:22.09465 hal_platform_get_accesscontrol_value get device_name_status_web_app.cgi failed
2025-11-06T12:56:22.10079 hal_platform_get_accesscontrol_value get Group2-device_name_status_web_app.cgi failed
2025-11-06T12:56:28.82620 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:56:28.84111 hal_platform_get_accesscontrol_value get access_control_status_web_app.cgi failed
2025-11-06T12:56:28.84260  successfully."
2025-11-06T12:56:28.84261 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:56:28.84262 [33m[2025/11/06 13:56:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:28.84262 [33m[2025/11/06 13:56:22:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:56:28.84263 [33m[2025/11/06 13:56:22:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:56:28.84263 [33m[2025/11/06 13:56:22:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:28.84264 [33m[2025/11/06 13:56:22:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:56:28.84264 [33m[2025/11/06 13:56:28:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:56:28.84265 [33m[2025/11/06 13:56:28:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:56:28.84266 [33m[2025/11/06 13:56:28:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:28.84269 [33m[2025/11/06 13:56:28:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608hal_platform_get_accesscontrol_value get Group2-access_control_status_web_app.cgi failed
2025-11-06T12:56:28.86757 :  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:28.86758 [33m[2025/11/06 13:50:22:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:28.86758 [33m[2025/11/06 13:50:22:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:28.86759 [33m[2025/11/06 13:50:22:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:28.86759 [33m[2025/11/06 13:50:29:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:28.86760 [33m[2025/11/06 13:50:29:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:28.86761 [33m[2025/11/06 13:50:29:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:28.86761 [33m[2025/11/06 13:50:29:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:28.86762 [33m[2025/11/06 13:56:28:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:28.86763 [33m[2025/11/06 13:56:28:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:28.86766 [33m[2025/11/06 13:56:28:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:28.86981 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.86982 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.86982 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:56:28.86996 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.86997 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.86999 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:56:28.89738 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.89745 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.89750 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:56:28.89772 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.89777 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.89781 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:56:28.91807 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.91815 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.91819 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:56:28.91841 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.91886 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:28.91894 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:56:37.47530 hal_platform_get_accesscontrol_value get firewall_status_web_app.cgi failed
2025-11-06T12:56:37.48171 hal_platform_get_accesscontrol_value get Group2-firewall_status_web_app.cgi?fire failed
2025-11-06T12:56:37.48172 hal_platform_get_accesscontrol_value get Default Group2-firewall_status_web_app.cgi?fire failed
2025-11-06T12:56:37.48368 hal_platform_get_accesscontrol_value get Group2-firewall_status_web_app.cgi failed
2025-11-06T12:56:37.48433 [33m[2025/11/06 13:56:28:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:37.48434 [33m[2025/11/06 13:56:28:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:37.48435 [33m[2025/11/06 13:56:28:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:37.48435 [33m[2025/11/06 13:56:28:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:37.48440 [33m[2025/11/06 13:56:28:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:37.48440 [33m[2025/11/06 13:56:28:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:37.48441 [33m[2025/11/06 13:56:28:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:37.48441 [33m[2025/11/06 13:56:28:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:37.48444 [33m[2025/11/06 13:56:28:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:37.48446 [33m[2025/11/06 13:56:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:37.50260 [33m[2025/11/06 13:56:37:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:37.50261 [33m[2025/11/06 13:56:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:37.50261 [33m[2025/11/06 13:56:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:37.50262 [33m[2025/11/06 13:56:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:37.50262 [33m[2025/11/06 13:56:37:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:37.50263 [33m[2025/11/06 13:56:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:37.50263 [33m[2025/11/06 13:56:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:37.50264 [33m[2025/11/06 13:56:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:37.50264 [33m[2025/11/06 13:56:37:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:37.50266 [33m[2025/11/06 13:56:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:37.50268 [33m[2025/11/06 13:56:37:   smi_tr69.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:38.86336 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:56:45.74915 hal_platform_get_accesscontrol_value get firewall_web_app.cgi failed
2025-11-06T12:56:45.75629 hal_platform_get_accesscontrol_value get Group2-firewall_web_app.cgi?fire failed
2025-11-06T12:56:45.75633 hal_platform_get_accesscontrol_value get Default Group2-firewall_web_app.cgi?fire failed
2025-11-06T12:56:45.75831 hal_platform_get_accesscontrol_value get Group2-firewall_web_app.cgi failed
2025-11-06T12:56:45.76705 :  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:45.76706 [33m[2025/11/06 13:56:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:45.76706 [33m[2025/11/06 13:56:37:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:45.76707 [33m[2025/11/06 13:56:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:45.76708 [33m[2025/11/06 13:56:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:45.76708 [33m[2025/11/06 13:56:45:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:45.76709 [33m[2025/11/06 13:56:45:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:45.76709 [33m[2025/11/06 13:56:45:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:45.76710 [33m[2025/11/06 13:56:45:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:45.76713 [33m[2025/11/06 13:56:45:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:45.76716 [33m[2025/11/06 13:56:45:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:45.76854 [33m[2025/11/06 13:56:45:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:45.76855 [33m[2025/11/06 13:56:45:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:45.76856 [33m[2025/11/06 13:56:45:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:45.76857 [33m[2025/11/06 13:56:45:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:45.76857 [33m[2025/11/06 13:56:45:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:45.76858 [33m[2025/11/06 13:56:45:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:45.76858 [33m[2025/11/06 13:56:45:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:45.76859 [33m[2025/11/06 13:56:45:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:45.76861 [33m[2025/11/06 13:56:45:   smi_tr69.cpp: 344][0m INFO: "Receive set message"
2025-11-06T12:56:45.76863 [33m[2025/11/06 13:56:45:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:45.77914 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:45.77915 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:56:45.77927 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:45.77929 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:45.77930 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:56:46.37339 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:46.37343 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:46.37352 hal_platform_get_intsetting_value get value by hwindex fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:56:46.37386 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:46.37389 hal_platform_get_encrypted_info get IP_PASSTHROUGH in /etc/intsetting.fo failed
2025-11-06T12:56:46.37395 hal_platform_get_intsetting_value get value by Default fail key IP_PASSTHROUGH rc = -1 
2025-11-06T12:56:46.51908 547853470368\n"
2025-11-06T12:56:46.51909 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:46.51909 [33m[2025/11/06 13:56:46:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:46.51910 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:46.51910 [33m[2025/11/06 13:56:46:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:46.51911 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:46.51911 [33m[2025/11/06 13:56:46:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:46.51912 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:46.51912 [33m[2025/11/06 13:56:46:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:46.51914 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:46.51918 [33m[2025/11/06 13:56:46:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:46.55330 [33m[2025/11/06 13:56:46hal_platform_get_accesscontrol_value get firewall_status_web_app.cgi failed
2025-11-06T12:56:46.55488 \n"
2025-11-06T12:56:46.55489 [33m[2025/11/06 13:56:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:56:46.55490 [33m[2025/11/06 13:56:37:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:56:46.55491 [33m[2025/11/06 13:56:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:56:46.55491 [33m[2025/11/06 13:56:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:46.55492 [33m[2025/11/06 13:56:45:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:56:46.55492 [33m[2025/11/06 13:56:45:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:56:46.55493 [33m[2025/11/06 13:56:45:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:56:46.55493 [33m[2025/11/06 13:56:45:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:46.55495 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:56:46.55497 [33m[2025/11/06 13:56:46:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:56:46.56185 [33m[2025/11/06 13:56:46hal_platform_get_accesscontrol_value get Group2-firewall_status_web_app.cgi?fire failed
2025-11-06T12:56:46.56189 hal_platform_get_accesscontrol_value get Default Group2-firewall_status_web_app.cgi?fire failed
2025-11-06T12:56:46.56386 hal_platform_get_accesscontrol_value get Group2-firewall_status_web_app.cgi failed
2025-11-06T12:56:46.56548 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:46.56550 [33m[2025/11/06 13:56:46:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:46.56550 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:46.56551 [33m[2025/11/06 13:56:46:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:46.56551 [33m[2025/11/06 13:56:46:   smi_tr69.cpp: 344][0m INFO: "Receive set message"
2025-11-06T12:56:46.56552 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:46.56552 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:46.56553 [33m[2025/11/06 13:56:46:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:46.56553 [33m[2025/11/06 13:56:46:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:46.56555 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:46.56557 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:46.59977 [33m[2025/11/06 13:56:46:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:46.59978 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:46.59978 [33m[2025/11/06 13:56:46:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:46.59979 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:46.59979 [33m[2025/11/06 13:56:46:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:46.59980 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547853470368\n"
2025-11-06T12:56:46.59980 [33m[2025/11/06 13:56:46:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:46.59981 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=21, path \n"
2025-11-06T12:56:46.59984 [33m[2025/11/06 13:56:46:   smi_util.cpp:  29][0m INFO: "Create thread = 547853470368 successfully."
2025-11-06T12:56:46.59986 [33m[2025/11/06 13:56:46:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:56:46.71796 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:48.86205 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:56:51.65218 13:56:51 Warn: ignored an event of type "Attrib"
2025-11-06T12:56:51.65885 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T12:56:51.66677 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T12:56:51.66723 13:56:51 Warn: ignored an event of type "Attrib"
2025-11-06T12:56:51.68481 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T12:56:51.69418 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T12:56:53.17844 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:56:53.18460 hal_platform_get_accesscontrol_value get tr69_status_web_app.cgi failed
2025-11-06T12:56:53.19085 hal_platform_get_accesscontrol_value get Group2-tr69_status_web_app.cgi failed
2025-11-06T12:56:58.86183 hal_platform_get_accesscontrol_value get lan_status_web_app.cgi failed
2025-11-06T12:56:58.86852 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi?wlan failed
2025-11-06T12:56:58.86856 hal_platform_get_accesscontrol_value get Default Group2-lan_status_web_app.cgi?wlan failed
2025-11-06T12:56:58.87043 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi failed
2025-11-06T12:56:58.87281 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:58.89233 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:58.89560 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:58.89885 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:58.90197 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:56:59.13510 sh: /usr/sbin/ip: not found
2025-11-06T12:57:03.20765 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:57:04.01119 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T12:57:04.01248 :   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:57:04.01249 [33m[2025/11/06 13:56:46:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:57:04.01250 [33m[2025/11/06 13:56:53:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:57:04.01250 [33m[2025/11/06 13:56:53:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:57:04.01251 [33m[2025/11/06 13:56:53:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:57:04.01252 [33m[2025/11/06 13:56:53:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:57:04.01252 [33m[2025/11/06 13:56:58:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T12:57:04.01253 [33m[2025/11/06 13:56:58:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T12:57:04.01253 [33m[2025/11/06 13:56:58:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:57:04.01255 [33m[2025/11/06 13:56:58:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T12:57:04.01257 [33m[2025/11/06 13:57:04:   smi_tr69.cpphal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T12:57:04.30040 hal_platform_get_accesscontrol_value get wlan_config_status_web_app.cgi failed
2025-11-06T12:57:04.30692 hal_platform_get_accesscontrol_value get Group2-wlan_config_status_web_app.cgi?v=11ac failed
2025-11-06T12:57:04.54807 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:57:31.11321 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T12:57:31.11322 
2025-11-06T12:57:31.11326 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T12:57:31.11425 1762433851: Socket error on client mosq-2mH23nnCmN1BR2NcFf, disconnecting.
2025-11-06T12:57:31.15785 1762433851: New connection from 127.0.0.1 on port 1883.
2025-11-06T12:57:31.15795 1762433851: New client connected from 127.0.0.1 as mosq-JqE5yI6MLIFya1GQP6 (p2, c1, k60).
2025-11-06T12:57:34.11329 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T12:57:34.11330 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T12:58:14.76404 EventMgrMqttSubTopic1 is /A303
2025-11-06T12:58:14.76405 EventMgrMqttSubTopic1 is /M303
2025-11-06T12:58:14.76406 EventMgrMqttSubTopic1 is /D303
2025-11-06T12:58:14.76406 SmiExtMessage: actionType=1, msgLength=1591
2025-11-06T12:58:14.76407 EventMgr send event NewLanhostAdded, payload is [ { "IPAddress": "192.168.1.5", "AddressSource": "Static", "LeaseTimeRemaining": 0, "MACAddress": "8c:70:5a:f4:fc:a8", "Layer2Interface": "InternetGatewayDevice.LANDevice.1.WLANConfiguration.1", "VendorClassID": "", "hostname": "", "ClientID": "", "UserClassID": "", "InterfaceType": "802.11", "Active": 1, "LastActiveTime": "06\/11\/2025 01:46:41 PM", "FrendlyName": "", "GuestDevice": "", "IsBeacon": 2, "SampleSetInstanceID": 0, "TR181Instance": 0, "ConnectionID": "NOKIA-0AAF", "ConnectionType": "Wi-Fi 2.4G" } ]
2025-11-06T12:58:14.76407 SmiExtMessage: actionType=3, msgLength=3182
2025-11-06T12:58:14.76408 SmiExtMessage: actionType=3, msgLength=3182
2025-11-06T12:58:14.76408 SmiExtMessage: actionType=3, msgLength=3182
2025-11-06T12:58:14.76410 SmiExtMessage: actionType=3, msgLength=3182
2025-11-06T12:58:14.76412 EventMgr send event LanhostStateChanged, payload is [ { "IPAddress": "192.168.1.5", "AddressSource": "Static", "LeaseTimeRemaining": 0, "MACAddress": "8c:70:5a:f4:fc:a8", "Layer2Interface": "InternetGatewayDevice.LANDevice.1.WLANConfiguration.5", "VendorClassID": "", "hostname": "Unknown_8c:70:5a:f4:fc:a8", "ClientID": "", "UserClassID": "", "InterfaceType": "802.11ac", "Active": 0, "LastActiveTime": "06\/11\/2025 01:58:14 PM", "FrendlyName": "Unknown_8c:70:5a:f4:fc:a8", "GuestDevice": "", "IsBeacon": 2, "SampleSetInstanceID": 0, "TR181Instance": 1, "ConnectionID": "NOKIA-0AAF", "ConnectionType": "Wi-Fi 5G" } ]rai0
2025-11-06T12:58:22.85772 
2025-11-06T12:58:22.85773  wrq.ifr_name = rai4
2025-11-06T12:58:22.85773 
2025-11-06T12:58:22.85774  wrq.ifr_name = rai0
2025-11-06T12:58:22.85774 
2025-11-06T12:58:22.85775  wrq.ifr_name = rai0
2025-11-06T12:58:22.85775 
2025-11-06T12:58:22.85775  wrq.ifr_name = rai4
2025-11-06T12:58:22.85776 
2025-11-06T12:58:22.85776  wrq.ifr_name = rai0
2025-11-06T12:58:22.85777 
2025-11-06T12:58:22.85778  wrq.ifr_name = rai0
2025-11-06T12:58:22.85779 
2025-11-06T12:58:22.85779  wrq.ifr_name = rai4
2025-11-06T12:58:22.85779 
2025-11-06T12:58:22.85780  wrq.ifr_name = rai0
2025-11-06T12:58:22.85780 
2025-11-06T12:58:22.85781  wrq.ifr_name = rai0
2025-11-06T12:58:22.85781 
2025-11-06T12:58:22.85781  wrq.ifr_name = rai4
2025-11-06T12:58:22.85782 
2025-11-06T12:58:22.85782  wrq.ifr_name = rai0
2025-11-06T12:58:22.85783 
2025-11-06T12:58:22.85783  wrq.ifr_name = rai0
2025-11-06T12:58:22.85783 
2025-11-06T12:58:22.85784  wrq.ifr_name = rai4
2025-11-06T12:58:22.85784 
2025-11-06T12:58:22.85785  wrq.ifr_name = rai0
2025-11-06T12:58:22.85785 
2025-11-06T12:58:22.85785  wrq.ifr_name = rai0
2025-11-06T12:58:22.85786 
2025-11-06T12:58:22.85786  wrq.ifr_name = rai4
2025-11-06T12:58:22.85787 
2025-11-06T12:58:22.85787  wrq.ifr_name = rai0
2025-11-06T12:58:22.85787 
2025-11-06T12:58:22.85788  wrq.ifr_name = rai0
2025-11-06T12:58:22.85788 
2025-11-06T12:58:22.85789  wrq.ifr_name = rai4
2025-11-06T12:58:22.85789 
2025-11-06T12:58:22.85792  wrq.ifr_name = rai4
2025-11-06T12:58:22.85792 
2025-11-06T12:58:22.85792  wrq.ifr_name = rai0
2025-11-06T12:58:22.85793 
2025-11-06T12:58:22.85793  wrq.ifr_name = rai0
2025-11-06T12:58:22.85794 
2025-11-06T12:58:22.85794  wrq.ifr_name = rai4
2025-11-06T12:58:22.85794 
2025-11-06T12:58:22.85795  wrq.ifr_name = rai0
2025-11-06T12:58:22.85795 
2025-11-06T12:58:22.85796  wrq.ifr_name = rai0
2025-11-06T12:58:22.85796 
2025-11-06T12:58:22.85796  wrq.ifr_name = rai4
2025-11-06T12:58:22.85797 
2025-11-06T12:58:22.85797  wrq.ifr_name = rai0
2025-11-06T12:58:22.85798 
2025-11-06T12:58:22.85798  wrq.ifr_name = rai0
2025-11-06T12:58:22.85798 
2025-11-06T12:58:22.85799  wrq.ifr_name = rai4
2025-11-06T12:58:22.85799 
2025-11-06T12:58:22.85800  wrq.ifr_name = rai0
2025-11-06T12:58:22.85800 
2025-11-06T12:58:22.85800  wrq.ifr_name = rai0
2025-11-06T12:58:22.85801 
2025-11-06T12:58:22.85801  wrq.ifr_name = rai4
2025-11-06T12:58:22.85802 
2025-11-06T12:58:22.85802  wrq.ifr_name = rai0
2025-11-06T12:58:22.85802 
2025-11-06T12:58:22.85803  wrq.ifr_name = rai0
2025-11-06T12:58:22.85804 
2025-11-06T12:58:22.85804  wrq.ifr_name = rai4
2025-11-06T12:58:22.85804 
2025-11-06T12:58:22.85805  wrq.ifr_name = rai0
2025-11-06T12:58:22.85805 
2025-11-06T12:58:22.85806  wrq.ifr_name = rai0
2025-11-06T12:58:22.85806 
2025-11-06T12:58:22.85806  wrq.ifr_name = rai4
2025-11-06T12:58:22.85807 
2025-11-06T12:58:22.85807  wrq.ifr_name = rai0
2025-11-06T12:58:22.85808 
2025-11-06T12:58:22.85808  wrq.ifr_name = rai0
2025-11-06T12:58:22.85808 
2025-11-06T12:58:22.85809  wrq.ifr_name = rai0
2025-11-06T12:58:22.85809 
2025-11-06T12:58:22.85810  wrq.ifr_name = rai4
2025-11-06T12:58:22.85810 
2025-11-06T12:58:22.85810  wrq.ifr_name = rai0
2025-11-06T12:58:22.85811 
2025-11-06T12:58:22.85811  wrq.ifr_name = rai0
2025-11-06T12:58:22.85812 
2025-11-06T12:58:22.85812  wrq.ifr_name = rai0
2025-11-06T12:58:22.85812 
2025-11-06T12:58:22.85814  wrq.ifr_name = rai0
2025-11-06T12:58:22.85815 
2025-11-06T12:59:51.09419  wrq.ifr_name = hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T12:59:51.11877 hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgihal_platform_get_accesscontrol_value get device_info_get_web_app.cgi failed
2025-11-06T12:59:51.12273  failed
2025-11-06T12:59:51.12372 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:59:51.12641 548654336672\n"
2025-11-06T12:59:51.12642 [33m[2025/11/06 13:56:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:59:51.12643 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:59:51.12643 [33m[2025/11/06 13:56:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:59:51.12644 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:59:51.12644 [33m[2025/11/06 13:56:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:59:51.12645 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:59:51.12645 [33m[2025/11/06 13:56:20:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:59:51.12646 [33m[2025/11/06 13:56:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:59:51.12646 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:59:51.12648 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:59:51.12651 [33m[2025/11/06 13:59:51:   smi_util.cpphal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T12:59:51.12802 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T12:59:51.12803 hal_platform_get_intsetting_value get value by hwindex fail key FirewallTranslation rc = -1 
2025-11-06T12:59:51.12807 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T12:59:51.12808 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T12:59:51.12808 hal_platform_get_intsetting_value get value by Default fail key FirewallTranslation rc = -1 
2025-11-06T12:59:51.13323 hal_platform_get_accesscontrol_value get open_service_function_web_app.cgi failed
2025-11-06T12:59:51.13542 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:59:51.13894 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:59:51.14056 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:59:51.14057 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:59:51.14760 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:59:51.16252 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:59:51.18760 hal_platform_get_accesscontrol_value get dashboard_device_status_web_app.cgi failed
2025-11-06T12:59:51.19733 hal_platform_get_accesscontrol_value get overview_get_web_app.cgi failed
2025-11-06T12:59:51.26670 hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T12:59:51.27837 :  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:59:51.27838 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:59:51.27839 [33m[2025/11/06 13:59:51:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:59:51.27839 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:59:51.27840 [33m[2025/11/06 13:59:51:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:59:51.27840 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:59:51.27841 [33m[2025/11/06 13:59:51:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:59:51.27841 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T12:59:51.27842 [33m[2025/11/06 13:59:51:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T12:59:51.27843 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T12:59:51.27845 [33m[2025/11/06 13:59:51:   hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:59:51.28233 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:59:51.28318 hal_platform_get_hw_info get ProductClass failed
2025-11-06T12:59:51.28320 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T12:59:51.28713 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T12:59:51.29648 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T12:59:51.32304 :  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:59:51.32305 [33m[2025/11/06 13:56:20:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:59:51.32305 [33m[2025/11/06 13:56:20:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:59:51.32306 [33m[2025/11/06 13:56:20:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:59:51.32306 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:59:51.32307 [33m[2025/11/06 13:59:51:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:59:51.32307 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T12:59:51.32308 [33m[2025/11/06 13:59:51:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T12:59:51.32308 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T12:59:51.32311 [33m[2025/11/06 13:59:51:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T12:59:51.32313 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:00:11.24526 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:00:22.12814 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T13:00:22.13550 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T13:00:52.85004 rai4
2025-11-06T13:00:52.85005 
2025-11-06T13:00:52.85006  wrq.ifr_name = rai0
2025-11-06T13:00:52.85006 
2025-11-06T13:00:52.85006  wrq.ifr_name = rai0
2025-11-06T13:00:52.85007 
2025-11-06T13:00:52.85007  wrq.ifr_name = rai4
2025-11-06T13:00:52.85008 
2025-11-06T13:00:52.85008  wrq.ifr_name = rai0
2025-11-06T13:00:52.85009 
2025-11-06T13:00:52.85009  wrq.ifr_name = rai0
2025-11-06T13:00:52.85009 
2025-11-06T13:00:52.85010  wrq.ifr_name = rai4
2025-11-06T13:00:52.85010 
2025-11-06T13:00:52.85011  wrq.ifr_name = rai0
2025-11-06T13:00:52.85011 
2025-11-06T13:00:52.85011  wrq.ifr_name = rai0
2025-11-06T13:00:52.85012 
2025-11-06T13:00:52.85012  wrq.ifr_name = rai4
2025-11-06T13:00:52.85013 
2025-11-06T13:00:52.85013  wrq.ifr_name = rai0
2025-11-06T13:00:52.85014 
2025-11-06T13:00:52.85014  wrq.ifr_name = rai0
2025-11-06T13:00:52.85014 
2025-11-06T13:00:52.85015  wrq.ifr_name = rai4
2025-11-06T13:00:52.85015 
2025-11-06T13:00:52.85016  wrq.ifr_name = rai0
2025-11-06T13:00:52.85016 
2025-11-06T13:00:52.85016  wrq.ifr_name = rai0
2025-11-06T13:00:52.85018 
2025-11-06T13:00:52.85018  wrq.ifr_name = rai4
2025-11-06T13:00:52.85019 
2025-11-06T13:00:52.85019  wrq.ifr_name = rai0
2025-11-06T13:00:52.85020 
2025-11-06T13:00:52.85020  wrq.ifr_name = rai0
2025-11-06T13:00:52.85020 
2025-11-06T13:00:52.85021  wrq.ifr_name = rai4
2025-11-06T13:00:52.85021 
2025-11-06T13:00:52.85022  wrq.ifr_name = rai0
2025-11-06T13:00:52.85022 
2025-11-06T13:00:52.85023  wrq.ifr_name = rai0
2025-11-06T13:00:52.85023 
2025-11-06T13:00:52.85023  wrq.ifr_name = rai4
2025-11-06T13:00:52.85024 
2025-11-06T13:00:52.85024  wrq.ifr_name = rai0
2025-11-06T13:00:52.85025 
2025-11-06T13:00:52.85025  wrq.ifr_name = rai0
2025-11-06T13:00:52.85025 
2025-11-06T13:00:52.85026  wrq.ifr_name = rai4
2025-11-06T13:00:52.85026 
2025-11-06T13:00:52.85027  wrq.ifr_name = rai0
2025-11-06T13:00:52.85027 
2025-11-06T13:00:52.85028  wrq.ifr_name = rai0
2025-11-06T13:00:52.85028 
2025-11-06T13:00:52.85028  wrq.ifr_name = rai4
2025-11-06T13:00:52.85029 
2025-11-06T13:00:52.85029  wrq.ifr_name = rai0
2025-11-06T13:00:52.85030 
2025-11-06T13:00:52.85030  wrq.ifr_name = rai0
2025-11-06T13:00:52.85031 
2025-11-06T13:00:52.85031  wrq.ifr_name = rai4
2025-11-06T13:00:52.85032 
2025-11-06T13:00:52.85032  wrq.ifr_name = rai0
2025-11-06T13:00:52.85032 
2025-11-06T13:00:52.85033  wrq.ifr_name = rai0
2025-11-06T13:00:52.85033 
2025-11-06T13:00:52.85034  wrq.ifr_name = rai4
2025-11-06T13:00:52.85034 
2025-11-06T13:00:52.85035  wrq.ifr_name = rai0
2025-11-06T13:00:52.85035 
2025-11-06T13:00:52.85035  wrq.ifr_name = rai0
2025-11-06T13:00:52.85036 
2025-11-06T13:00:52.85036  wrq.ifr_name = rai4
2025-11-06T13:00:52.85037 
2025-11-06T13:00:52.85037  wrq.ifr_name = rai0
2025-11-06T13:00:52.85037 
2025-11-06T13:00:52.85038  wrq.ifr_name = rai0
2025-11-06T13:00:52.85038 
2025-11-06T13:00:52.85039  wrq.ifr_name = rai4
2025-11-06T13:00:52.85039 
2025-11-06T13:00:52.85039  wrq.ifr_name = rai0
2025-11-06T13:00:52.85040 
2025-11-06T13:00:52.85040  wrq.ifr_name = rai0
2025-11-06T13:00:52.85041 
2025-11-06T13:00:52.85041  wrq.ifr_name = rai4
2025-11-06T13:00:52.85042 
2025-11-06T13:00:52.85042  wrq.ifr_name = rai0
2025-11-06T13:00:52.85043 
2025-11-06T13:00:52.85043  wrq.ifr_name = rai0
2025-11-06T13:00:52.85044 
2025-11-06T13:00:52.85044  wrq.ifr_name = rai4
2025-11-06T13:00:52.85044 
2025-11-06T13:00:52.85048  wrq.ifr_name = rai0
2025-11-06T13:00:52.85049 
2025-11-06T13:01:22.07812  wrq.ifr_name = 14:01:22 Warn: ignored an event of type "Attrib"
2025-11-06T13:01:22.08646 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T13:01:22.08855 14:01:22 Warn: ignored an event of type "Attrib"
2025-11-06T13:01:22.09202 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T13:01:22.09488 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T13:01:22.10136 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T13:01:33.74189 hal_platform_get_accesscontrol_value get device_info_get_web_app.cgi failed
2025-11-06T13:01:33.74661 hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T13:01:33.75006 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:01:33.75120 hal_platform_get_accesscontrol_value get open_service_function_web_app.cgi failed
2025-11-06T13:01:33.75223 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:01:33.75231 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:01:33.75236 hal_platform_get_intsetting_value get value by hwindex fail key FirewallTranslation rc = -1 
2025-11-06T13:01:33.75259 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:01:33.75264 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:01:33.75268 hal_platform_get_intsetting_value get value by Default fail key FirewallTranslation rc = -1 
2025-11-06T13:01:33.75581 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:01:33.76416 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:01:33.76539 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:01:33.76541 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:01:33.76951 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:01:33.77750 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:01:33.80287 hal_platform_get_accesscontrol_value get overview_get_web_app.cgi failed
2025-11-06T13:01:33.80893 hal_platform_get_accesscontrol_value get dashboard_device_status_web_app.cgi failed
2025-11-06T13:01:33.88741 smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:33.88742 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:01:33.88743 [33m[2025/11/06 13:59:51:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:01:33.88743 [33m[2025/11/06 13:59:51:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:33.88744 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:01:33.88744 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:01:33.88745 [33m[2025/11/06 14:01:33:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:01:33.88745 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:01:33.88746 [33m[2025/11/06 14:01:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:33.88748 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:01:33.88750 [33m[2025/11/06 14:01:33:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T13:01:33.91416 547904019104\n"
2025-11-06T13:01:33.91417 [33m[2025/11/06 13:59:51:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:33.91418 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:01:33.91418 [33m[2025/11/06 13:59:51:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:01:33.91419 [33m[2025/11/06 13:59:51:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:01:33.91419 [33m[2025/11/06 13:59:51:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:33.91420 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:01:33.91420 [33m[2025/11/06 14:01:33:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:01:33.91420 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:01:33.91424 [33m[2025/11/06 14:01:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:33.91424 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:01:33.91426 [33m[2025/11/06 14:01:33:   smi_util.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:01:33.92166 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:01:33.92257 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:01:33.92258 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:01:33.92628 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:01:33.93727 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:01:33.96807  successfully."
2025-11-06T13:01:33.96808 [33m[2025/11/06 14:01:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:33.96809 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:01:33.96809 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:01:33.96810 [33m[2025/11/06 14:01:33:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:01:33.96810 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:01:33.96811 [33m[2025/11/06 14:01:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:33.96811 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:01:33.96812 [33m[2025/11/06 14:01:33:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:01:33.96813 [33m[2025/11/06 14:01:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:33.96815 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T13:01:36.82087 hal_platform_get_accesscontrol_value get dashboard_device_status_web_app.cgi failed
2025-11-06T13:01:36.82177 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:01:36.82286 hal_platform_get_accesscontrol_value get overview_get_web_app.cgi failed
2025-11-06T13:01:36.82370 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:01:36.82481 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:01:36.82482 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:01:36.82857 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:01:36.83485 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:01:36.85579 :  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:01:36.85580 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:01:36.85580 [33m[2025/11/06 14:01:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:36.85581 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:01:36.85581 [33m[2025/11/06 14:01:33:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:01:36.85582 [33m[2025/11/06 14:01:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:36.85582 [33m[2025/11/06 14:01:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:01:36.85583 [33m[2025/11/06 14:01:36:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:01:36.85583 [33m[2025/11/06 14:01:36:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:01:36.85586 [33m[2025/11/06 14:01:36:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:36.85589 [33m[2025/11/06 14:01:36:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get login_web_app.cgi failed
2025-11-06T13:01:39.98751 hal_platform_get_accesscontrol_value get login_web_app.cgi failed
2025-11-06T13:01:39.99556 :  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:01:39.99557 [33m[2025/11/06 13:57:04:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:01:39.99558 [33m[2025/11/06 13:57:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:39.99558 [33m[2025/11/06 13:57:04:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:01:39.99559 [33m[2025/11/06 13:57:04:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:01:39.99559 [33m[2025/11/06 13:57:04:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:01:39.99560 [33m[2025/11/06 13:57:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:01:39.99560 [33m[2025/11/06 13:57:04:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:01:39.99566 [33m[2025/11/06 14:01:39:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:01:39.99568 [33m[2025/11/06 14:01:39:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:01:39.99570 [33m[2025/11/06 14:01:39:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:01:51.14304 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:01:51.15247 hal_platform_get_accesscontrol_value get lan_ipv4_status_web_app.cgi failed
2025-11-06T13:01:51.16038 hal_platform_get_accesscontrol_value get Group2-lan_ipv4_status_web_app.cgi failed
2025-11-06T13:01:51.40091 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:02:01.19793 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:02:04.96766 hal_platform_get_accesscontrol_value get staticroute_get_web_app.cgi failed
2025-11-06T13:02:04.97436 hal_platform_get_accesscontrol_value get Group2-staticroute_get_web_app.cgi failed
2025-11-06T13:02:04.99413 547904019104\n"
2025-11-06T13:02:04.99414 [33m[2025/11/06 14:01:36:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:02:04.99415 [33m[2025/11/06 14:01:36:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:02:04.99416 [33m[2025/11/06 14:01:36:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:02:04.99416 [33m[2025/11/06 14:01:36:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:02:04.99417 [33m[2025/11/06 14:01:36:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:02:04.99418 [33m[2025/11/06 14:01:36:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:02:04.99419 [33m[2025/11/06 14:01:36:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:02:04.99420 [33m[2025/11/06 14:01:36:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:02:04.99424 [33m[2025/11/06 14:02:04:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:02:04.99427 [33m[2025/11/06 14:02:04:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:02:11.19698 [33m[2025/11/06 14:02:04hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:02:13.00040 hal_platform_get_accesscontrol_value get lan_ipv4_status_web_app.cgi failed
2025-11-06T13:02:13.00180 548617640608\n"
2025-11-06T13:02:13.00181 [33m[2025/11/06 14:01:39:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:02:13.00182 [33m[2025/11/06 14:01:51:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:02:13.00182 [33m[2025/11/06 14:01:51:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:02:13.00183 [33m[2025/11/06 14:01:51:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:02:13.00183 [33m[2025/11/06 14:01:51:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:02:13.00184 [33m[2025/11/06 14:02:04:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:02:13.00184 [33m[2025/11/06 14:02:04:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:02:13.00185 [33m[2025/11/06 14:02:04:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:02:13.00187 [33m[2025/11/06 14:02:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:02:13.00187 [33m[2025/11/06 14:02:13:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:02:13.00190 [33m[2025/11/06 14:02:13:   smi_util.cpphal_platform_get_accesscontrol_value get Group2-lan_ipv4_status_web_app.cgi failed
2025-11-06T13:02:13.24178 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:02:21.19367 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:02:22.42697 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:02:22.42869 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:02:22.43018 :  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:02:22.43019 [33m[2025/11/06 14:02:13:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:02:22.43019 [33m[2025/11/06 14:02:13:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:02:22.43020 [33m[2025/11/06 14:02:22:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:02:22.43020 [33m[2025/11/06 14:02:22:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:02:22.43021 [33m[2025/11/06 14:02:22:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:02:22.43021 [33m[2025/11/06 14:02:22:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:02:22.43022 [33m[2025/11/06 14:02:22:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:02:22.43022 [33m[2025/11/06 14:02:22:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:02:22.43024 [33m[2025/11/06 14:02:22:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:02:22.43025 [33m[2025/11/06 14:02:22:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:02:22.43505 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:02:31.11353 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:02:31.11357 
2025-11-06T13:02:31.11366 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:02:31.11732 1762434151: Socket error on client mosq-JqE5yI6MLIFya1GQP6, disconnecting.
2025-11-06T13:02:31.15447 1762434151: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:02:31.15459 1762434151: New client connected from 127.0.0.1 as mosq-tuCwvUVWkGSSB8Gy5t (p2, c1, k60).
2025-11-06T13:02:31.19406 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:02:34.11381 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:02:34.11384 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:02:35.48348 hal_platform_get_accesscontrol_value get staticroute_get_web_app.cgi failed
2025-11-06T13:02:35.49059 hal_platform_get_accesscontrol_value get Group2-staticroute_get_web_app.cgi failed
2025-11-06T13:02:41.19116 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:02:51.19365 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:03:01.19211 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:03:11.19293 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:03:19.22541 hal_platform_get_accesscontrol_value get staticroute_post_web_app.cgi failed
2025-11-06T13:03:19.23171 hal_platform_get_accesscontrol_value get Group2-staticroute_post_web_app.cgi failed
2025-11-06T13:03:19.32486 hal_platform_get_accesscontrol_value get staticroute_get_web_app.cgi failed
2025-11-06T13:03:19.32640 548617640608\n"
2025-11-06T13:03:19.32641 [33m[2025/11/06 14:02:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:03:19.32641 [33m[2025/11/06 14:02:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:03:19.32642 [33m[2025/11/06 14:02:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:03:19.32643 [33m[2025/11/06 14:02:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:03:19.32643 [33m[2025/11/06 14:03:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:03:19.32644 [33m[2025/11/06 14:03:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:03:19.32644 [33m[2025/11/06 14:03:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:03:19.32645 [33m[2025/11/06 14:03:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:03:19.32646 [33m[2025/11/06 14:03:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:03:19.32648 [33m[2025/11/06 14:03:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:03:19.33173 [33m[2025/11/06 14:03:19hal_platform_get_accesscontrol_value get Group2-staticroute_get_web_app.cgi failed
2025-11-06T13:03:19.35500 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:03:19.35501 [33m[2025/11/06 14:02:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:03:19.35501 [33m[2025/11/06 14:02:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:03:19.35502 [33m[2025/11/06 14:02:35:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:03:19.35502 [33m[2025/11/06 14:02:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:03:19.35503 [33m[2025/11/06 14:02:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:03:19.35503 [33m[2025/11/06 14:03:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:03:19.35504 [33m[2025/11/06 14:03:19:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:03:19.35504 [33m[2025/11/06 14:03:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:03:19.35507 [33m[2025/11/06 14:03:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:03:19.35509 [33m[2025/11/06 14:03:19:   smi_tr69.cpphal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:03:22.35781 14:03:22 Warn: ignored an event of type "Attrib"
2025-11-06T13:03:22.38050 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T13:03:22.38268 14:03:22 Warn: ignored an event of type "Attrib"
2025-11-06T13:03:22.38563 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T13:03:22.38831 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T13:03:22.39540 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T13:03:31.96388 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:03:37.65231 rai0
2025-11-06T13:03:37.65232 
2025-11-06T13:03:37.65233  wrq.ifr_name = rai4
2025-11-06T13:03:37.65233 
2025-11-06T13:03:37.65234  wrq.ifr_name = rai0
2025-11-06T13:03:37.65234 
2025-11-06T13:03:37.65235  wrq.ifr_name = rai0
2025-11-06T13:03:37.65235 
2025-11-06T13:03:37.65235  wrq.ifr_name = rai4
2025-11-06T13:03:37.65236 
2025-11-06T13:03:37.65236  wrq.ifr_name = rai0
2025-11-06T13:03:37.65237 
2025-11-06T13:03:37.65237  wrq.ifr_name = rai0
2025-11-06T13:03:37.65237 
2025-11-06T13:03:37.65238  wrq.ifr_name = rai0
2025-11-06T13:03:37.65238 
2025-11-06T13:03:37.65239  wrq.ifr_name = rai4
2025-11-06T13:03:37.65239 
2025-11-06T13:03:37.65239  wrq.ifr_name = rai0
2025-11-06T13:03:37.65240 
2025-11-06T13:03:37.65240  wrq.ifr_name = rai0
2025-11-06T13:03:37.65241 
2025-11-06T13:03:37.65241  wrq.ifr_name = rai4
2025-11-06T13:03:37.65241 
2025-11-06T13:03:37.65242  wrq.ifr_name = rai0
2025-11-06T13:03:37.65242 
2025-11-06T13:03:37.65243  wrq.ifr_name = rai0
2025-11-06T13:03:37.65243 
2025-11-06T13:03:37.65244  wrq.ifr_name = rai4
2025-11-06T13:03:37.65245 
2025-11-06T13:03:37.65245  wrq.ifr_name = rai0
2025-11-06T13:03:37.65246 
2025-11-06T13:03:37.65246  wrq.ifr_name = rai0
2025-11-06T13:03:37.65247 
2025-11-06T13:03:37.65247  wrq.ifr_name = rai4
2025-11-06T13:03:37.65248 
2025-11-06T13:03:37.65248  wrq.ifr_name = rai0
2025-11-06T13:03:37.65248 
2025-11-06T13:03:37.65249  wrq.ifr_name = rai0
2025-11-06T13:03:37.65249 
2025-11-06T13:03:37.65250  wrq.ifr_name = rai4
2025-11-06T13:03:37.65250 
2025-11-06T13:03:37.65250  wrq.ifr_name = rai0
2025-11-06T13:03:37.65251 
2025-11-06T13:03:37.65251  wrq.ifr_name = rai0
2025-11-06T13:03:37.65252 
2025-11-06T13:03:37.65252  wrq.ifr_name = rai0
2025-11-06T13:03:37.65252 
2025-11-06T13:03:37.65253  wrq.ifr_name = rai4
2025-11-06T13:03:37.65253 
2025-11-06T13:03:37.65254  wrq.ifr_name = rai0
2025-11-06T13:03:37.65254 
2025-11-06T13:03:37.65254  wrq.ifr_name = rai0
2025-11-06T13:03:37.65255 
2025-11-06T13:03:37.65255  wrq.ifr_name = rai4
2025-11-06T13:03:37.65256 
2025-11-06T13:03:37.65256  wrq.ifr_name = rai0
2025-11-06T13:03:37.65257 
2025-11-06T13:03:37.65257  wrq.ifr_name = rai0
2025-11-06T13:03:37.65258 
2025-11-06T13:03:37.65258  wrq.ifr_name = rai4
2025-11-06T13:03:37.65258 
2025-11-06T13:03:37.65259  wrq.ifr_name = rai0
2025-11-06T13:03:37.65259 
2025-11-06T13:03:37.65260  wrq.ifr_name = rai0
2025-11-06T13:03:37.65260 
2025-11-06T13:03:37.65261  wrq.ifr_name = rai4
2025-11-06T13:03:37.65261 
2025-11-06T13:03:37.65261  wrq.ifr_name = rai0
2025-11-06T13:03:37.65262 
2025-11-06T13:03:37.65262  wrq.ifr_name = rai0
2025-11-06T13:03:37.65263 
2025-11-06T13:03:37.65263  wrq.ifr_name = rai4
2025-11-06T13:03:37.65263 
2025-11-06T13:03:37.65264  wrq.ifr_name = rai0
2025-11-06T13:03:37.65264 
2025-11-06T13:03:37.65265  wrq.ifr_name = rai0
2025-11-06T13:03:37.65265 
2025-11-06T13:03:37.65265  wrq.ifr_name = rai4
2025-11-06T13:03:37.65266 
2025-11-06T13:03:37.65266  wrq.ifr_name = rai0
2025-11-06T13:03:37.65267 
2025-11-06T13:03:37.65267  wrq.ifr_name = rai0
2025-11-06T13:03:37.65267 
2025-11-06T13:03:37.65268  wrq.ifr_name = rai4
2025-11-06T13:03:37.65270 
2025-11-06T13:03:37.65271  wrq.ifr_name = rai0
2025-11-06T13:03:37.65271 
2025-11-06T13:03:37.65272  wrq.ifr_name = rai0
2025-11-06T13:03:37.65272 
2025-11-06T13:03:37.65272  wrq.ifr_name = rai4
2025-11-06T13:03:37.65273 
2025-11-06T13:03:37.65275  wrq.ifr_name = rai0
2025-11-06T13:03:37.65275 
2025-11-06T13:03:41.96495  wrq.ifr_name = hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:03:51.96339 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:04:01.96261 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:04:11.96327 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:04:21.96197 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:04:43.96308 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:05:43.96367 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:06:07.77603 rai0
2025-11-06T13:06:07.77604 
2025-11-06T13:06:07.77605  wrq.ifr_name = rai4
2025-11-06T13:06:07.77605 
2025-11-06T13:06:07.77608  wrq.ifr_name = rai0
2025-11-06T13:06:07.77612 
2025-11-06T13:06:07.77613  wrq.ifr_name = rai0
2025-11-06T13:06:07.77613 
2025-11-06T13:06:07.77614  wrq.ifr_name = rai4
2025-11-06T13:06:07.77614 
2025-11-06T13:06:07.77614  wrq.ifr_name = rai0
2025-11-06T13:06:07.77615 
2025-11-06T13:06:07.77615  wrq.ifr_name = rai0
2025-11-06T13:06:07.77616 
2025-11-06T13:06:07.77616  wrq.ifr_name = rai4
2025-11-06T13:06:07.77617 
2025-11-06T13:06:07.77617  wrq.ifr_name = rai0
2025-11-06T13:06:07.77618 
2025-11-06T13:06:07.77618  wrq.ifr_name = rai0
2025-11-06T13:06:07.77618 
2025-11-06T13:06:07.77619  wrq.ifr_name = rai4
2025-11-06T13:06:07.77619 
2025-11-06T13:06:07.77620  wrq.ifr_name = rai0
2025-11-06T13:06:07.77620 
2025-11-06T13:06:07.77621  wrq.ifr_name = rai0
2025-11-06T13:06:07.77621 
2025-11-06T13:06:07.77621  wrq.ifr_name = rai4
2025-11-06T13:06:07.77622 
2025-11-06T13:06:07.77622  wrq.ifr_name = rai0
2025-11-06T13:06:07.77624 
2025-11-06T13:06:07.77624  wrq.ifr_name = rai0
2025-11-06T13:06:07.77625 
2025-11-06T13:06:07.77625  wrq.ifr_name = rai4
2025-11-06T13:06:07.77626 
2025-11-06T13:06:07.77626  wrq.ifr_name = rai0
2025-11-06T13:06:07.77627 
2025-11-06T13:06:07.77627  wrq.ifr_name = rai0
2025-11-06T13:06:07.77627 
2025-11-06T13:06:07.77628  wrq.ifr_name = rai4
2025-11-06T13:06:07.77628 
2025-11-06T13:06:07.77629  wrq.ifr_name = rai0
2025-11-06T13:06:07.77629 
2025-11-06T13:06:07.77630  wrq.ifr_name = rai0
2025-11-06T13:06:07.77630 
2025-11-06T13:06:07.77630  wrq.ifr_name = rai4
2025-11-06T13:06:07.77631 
2025-11-06T13:06:07.77631  wrq.ifr_name = rai0
2025-11-06T13:06:07.77632 
2025-11-06T13:06:07.77632  wrq.ifr_name = rai0
2025-11-06T13:06:07.77633 
2025-11-06T13:06:07.77633  wrq.ifr_name = rai4
2025-11-06T13:06:07.77634 
2025-11-06T13:06:07.77634  wrq.ifr_name = rai0
2025-11-06T13:06:07.77634 
2025-11-06T13:06:07.77635  wrq.ifr_name = rai0
2025-11-06T13:06:07.77635 
2025-11-06T13:06:07.77636  wrq.ifr_name = rai4
2025-11-06T13:06:07.77636 
2025-11-06T13:06:07.77637  wrq.ifr_name = rai0
2025-11-06T13:06:07.77637 
2025-11-06T13:06:07.77638  wrq.ifr_name = rai0
2025-11-06T13:06:07.77638 
2025-11-06T13:06:07.77639  wrq.ifr_name = rai4
2025-11-06T13:06:07.77639 
2025-11-06T13:06:07.77640  wrq.ifr_name = rai0
2025-11-06T13:06:07.77640 
2025-11-06T13:06:07.77640  wrq.ifr_name = rai0
2025-11-06T13:06:07.77641 
2025-11-06T13:06:07.77641  wrq.ifr_name = rai4
2025-11-06T13:06:07.77642 
2025-11-06T13:06:07.77642  wrq.ifr_name = rai0
2025-11-06T13:06:07.77643 
2025-11-06T13:06:07.77643  wrq.ifr_name = rai0
2025-11-06T13:06:07.77643 
2025-11-06T13:06:07.77644  wrq.ifr_name = rai4
2025-11-06T13:06:07.77644 
2025-11-06T13:06:07.77645  wrq.ifr_name = rai0
2025-11-06T13:06:07.77645 
2025-11-06T13:06:07.77646  wrq.ifr_name = rai0
2025-11-06T13:06:07.77646 
2025-11-06T13:06:07.77646  wrq.ifr_name = rai4
2025-11-06T13:06:07.77647 
2025-11-06T13:06:07.77647  wrq.ifr_name = rai0
2025-11-06T13:06:07.77648 
2025-11-06T13:06:07.77648  wrq.ifr_name = rai0
2025-11-06T13:06:07.77651 
2025-11-06T13:06:07.77651  wrq.ifr_name = rai4
2025-11-06T13:06:07.77652 
2025-11-06T13:06:07.77652  wrq.ifr_name = rai0
2025-11-06T13:06:07.77653 
2025-11-06T13:06:07.77653  wrq.ifr_name = rai0
2025-11-06T13:06:07.77653 
2025-11-06T13:06:07.77656  wrq.ifr_name = rai4
2025-11-06T13:06:07.77656 
2025-11-06T13:06:26.86972  wrq.ifr_name = eth0
2025-11-06T13:06:26.86974 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86974 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86975 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86975 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86975 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86976 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86976 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86977 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86977 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86978 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86978 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86978 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86979 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86979 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86980 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86980 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86981 rgw_getWanStats wan_name=eth0
2025-11-06T13:06:26.86982 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86986 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86986 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86987 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86987 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86988 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86988 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86989 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86989 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86989 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86990 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86990 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86991 port_name is not eth0 or eth1!
2025-11-06T13:06:26.86993 port_name is not eth0 or eth1!
2025-11-06T13:06:43.96479 port_name is not eth0 or eth1!hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:07:31.11352 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:07:31.11356 
2025-11-06T13:07:31.11357 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:07:31.11709 1762434451: Socket error on client mosq-tuCwvUVWkGSSB8Gy5t, disconnecting.
2025-11-06T13:07:31.15378 1762434451: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:07:31.15382 1762434451: New client connected from 127.0.0.1 as mosq-wyyYWRZFbFaOdSOI35 (p2, c1, k60).
2025-11-06T13:07:34.11386 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:07:34.11389 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:07:43.96215 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:08:26.89570 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:08:28.45383 hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T13:08:28.45597 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:08:28.45820 hal_platform_get_accesscontrol_value get device_info_get_web_app.cgi failed
2025-11-06T13:08:28.45888 \n"
2025-11-06T13:08:28.45889 [33m[2025/11/06 14:01:36:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:08:28.45890 [33m[2025/11/06 14:01:36:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:08:28.45890 [33m[2025/11/06 14:01:36:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:08:28.45891 [33m[2025/11/06 14:01:36:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:08:28.45891 [33m[2025/11/06 14:01:36:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:08:28.45892 [33m[2025/11/06 14:01:36:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:08:28.45892 [33m[2025/11/06 14:01:36:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:08:28.45893 [33m[2025/11/06 14:01:36:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:08:28.45895 [33m[2025/11/06 14:08:28:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:08:28.45898 [33m[2025/11/06 14:08:28:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:08:28.46042 [33m[2025/11/06 14:08:28hal_platform_get_accesscontrol_value get open_service_function_web_app.cgi failed
2025-11-06T13:08:28.46309 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:08:28.46310 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:08:28.46486 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:08:28.46645 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:08:28.46646 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:08:28.46676 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:08:28.46677 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:08:28.46678 hal_platform_get_intsetting_value get value by hwindex fail key FirewallTranslation rc = -1 
2025-11-06T13:08:28.46697 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:08:28.46698 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:08:28.46700 hal_platform_get_intsetting_value get value by Default fail key FirewallTranslation rc = -1 
2025-11-06T13:08:28.47120 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:08:28.47866 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:08:28.50576 hal_platform_get_accesscontrol_value get staticroute_get_web_app.cgi failed
2025-11-06T13:08:28.50620 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:08:28.52178 hal_platform_get_accesscontrol_value get Group2-staticroute_get_web_app.cgi failed
2025-11-06T13:08:28.54560 :  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:08:28.54561 [33m[2025/11/06 14:03:19:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:08:28.54561 [33m[2025/11/06 14:03:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:08:28.54562 [33m[2025/11/06 14:03:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:08:28.54562 [33m[2025/11/06 14:03:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:08:28.54563 [33m[2025/11/06 14:03:19:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:08:28.54563 [33m[2025/11/06 14:03:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:08:28.54564 [33m[2025/11/06 14:03:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:08:28.54564 [33m[2025/11/06 14:08:28:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:08:28.54566 [33m[2025/11/06 14:08:28:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:08:28.54568 [33m[2025/11/06 14:08:28:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:08:37.00752 hal_platform_get_accesscontrol_value get staticroute_delete_web_app.cgi failed
2025-11-06T13:08:37.01468 hal_platform_get_accesscontrol_value get Group2-staticroute_delete_web_app.cgi failed
2025-11-06T13:08:37.01854 uci: Entry not found
2025-11-06T13:08:37.06740 hal_platform_get_accesscontrol_value get staticroute_get_web_app.cgi failed
2025-11-06T13:08:37.06857 :   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:08:37.06858 [33m[2025/11/06 14:03:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:08:37.06858 [33m[2025/11/06 14:08:28:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:08:37.06859 [33m[2025/11/06 14:08:28:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:08:37.06860 [33m[2025/11/06 14:08:28:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:08:37.06860 [33m[2025/11/06 14:08:28:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:08:37.06861 [33m[2025/11/06 14:08:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:08:37.06861 [33m[2025/11/06 14:08:37:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:08:37.06862 [33m[2025/11/06 14:08:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:08:37.06863 [33m[2025/11/06 14:08:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:08:37.06865 [33m[2025/11/06 14:08:37:   smi_tr69.cpphal_platform_get_accesscontrol_value get Group2-staticroute_get_web_app.cgi failed
2025-11-06T13:08:37.92420 rai0
2025-11-06T13:08:37.92421 
2025-11-06T13:08:37.92421  wrq.ifr_name = rai0
2025-11-06T13:08:37.92422 
2025-11-06T13:08:37.92422  wrq.ifr_name = rai4
2025-11-06T13:08:37.92422 
2025-11-06T13:08:37.92423  wrq.ifr_name = rai0
2025-11-06T13:08:37.92423 
2025-11-06T13:08:37.92424  wrq.ifr_name = rai0
2025-11-06T13:08:37.92424 
2025-11-06T13:08:37.92424  wrq.ifr_name = rai4
2025-11-06T13:08:37.92425 
2025-11-06T13:08:37.92425  wrq.ifr_name = rai0
2025-11-06T13:08:37.92426 
2025-11-06T13:08:37.92426  wrq.ifr_name = rai0
2025-11-06T13:08:37.92427 
2025-11-06T13:08:37.92427  wrq.ifr_name = rai4
2025-11-06T13:08:37.92427 
2025-11-06T13:08:37.92428  wrq.ifr_name = rai0
2025-11-06T13:08:37.92428 
2025-11-06T13:08:37.92429  wrq.ifr_name = rai0
2025-11-06T13:08:37.92429 
2025-11-06T13:08:37.92429  wrq.ifr_name = rai4
2025-11-06T13:08:37.92430 
2025-11-06T13:08:37.92430  wrq.ifr_name = rai0
2025-11-06T13:08:37.92431 
2025-11-06T13:08:37.92431  wrq.ifr_name = rai0
2025-11-06T13:08:37.92431 
2025-11-06T13:08:37.92432  wrq.ifr_name = rai4
2025-11-06T13:08:37.92433 
2025-11-06T13:08:37.92434  wrq.ifr_name = rai0
2025-11-06T13:08:37.92434 
2025-11-06T13:08:37.92435  wrq.ifr_name = rai0
2025-11-06T13:08:37.92435 
2025-11-06T13:08:37.92436  wrq.ifr_name = rai4
2025-11-06T13:08:37.92436 
2025-11-06T13:08:37.92436  wrq.ifr_name = rai0
2025-11-06T13:08:37.92437 
2025-11-06T13:08:37.92437  wrq.ifr_name = rai0
2025-11-06T13:08:37.92438 
2025-11-06T13:08:37.92438  wrq.ifr_name = rai0
2025-11-06T13:08:37.92438 
2025-11-06T13:08:37.92439  wrq.ifr_name = rai4
2025-11-06T13:08:37.92439 
2025-11-06T13:08:37.92440  wrq.ifr_name = rai0
2025-11-06T13:08:37.92440 
2025-11-06T13:08:37.92440  wrq.ifr_name = rai0
2025-11-06T13:08:37.92441 
2025-11-06T13:08:37.92441  wrq.ifr_name = rai4
2025-11-06T13:08:37.92442 
2025-11-06T13:08:37.92442  wrq.ifr_name = rai0
2025-11-06T13:08:37.92442 
2025-11-06T13:08:37.92443  wrq.ifr_name = rai0
2025-11-06T13:08:37.92443 
2025-11-06T13:08:37.92444  wrq.ifr_name = rai4
2025-11-06T13:08:37.92444 
2025-11-06T13:08:37.92445  wrq.ifr_name = rai0
2025-11-06T13:08:37.92445 
2025-11-06T13:08:37.92446  wrq.ifr_name = rai0
2025-11-06T13:08:37.92446 
2025-11-06T13:08:37.92447  wrq.ifr_name = rai4
2025-11-06T13:08:37.92447 
2025-11-06T13:08:37.92447  wrq.ifr_name = rai0
2025-11-06T13:08:37.92448 
2025-11-06T13:08:37.92448  wrq.ifr_name = rai0
2025-11-06T13:08:37.92449 
2025-11-06T13:08:37.92449  wrq.ifr_name = rai4
2025-11-06T13:08:37.92449 
2025-11-06T13:08:37.92450  wrq.ifr_name = rai0
2025-11-06T13:08:37.92450 
2025-11-06T13:08:37.92451  wrq.ifr_name = rai0
2025-11-06T13:08:37.92451 
2025-11-06T13:08:37.92451  wrq.ifr_name = rai4
2025-11-06T13:08:37.92452 
2025-11-06T13:08:37.92452  wrq.ifr_name = rai0
2025-11-06T13:08:37.92453 
2025-11-06T13:08:37.92453  wrq.ifr_name = rai0
2025-11-06T13:08:37.92453 
2025-11-06T13:08:37.92454  wrq.ifr_name = rai0
2025-11-06T13:08:37.92454 
2025-11-06T13:08:37.92455  wrq.ifr_name = rai4
2025-11-06T13:08:37.92455 
2025-11-06T13:08:37.92455  wrq.ifr_name = rai0
2025-11-06T13:08:37.92456 
2025-11-06T13:08:37.92456  wrq.ifr_name = rai0
2025-11-06T13:08:37.92458 
2025-11-06T13:08:37.92459  wrq.ifr_name = rai4
2025-11-06T13:08:37.92459 
2025-11-06T13:08:37.92460  wrq.ifr_name = rai0
2025-11-06T13:08:37.92460 
2025-11-06T13:08:37.92460  wrq.ifr_name = rai0
2025-11-06T13:08:37.92461 
2025-11-06T13:08:37.92463  wrq.ifr_name = rai4
2025-11-06T13:08:37.92463 
2025-11-06T13:08:38.58276  wrq.ifr_name = hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:08:42.79271 14:08:42 Warn: ignored an event of type "Attrib"
2025-11-06T13:08:42.80052 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T13:08:42.80892 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T13:08:42.80914 14:08:42 Warn: ignored an event of type "Attrib"
2025-11-06T13:08:42.82821 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T13:08:42.83794 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T13:08:48.58603 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:08:58.96280 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:09:08.96462 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:09:18.96429 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:09:28.96365 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:09:38.96407 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:09:48.96414 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:09:52.15131 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T13:09:52.15822 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T13:10:59.02936 [debug] CFGMQTT cfg_mqtt_init Init mosuqittio begin
2025-11-06T13:10:59.02937 [info] CFGMQTT l_host = 127.0.0.1, l_port = 1883 
2025-11-06T13:10:59.02937 [info] CFGMQTT  oid =303, type=3, l_oidPath=/M303
2025-11-06T13:10:59.02938 [info] CFGMQTT  oid =303, type=1, l_oidPath=/A303
2025-11-06T13:10:59.02939 [info] CFGMQTT  oid =303, type=2, l_oidPath=/D303
2025-11-06T13:10:59.02939 [info] CFGMQTT  oid =382, type=3, l_oidPath=/M382
2025-11-06T13:10:59.02940 [info] CFGMQTT  oid =382, type=1, l_oidPath=/A382
2025-11-06T13:10:59.02941 [info] CFGMQTT  oid =382, type=2, l_oidPath=/D382
2025-11-06T13:10:59.02941 [info] CFGMQTT  oid =654, type=3, l_oidPath=/M654
2025-11-06T13:10:59.02942 [info] CFGMQTT connect mqtt server success
2025-11-06T13:10:59.02943 [info] CFGMQTT handle_informEvent_topic_message: /Device/Controller/State/ACSConnection.
2025-11-06T13:10:59.02944 [debug] CFGMQTT Add cb,oid = 303
2025-11-06T13:10:59.02944 [debug] CFGMQTT Mod cb, oid = 303
2025-11-06T13:10:59.02945 [debug] CFGMQTT Mod cb, oid = 303
2025-11-06T13:10:59.02947 [debug] CFGMQTT Mod cb, oid = 303
2025-11-06T13:10:59.02948 [debug] CFGMQTT Mod cb, oid = 303
2025-11-06T13:10:59.02948 [debug] CFGMQTT Del cb, oid = 303
2025-11-06T13:10:59.02949 [debug] CFGMQTT Add cb,oid = 303
2025-11-06T13:10:59.02950 [debug] CFGMQTT Mod cb, oid = 303
2025-11-06T13:10:59.02952 [debug] CFGMQTT Mod cb, oid = 303
2025-11-06T13:10:59.04721 [debug] CFGMQTT
2025-11-06T13:10:59.04722 SmiExtMessage: actionType=2, msgLength=1591
2025-11-06T13:10:59.04722 SmiExtMessage: actionType=1, msgLength=1591
2025-11-06T13:10:59.04723 EventMgr send event NewLanhostAdded, payload is [ { "IPAddress": "192.168.1.5", "AddressSource": "Static", "LeaseTimeRemaining": 0, "MACAddress": "8c:70:5a:f4:fc:a8", "Layer2Interface": "InternetGatewayDevice.LANDevice.1.WLANConfiguration.5", "VendorClassID": "", "hostname": "", "ClientID": "", "UserClassID": "", "InterfaceType": "802.11ac", "Active": 1, "LastActiveTime": "06\/11\/2025 02:01:11 PM", "FrendlyName": "", "GuestDevice": "", "IsBeacon": 2, "SampleSetInstanceID": 0, "TR181Instance": 0, "ConnectionID": "NOKIA-0AAF", "ConnectionType": "Wi-Fi 5G" } ]
2025-11-06T13:10:59.04724 SmiExtMessage: actionType=3, msgLength=3182
2025-11-06T13:10:59.04724 SmiExtMessage: actionType=3, msgLength=3182
2025-11-06T13:10:59.04725 SmiExtMessage: actionType=3, msgLength=3182
2025-11-06T13:10:59.04730 EventMgr send event LanhostStateChanged, payload is [ { "IPAddress": "", "AddressSource": "", "LeaseTimeRemaining": 0, "MACAddress": "8c:70:5a:f4:fc:a8", "Layer2Interface": "InternetGatewayDevice.LANDevice.1.WLANConfiguration.5", "VendorClassID": "", "hostname": "Unknown_8c:70:5a:f4:fc:a8", "ClientID": "", "UserClassID": "", "InterfaceType": "802.11ac", "Active": 1, "LastActiveTime": "06\/11\/2025 02:01:11 PM", "FrendlyName": "Unknown_8c:70:5a:f4:fc:a8", "GuestDevice": "", "IsBeacon": 2, "SampleSetInstanceID": 0, "TR181Instance": 1, "ConnectionID": "NOKIA-0AAF", "ConnectionType": "Wi-Fi 5G" } ]rai0
2025-11-06T13:11:37.72843 
2025-11-06T13:11:37.72844  wrq.ifr_name = rai0
2025-11-06T13:11:37.72844 
2025-11-06T13:11:37.72845  wrq.ifr_name = rai4
2025-11-06T13:11:37.72845 
2025-11-06T13:11:37.72845  wrq.ifr_name = rai0
2025-11-06T13:11:37.72846 
2025-11-06T13:11:37.72846  wrq.ifr_name = rai0
2025-11-06T13:11:37.72847 
2025-11-06T13:11:37.72847  wrq.ifr_name = rai4
2025-11-06T13:11:37.72848 
2025-11-06T13:11:37.72849  wrq.ifr_name = rai0
2025-11-06T13:11:37.72850 
2025-11-06T13:11:37.72850  wrq.ifr_name = rai0
2025-11-06T13:11:37.72850 
2025-11-06T13:11:37.72851  wrq.ifr_name = rai4
2025-11-06T13:11:37.72851 
2025-11-06T13:11:37.72852  wrq.ifr_name = rai0
2025-11-06T13:11:37.72852 
2025-11-06T13:11:37.72853  wrq.ifr_name = rai0
2025-11-06T13:11:37.72853 
2025-11-06T13:11:37.72853  wrq.ifr_name = rai4
2025-11-06T13:11:37.72854 
2025-11-06T13:11:37.72854  wrq.ifr_name = rai0
2025-11-06T13:11:37.72855 
2025-11-06T13:11:37.72855  wrq.ifr_name = rai0
2025-11-06T13:11:37.72855 
2025-11-06T13:11:37.72856  wrq.ifr_name = rai4
2025-11-06T13:11:37.72856 
2025-11-06T13:11:37.72857  wrq.ifr_name = rai0
2025-11-06T13:11:37.72857 
2025-11-06T13:11:37.72857  wrq.ifr_name = rai0
2025-11-06T13:11:37.72858 
2025-11-06T13:11:37.72858  wrq.ifr_name = rai4
2025-11-06T13:11:37.72859 
2025-11-06T13:11:37.72859  wrq.ifr_name = rai0
2025-11-06T13:11:37.72859 
2025-11-06T13:11:37.72860  wrq.ifr_name = rai0
2025-11-06T13:11:37.72860 
2025-11-06T13:11:37.72861  wrq.ifr_name = rai4
2025-11-06T13:11:37.72861 
2025-11-06T13:11:37.72862  wrq.ifr_name = rai0
2025-11-06T13:11:37.72862 
2025-11-06T13:11:37.72863  wrq.ifr_name = rai0
2025-11-06T13:11:37.72863 
2025-11-06T13:11:37.72863  wrq.ifr_name = rai4
2025-11-06T13:11:37.72864 
2025-11-06T13:11:37.72864  wrq.ifr_name = rai0
2025-11-06T13:11:37.72865 
2025-11-06T13:11:37.72865  wrq.ifr_name = rai0
2025-11-06T13:11:37.72865 
2025-11-06T13:11:37.72866  wrq.ifr_name = rai0
2025-11-06T13:11:37.72866 
2025-11-06T13:11:37.72867  wrq.ifr_name = rai4
2025-11-06T13:11:37.72867 
2025-11-06T13:11:37.72867  wrq.ifr_name = rai0
2025-11-06T13:11:37.72868 
2025-11-06T13:11:37.72868  wrq.ifr_name = rai0
2025-11-06T13:11:37.72869 
2025-11-06T13:11:37.72869  wrq.ifr_name = rai4
2025-11-06T13:11:37.72869 
2025-11-06T13:11:37.72870  wrq.ifr_name = rai0
2025-11-06T13:11:37.72870 
2025-11-06T13:11:37.72871  wrq.ifr_name = rai0
2025-11-06T13:11:37.72871 
2025-11-06T13:11:37.72871  wrq.ifr_name = rai4
2025-11-06T13:11:37.72872 
2025-11-06T13:11:37.72872  wrq.ifr_name = rai0
2025-11-06T13:11:37.72873 
2025-11-06T13:11:37.72873  wrq.ifr_name = rai0
2025-11-06T13:11:37.72874 
2025-11-06T13:11:37.72874  wrq.ifr_name = rai4
2025-11-06T13:11:37.72874 
2025-11-06T13:11:37.72875  wrq.ifr_name = rai0
2025-11-06T13:11:37.72875 
2025-11-06T13:11:37.72876  wrq.ifr_name = rai0
2025-11-06T13:11:37.72876 
2025-11-06T13:11:37.72876  wrq.ifr_name = rai4
2025-11-06T13:11:37.72877 
2025-11-06T13:11:37.72877  wrq.ifr_name = rai0
2025-11-06T13:11:37.72878 
2025-11-06T13:11:37.72878  wrq.ifr_name = rai0
2025-11-06T13:11:37.72878 
2025-11-06T13:11:37.72879  wrq.ifr_name = rai0
2025-11-06T13:11:37.72879 
2025-11-06T13:11:37.72880  wrq.ifr_name = rai4
2025-11-06T13:11:37.72880 
2025-11-06T13:11:37.72880  wrq.ifr_name = rai0
2025-11-06T13:11:37.72881 
2025-11-06T13:11:37.72881  wrq.ifr_name = rai0
2025-11-06T13:11:37.72882 
2025-11-06T13:11:37.72885  wrq.ifr_name = rai4
2025-11-06T13:11:37.72886 
2025-11-06T13:11:37.81154  wrq.ifr_name = hal_platform_get_accesscontrol_value get device_info_get_web_app.cgi failed
2025-11-06T13:11:37.81851 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:11:37.82520 hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T13:11:37.82534 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:11:37.82539 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:11:37.82544 hal_platform_get_intsetting_value get value by hwindex fail key FirewallTranslation rc = -1 
2025-11-06T13:11:37.82565 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:11:37.82603 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:11:37.82617 hal_platform_get_intsetting_value get value by Default fail key FirewallTranslation rc = -1 
2025-11-06T13:11:37.83308 hal_platform_get_accesscontrol_value get open_service_function_web_app.cgi failed
2025-11-06T13:11:37.84781 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:11:37.85137 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:11:37.85226 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:11:37.85227 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:11:37.86196 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:11:37.87593 hal_platform_get_accesscontrol_value get overview_get_web_app.cgi failed
2025-11-06T13:11:37.88683 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:11:37.89299 hal_platform_get_accesscontrol_value get dashboard_device_status_web_app.cgi failed
2025-11-06T13:11:37.92335 [33m[2025/11/06 14:08:28:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:11:37.92336 [33m[2025/11/06 14:08:28:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:11:37.92336 [33m[2025/11/06 14:08:28:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:11:37.92337 [33m[2025/11/06 14:08:28:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:11:37.92337 [33m[2025/11/06 14:08:28:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:11:37.92338 [33m[2025/11/06 14:08:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:11:37.92338 [33m[2025/11/06 14:08:37:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:11:37.92339 [33m[2025/11/06 14:08:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:11:37.92339 [33m[2025/11/06 14:08:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:11:37.92342 [33m[2025/11/06 14:11:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:11:38.00559 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:11:38.00560 [33m[2025/11/06 14:08:28:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:11:38.00561 [33m[2025/11/06 14:08:28:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:11:38.00561 [33m[2025/11/06 14:08:28:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:11:38.00562 [33m[2025/11/06 14:08:28:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:11:38.00562 [33m[2025/11/06 14:08:28:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:11:38.00563 [33m[2025/11/06 14:11:37:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:11:38.00563 [33m[2025/11/06 14:11:37:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:11:38.00564 [33m[2025/11/06 14:11:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:11:38.00566 [33m[2025/11/06 14:11:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:11:38.00568 [33m[2025/11/06 14:11:38:   smi_tr69.cpphal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T13:11:38.06984 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:11:38.07158 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:11:38.07246 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:11:38.07248 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:11:38.07678 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:11:38.08323 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:11:38.17775 [33m[2025/11/06 14:11:37:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:11:38.17776 [33m[2025/11/06 14:11:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:11:38.17777 [33m[2025/11/06 14:11:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:11:38.17777 [33m[2025/11/06 14:11:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:11:38.17778 [33m[2025/11/06 14:11:38:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:11:38.17778 [33m[2025/11/06 14:11:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:11:38.17778 [33m[2025/11/06 14:11:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:11:38.17779 [33m[2025/11/06 14:11:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:11:38.17779 [33m[2025/11/06 14:11:38:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:11:38.17782 [33m[2025/11/06 14:11:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:11:38.17863 [33m[2025/11/06 14:11:38:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:11:38.17864 [33m[2025/11/06 14:11:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:11:38.17864 [33m[2025/11/06 14:11:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:11:38.17865 [33m[2025/11/06 14:11:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:11:38.17865 [33m[2025/11/06 14:11:38:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:11:38.17866 [33m[2025/11/06 14:11:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:11:38.17866 [33m[2025/11/06 14:11:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:11:38.17868 [33m[2025/11/06 14:11:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:11:38.17868 [33m[2025/11/06 14:11:38:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:11:38.17871 [33m[2025/11/06 14:11:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get login_web_app.cgi failed
2025-11-06T13:11:44.59030 hal_platform_get_accesscontrol_value get login_web_app.cgi failed
2025-11-06T13:11:54.63377 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:12:04.63377 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:12:14.06164 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:12:14.10032 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:12:14.10160 :  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:12:14.10161 [33m[2025/11/06 14:08:37:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:12:14.10161 [33m[2025/11/06 14:08:37:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:12:14.10162 [33m[2025/11/06 14:08:37:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:12:14.10162 [33m[2025/11/06 14:11:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:12:14.10163 [33m[2025/11/06 14:11:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:12:14.10163 [33m[2025/11/06 14:11:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:12:14.10164 [33m[2025/11/06 14:11:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:12:14.10164 [33m[2025/11/06 14:12:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:12:14.10166 [33m[2025/11/06 14:12:14:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:12:14.10168 [33m[2025/11/06 14:12:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:12:14.10661 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:12:14.39766 hal_platform_get_accesscontrol_value get wlan_config_status_web_app.cgi failed
2025-11-06T13:12:14.40426 hal_platform_get_accesscontrol_value get Group2-wlan_config_status_web_app.cgi failed
2025-11-06T13:12:24.13729 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:12:25.46840 hal_platform_get_accesscontrol_value get lan_ipv4_status_web_app.cgi failed
2025-11-06T13:12:25.47468 hal_platform_get_accesscontrol_value get Group2-lan_ipv4_status_web_app.cgi failed
2025-11-06T13:12:25.71180 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:12:31.11353 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:12:31.11356 
2025-11-06T13:12:31.11365 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:12:31.11654 1762434751: Socket error on client mosq-wyyYWRZFbFaOdSOI35, disconnecting.
2025-11-06T13:12:31.15417 1762434751: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:12:31.15430 1762434751: New client connected from 127.0.0.1 as mosq-mOGMi2jssi55MkWBO6 (p2, c1, k60).
2025-11-06T13:12:34.11383 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:12:34.11386 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:12:34.13760 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:12:41.38555 hal_platform_get_accesscontrol_value get lan_ipv4_web_app.cgi failed
2025-11-06T13:12:41.38673 [33m[2025/11/06 14:12:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:12:41.38674 [33m[2025/11/06 14:12:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:12:41.38675 [33m[2025/11/06 14:12:14:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:12:41.38675 [33m[2025/11/06 14:12:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:12:41.38676 [33m[2025/11/06 14:12:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:12:41.38676 [33m[2025/11/06 14:12:25:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:12:41.38677 [33m[2025/11/06 14:12:25:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:12:41.38677 [33m[2025/11/06 14:12:25:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:12:41.38681 [33m[2025/11/06 14:12:25:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:12:41.38683 [33m[2025/11/06 14:12:41:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:12:41.39255 hal_platform_get_accesscontrol_value get Group2-lan_ipv4_web_app.cgi?config failed
2025-11-06T13:12:41.39259 hal_platform_get_accesscontrol_value get Default Group2-lan_ipv4_web_app.cgi?config failed
2025-11-06T13:12:41.39468 hal_platform_get_accesscontrol_value get Group2-lan_ipv4_web_app.cgi failed
2025-11-06T13:12:41.39647 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:12:42.04650 hal_platform_get_accesscontrol_value get lan_ipv4_status_web_app.cgi failed
2025-11-06T13:12:42.13633 hal_platform_get_accesscontrol_value get Group2-lan_ipv4_status_web_app.cgi failed
2025-11-06T13:12:42.36252 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:12:43.16003 14:12:43 Warn: ignored an event of type "Attrib"
2025-11-06T13:12:43.17804 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T13:12:43.18528 14:12:43 Warn: ignored an event of type "Attrib"
2025-11-06T13:12:43.18712 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T13:12:43.19213 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T13:12:43.20047 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T13:12:44.13747 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:12:54.13855 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:13:04.14181 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:13:14.13654 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:13:24.14246 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:13:34.14069 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:14:37.80278 rai0
2025-11-06T13:14:37.80279 
2025-11-06T13:14:37.80280  wrq.ifr_name = rai0
2025-11-06T13:14:37.80280 
2025-11-06T13:14:37.80280  wrq.ifr_name = rai4
2025-11-06T13:14:37.80281 
2025-11-06T13:14:37.80281  wrq.ifr_name = rai0
2025-11-06T13:14:37.80282 
2025-11-06T13:14:37.80282  wrq.ifr_name = rai0
2025-11-06T13:14:37.80282 
2025-11-06T13:14:37.80283  wrq.ifr_name = rai4
2025-11-06T13:14:37.80283 
2025-11-06T13:14:37.80284  wrq.ifr_name = rai0
2025-11-06T13:14:37.80284 
2025-11-06T13:14:37.80284  wrq.ifr_name = rai0
2025-11-06T13:14:37.80285 
2025-11-06T13:14:37.80285  wrq.ifr_name = rai4
2025-11-06T13:14:37.80286 
2025-11-06T13:14:37.80286  wrq.ifr_name = rai0
2025-11-06T13:14:37.80287 
2025-11-06T13:14:37.80287  wrq.ifr_name = rai0
2025-11-06T13:14:37.80287 
2025-11-06T13:14:37.80288  wrq.ifr_name = rai4
2025-11-06T13:14:37.80288 
2025-11-06T13:14:37.80288  wrq.ifr_name = rai0
2025-11-06T13:14:37.80289 
2025-11-06T13:14:37.80289  wrq.ifr_name = rai0
2025-11-06T13:14:37.80290 
2025-11-06T13:14:37.80290  wrq.ifr_name = rai4
2025-11-06T13:14:37.80292 
2025-11-06T13:14:37.80292  wrq.ifr_name = rai0
2025-11-06T13:14:37.80292 
2025-11-06T13:14:37.80293  wrq.ifr_name = rai0
2025-11-06T13:14:37.80293 
2025-11-06T13:14:37.80294  wrq.ifr_name = rai4
2025-11-06T13:14:37.80294 
2025-11-06T13:14:37.80294  wrq.ifr_name = rai0
2025-11-06T13:14:37.80295 
2025-11-06T13:14:37.80295  wrq.ifr_name = rai0
2025-11-06T13:14:37.80296 
2025-11-06T13:14:37.80296  wrq.ifr_name = rai4
2025-11-06T13:14:37.80296 
2025-11-06T13:14:37.80297  wrq.ifr_name = rai0
2025-11-06T13:14:37.80297 
2025-11-06T13:14:37.80298  wrq.ifr_name = rai0
2025-11-06T13:14:37.80298 
2025-11-06T13:14:37.80298  wrq.ifr_name = rai4
2025-11-06T13:14:37.80299 
2025-11-06T13:14:37.80299  wrq.ifr_name = rai0
2025-11-06T13:14:37.80300 
2025-11-06T13:14:37.80300  wrq.ifr_name = rai0
2025-11-06T13:14:37.80300 
2025-11-06T13:14:37.80301  wrq.ifr_name = rai4
2025-11-06T13:14:37.80301 
2025-11-06T13:14:37.80302  wrq.ifr_name = rai0
2025-11-06T13:14:37.80302 
2025-11-06T13:14:37.80302  wrq.ifr_name = rai0
2025-11-06T13:14:37.80305 
2025-11-06T13:14:37.80305  wrq.ifr_name = rai4
2025-11-06T13:14:37.80306 
2025-11-06T13:14:37.80306  wrq.ifr_name = rai0
2025-11-06T13:14:37.80307 
2025-11-06T13:14:37.80307  wrq.ifr_name = rai0
2025-11-06T13:14:37.80307 
2025-11-06T13:14:37.80308  wrq.ifr_name = rai4
2025-11-06T13:14:37.80308 
2025-11-06T13:14:37.80309  wrq.ifr_name = rai0
2025-11-06T13:14:37.80309 
2025-11-06T13:14:37.80309  wrq.ifr_name = rai0
2025-11-06T13:14:37.80310 
2025-11-06T13:14:37.80310  wrq.ifr_name = rai4
2025-11-06T13:14:37.80311 
2025-11-06T13:14:37.80311  wrq.ifr_name = rai0
2025-11-06T13:14:37.80311 
2025-11-06T13:14:37.80312  wrq.ifr_name = rai0
2025-11-06T13:14:37.80312 
2025-11-06T13:14:37.80313  wrq.ifr_name = rai4
2025-11-06T13:14:37.80313 
2025-11-06T13:14:37.80313  wrq.ifr_name = rai0
2025-11-06T13:14:37.80314 
2025-11-06T13:14:37.80314  wrq.ifr_name = rai0
2025-11-06T13:14:37.80315 
2025-11-06T13:14:37.80315  wrq.ifr_name = rai4
2025-11-06T13:14:37.80315 
2025-11-06T13:14:37.80316  wrq.ifr_name = rai0
2025-11-06T13:14:37.80317 
2025-11-06T13:14:37.80317  wrq.ifr_name = rai0
2025-11-06T13:14:37.80317 
2025-11-06T13:14:37.80318  wrq.ifr_name = rai4
2025-11-06T13:14:37.80318 
2025-11-06T13:14:37.80319  wrq.ifr_name = rai0
2025-11-06T13:14:37.80319 
2025-11-06T13:14:37.80321  wrq.ifr_name = rai0
2025-11-06T13:14:37.80321 
2025-11-06T13:16:24.49578  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T13:17:31.11317 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:17:31.11318 
2025-11-06T13:17:31.11318 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:17:31.11409 1762435051: Socket error on client mosq-mOGMi2jssi55MkWBO6, disconnecting.
2025-11-06T13:17:31.15600 1762435051: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:17:31.15623 1762435051: New client connected from 127.0.0.1 as mosq-FtLj7yXNOXbg5FzVpu (p2, c1, k60).
2025-11-06T13:17:34.11341 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:17:34.11344 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:17:37.80745 rai4
2025-11-06T13:17:37.80746 
2025-11-06T13:17:37.80746  wrq.ifr_name = rai0
2025-11-06T13:17:37.80746 
2025-11-06T13:17:37.80747  wrq.ifr_name = rai0
2025-11-06T13:17:37.80747 
2025-11-06T13:17:37.80748  wrq.ifr_name = rai4
2025-11-06T13:17:37.80748 
2025-11-06T13:17:37.80748  wrq.ifr_name = rai0
2025-11-06T13:17:37.80749 
2025-11-06T13:17:37.80749  wrq.ifr_name = rai0
2025-11-06T13:17:37.80750 
2025-11-06T13:17:37.80750  wrq.ifr_name = rai4
2025-11-06T13:17:37.80751 
2025-11-06T13:17:37.80751  wrq.ifr_name = rai0
2025-11-06T13:17:37.80751 
2025-11-06T13:17:37.80752  wrq.ifr_name = rai0
2025-11-06T13:17:37.80752 
2025-11-06T13:17:37.80753  wrq.ifr_name = rai0
2025-11-06T13:17:37.80753 
2025-11-06T13:17:37.80753  wrq.ifr_name = rai4
2025-11-06T13:17:37.80754 
2025-11-06T13:17:37.80754  wrq.ifr_name = rai0
2025-11-06T13:17:37.80755 
2025-11-06T13:17:37.80755  wrq.ifr_name = rai0
2025-11-06T13:17:37.80755 
2025-11-06T13:17:37.80756  wrq.ifr_name = rai4
2025-11-06T13:17:37.80756 
2025-11-06T13:17:37.80757  wrq.ifr_name = rai0
2025-11-06T13:17:37.80758 
2025-11-06T13:17:37.80758  wrq.ifr_name = rai0
2025-11-06T13:17:37.80759 
2025-11-06T13:17:37.80759  wrq.ifr_name = rai4
2025-11-06T13:17:37.80760 
2025-11-06T13:17:37.80760  wrq.ifr_name = rai0
2025-11-06T13:17:37.80760 
2025-11-06T13:17:37.80761  wrq.ifr_name = rai0
2025-11-06T13:17:37.80761 
2025-11-06T13:17:37.80762  wrq.ifr_name = rai4
2025-11-06T13:17:37.80762 
2025-11-06T13:17:37.80762  wrq.ifr_name = rai0
2025-11-06T13:17:37.80763 
2025-11-06T13:17:37.80763  wrq.ifr_name = rai0
2025-11-06T13:17:37.80764 
2025-11-06T13:17:37.80764  wrq.ifr_name = rai0
2025-11-06T13:17:37.80764 
2025-11-06T13:17:37.80765  wrq.ifr_name = rai4
2025-11-06T13:17:37.80765 
2025-11-06T13:17:37.80766  wrq.ifr_name = rai0
2025-11-06T13:17:37.80766 
2025-11-06T13:17:37.80766  wrq.ifr_name = rai0
2025-11-06T13:17:37.80767 
2025-11-06T13:17:37.80767  wrq.ifr_name = rai4
2025-11-06T13:17:37.80768 
2025-11-06T13:17:37.80768  wrq.ifr_name = rai0
2025-11-06T13:17:37.80768 
2025-11-06T13:17:37.80769  wrq.ifr_name = rai0
2025-11-06T13:17:37.80771 
2025-11-06T13:17:37.80771  wrq.ifr_name = rai4
2025-11-06T13:17:37.80771 
2025-11-06T13:17:37.80772  wrq.ifr_name = rai0
2025-11-06T13:17:37.80772 
2025-11-06T13:17:37.80773  wrq.ifr_name = rai0
2025-11-06T13:17:37.80773 
2025-11-06T13:17:37.80773  wrq.ifr_name = rai4
2025-11-06T13:17:37.80774 
2025-11-06T13:17:37.80774  wrq.ifr_name = rai0
2025-11-06T13:17:37.80775 
2025-11-06T13:17:37.80775  wrq.ifr_name = rai0
2025-11-06T13:17:37.80775 
2025-11-06T13:17:37.80776  wrq.ifr_name = rai4
2025-11-06T13:17:37.80776 
2025-11-06T13:17:37.80777  wrq.ifr_name = rai0
2025-11-06T13:17:37.80777 
2025-11-06T13:17:37.80777  wrq.ifr_name = rai0
2025-11-06T13:17:37.80778 
2025-11-06T13:17:37.80778  wrq.ifr_name = rai4
2025-11-06T13:17:37.80779 
2025-11-06T13:17:37.80779  wrq.ifr_name = rai0
2025-11-06T13:17:37.80779 
2025-11-06T13:17:37.80780  wrq.ifr_name = rai0
2025-11-06T13:17:37.80780 
2025-11-06T13:17:37.80781  wrq.ifr_name = rai4
2025-11-06T13:17:37.80781 
2025-11-06T13:17:37.80781  wrq.ifr_name = rai0
2025-11-06T13:17:37.80782 
2025-11-06T13:17:37.80783  wrq.ifr_name = rai0
2025-11-06T13:17:37.80783 
2025-11-06T13:17:37.80783  wrq.ifr_name = rai4
2025-11-06T13:17:37.80784 
2025-11-06T13:17:37.80784  wrq.ifr_name = rai0
2025-11-06T13:17:37.80785 
2025-11-06T13:17:37.80787  wrq.ifr_name = rai0
2025-11-06T13:17:37.80787 
2025-11-06T13:18:34.53725  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T13:19:22.16539 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T13:19:22.17257 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T13:20:20.53293 Enter wdev_btm_resp_event_process
2025-11-06T13:20:28.13769 
2025-11-06T13:20:28.13770 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13770 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13771 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13771 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13772 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13772 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13773 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13773 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13773 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13774 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13774 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13775 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13777 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13777 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13778 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13778 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13778 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13779 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13781 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13781 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13782 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13782 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13783 rgw_getWanStats wan_name=eth0
2025-11-06T13:20:28.13783 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13784 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13784 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13784 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13785 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13785 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13786 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13786 port_name is not eth0 or eth1!
2025-11-06T13:20:28.13790 port_name is not eth0 or eth1!
2025-11-06T13:20:38.01588 port_name is not eth0 or eth1!rai4
2025-11-06T13:20:38.01589 
2025-11-06T13:20:38.01589  wrq.ifr_name = rai0
2025-11-06T13:20:38.01589 
2025-11-06T13:20:38.01590  wrq.ifr_name = rai0
2025-11-06T13:20:38.01590 
2025-11-06T13:20:38.01591  wrq.ifr_name = rai4
2025-11-06T13:20:38.01591 
2025-11-06T13:20:38.01591  wrq.ifr_name = rai0
2025-11-06T13:20:38.01592 
2025-11-06T13:20:38.01592  wrq.ifr_name = rai0
2025-11-06T13:20:38.01593 
2025-11-06T13:20:38.01593  wrq.ifr_name = rai4
2025-11-06T13:20:38.01594 
2025-11-06T13:20:38.01594  wrq.ifr_name = rai0
2025-11-06T13:20:38.01594 
2025-11-06T13:20:38.01595  wrq.ifr_name = rai0
2025-11-06T13:20:38.01595 
2025-11-06T13:20:38.01596  wrq.ifr_name = rai4
2025-11-06T13:20:38.01596 
2025-11-06T13:20:38.01596  wrq.ifr_name = rai0
2025-11-06T13:20:38.01597 
2025-11-06T13:20:38.01597  wrq.ifr_name = rai0
2025-11-06T13:20:38.01598 
2025-11-06T13:20:38.01598  wrq.ifr_name = rai4
2025-11-06T13:20:38.01598 
2025-11-06T13:20:38.01599  wrq.ifr_name = rai0
2025-11-06T13:20:38.01599 
2025-11-06T13:20:38.01601  wrq.ifr_name = rai0
2025-11-06T13:20:38.01601 
2025-11-06T13:20:38.01601  wrq.ifr_name = rai4
2025-11-06T13:20:38.01602 
2025-11-06T13:20:38.01602  wrq.ifr_name = rai0
2025-11-06T13:20:38.01603 
2025-11-06T13:20:38.01603  wrq.ifr_name = rai0
2025-11-06T13:20:38.01604 
2025-11-06T13:20:38.01604  wrq.ifr_name = rai4
2025-11-06T13:20:38.01604 
2025-11-06T13:20:38.01605  wrq.ifr_name = rai0
2025-11-06T13:20:38.01605 
2025-11-06T13:20:38.01606  wrq.ifr_name = rai0
2025-11-06T13:20:38.01610 
2025-11-06T13:20:38.01610  wrq.ifr_name = rai4
2025-11-06T13:20:38.01611 
2025-11-06T13:20:38.01611  wrq.ifr_name = rai0
2025-11-06T13:20:38.01612 
2025-11-06T13:20:38.01612  wrq.ifr_name = rai0
2025-11-06T13:20:38.01612 
2025-11-06T13:20:38.01613  wrq.ifr_name = rai4
2025-11-06T13:20:38.01613 
2025-11-06T13:20:38.01614  wrq.ifr_name = rai0
2025-11-06T13:20:38.01614 
2025-11-06T13:20:38.01614  wrq.ifr_name = rai0
2025-11-06T13:20:38.01615 
2025-11-06T13:20:38.01615  wrq.ifr_name = rai4
2025-11-06T13:20:38.01616 
2025-11-06T13:20:38.01617  wrq.ifr_name = rai0
2025-11-06T13:20:38.01617 
2025-11-06T13:20:38.01618  wrq.ifr_name = rai0
2025-11-06T13:20:38.01618 
2025-11-06T13:20:38.01618  wrq.ifr_name = rai4
2025-11-06T13:20:38.01619 
2025-11-06T13:20:38.01619  wrq.ifr_name = rai0
2025-11-06T13:20:38.01620 
2025-11-06T13:20:38.01620  wrq.ifr_name = rai0
2025-11-06T13:20:38.01620 
2025-11-06T13:20:38.01621  wrq.ifr_name = rai4
2025-11-06T13:20:38.01621 
2025-11-06T13:20:38.01622  wrq.ifr_name = rai0
2025-11-06T13:20:38.01622 
2025-11-06T13:20:38.01622  wrq.ifr_name = rai0
2025-11-06T13:20:38.01623 
2025-11-06T13:20:38.01623  wrq.ifr_name = rai4
2025-11-06T13:20:38.01624 
2025-11-06T13:20:38.01624  wrq.ifr_name = rai0
2025-11-06T13:20:38.01625 
2025-11-06T13:20:38.01625  wrq.ifr_name = rai0
2025-11-06T13:20:38.01625 
2025-11-06T13:20:38.01626  wrq.ifr_name = rai4
2025-11-06T13:20:38.01626 
2025-11-06T13:20:38.01627  wrq.ifr_name = rai0
2025-11-06T13:20:38.01627 
2025-11-06T13:20:38.01627  wrq.ifr_name = rai0
2025-11-06T13:20:38.01628 
2025-11-06T13:20:38.01629  wrq.ifr_name = rai4
2025-11-06T13:20:38.01629 
2025-11-06T13:20:38.01629  wrq.ifr_name = rai0
2025-11-06T13:20:38.01630 
2025-11-06T13:20:38.01632  wrq.ifr_name = rai0
2025-11-06T13:20:38.01632 
2025-11-06T13:20:38.01633  wrq.ifr_name = rai4
2025-11-06T13:20:38.01633 
2025-11-06T13:20:38.01634  wrq.ifr_name = rai0
2025-11-06T13:20:38.01634 
2025-11-06T13:22:07.04637  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T13:22:31.11365 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:22:31.11368 
2025-11-06T13:22:31.11370 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:22:31.11719 1762435351: Socket error on client mosq-FtLj7yXNOXbg5FzVpu, disconnecting.
2025-11-06T13:22:31.15513 1762435351: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:22:31.15525 1762435351: New client connected from 127.0.0.1 as mosq-XGoO8P1zZiHcoKckQh (p2, c1, k60).
2025-11-06T13:22:34.11386 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:22:34.11389 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:23:52.81283 rai0
2025-11-06T13:23:52.81284 
2025-11-06T13:23:52.81285  wrq.ifr_name = rai4
2025-11-06T13:23:52.81285 
2025-11-06T13:23:52.81285  wrq.ifr_name = rai0
2025-11-06T13:23:52.81286 
2025-11-06T13:23:52.81286  wrq.ifr_name = rai0
2025-11-06T13:23:52.81287 
2025-11-06T13:23:52.81287  wrq.ifr_name = rai4
2025-11-06T13:23:52.81287 
2025-11-06T13:23:52.81288  wrq.ifr_name = rai0
2025-11-06T13:23:52.81288 
2025-11-06T13:23:52.81289  wrq.ifr_name = rai0
2025-11-06T13:23:52.81289 
2025-11-06T13:23:52.81289  wrq.ifr_name = rai4
2025-11-06T13:23:52.81290 
2025-11-06T13:23:52.81290  wrq.ifr_name = rai0
2025-11-06T13:23:52.81291 
2025-11-06T13:23:52.81291  wrq.ifr_name = rai0
2025-11-06T13:23:52.81291 
2025-11-06T13:23:52.81292  wrq.ifr_name = rai4
2025-11-06T13:23:52.81292 
2025-11-06T13:23:52.81293  wrq.ifr_name = rai0
2025-11-06T13:23:52.81293 
2025-11-06T13:23:52.81293  wrq.ifr_name = rai0
2025-11-06T13:23:52.81294 
2025-11-06T13:23:52.81294  wrq.ifr_name = rai4
2025-11-06T13:23:52.81295 
2025-11-06T13:23:52.81295  wrq.ifr_name = rai0
2025-11-06T13:23:52.81296 
2025-11-06T13:23:52.81297  wrq.ifr_name = rai0
2025-11-06T13:23:52.81297 
2025-11-06T13:23:52.81298  wrq.ifr_name = rai4
2025-11-06T13:23:52.81298 
2025-11-06T13:23:52.81299  wrq.ifr_name = rai0
2025-11-06T13:23:52.81299 
2025-11-06T13:23:52.81299  wrq.ifr_name = rai0
2025-11-06T13:23:52.81300 
2025-11-06T13:23:52.81300  wrq.ifr_name = rai4
2025-11-06T13:23:52.81301 
2025-11-06T13:23:52.81301  wrq.ifr_name = rai0
2025-11-06T13:23:52.81301 
2025-11-06T13:23:52.81302  wrq.ifr_name = rai0
2025-11-06T13:23:52.81302 
2025-11-06T13:23:52.81303  wrq.ifr_name = rai4
2025-11-06T13:23:52.81303 
2025-11-06T13:23:52.81303  wrq.ifr_name = rai0
2025-11-06T13:23:52.81304 
2025-11-06T13:23:52.81304  wrq.ifr_name = rai0
2025-11-06T13:23:52.81305 
2025-11-06T13:23:52.81305  wrq.ifr_name = rai4
2025-11-06T13:23:52.81305 
2025-11-06T13:23:52.81306  wrq.ifr_name = rai0
2025-11-06T13:23:52.81306 
2025-11-06T13:23:52.81307  wrq.ifr_name = rai0
2025-11-06T13:23:52.81307 
2025-11-06T13:23:52.81307  wrq.ifr_name = rai4
2025-11-06T13:23:52.81308 
2025-11-06T13:23:52.81308  wrq.ifr_name = rai0
2025-11-06T13:23:52.81309 
2025-11-06T13:23:52.81309  wrq.ifr_name = rai0
2025-11-06T13:23:52.81310 
2025-11-06T13:23:52.81310  wrq.ifr_name = rai4
2025-11-06T13:23:52.81310 
2025-11-06T13:23:52.81311  wrq.ifr_name = rai0
2025-11-06T13:23:52.81311 
2025-11-06T13:23:52.81312  wrq.ifr_name = rai0
2025-11-06T13:23:52.81312 
2025-11-06T13:23:52.81312  wrq.ifr_name = rai4
2025-11-06T13:23:52.81313 
2025-11-06T13:23:52.81313  wrq.ifr_name = rai0
2025-11-06T13:23:52.81314 
2025-11-06T13:23:52.81314  wrq.ifr_name = rai0
2025-11-06T13:23:52.81314 
2025-11-06T13:23:52.81315  wrq.ifr_name = rai4
2025-11-06T13:23:52.81315 
2025-11-06T13:23:52.81316  wrq.ifr_name = rai0
2025-11-06T13:23:52.81316 
2025-11-06T13:23:52.81316  wrq.ifr_name = rai0
2025-11-06T13:23:52.81317 
2025-11-06T13:23:52.81317  wrq.ifr_name = rai4
2025-11-06T13:23:52.81318 
2025-11-06T13:23:52.81318  wrq.ifr_name = rai0
2025-11-06T13:23:52.81318 
2025-11-06T13:23:52.81319  wrq.ifr_name = rai0
2025-11-06T13:23:52.81320 
2025-11-06T13:23:52.81320  wrq.ifr_name = rai4
2025-11-06T13:23:52.81320 
2025-11-06T13:23:52.81321  wrq.ifr_name = rai0
2025-11-06T13:23:52.81321 
2025-11-06T13:23:52.81322  wrq.ifr_name = rai0
2025-11-06T13:23:52.81322 
2025-11-06T13:23:52.81324  wrq.ifr_name = rai4
2025-11-06T13:23:52.81324 
2025-11-06T13:24:00.57409  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T13:25:46.56517 Enter wdev_btm_resp_event_process
2025-11-06T13:26:52.93703 rai0
2025-11-06T13:26:52.93704 
2025-11-06T13:26:52.93705  wrq.ifr_name = rai0
2025-11-06T13:26:52.93705 
2025-11-06T13:26:52.93706  wrq.ifr_name = rai4
2025-11-06T13:26:52.93706 
2025-11-06T13:26:52.93706  wrq.ifr_name = rai0
2025-11-06T13:26:52.93707 
2025-11-06T13:26:52.93707  wrq.ifr_name = rai0
2025-11-06T13:26:52.93708 
2025-11-06T13:26:52.93708  wrq.ifr_name = rai4
2025-11-06T13:26:52.93708 
2025-11-06T13:26:52.93709  wrq.ifr_name = rai0
2025-11-06T13:26:52.93709 
2025-11-06T13:26:52.93710  wrq.ifr_name = rai0
2025-11-06T13:26:52.93710 
2025-11-06T13:26:52.93710  wrq.ifr_name = rai4
2025-11-06T13:26:52.93711 
2025-11-06T13:26:52.93711  wrq.ifr_name = rai0
2025-11-06T13:26:52.93712 
2025-11-06T13:26:52.93712  wrq.ifr_name = rai0
2025-11-06T13:26:52.93712 
2025-11-06T13:26:52.93713  wrq.ifr_name = rai4
2025-11-06T13:26:52.93713 
2025-11-06T13:26:52.93714  wrq.ifr_name = rai0
2025-11-06T13:26:52.93714 
2025-11-06T13:26:52.93714  wrq.ifr_name = rai0
2025-11-06T13:26:52.93715 
2025-11-06T13:26:52.93715  wrq.ifr_name = rai4
2025-11-06T13:26:52.93717 
2025-11-06T13:26:52.93717  wrq.ifr_name = rai0
2025-11-06T13:26:52.93718 
2025-11-06T13:26:52.93718  wrq.ifr_name = rai0
2025-11-06T13:26:52.93718 
2025-11-06T13:26:52.93719  wrq.ifr_name = rai4
2025-11-06T13:26:52.93719 
2025-11-06T13:26:52.93720  wrq.ifr_name = rai0
2025-11-06T13:26:52.93720 
2025-11-06T13:26:52.93720  wrq.ifr_name = rai0
2025-11-06T13:26:52.93721 
2025-11-06T13:26:52.93721  wrq.ifr_name = rai4
2025-11-06T13:26:52.93722 
2025-11-06T13:26:52.93722  wrq.ifr_name = rai0
2025-11-06T13:26:52.93722 
2025-11-06T13:26:52.93723  wrq.ifr_name = rai0
2025-11-06T13:26:52.93723 
2025-11-06T13:26:52.93724  wrq.ifr_name = rai4
2025-11-06T13:26:52.93724 
2025-11-06T13:26:52.93724  wrq.ifr_name = rai0
2025-11-06T13:26:52.93725 
2025-11-06T13:26:52.93725  wrq.ifr_name = rai0
2025-11-06T13:26:52.93726 
2025-11-06T13:26:52.93726  wrq.ifr_name = rai4
2025-11-06T13:26:52.93726 
2025-11-06T13:26:52.93727  wrq.ifr_name = rai0
2025-11-06T13:26:52.93727 
2025-11-06T13:26:52.93728  wrq.ifr_name = rai0
2025-11-06T13:26:52.93728 
2025-11-06T13:26:52.93729  wrq.ifr_name = rai4
2025-11-06T13:26:52.93729 
2025-11-06T13:26:52.93730  wrq.ifr_name = rai0
2025-11-06T13:26:52.93730 
2025-11-06T13:26:52.93730  wrq.ifr_name = rai0
2025-11-06T13:26:52.93731 
2025-11-06T13:26:52.93731  wrq.ifr_name = rai4
2025-11-06T13:26:52.93732 
2025-11-06T13:26:52.93732  wrq.ifr_name = rai0
2025-11-06T13:26:52.93732 
2025-11-06T13:26:52.93733  wrq.ifr_name = rai0
2025-11-06T13:26:52.93733 
2025-11-06T13:26:52.93734  wrq.ifr_name = rai4
2025-11-06T13:26:52.93734 
2025-11-06T13:26:52.93734  wrq.ifr_name = rai0
2025-11-06T13:26:52.93735 
2025-11-06T13:26:52.93735  wrq.ifr_name = rai0
2025-11-06T13:26:52.93736 
2025-11-06T13:26:52.93736  wrq.ifr_name = rai4
2025-11-06T13:26:52.93736 
2025-11-06T13:26:52.93737  wrq.ifr_name = rai0
2025-11-06T13:26:52.93737 
2025-11-06T13:26:52.93738  wrq.ifr_name = rai0
2025-11-06T13:26:52.93738 
2025-11-06T13:26:52.93738  wrq.ifr_name = rai4
2025-11-06T13:26:52.93739 
2025-11-06T13:26:52.93739  wrq.ifr_name = rai0
2025-11-06T13:26:52.93740 
2025-11-06T13:26:52.93740  wrq.ifr_name = rai0
2025-11-06T13:26:52.93741 
2025-11-06T13:26:52.93741  wrq.ifr_name = rai4
2025-11-06T13:26:52.93741 
2025-11-06T13:26:52.93742  wrq.ifr_name = rai0
2025-11-06T13:26:52.93742 
2025-11-06T13:26:52.93744  wrq.ifr_name = rai0
2025-11-06T13:26:52.93745 
2025-11-06T13:27:31.11355  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:27:31.11359 
2025-11-06T13:27:31.11360 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:27:31.11740 1762435651: Socket error on client mosq-XGoO8P1zZiHcoKckQh, disconnecting.
2025-11-06T13:27:31.15379 1762435651: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:27:31.15385 1762435651: New client connected from 127.0.0.1 as mosq-ezobj8CA59kqkVcQjQ (p2, c1, k60).
2025-11-06T13:27:32.55355 Enter wdev_btm_resp_event_process
2025-11-06T13:27:34.11379 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:27:34.11382 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:28:52.18286 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T13:28:52.18846 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T13:29:20.58135 Enter wdev_btm_resp_event_process
2025-11-06T13:30:07.91710 rai4
2025-11-06T13:30:07.91711 
2025-11-06T13:30:07.91712  wrq.ifr_name = rai0
2025-11-06T13:30:07.91712 
2025-11-06T13:30:07.91713  wrq.ifr_name = rai0
2025-11-06T13:30:07.91713 
2025-11-06T13:30:07.91713  wrq.ifr_name = rai4
2025-11-06T13:30:07.91714 
2025-11-06T13:30:07.91714  wrq.ifr_name = rai0
2025-11-06T13:30:07.91715 
2025-11-06T13:30:07.91715  wrq.ifr_name = rai0
2025-11-06T13:30:07.91716 
2025-11-06T13:30:07.91716  wrq.ifr_name = rai4
2025-11-06T13:30:07.91716 
2025-11-06T13:30:07.91717  wrq.ifr_name = rai0
2025-11-06T13:30:07.91717 
2025-11-06T13:30:07.91718  wrq.ifr_name = rai0
2025-11-06T13:30:07.91718 
2025-11-06T13:30:07.91718  wrq.ifr_name = rai4
2025-11-06T13:30:07.91719 
2025-11-06T13:30:07.91719  wrq.ifr_name = rai0
2025-11-06T13:30:07.91720 
2025-11-06T13:30:07.91720  wrq.ifr_name = rai0
2025-11-06T13:30:07.91720 
2025-11-06T13:30:07.91721  wrq.ifr_name = rai4
2025-11-06T13:30:07.91721 
2025-11-06T13:30:07.91722  wrq.ifr_name = rai0
2025-11-06T13:30:07.91722 
2025-11-06T13:30:07.91722  wrq.ifr_name = rai0
2025-11-06T13:30:07.91724 
2025-11-06T13:30:07.91725  wrq.ifr_name = rai4
2025-11-06T13:30:07.91725 
2025-11-06T13:30:07.91725  wrq.ifr_name = rai0
2025-11-06T13:30:07.91726 
2025-11-06T13:30:07.91726  wrq.ifr_name = rai0
2025-11-06T13:30:07.91727 
2025-11-06T13:30:07.91727  wrq.ifr_name = rai4
2025-11-06T13:30:07.91727 
2025-11-06T13:30:07.91728  wrq.ifr_name = rai0
2025-11-06T13:30:07.91728 
2025-11-06T13:30:07.91729  wrq.ifr_name = rai0
2025-11-06T13:30:07.91729 
2025-11-06T13:30:07.91729  wrq.ifr_name = rai4
2025-11-06T13:30:07.91730 
2025-11-06T13:30:07.91730  wrq.ifr_name = rai0
2025-11-06T13:30:07.91731 
2025-11-06T13:30:07.91731  wrq.ifr_name = rai0
2025-11-06T13:30:07.91732 
2025-11-06T13:30:07.91732  wrq.ifr_name = rai4
2025-11-06T13:30:07.91732 
2025-11-06T13:30:07.91733  wrq.ifr_name = rai0
2025-11-06T13:30:07.91733 
2025-11-06T13:30:07.91734  wrq.ifr_name = rai0
2025-11-06T13:30:07.91734 
2025-11-06T13:30:07.91734  wrq.ifr_name = rai4
2025-11-06T13:30:07.91735 
2025-11-06T13:30:07.91735  wrq.ifr_name = rai0
2025-11-06T13:30:07.91736 
2025-11-06T13:30:07.91736  wrq.ifr_name = rai0
2025-11-06T13:30:07.91737 
2025-11-06T13:30:07.91737  wrq.ifr_name = rai4
2025-11-06T13:30:07.91738 
2025-11-06T13:30:07.91738  wrq.ifr_name = rai0
2025-11-06T13:30:07.91738 
2025-11-06T13:30:07.91739  wrq.ifr_name = rai0
2025-11-06T13:30:07.91739 
2025-11-06T13:30:07.91740  wrq.ifr_name = rai4
2025-11-06T13:30:07.91740 
2025-11-06T13:30:07.91740  wrq.ifr_name = rai0
2025-11-06T13:30:07.91741 
2025-11-06T13:30:07.91741  wrq.ifr_name = rai0
2025-11-06T13:30:07.91742 
2025-11-06T13:30:07.91742  wrq.ifr_name = rai4
2025-11-06T13:30:07.91743 
2025-11-06T13:30:07.91743  wrq.ifr_name = rai0
2025-11-06T13:30:07.91743 
2025-11-06T13:30:07.91744  wrq.ifr_name = rai0
2025-11-06T13:30:07.91744 
2025-11-06T13:30:07.91745  wrq.ifr_name = rai4
2025-11-06T13:30:07.91745 
2025-11-06T13:30:07.91745  wrq.ifr_name = rai0
2025-11-06T13:30:07.91746 
2025-11-06T13:30:07.91746  wrq.ifr_name = rai0
2025-11-06T13:30:07.91747 
2025-11-06T13:30:07.91747  wrq.ifr_name = rai4
2025-11-06T13:30:07.91748 
2025-11-06T13:30:07.91748  wrq.ifr_name = rai0
2025-11-06T13:30:07.91749 
2025-11-06T13:30:07.91749  wrq.ifr_name = rai0
2025-11-06T13:30:07.91749 
2025-11-06T13:30:07.91750  wrq.ifr_name = rai4
2025-11-06T13:30:07.91750 
2025-11-06T13:30:07.91752  wrq.ifr_name = rai0
2025-11-06T13:30:07.91753 
2025-11-06T13:31:06.56203  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T13:32:31.11360 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:32:31.11364 
2025-11-06T13:32:31.11378 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:32:31.11722 1762435951: Socket error on client mosq-ezobj8CA59kqkVcQjQ, disconnecting.
2025-11-06T13:32:31.15393 1762435951: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:32:31.15424 1762435951: New client connected from 127.0.0.1 as mosq-tmepPDVadA8k7xjkRk (p2, c1, k60).
2025-11-06T13:32:34.11373 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:32:34.11376 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:32:52.64696 Enter wdev_btm_resp_event_process
2025-11-06T13:33:22.83764 rai0
2025-11-06T13:33:22.83765 
2025-11-06T13:33:22.83765  wrq.ifr_name = rai4
2025-11-06T13:33:22.83766 
2025-11-06T13:33:22.83766  wrq.ifr_name = rai0
2025-11-06T13:33:22.83767 
2025-11-06T13:33:22.83767  wrq.ifr_name = rai0
2025-11-06T13:33:22.83767 
2025-11-06T13:33:22.83768  wrq.ifr_name = rai4
2025-11-06T13:33:22.83768 
2025-11-06T13:33:22.83769  wrq.ifr_name = rai0
2025-11-06T13:33:22.83769 
2025-11-06T13:33:22.83769  wrq.ifr_name = rai0
2025-11-06T13:33:22.83770 
2025-11-06T13:33:22.83770  wrq.ifr_name = rai4
2025-11-06T13:33:22.83771 
2025-11-06T13:33:22.83771  wrq.ifr_name = rai0
2025-11-06T13:33:22.83771 
2025-11-06T13:33:22.83772  wrq.ifr_name = rai0
2025-11-06T13:33:22.83772 
2025-11-06T13:33:22.83773  wrq.ifr_name = rai4
2025-11-06T13:33:22.83773 
2025-11-06T13:33:22.83773  wrq.ifr_name = rai0
2025-11-06T13:33:22.83774 
2025-11-06T13:33:22.83774  wrq.ifr_name = rai0
2025-11-06T13:33:22.83775 
2025-11-06T13:33:22.83775  wrq.ifr_name = rai4
2025-11-06T13:33:22.83775 
2025-11-06T13:33:22.83776  wrq.ifr_name = rai0
2025-11-06T13:33:22.83777 
2025-11-06T13:33:22.83778  wrq.ifr_name = rai0
2025-11-06T13:33:22.83778 
2025-11-06T13:33:22.83778  wrq.ifr_name = rai4
2025-11-06T13:33:22.83779 
2025-11-06T13:33:22.83779  wrq.ifr_name = rai0
2025-11-06T13:33:22.83780 
2025-11-06T13:33:22.83780  wrq.ifr_name = rai0
2025-11-06T13:33:22.83780 
2025-11-06T13:33:22.83781  wrq.ifr_name = rai4
2025-11-06T13:33:22.83781 
2025-11-06T13:33:22.83782  wrq.ifr_name = rai0
2025-11-06T13:33:22.83782 
2025-11-06T13:33:22.83782  wrq.ifr_name = rai0
2025-11-06T13:33:22.83789 
2025-11-06T13:33:22.83789  wrq.ifr_name = rai4
2025-11-06T13:33:22.83790 
2025-11-06T13:33:22.83790  wrq.ifr_name = rai0
2025-11-06T13:33:22.83790 
2025-11-06T13:33:22.83791  wrq.ifr_name = rai0
2025-11-06T13:33:22.83791 
2025-11-06T13:33:22.83792  wrq.ifr_name = rai4
2025-11-06T13:33:22.83792 
2025-11-06T13:33:22.83792  wrq.ifr_name = rai0
2025-11-06T13:33:22.83793 
2025-11-06T13:33:22.83793  wrq.ifr_name = rai0
2025-11-06T13:33:22.83794 
2025-11-06T13:33:22.83794  wrq.ifr_name = rai4
2025-11-06T13:33:22.83795 
2025-11-06T13:33:22.83796  wrq.ifr_name = rai0
2025-11-06T13:33:22.83796 
2025-11-06T13:33:22.83796  wrq.ifr_name = rai0
2025-11-06T13:33:22.83797 
2025-11-06T13:33:22.83797  wrq.ifr_name = rai4
2025-11-06T13:33:22.83798 
2025-11-06T13:33:22.83798  wrq.ifr_name = rai0
2025-11-06T13:33:22.83798 
2025-11-06T13:33:22.83799  wrq.ifr_name = rai0
2025-11-06T13:33:22.83799 
2025-11-06T13:33:22.83800  wrq.ifr_name = rai4
2025-11-06T13:33:22.83800 
2025-11-06T13:33:22.83800  wrq.ifr_name = rai0
2025-11-06T13:33:22.83801 
2025-11-06T13:33:22.83801  wrq.ifr_name = rai0
2025-11-06T13:33:22.83802 
2025-11-06T13:33:22.83802  wrq.ifr_name = rai4
2025-11-06T13:33:22.83802 
2025-11-06T13:33:22.83803  wrq.ifr_name = rai0
2025-11-06T13:33:22.83803 
2025-11-06T13:33:22.83804  wrq.ifr_name = rai0
2025-11-06T13:33:22.83804 
2025-11-06T13:33:22.83804  wrq.ifr_name = rai4
2025-11-06T13:33:22.83805 
2025-11-06T13:33:22.83805  wrq.ifr_name = rai0
2025-11-06T13:33:22.83806 
2025-11-06T13:33:22.83806  wrq.ifr_name = rai0
2025-11-06T13:33:22.83807 
2025-11-06T13:33:22.83807  wrq.ifr_name = rai4
2025-11-06T13:33:22.83807 
2025-11-06T13:33:22.83808  wrq.ifr_name = rai0
2025-11-06T13:33:22.83808 
2025-11-06T13:33:22.83809  wrq.ifr_name = rai0
2025-11-06T13:33:22.83809 
2025-11-06T13:33:22.83816  wrq.ifr_name = rai4
2025-11-06T13:33:22.83817 
2025-11-06T13:34:38.64597  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T13:36:22.94034 rai0
2025-11-06T13:36:22.94035 
2025-11-06T13:36:22.94036  wrq.ifr_name = rai0
2025-11-06T13:36:22.94036 
2025-11-06T13:36:22.94036  wrq.ifr_name = rai4
2025-11-06T13:36:22.94037 
2025-11-06T13:36:22.94037  wrq.ifr_name = rai0
2025-11-06T13:36:22.94038 
2025-11-06T13:36:22.94038  wrq.ifr_name = rai0
2025-11-06T13:36:22.94039 
2025-11-06T13:36:22.94039  wrq.ifr_name = rai4
2025-11-06T13:36:22.94039 
2025-11-06T13:36:22.94040  wrq.ifr_name = rai0
2025-11-06T13:36:22.94040 
2025-11-06T13:36:22.94041  wrq.ifr_name = rai0
2025-11-06T13:36:22.94041 
2025-11-06T13:36:22.94041  wrq.ifr_name = rai4
2025-11-06T13:36:22.94042 
2025-11-06T13:36:22.94042  wrq.ifr_name = rai0
2025-11-06T13:36:22.94043 
2025-11-06T13:36:22.94043  wrq.ifr_name = rai0
2025-11-06T13:36:22.94043 
2025-11-06T13:36:22.94044  wrq.ifr_name = rai4
2025-11-06T13:36:22.94044 
2025-11-06T13:36:22.94045  wrq.ifr_name = rai0
2025-11-06T13:36:22.94045 
2025-11-06T13:36:22.94045  wrq.ifr_name = rai0
2025-11-06T13:36:22.94046 
2025-11-06T13:36:22.94046  wrq.ifr_name = rai4
2025-11-06T13:36:22.94048 
2025-11-06T13:36:22.94048  wrq.ifr_name = rai0
2025-11-06T13:36:22.94049 
2025-11-06T13:36:22.94049  wrq.ifr_name = rai0
2025-11-06T13:36:22.94049 
2025-11-06T13:36:22.94050  wrq.ifr_name = rai4
2025-11-06T13:36:22.94050 
2025-11-06T13:36:22.94051  wrq.ifr_name = rai0
2025-11-06T13:36:22.94051 
2025-11-06T13:36:22.94051  wrq.ifr_name = rai0
2025-11-06T13:36:22.94052 
2025-11-06T13:36:22.94052  wrq.ifr_name = rai4
2025-11-06T13:36:22.94053 
2025-11-06T13:36:22.94053  wrq.ifr_name = rai0
2025-11-06T13:36:22.94053 
2025-11-06T13:36:22.94054  wrq.ifr_name = rai0
2025-11-06T13:36:22.94054 
2025-11-06T13:36:22.94055  wrq.ifr_name = rai4
2025-11-06T13:36:22.94055 
2025-11-06T13:36:22.94055  wrq.ifr_name = rai0
2025-11-06T13:36:22.94056 
2025-11-06T13:36:22.94056  wrq.ifr_name = rai0
2025-11-06T13:36:22.94057 
2025-11-06T13:36:22.94057  wrq.ifr_name = rai4
2025-11-06T13:36:22.94057 
2025-11-06T13:36:22.94058  wrq.ifr_name = rai0
2025-11-06T13:36:22.94058 
2025-11-06T13:36:22.94059  wrq.ifr_name = rai0
2025-11-06T13:36:22.94059 
2025-11-06T13:36:22.94060  wrq.ifr_name = rai4
2025-11-06T13:36:22.94060 
2025-11-06T13:36:22.94061  wrq.ifr_name = rai0
2025-11-06T13:36:22.94061 
2025-11-06T13:36:22.94061  wrq.ifr_name = rai0
2025-11-06T13:36:22.94062 
2025-11-06T13:36:22.94062  wrq.ifr_name = rai4
2025-11-06T13:36:22.94063 
2025-11-06T13:36:22.94063  wrq.ifr_name = rai0
2025-11-06T13:36:22.94063 
2025-11-06T13:36:22.94064  wrq.ifr_name = rai0
2025-11-06T13:36:22.94064 
2025-11-06T13:36:22.94065  wrq.ifr_name = rai4
2025-11-06T13:36:22.94065 
2025-11-06T13:36:22.94065  wrq.ifr_name = rai0
2025-11-06T13:36:22.94066 
2025-11-06T13:36:22.94066  wrq.ifr_name = rai0
2025-11-06T13:36:22.94067 
2025-11-06T13:36:22.94067  wrq.ifr_name = rai4
2025-11-06T13:36:22.94067 
2025-11-06T13:36:22.94068  wrq.ifr_name = rai0
2025-11-06T13:36:22.94068 
2025-11-06T13:36:22.94069  wrq.ifr_name = rai0
2025-11-06T13:36:22.94069 
2025-11-06T13:36:22.94069  wrq.ifr_name = rai4
2025-11-06T13:36:22.94070 
2025-11-06T13:36:22.94070  wrq.ifr_name = rai0
2025-11-06T13:36:22.94071 
2025-11-06T13:36:22.94071  wrq.ifr_name = rai0
2025-11-06T13:36:22.94072 
2025-11-06T13:36:22.94072  wrq.ifr_name = rai4
2025-11-06T13:36:22.94073 
2025-11-06T13:36:22.94073  wrq.ifr_name = rai0
2025-11-06T13:36:22.94073 
2025-11-06T13:36:22.94075  wrq.ifr_name = rai0
2025-11-06T13:36:22.94076 
2025-11-06T13:36:24.62187  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T13:36:29.71685 
2025-11-06T13:36:29.71686 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71686 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71687 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71687 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71687 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71688 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71688 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71689 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71689 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71690 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71690 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71691 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71691 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71691 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71692 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71692 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71693 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71693 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71697 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71697 rgw_getWanStats wan_name=eth0
2025-11-06T13:36:29.71697 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71698 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71698 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71699 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71699 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71700 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71700 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71700 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71701 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71701 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71702 port_name is not eth0 or eth1!
2025-11-06T13:36:29.71704 port_name is not eth0 or eth1!
2025-11-06T13:37:31.11343 port_name is not eth0 or eth1!timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:37:31.11347 
2025-11-06T13:37:31.11356 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:37:31.11719 1762436251: Socket error on client mosq-tmepPDVadA8k7xjkRk, disconnecting.
2025-11-06T13:37:31.15451 1762436251: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:37:31.15474 1762436251: New client connected from 127.0.0.1 as mosq-v1wh4IZp9UZtNfEj3t (p2, c1, k60).
2025-11-06T13:37:34.11350 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:37:34.11351 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:38:13.06131 Enter wdev_btm_resp_event_process
2025-11-06T13:38:22.20283 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T13:38:22.20892 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T13:39:37.81724 rai4
2025-11-06T13:39:37.81725 
2025-11-06T13:39:37.81725  wrq.ifr_name = rai0
2025-11-06T13:39:37.81726 
2025-11-06T13:39:37.81726  wrq.ifr_name = rai0
2025-11-06T13:39:37.81727 
2025-11-06T13:39:37.81727  wrq.ifr_name = rai4
2025-11-06T13:39:37.81727 
2025-11-06T13:39:37.81728  wrq.ifr_name = rai0
2025-11-06T13:39:37.81728 
2025-11-06T13:39:37.81729  wrq.ifr_name = rai0
2025-11-06T13:39:37.81729 
2025-11-06T13:39:37.81729  wrq.ifr_name = rai4
2025-11-06T13:39:37.81730 
2025-11-06T13:39:37.81730  wrq.ifr_name = rai0
2025-11-06T13:39:37.81731 
2025-11-06T13:39:37.81731  wrq.ifr_name = rai0
2025-11-06T13:39:37.81731 
2025-11-06T13:39:37.81732  wrq.ifr_name = rai4
2025-11-06T13:39:37.81732 
2025-11-06T13:39:37.81733  wrq.ifr_name = rai0
2025-11-06T13:39:37.81733 
2025-11-06T13:39:37.81733  wrq.ifr_name = rai0
2025-11-06T13:39:37.81734 
2025-11-06T13:39:37.81734  wrq.ifr_name = rai4
2025-11-06T13:39:37.81735 
2025-11-06T13:39:37.81735  wrq.ifr_name = rai0
2025-11-06T13:39:37.81735 
2025-11-06T13:39:37.81736  wrq.ifr_name = rai0
2025-11-06T13:39:37.81741 
2025-11-06T13:39:37.81742  wrq.ifr_name = rai4
2025-11-06T13:39:37.81742 
2025-11-06T13:39:37.81742  wrq.ifr_name = rai0
2025-11-06T13:39:37.81743 
2025-11-06T13:39:37.81743  wrq.ifr_name = rai0
2025-11-06T13:39:37.81744 
2025-11-06T13:39:37.81744  wrq.ifr_name = rai4
2025-11-06T13:39:37.81744 
2025-11-06T13:39:37.81745  wrq.ifr_name = rai0
2025-11-06T13:39:37.81745 
2025-11-06T13:39:37.81746  wrq.ifr_name = rai0
2025-11-06T13:39:37.81746 
2025-11-06T13:39:37.81746  wrq.ifr_name = rai4
2025-11-06T13:39:37.81747 
2025-11-06T13:39:37.81747  wrq.ifr_name = rai0
2025-11-06T13:39:37.81748 
2025-11-06T13:39:37.81748  wrq.ifr_name = rai0
2025-11-06T13:39:37.81748 
2025-11-06T13:39:37.81749  wrq.ifr_name = rai4
2025-11-06T13:39:37.81749 
2025-11-06T13:39:37.81750  wrq.ifr_name = rai0
2025-11-06T13:39:37.81750 
2025-11-06T13:39:37.81751  wrq.ifr_name = rai0
2025-11-06T13:39:37.81751 
2025-11-06T13:39:37.81751  wrq.ifr_name = rai4
2025-11-06T13:39:37.81752 
2025-11-06T13:39:37.81752  wrq.ifr_name = rai0
2025-11-06T13:39:37.81755 
2025-11-06T13:39:37.81755  wrq.ifr_name = rai0
2025-11-06T13:39:37.81756 
2025-11-06T13:39:37.81756  wrq.ifr_name = rai4
2025-11-06T13:39:37.81756 
2025-11-06T13:39:37.81757  wrq.ifr_name = rai0
2025-11-06T13:39:37.81757 
2025-11-06T13:39:37.81758  wrq.ifr_name = rai0
2025-11-06T13:39:37.81758 
2025-11-06T13:39:37.81758  wrq.ifr_name = rai4
2025-11-06T13:39:37.81759 
2025-11-06T13:39:37.81759  wrq.ifr_name = rai0
2025-11-06T13:39:37.81760 
2025-11-06T13:39:37.81760  wrq.ifr_name = rai0
2025-11-06T13:39:37.81760 
2025-11-06T13:39:37.81761  wrq.ifr_name = rai4
2025-11-06T13:39:37.81761 
2025-11-06T13:39:37.81762  wrq.ifr_name = rai0
2025-11-06T13:39:37.81762 
2025-11-06T13:39:37.81762  wrq.ifr_name = rai0
2025-11-06T13:39:37.81763 
2025-11-06T13:39:37.81763  wrq.ifr_name = rai4
2025-11-06T13:39:37.81764 
2025-11-06T13:39:37.81764  wrq.ifr_name = rai0
2025-11-06T13:39:37.81764 
2025-11-06T13:39:37.81765  wrq.ifr_name = rai0
2025-11-06T13:39:37.81765 
2025-11-06T13:39:37.81766  wrq.ifr_name = rai4
2025-11-06T13:39:37.81766 
2025-11-06T13:39:37.81767  wrq.ifr_name = rai0
2025-11-06T13:39:37.81767 
2025-11-06T13:39:37.81768  wrq.ifr_name = rai0
2025-11-06T13:39:37.81768 
2025-11-06T13:39:37.81768  wrq.ifr_name = rai4
2025-11-06T13:39:37.81769 
2025-11-06T13:39:37.81771  wrq.ifr_name = rai0
2025-11-06T13:39:37.81771 
2025-11-06T13:39:56.68976  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T13:41:42.77695 Enter wdev_btm_resp_event_process
2025-11-06T13:42:31.11346 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:42:31.11349 
2025-11-06T13:42:31.11372 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:42:31.12130 1762436551: Socket error on client mosq-v1wh4IZp9UZtNfEj3t, disconnecting.
2025-11-06T13:42:31.15790 1762436551: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:42:31.15803 1762436551: New client connected from 127.0.0.1 as mosq-c7rdi369Yco6dkFDEJ (p2, c1, k60).
2025-11-06T13:42:34.11396 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:42:34.11400 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:42:37.95248 rai0
2025-11-06T13:42:37.95249 
2025-11-06T13:42:37.95250  wrq.ifr_name = rai4
2025-11-06T13:42:37.95250 
2025-11-06T13:42:37.95250  wrq.ifr_name = rai0
2025-11-06T13:42:37.95251 
2025-11-06T13:42:37.95251  wrq.ifr_name = rai0
2025-11-06T13:42:37.95252 
2025-11-06T13:42:37.95252  wrq.ifr_name = rai4
2025-11-06T13:42:37.95252 
2025-11-06T13:42:37.95253  wrq.ifr_name = rai0
2025-11-06T13:42:37.95253 
2025-11-06T13:42:37.95254  wrq.ifr_name = rai0
2025-11-06T13:42:37.95254 
2025-11-06T13:42:37.95254  wrq.ifr_name = rai4
2025-11-06T13:42:37.95255 
2025-11-06T13:42:37.95255  wrq.ifr_name = rai0
2025-11-06T13:42:37.95256 
2025-11-06T13:42:37.95256  wrq.ifr_name = rai0
2025-11-06T13:42:37.95257 
2025-11-06T13:42:37.95257  wrq.ifr_name = rai4
2025-11-06T13:42:37.95257 
2025-11-06T13:42:37.95258  wrq.ifr_name = rai0
2025-11-06T13:42:37.95258 
2025-11-06T13:42:37.95259  wrq.ifr_name = rai0
2025-11-06T13:42:37.95259 
2025-11-06T13:42:37.95259  wrq.ifr_name = rai4
2025-11-06T13:42:37.95260 
2025-11-06T13:42:37.95260  wrq.ifr_name = rai0
2025-11-06T13:42:37.95262 
2025-11-06T13:42:37.95262  wrq.ifr_name = rai0
2025-11-06T13:42:37.95263 
2025-11-06T13:42:37.95263  wrq.ifr_name = rai4
2025-11-06T13:42:37.95263 
2025-11-06T13:42:37.95264  wrq.ifr_name = rai0
2025-11-06T13:42:37.95264 
2025-11-06T13:42:37.95265  wrq.ifr_name = rai0
2025-11-06T13:42:37.95265 
2025-11-06T13:42:37.95265  wrq.ifr_name = rai4
2025-11-06T13:42:37.95266 
2025-11-06T13:42:37.95266  wrq.ifr_name = rai0
2025-11-06T13:42:37.95267 
2025-11-06T13:42:37.95267  wrq.ifr_name = rai0
2025-11-06T13:42:37.95267 
2025-11-06T13:42:37.95268  wrq.ifr_name = rai4
2025-11-06T13:42:37.95268 
2025-11-06T13:42:37.95269  wrq.ifr_name = rai0
2025-11-06T13:42:37.95269 
2025-11-06T13:42:37.95269  wrq.ifr_name = rai0
2025-11-06T13:42:37.95270 
2025-11-06T13:42:37.95270  wrq.ifr_name = rai4
2025-11-06T13:42:37.95271 
2025-11-06T13:42:37.95271  wrq.ifr_name = rai0
2025-11-06T13:42:37.95271 
2025-11-06T13:42:37.95272  wrq.ifr_name = rai0
2025-11-06T13:42:37.95272 
2025-11-06T13:42:37.95273  wrq.ifr_name = rai4
2025-11-06T13:42:37.95278 
2025-11-06T13:42:37.95278  wrq.ifr_name = rai0
2025-11-06T13:42:37.95279 
2025-11-06T13:42:37.95279  wrq.ifr_name = rai0
2025-11-06T13:42:37.95279 
2025-11-06T13:42:37.95280  wrq.ifr_name = rai4
2025-11-06T13:42:37.95280 
2025-11-06T13:42:37.95281  wrq.ifr_name = rai0
2025-11-06T13:42:37.95281 
2025-11-06T13:42:37.95282  wrq.ifr_name = rai0
2025-11-06T13:42:37.95282 
2025-11-06T13:42:37.95282  wrq.ifr_name = rai4
2025-11-06T13:42:37.95283 
2025-11-06T13:42:37.95283  wrq.ifr_name = rai0
2025-11-06T13:42:37.95284 
2025-11-06T13:42:37.95284  wrq.ifr_name = rai0
2025-11-06T13:42:37.95284 
2025-11-06T13:42:37.95285  wrq.ifr_name = rai4
2025-11-06T13:42:37.95285 
2025-11-06T13:42:37.95286  wrq.ifr_name = rai0
2025-11-06T13:42:37.95286 
2025-11-06T13:42:37.95286  wrq.ifr_name = rai0
2025-11-06T13:42:37.95287 
2025-11-06T13:42:37.95287  wrq.ifr_name = rai4
2025-11-06T13:42:37.95288 
2025-11-06T13:42:37.95288  wrq.ifr_name = rai0
2025-11-06T13:42:37.95288 
2025-11-06T13:42:37.95289  wrq.ifr_name = rai0
2025-11-06T13:42:37.95290 
2025-11-06T13:42:37.95290  wrq.ifr_name = rai4
2025-11-06T13:42:37.95290 
2025-11-06T13:42:37.95291  wrq.ifr_name = rai0
2025-11-06T13:42:37.95291 
2025-11-06T13:42:37.95292  wrq.ifr_name = rai0
2025-11-06T13:42:37.95292 
2025-11-06T13:42:37.95294  wrq.ifr_name = rai4
2025-11-06T13:42:37.95295 
2025-11-06T13:43:28.76583  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T13:45:14.75019 Enter wdev_btm_resp_event_process
2025-11-06T13:45:38.04447 rai0
2025-11-06T13:45:38.04448 
2025-11-06T13:45:38.04448  wrq.ifr_name = rai0
2025-11-06T13:45:38.04449 
2025-11-06T13:45:38.04449  wrq.ifr_name = rai4
2025-11-06T13:45:38.04449 
2025-11-06T13:45:38.04450  wrq.ifr_name = rai0
2025-11-06T13:45:38.04450 
2025-11-06T13:45:38.04451  wrq.ifr_name = rai0
2025-11-06T13:45:38.04451 
2025-11-06T13:45:38.04451  wrq.ifr_name = rai4
2025-11-06T13:45:38.04452 
2025-11-06T13:45:38.04452  wrq.ifr_name = rai0
2025-11-06T13:45:38.04453 
2025-11-06T13:45:38.04453  wrq.ifr_name = rai0
2025-11-06T13:45:38.04453 
2025-11-06T13:45:38.04454  wrq.ifr_name = rai4
2025-11-06T13:45:38.04454 
2025-11-06T13:45:38.04455  wrq.ifr_name = rai0
2025-11-06T13:45:38.04455 
2025-11-06T13:45:38.04456  wrq.ifr_name = rai0
2025-11-06T13:45:38.04456 
2025-11-06T13:45:38.04456  wrq.ifr_name = rai4
2025-11-06T13:45:38.04457 
2025-11-06T13:45:38.04457  wrq.ifr_name = rai0
2025-11-06T13:45:38.04458 
2025-11-06T13:45:38.04458  wrq.ifr_name = rai0
2025-11-06T13:45:38.04458 
2025-11-06T13:45:38.04459  wrq.ifr_name = rai4
2025-11-06T13:45:38.04460 
2025-11-06T13:45:38.04461  wrq.ifr_name = rai0
2025-11-06T13:45:38.04461 
2025-11-06T13:45:38.04461  wrq.ifr_name = rai0
2025-11-06T13:45:38.04462 
2025-11-06T13:45:38.04462  wrq.ifr_name = rai4
2025-11-06T13:45:38.04463 
2025-11-06T13:45:38.04463  wrq.ifr_name = rai0
2025-11-06T13:45:38.04464 
2025-11-06T13:45:38.04464  wrq.ifr_name = rai0
2025-11-06T13:45:38.04464 
2025-11-06T13:45:38.04465  wrq.ifr_name = rai4
2025-11-06T13:45:38.04465 
2025-11-06T13:45:38.04466  wrq.ifr_name = rai0
2025-11-06T13:45:38.04466 
2025-11-06T13:45:38.04466  wrq.ifr_name = rai0
2025-11-06T13:45:38.04467 
2025-11-06T13:45:38.04467  wrq.ifr_name = rai4
2025-11-06T13:45:38.04468 
2025-11-06T13:45:38.04468  wrq.ifr_name = rai0
2025-11-06T13:45:38.04468 
2025-11-06T13:45:38.04469  wrq.ifr_name = rai0
2025-11-06T13:45:38.04469 
2025-11-06T13:45:38.04470  wrq.ifr_name = rai4
2025-11-06T13:45:38.04470 
2025-11-06T13:45:38.04470  wrq.ifr_name = rai0
2025-11-06T13:45:38.04471 
2025-11-06T13:45:38.04471  wrq.ifr_name = rai0
2025-11-06T13:45:38.04474 
2025-11-06T13:45:38.04474  wrq.ifr_name = rai4
2025-11-06T13:45:38.04475 
2025-11-06T13:45:38.04475  wrq.ifr_name = rai0
2025-11-06T13:45:38.04475 
2025-11-06T13:45:38.04476  wrq.ifr_name = rai0
2025-11-06T13:45:38.04476 
2025-11-06T13:45:38.04477  wrq.ifr_name = rai4
2025-11-06T13:45:38.04477 
2025-11-06T13:45:38.04478  wrq.ifr_name = rai0
2025-11-06T13:45:38.04478 
2025-11-06T13:45:38.04478  wrq.ifr_name = rai0
2025-11-06T13:45:38.04479 
2025-11-06T13:45:38.04479  wrq.ifr_name = rai4
2025-11-06T13:45:38.04480 
2025-11-06T13:45:38.04480  wrq.ifr_name = rai0
2025-11-06T13:45:38.04480 
2025-11-06T13:45:38.04481  wrq.ifr_name = rai0
2025-11-06T13:45:38.04481 
2025-11-06T13:45:38.04482  wrq.ifr_name = rai4
2025-11-06T13:45:38.04482 
2025-11-06T13:45:38.04482  wrq.ifr_name = rai0
2025-11-06T13:45:38.04483 
2025-11-06T13:45:38.04483  wrq.ifr_name = rai0
2025-11-06T13:45:38.04484 
2025-11-06T13:45:38.04484  wrq.ifr_name = rai4
2025-11-06T13:45:38.04484 
2025-11-06T13:45:38.04485  wrq.ifr_name = rai0
2025-11-06T13:45:38.04486 
2025-11-06T13:45:38.04486  wrq.ifr_name = rai0
2025-11-06T13:45:38.04486 
2025-11-06T13:45:38.04487  wrq.ifr_name = rai4
2025-11-06T13:45:38.04487 
2025-11-06T13:45:38.04488  wrq.ifr_name = rai0
2025-11-06T13:45:38.04488 
2025-11-06T13:45:38.04490  wrq.ifr_name = rai0
2025-11-06T13:45:38.04490 
2025-11-06T13:45:52.42923  wrq.ifr_name = hal_platform_get_accesscontrol_value get device_info_get_web_app.cgi failed
2025-11-06T13:45:52.43276 hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T13:45:52.43351 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:45:52.43459 hal_platform_get_accesscontrol_value get open_service_function_web_app.cgi failed
2025-11-06T13:45:52.43748 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:45:52.43757 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:45:52.43763 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:45:52.43768 hal_platform_get_intsetting_value get value by hwindex fail key FirewallTranslation rc = -1 
2025-11-06T13:45:52.43789 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:45:52.43794 hal_platform_get_encrypted_info get FirewallTranslation in /etc/intsetting.fo failed
2025-11-06T13:45:52.43804 hal_platform_get_intsetting_value get value by Default fail key FirewallTranslation rc = -1 
2025-11-06T13:45:52.44100 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:45:52.44231 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:45:52.44232 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:45:52.44635 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:45:52.45352 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:45:52.49173 hal_platform_get_accesscontrol_value get overview_get_web_app.cgi failed
2025-11-06T13:45:52.49583 hal_platform_get_accesscontrol_value get dashboard_device_status_web_app.cgi failed
2025-11-06T13:45:52.57180 hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T13:45:52.57374 \n"
2025-11-06T13:45:52.57375 [33m[2025/11/06 14:11:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:52.57375 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:45:52.57376 [33m[2025/11/06 14:45:52:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:45:52.57376 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:45:52.57377 [33m[2025/11/06 14:45:52:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:52.57377 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:45:52.57378 [33m[2025/11/06 14:45:52:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:45:52.57378 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:45:52.57381 [33m[2025/11/06 14:45:52:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:52.57381 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:45:52.57383 [33m[2025/11/06 14:45:52:   smi_util.cpp:  548654336672\n"
2025-11-06T13:45:52.57646 [33m[2025/11/06 14:11:38:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:52.57646 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:45:52.57647 [33m[2025/11/06 14:45:52:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:45:52.57647 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:45:52.57648 [33m[2025/11/06 14:45:52:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:52.57648 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:45:52.57649 [33m[2025/11/06 14:45:52:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:45:52.57649 [33m[2025/11/06 14:45:52:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:52.57651 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:45:52.57652 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:45:52.57654 [33m[2025/11/06 14:45:52:   smi_util.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:45:52.58068 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:45:52.58154 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:45:52.58156 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:45:52.58522 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:45:52.59201 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:45:59.50899 hal_platform_get_accesscontrol_value get login_web_app.cgi failed
2025-11-06T13:45:59.54079 hal_platform_get_accesscontrol_value get login_web_app.cgi failed
2025-11-06T13:45:59.54993 [33m[2025/11/06 14:12:41:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:45:59.54994 [33m[2025/11/06 14:12:41:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.54995 [33m[2025/11/06 14:12:41:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:45:59.54995 [33m[2025/11/06 14:12:42:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:45:59.54996 [33m[2025/11/06 14:12:42:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:45:59.54996 [33m[2025/11/06 14:12:42:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:45:59.54997 [33m[2025/11/06 14:12:42:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.54997 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:45:59.54998 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:45:59.55001 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:45:59.60222 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:45:59.60276 hal_platform_get_accesscontrol_value get lan_status_web_app.cgi failed
2025-11-06T13:45:59.60965 hal_platform_get_accesscontrol_value get fastmile_statistics_status_web_app.cgi failed
2025-11-06T13:45:59.61364 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:45:59.61465 hal_platform_get_accesscontrol_value get status_get_web_app.cgi failed
2025-11-06T13:45:59.61662 \n"
2025-11-06T13:45:59.61663 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.61664 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:45:59.61664 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:45:59.61665 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:45:59.61665 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.61666 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:45:59.61667 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T13:45:59.61667 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617497248\n"
2025-11-06T13:45:59.61669 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.61670 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:45:59.61672 [33m[2025/11/06 14:45:59:   smi_util.cpp:  hal_platform_get_accesscontrol_value get volte_info_status_web_app.cgi failed
2025-11-06T13:45:59.61975 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi?lan failed
2025-11-06T13:45:59.61976 hal_platform_get_accesscontrol_value get Default Group2-lan_status_web_app.cgi?lan failed
2025-11-06T13:45:59.62225 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi failed
2025-11-06T13:45:59.62380 hal_platform_get_accesscontrol_value get Group2-fastmile_statistics_status_web_app.cgi failed
2025-11-06T13:45:59.62465 29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:45:59.62466 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:45:59.62467 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.62467 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:45:59.62468 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:45:59.62468 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:45:59.62469 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.62469 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:45:59.62469 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T13:45:59.62471 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617497248\n"
2025-11-06T13:45:59.62473 [33m[2025/11/06 14:45:59:   smi_tr69.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:45:59.62994 hal_platform_get_accesscontrol_value get Group2-volte_info_status_web_app.cgi failed
2025-11-06T13:45:59.63179 hal_platform_get_accesscontrol_value get Group2-status_get_web_app.cgi failed
2025-11-06T13:45:59.76672 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:45:59.77165 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:45:59.77585 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:45:59.78191 <analyze_reply>: DbusSend error='org.freedesktop.DBus.Error.ServiceUnknown', msg='com.nokia.hb.voiceAgent'
2025-11-06T13:45:59.78215 :  38][0m ERROR: "cfgRpc_handle returns error, terminate!\n"
2025-11-06T13:45:59.78216 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=17, path \n"
2025-11-06T13:45:59.78217 [33m[2025/11/06 13:53:57:   smi_util.cpp:  29][0m INFO: "Create thread = 547604748960 successfully."
2025-11-06T13:45:59.78217 [33m[2025/11/06 13:53:57:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547604748960\n"
2025-11-06T13:45:59.78218 [33m[2025/11/06 13:53:57:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.78219 [46;31m[2025/11/06 13:53:57:   smi_tr69.cpp:  38][0m ERROR: "cfgRpc_handle returns error, terminate!\n"
2025-11-06T13:45:59.78220 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=17, path \n"
2025-11-06T13:45:59.78220 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 547604748960 successfully."
2025-11-06T13:45:59.78221 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.78223 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547604748960\n"
2025-11-06T13:45:59.78226 [46;31m[2025/11/06 14:45:59:   smi_tr69.cpp:  38][0m ERROR: "cfgRpc_handle returns error, terminate!\n"
2025-11-06T13:45:59.79971 29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:45:59.79972 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:45:59.79972 [33m[2025/11/06 14:45:52:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.79973 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:45:59.79973 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:45:59.79974 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:45:59.79974 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.79975 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:45:59.79975 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:45:59.79977 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:45:59.79979 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.86092 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:45:59.86093 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:45:59.86094 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:45:59.86094 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.86095 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:45:59.86095 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:45:59.86096 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:45:59.86096 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:45:59.86098 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:45:59.86101 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:00.16767 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:00.16768 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:00.16768 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:00.16769 [33m[2025/11/06 14:45:59:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:00.16769 [33m[2025/11/06 14:45:59:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:00.16770 [33m[2025/11/06 14:45:59:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:00.16770 [33m[2025/11/06 14:46:00:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:00.16771 [33m[2025/11/06 14:46:00:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:00.16771 [33m[2025/11/06 14:46:00:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:00.16774 [33m[2025/11/06 14:46:00:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:03.40935 [33m[2025/11/06 14:46:00hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T13:46:03.41420 :  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:46:03.41422 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:46:03.41422 [33m[2025/11/06 14:45:52:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:03.41423 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:46:03.41423 [33m[2025/11/06 14:45:52:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:46:03.41424 [33m[2025/11/06 14:45:52:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:03.41425 [33m[2025/11/06 14:45:52:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:46:03.41425 [33m[2025/11/06 14:46:03:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:46:03.41426 [33m[2025/11/06 14:46:03:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:46:03.41428 [33m[2025/11/06 14:46:03:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:46:03.41430 [33m[2025/11/06 14:46:03:   hal_platform_get_accesscontrol_value get overview_get_web_app.cgi failed
2025-11-06T13:46:03.41586 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:46:03.41803 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:46:03.41912 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:46:03.41913 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:46:03.42058 hal_platform_get_accesscontrol_value get dashboard_device_status_web_app.cgi failed
2025-11-06T13:46:03.42288 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:46:03.42914 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:46:03.53019 :   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:03.53020 [33m[2025/11/06 14:46:00:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:03.53021 [33m[2025/11/06 14:46:00:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:03.53021 [33m[2025/11/06 14:46:00:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:03.53022 [33m[2025/11/06 14:46:03:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:03.53022 [33m[2025/11/06 14:46:03:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:03.53023 [33m[2025/11/06 14:46:03:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:03.53023 [33m[2025/11/06 14:46:03:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:03.53024 [33m[2025/11/06 14:46:03:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:03.53027 [33m[2025/11/06 14:46:03:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:03.53029 [33m[2025/11/06 14:46:03:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:46:04.98224 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:46:04.98725 hal_platform_get_accesscontrol_value get lan_status_web_app.cgi failed
2025-11-06T13:46:04.99462 hal_platform_get_accesscontrol_value get volte_info_status_web_app.cgi failed
2025-11-06T13:46:04.99653 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:46:04.99875 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi?lan failed
2025-11-06T13:46:04.99879 hal_platform_get_accesscontrol_value get Default Group2-lan_status_web_app.cgi?lan failed
2025-11-06T13:46:05.00004 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi failed
2025-11-06T13:46:05.00118 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:46:05.00121 hal_platform_get_accesscontrol_value get status_get_web_app.cgi failed
2025-11-06T13:46:05.00177 : 358][0m INFO: "Receive get message"
2025-11-06T13:46:05.00178 [33m[2025/11/06 14:46:04:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:46:05.00179 [33m[2025/11/06 14:46:04:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:46:05.00179 [33m[2025/11/06 14:46:04:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:46:05.00180 [33m[2025/11/06 14:46:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:05.00180 [33m[2025/11/06 14:46:04:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:05.00181 [33m[2025/11/06 14:46:04:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T13:46:05.00181 [33m[2025/11/06 14:46:04:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617497248\n"
2025-11-06T13:46:05.00182 [33m[2025/11/06 14:46:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:05.00184 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:46:05.00186 [33m[2025/11/06 14:46:05:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:46:05.00849 hal_platform_get_accesscontrol_value get fastmile_statistics_status_web_app.cgi failed
2025-11-06T13:46:05.01048 hal_platform_get_accesscontrol_value get Group2-status_get_web_app.cgi failed
2025-11-06T13:46:05.01270 hal_platform_get_accesscontrol_value get Group2-volte_info_status_web_app.cgi failed
2025-11-06T13:46:05.02362 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:46:05.02745 hal_platform_get_accesscontrol_value get Group2-fastmile_statistics_status_web_app.cgi failed
2025-11-06T13:46:05.02801 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:46:05.03150 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:46:05.06362 <analyze_reply>: DbusSend error='org.freedesktop.DBus.Error.ServiceUnknown', msg='com.nokia.hb.voiceAgent'
2025-11-06T13:46:05.06494 547904019104\n"
2025-11-06T13:46:05.06495 [33m[2025/11/06 14:46:03:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:05.06495 [33m[2025/11/06 14:46:03:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:05.06496 [33m[2025/11/06 14:46:03:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:05.06496 [33m[2025/11/06 14:46:03:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:05.06497 [33m[2025/11/06 14:46:03:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:05.06497 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:05.06498 [33m[2025/11/06 14:46:05:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:05.06498 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:05.06500 [33m[2025/11/06 14:46:05:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:05.06500 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:05.06502 [33m[2025/11/06 14:46:05:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:05.24199 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:05.24200 [33m[2025/11/06 14:46:05:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:05.24200 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:05.24201 [33m[2025/11/06 14:46:05:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:05.24202 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:05.24202 [33m[2025/11/06 14:46:05:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:05.24202 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:05.24203 [33m[2025/11/06 14:46:05:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:05.24205 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:05.24207 [33m[2025/11/06 14:46:05:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:05.53908 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:05.53909 [33m[2025/11/06 14:46:05:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:05.53910 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:05.53910 [33m[2025/11/06 14:46:05:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:05.53911 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:05.53911 [33m[2025/11/06 14:46:05:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:05.53912 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:05.53912 [33m[2025/11/06 14:46:05:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:05.53914 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:05.53916 [33m[2025/11/06 14:46:05:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104hal_platform_get_accesscontrol_value get overview_get_web_app.cgi failed
2025-11-06T13:46:08.74218 hal_platform_get_accesscontrol_value get dashboard_device_status_web_app.cgi failed
2025-11-06T13:46:08.75653  successfully."
2025-11-06T13:46:08.75654 [33m[2025/11/06 14:46:05:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:08.75654 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:08.75655 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:08.75655 [33m[2025/11/06 14:46:05:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:08.75656 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:08.75656 [33m[2025/11/06 14:46:05:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:08.75657 [33m[2025/11/06 14:46:08:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:46:08.75657 [33m[2025/11/06 14:46:08:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:46:08.75659 [33m[2025/11/06 14:46:08:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:46:08.75661 [33m[2025/11/06 14:46:08:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:08.75750 hal_platform_get_accesscontrol_value get dashboard_device_info_status_web_app.cgi failed
2025-11-06T13:46:08.77888 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:46:08.78057 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:46:08.78143 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:46:08.78144 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:46:08.78502 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:46:08.79181 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:46:08.84230 smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:08.84231 [33m[2025/11/06 14:46:03:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:46:08.84232 [33m[2025/11/06 14:46:03:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:46:08.84232 [33m[2025/11/06 14:46:03:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:08.84233 [33m[2025/11/06 14:46:03:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:46:08.84234 [33m[2025/11/06 14:46:08:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:46:08.84234 [33m[2025/11/06 14:46:08:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:46:08.84235 [33m[2025/11/06 14:46:08:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:46:08.84235 [33m[2025/11/06 14:46:08:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:46:08.84237 [33m[2025/11/06 14:46:08:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:46:08.84240 [33m[2025/11/06 14:46:08:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:46:25.00577 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:46:35.96758 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:46:45.97275 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:46:55.96861 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:47:00.83464 Enter wdev_btm_resp_event_process
2025-11-06T13:47:05.97089 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:47:15.97000 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:47:25.96810 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:47:31.11351 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:47:31.11354 
2025-11-06T13:47:31.11356 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:47:31.11714 1762436851: Socket error on client mosq-c7rdi369Yco6dkFDEJ, disconnecting.
2025-11-06T13:47:31.15602 1762436851: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:47:31.15623 1762436851: New client connected from 127.0.0.1 as mosq-F1qQ9VvK57GdlX3q4M (p2, c1, k60).
2025-11-06T13:47:34.11367 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:47:34.11371 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:47:43.96881 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:47:52.21537 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T13:47:52.22327 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T13:48:17.19335 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:48:22.95344 rai4
2025-11-06T13:48:22.95345 
2025-11-06T13:48:22.95345  wrq.ifr_name = rai0
2025-11-06T13:48:22.95345 
2025-11-06T13:48:22.95346  wrq.ifr_name = rai0
2025-11-06T13:48:22.95346 
2025-11-06T13:48:22.95347  wrq.ifr_name = rai4
2025-11-06T13:48:22.95347 
2025-11-06T13:48:22.95347  wrq.ifr_name = rai0
2025-11-06T13:48:22.95348 
2025-11-06T13:48:22.95348  wrq.ifr_name = rai0
2025-11-06T13:48:22.95349 
2025-11-06T13:48:22.95349  wrq.ifr_name = rai4
2025-11-06T13:48:22.95349 
2025-11-06T13:48:22.95350  wrq.ifr_name = rai4
2025-11-06T13:48:22.95350 
2025-11-06T13:48:22.95351  wrq.ifr_name = rai0
2025-11-06T13:48:22.95351 
2025-11-06T13:48:22.95351  wrq.ifr_name = rai0
2025-11-06T13:48:22.95352 
2025-11-06T13:48:22.95352  wrq.ifr_name = rai4
2025-11-06T13:48:22.95353 
2025-11-06T13:48:22.95353  wrq.ifr_name = rai4
2025-11-06T13:48:22.95353 
2025-11-06T13:48:22.95354  wrq.ifr_name = rai0
2025-11-06T13:48:22.95354 
2025-11-06T13:48:22.95355  wrq.ifr_name = rai0
2025-11-06T13:48:22.95355 
2025-11-06T13:48:22.95355  wrq.ifr_name = rai4
2025-11-06T13:48:22.95357 
2025-11-06T13:48:22.95358  wrq.ifr_name = rai0
2025-11-06T13:48:22.95358 
2025-11-06T13:48:22.95358  wrq.ifr_name = rai0
2025-11-06T13:48:22.95359 
2025-11-06T13:48:22.95359  wrq.ifr_name = rai4
2025-11-06T13:48:22.95360 
2025-11-06T13:48:22.95360  wrq.ifr_name = rai0
2025-11-06T13:48:22.95360 
2025-11-06T13:48:22.95361  wrq.ifr_name = rai0
2025-11-06T13:48:22.95361 
2025-11-06T13:48:22.95362  wrq.ifr_name = rai4
2025-11-06T13:48:22.95362 
2025-11-06T13:48:22.95362  wrq.ifr_name = rai0
2025-11-06T13:48:22.95363 
2025-11-06T13:48:22.95363  wrq.ifr_name = rai0
2025-11-06T13:48:22.95364 
2025-11-06T13:48:22.95364  wrq.ifr_name = rai4
2025-11-06T13:48:22.95364 
2025-11-06T13:48:22.95365  wrq.ifr_name = rai0
2025-11-06T13:48:22.95365 
2025-11-06T13:48:22.95366  wrq.ifr_name = rai0
2025-11-06T13:48:22.95366 
2025-11-06T13:48:22.95366  wrq.ifr_name = rai4
2025-11-06T13:48:22.95367 
2025-11-06T13:48:22.95367  wrq.ifr_name = rai0
2025-11-06T13:48:22.95368 
2025-11-06T13:48:22.95368  wrq.ifr_name = rai0
2025-11-06T13:48:22.95369 
2025-11-06T13:48:22.95369  wrq.ifr_name = rai4
2025-11-06T13:48:22.95370 
2025-11-06T13:48:22.95370  wrq.ifr_name = rai0
2025-11-06T13:48:22.95370 
2025-11-06T13:48:22.95371  wrq.ifr_name = rai0
2025-11-06T13:48:22.95371 
2025-11-06T13:48:22.95372  wrq.ifr_name = rai4
2025-11-06T13:48:22.95372 
2025-11-06T13:48:22.95372  wrq.ifr_name = rai0
2025-11-06T13:48:22.95373 
2025-11-06T13:48:22.95373  wrq.ifr_name = rai0
2025-11-06T13:48:22.95374 
2025-11-06T13:48:22.95374  wrq.ifr_name = rai4
2025-11-06T13:48:22.95374 
2025-11-06T13:48:22.95375  wrq.ifr_name = rai0
2025-11-06T13:48:22.95375 
2025-11-06T13:48:22.95376  wrq.ifr_name = rai0
2025-11-06T13:48:22.95376 
2025-11-06T13:48:22.95376  wrq.ifr_name = rai4
2025-11-06T13:48:22.95377 
2025-11-06T13:48:22.95377  wrq.ifr_name = rai0
2025-11-06T13:48:22.95378 
2025-11-06T13:48:22.95378  wrq.ifr_name = rai0
2025-11-06T13:48:22.95378 
2025-11-06T13:48:22.95379  wrq.ifr_name = rai4
2025-11-06T13:48:22.95379 
2025-11-06T13:48:22.95380  wrq.ifr_name = rai0
2025-11-06T13:48:22.95382 
2025-11-06T13:48:22.95382  wrq.ifr_name = rai0
2025-11-06T13:48:22.95382 
2025-11-06T13:48:22.95383  wrq.ifr_name = rai4
2025-11-06T13:48:22.95383 
2025-11-06T13:48:22.95384  wrq.ifr_name = rai0
2025-11-06T13:48:22.95384 
2025-11-06T13:48:22.95386  wrq.ifr_name = rai0
2025-11-06T13:48:22.95387 
2025-11-06T13:48:25.00888  wrq.ifr_name = hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:48:27.57788 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:48:27.58647 hal_platform_get_accesscontrol_value get command_no_refresh_web_app.cgi failed
2025-11-06T13:48:27.58775 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:48:27.58776 [33m[2025/11/06 14:46:05:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:48:27.58777 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:48:27.58778 [33m[2025/11/06 14:46:05:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:48:27.58778 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:48:27.58779 [33m[2025/11/06 14:46:05:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:48:27.58779 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:48:27.58780 [33m[2025/11/06 14:46:05:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:48:27.58780 [33m[2025/11/06 14:46:05:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:48:27.58783 [33m[2025/11/06 14:46:05:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:48:27.59180 [33m[2025/11/06 14:48:27hal_platform_get_accesscontrol_value get wifi_schedule_status_web_app.cgi failed
2025-11-06T13:48:27.59324 hal_platform_get_accesscontrol_value get Group2-command_no_refresh_web_app.cgi?gettime failed
2025-11-06T13:48:27.59674 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:48:27.59809 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:48:27.59859 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:48:27.59859 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:48:27.59862 hal_platform_get_accesscontrol_value get Group2-wifi_schedule_status_web_app.cgi failed
2025-11-06T13:48:27.60078 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:48:27.60222 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:48:27.60367 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:48:27.60719 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:48:27.61012 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:48:30.53469 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:48:30.53614 :   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:48:30.53615 [33m[2025/11/06 14:48:27:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:48:30.53616 [33m[2025/11/06 14:48:27:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:48:30.53616 [33m[2025/11/06 14:48:27:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:48:30.53617 [33m[2025/11/06 14:48:27:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:48:30.53617 [33m[2025/11/06 14:48:27:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:48:30.53618 [33m[2025/11/06 14:48:27:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:48:30.53618 [33m[2025/11/06 14:48:27:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:48:30.53619 [33m[2025/11/06 14:48:30:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:48:30.53622 [33m[2025/11/06 14:48:30:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:48:30.53624 [33m[2025/11/06 14:48:30:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:48:30.54117 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:48:30.82498 hal_platform_get_accesscontrol_value get wlan_config_status_web_app.cgi failed
2025-11-06T13:48:30.83183 hal_platform_get_accesscontrol_value get Group2-wlan_config_status_web_app.cgi?v=11ac failed
2025-11-06T13:48:31.08805 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:48:32.06013 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:48:32.06742 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:48:32.35789 hal_platform_get_accesscontrol_value get wlan_config_status_web_app.cgi failed
2025-11-06T13:48:32.35900 [33m[2025/11/06 14:48:30:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:48:32.35901 [33m[2025/11/06 14:48:30:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:48:32.35902 [33m[2025/11/06 14:48:30:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:48:32.35903 [33m[2025/11/06 14:48:30:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:48:32.35903 [33m[2025/11/06 14:48:30:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:48:32.35904 [33m[2025/11/06 14:48:32:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:48:32.35904 [33m[2025/11/06 14:48:32:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:48:32.35905 [33m[2025/11/06 14:48:32:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:48:32.35905 [33m[2025/11/06 14:48:32:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:48:32.35908 [33m[2025/11/06 14:48:32:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:48:32.36427 hal_platform_get_accesscontrol_value get Group2-wlan_config_status_web_app.cgi failed
2025-11-06T13:48:37.61429 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:48:46.81448 Enter wdev_btm_resp_event_process
2025-11-06T13:48:47.61182 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:48:57.60759 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:49:04.62047 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:49:04.65281 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:49:04.65965 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:49:06.39277 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:49:06.40208 hal_platform_get_accesscontrol_value get lan_status_web_app.cgi failed
2025-11-06T13:49:06.40350 [33m[2025/11/06 14:48:32:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:49:06.40351 [33m[2025/11/06 14:48:32:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:06.40352 [33m[2025/11/06 14:48:32:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:49:06.40352 [33m[2025/11/06 14:49:04:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:49:06.40353 [33m[2025/11/06 14:49:04:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:49:06.40353 [33m[2025/11/06 14:49:04:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:06.40354 [33m[2025/11/06 14:49:04:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:49:06.40354 [33m[2025/11/06 14:49:06:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:49:06.40355 [33m[2025/11/06 14:49:06:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:49:06.40358 [33m[2025/11/06 14:49:06:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:06.40360 [33m[2025/11/06 14:49:06:   smi_tr69.cpphal_platform_get_accesscontrol_value get statistics_status_web_app.cgi failed
2025-11-06T13:49:06.40855 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi?lan failed
2025-11-06T13:49:06.40858 hal_platform_get_accesscontrol_value get Default Group2-lan_status_web_app.cgi?lan failed
2025-11-06T13:49:06.41084 hal_platform_get_accesscontrol_value get Group2-lan_status_web_app.cgi failed
2025-11-06T13:49:06.41268 hal_platform_get_accesscontrol_value get Group2-statistics_status_web_app.cgi failed
2025-11-06T13:49:06.41363 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:06.41520 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:06.43322 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:06.43705 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:06.44067 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:06.61058 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:06.61172 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:49:06.61173 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:49:06.66228 [33m[2025/11/06 14:46:08:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:49:06.66229 [33m[2025/11/06 14:46:08:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:49:06.66229 [33m[2025/11/06 14:46:08:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:49:06.66230 [33m[2025/11/06 14:46:08:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:06.66230 [33m[2025/11/06 14:46:08:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:49:06.66231 [33m[2025/11/06 14:46:08:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:49:06.66231 [33m[2025/11/06 14:46:08:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:49:06.66232 [33m[2025/11/06 14:46:08:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:06.66232 [33m[2025/11/06 14:49:06:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:49:06.66234 [33m[2025/11/06 14:49:06:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:49:06.66236 [33m[2025/11/06 14:49:06hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:06.80335 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:49:06.80337 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:49:07.01750 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:07.01848 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:49:07.01850 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:49:07.14387 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:07.14479 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:49:07.14481 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:49:07.25740 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:13.92162 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:49:13.95022 hal_platform_get_accesscontrol_value get staticroute_get_web_app.cgi failed
2025-11-06T13:49:13.95709 hal_platform_get_accesscontrol_value get Group2-staticroute_get_web_app.cgi failed
2025-11-06T13:49:19.72802 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:49:19.73954 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:49:19.74009 hal_platform_get_accesscontrol_value get traffic_control_status_web_app.cgi failed
2025-11-06T13:49:19.74115 :  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:49:19.74116 [33m[2025/11/06 14:49:06:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:49:19.74117 [33m[2025/11/06 14:49:06:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:49:19.74117 [33m[2025/11/06 14:49:06:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.74118 [33m[2025/11/06 14:49:06:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:49:19.74118 [33m[2025/11/06 14:49:13:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:49:19.74119 [33m[2025/11/06 14:49:13:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:49:19.74119 [33m[2025/11/06 14:49:13:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.74119 [33m[2025/11/06 14:49:13:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:49:19.74121 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:49:19.74123 [33m[2025/11/06 14:49:19:   smi_util.cpphal_platform_get_accesscontrol_value get led_management_status_web_app.cgi failed
2025-11-06T13:49:19.74893 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:49:19.75099 hal_platform_get_accesscontrol_value get bluetooth_status_web_app.cgi failed
2025-11-06T13:49:19.75144 hal_platform_get_accesscontrol_value get Group2-traffic_control_status_web_app.cgi failed
2025-11-06T13:49:19.75222 :  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:49:19.75223 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:49:19.75223 [33m[2025/11/06 14:49:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.75224 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:49:19.75224 [33m[2025/11/06 14:49:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T13:49:19.75225 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617497248\n"
2025-11-06T13:49:19.75225 [33m[2025/11/06 14:49:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.75226 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:49:19.75226 [33m[2025/11/06 14:49:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:49:19.75228 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:49:19.75229 [33m[2025/11/06 14:49:19:    successfully."
2025-11-06T13:49:19.75570 [33m[2025/11/06 14:46:08:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.75571 [33m[2025/11/06 14:46:08:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:49:19.75571 [33m[2025/11/06 14:48:27:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:49:19.75572 [33m[2025/11/06 14:48:27:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:49:19.75572 [33m[2025/11/06 14:48:27:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:49:19.75573 [33m[2025/11/06 14:48:27:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.75573 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:49:19.75574 [33m[2025/11/06 14:49:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:49:19.75577 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:49:19.75579 [33m[2025/11/06 14:49:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.75702 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:49:19.75889 hal_platform_get_accesscontrol_value get Group2-bluetooth_status_web_app.cgi failed
2025-11-06T13:49:19.76007 hal_platform_get_accesscontrol_value get Group2-led_management_status_web_app.cgi failed
2025-11-06T13:49:19.76150 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:19.76327 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:19.76357 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:19.76435 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:49:19.76441 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:49:19.76834 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:19.76925 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:49:19.77938 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:49:19.78887 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:19.78952 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:19.78991 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:49:19.78997 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:49:19.79084 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:49:19.79116 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:49:19.79313 hal_platform_get_accesscontrol_value get service_function_web_app.cgi failed
2025-11-06T13:49:19.80336 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:49:19.81494 smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.81495 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:49:19.81495 [33m[2025/11/06 14:49:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548617497248 successfully."
2025-11-06T13:49:19.81496 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617497248\n"
2025-11-06T13:49:19.81496 [33m[2025/11/06 14:49:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.81497 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:49:19.81497 [33m[2025/11/06 14:49:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:49:19.81498 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:49:19.81498 [33m[2025/11/06 14:49:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.81500 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:49:19.81502 [33m[2025/11/06 14:49:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:49:19.81787 [33m[2025/11/06 14:49:06:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.81788 [33m[2025/11/06 14:49:06:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:49:19.81789 [33m[2025/11/06 14:49:06:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:49:19.81789 [33m[2025/11/06 14:49:06:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:49:19.81790 [33m[2025/11/06 14:49:06:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.81790 [33m[2025/11/06 14:49:13:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=25, path \n"
2025-11-06T13:49:19.81791 [33m[2025/11/06 14:49:13:   smi_util.cpp:  29][0m INFO: "Create thread = 547904019104 successfully."
2025-11-06T13:49:19.81794 [33m[2025/11/06 14:49:13:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:49:19.81794 [33m[2025/11/06 14:49:13:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=547904019104\n"
2025-11-06T13:49:19.81797 [33m[2025/11/06 14:49:19:   smi_tr69.cpphal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:49:19.82845 hal_platform_get_accesscontrol_value get Group2-service_function_web_app.cgi failed
2025-11-06T13:49:29.76101 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:49:30.95119 
2025-11-06T13:49:30.95120 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95120 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95121 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95121 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95122 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95122 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95123 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95123 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95124 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95124 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95124 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95125 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95125 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95126 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95126 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95126 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95127 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95127 rgw_getWanStats wan_name=eth0
2025-11-06T13:49:30.95129 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95130 rgw_getWanStats wan_name=eth0
2025-11-06T13:49:30.95130 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95131 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95131 rgw_getWanStats wan_name=eth0
2025-11-06T13:49:30.95131 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95132 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95132 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95133 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95133 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95134 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95134 port_name is not eth0 or eth1!
2025-11-06T13:49:30.95134 rgw_getWanStats wan_name=eth0
2025-11-06T13:49:30.95136 port_name is not eth0 or eth1!
2025-11-06T13:49:39.97656 port_name is not eth0 or eth1!hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:49:49.96974 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:49:59.97404 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:50:09.97045 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:50:19.97113 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:50:29.97273 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:50:32.90300 Enter wdev_btm_resp_event_process
2025-11-06T13:50:43.97278 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:51:07.95556 rai4
2025-11-06T13:51:07.95557 
2025-11-06T13:51:07.95558  wrq.ifr_name = rai0
2025-11-06T13:51:07.95558 
2025-11-06T13:51:07.95559  wrq.ifr_name = rai0
2025-11-06T13:51:07.95559 
2025-11-06T13:51:07.95560  wrq.ifr_name = rai4
2025-11-06T13:51:07.95560 
2025-11-06T13:51:07.95560  wrq.ifr_name = rai0
2025-11-06T13:51:07.95561 
2025-11-06T13:51:07.95561  wrq.ifr_name = rai0
2025-11-06T13:51:07.95562 
2025-11-06T13:51:07.95562  wrq.ifr_name = rai4
2025-11-06T13:51:07.95562 
2025-11-06T13:51:07.95563  wrq.ifr_name = rai0
2025-11-06T13:51:07.95563 
2025-11-06T13:51:07.95564  wrq.ifr_name = rai0
2025-11-06T13:51:07.95564 
2025-11-06T13:51:07.95565  wrq.ifr_name = rai4
2025-11-06T13:51:07.95565 
2025-11-06T13:51:07.95565  wrq.ifr_name = rai0
2025-11-06T13:51:07.95566 
2025-11-06T13:51:07.95566  wrq.ifr_name = rai0
2025-11-06T13:51:07.95567 
2025-11-06T13:51:07.95567  wrq.ifr_name = rai4
2025-11-06T13:51:07.95567 
2025-11-06T13:51:07.95568  wrq.ifr_name = rai4
2025-11-06T13:51:07.95568 
2025-11-06T13:51:07.95569  wrq.ifr_name = rai0
2025-11-06T13:51:07.95570 
2025-11-06T13:51:07.95571  wrq.ifr_name = rai0
2025-11-06T13:51:07.95571 
2025-11-06T13:51:07.95571  wrq.ifr_name = rai0
2025-11-06T13:51:07.95572 
2025-11-06T13:51:07.95572  wrq.ifr_name = rai0
2025-11-06T13:51:07.95573 
2025-11-06T13:51:07.95573  wrq.ifr_name = rai4
2025-11-06T13:51:07.95581 
2025-11-06T13:51:07.95581  wrq.ifr_name = rai0
2025-11-06T13:51:07.95582 
2025-11-06T13:51:07.95582  wrq.ifr_name = rai0
2025-11-06T13:51:07.95583 
2025-11-06T13:51:07.95583  wrq.ifr_name = rai4
2025-11-06T13:51:07.95583 
2025-11-06T13:51:07.95584  wrq.ifr_name = rai0
2025-11-06T13:51:07.95584 
2025-11-06T13:51:07.95585  wrq.ifr_name = rai0
2025-11-06T13:51:07.95585 
2025-11-06T13:51:07.95585  wrq.ifr_name = rai4
2025-11-06T13:51:07.95586 
2025-11-06T13:51:07.95586  wrq.ifr_name = rai0
2025-11-06T13:51:07.95587 
2025-11-06T13:51:07.95587  wrq.ifr_name = rai0
2025-11-06T13:51:07.95588 
2025-11-06T13:51:07.95588  wrq.ifr_name = rai4
2025-11-06T13:51:07.95588 
2025-11-06T13:51:07.95589  wrq.ifr_name = rai0
2025-11-06T13:51:07.95590 
2025-11-06T13:51:07.95590  wrq.ifr_name = rai0
2025-11-06T13:51:07.95591 
2025-11-06T13:51:07.95591  wrq.ifr_name = rai4
2025-11-06T13:51:07.95591 
2025-11-06T13:51:07.95592  wrq.ifr_name = rai0
2025-11-06T13:51:07.95592 
2025-11-06T13:51:07.95593  wrq.ifr_name = rai0
2025-11-06T13:51:07.95593 
2025-11-06T13:51:07.95594  wrq.ifr_name = rai4
2025-11-06T13:51:07.95594 
2025-11-06T13:51:07.95594  wrq.ifr_name = rai0
2025-11-06T13:51:07.95595 
2025-11-06T13:51:07.95595  wrq.ifr_name = rai0
2025-11-06T13:51:07.95596 
2025-11-06T13:51:07.95596  wrq.ifr_name = rai4
2025-11-06T13:51:07.95596 
2025-11-06T13:51:07.95597  wrq.ifr_name = rai0
2025-11-06T13:51:07.95597 
2025-11-06T13:51:07.95598  wrq.ifr_name = rai0
2025-11-06T13:51:07.95598 
2025-11-06T13:51:07.95598  wrq.ifr_name = rai4
2025-11-06T13:51:07.95599 
2025-11-06T13:51:07.95599  wrq.ifr_name = rai0
2025-11-06T13:51:07.95600 
2025-11-06T13:51:07.95600  wrq.ifr_name = rai0
2025-11-06T13:51:07.95600 
2025-11-06T13:51:07.95601  wrq.ifr_name = rai4
2025-11-06T13:51:07.95602 
2025-11-06T13:51:07.95602  wrq.ifr_name = rai0
2025-11-06T13:51:07.95602 
2025-11-06T13:51:07.95603  wrq.ifr_name = rai0
2025-11-06T13:51:07.95603 
2025-11-06T13:51:07.95604  wrq.ifr_name = rai4
2025-11-06T13:51:07.95604 
2025-11-06T13:51:07.95613  wrq.ifr_name = rai0
2025-11-06T13:51:07.95614 
2025-11-06T13:51:43.96976  wrq.ifr_name = hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:52:18.89078 Enter wdev_btm_resp_event_process
2025-11-06T13:52:31.11321 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:52:31.11322 
2025-11-06T13:52:31.11322 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:52:31.11743 1762437151: Socket error on client mosq-F1qQ9VvK57GdlX3q4M, disconnecting.
2025-11-06T13:52:31.15602 1762437151: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:52:31.15624 1762437151: New client connected from 127.0.0.1 as mosq-COlRH2iCafyu9I1j4O (p2, c1, k60).
2025-11-06T13:52:34.11347 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:52:34.11350 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:52:36.02687 
2025-11-06T13:52:36.02688 SmiExtMessage: actionType=3, msgLength=3182
2025-11-06T13:52:36.02688 EventMgr send event LanhostStateChanged, payload is [ { "IPAddress": "192.168.1.5", "AddressSource": "Static", "LeaseTimeRemaining": 0, "MACAddress": "8c:70:5a:f4:fc:a8", "Layer2Interface": "InternetGatewayDevice.LANDevice.1.WLANConfiguration.5", "VendorClassID": "", "hostname": "Unknown_8c:70:5a:f4:fc:a8", "ClientID": "", "UserClassID": "", "InterfaceType": "802.11ac", "Active": 1, "LastActiveTime": "06\/11\/2025 02:01:11 PM", "FrendlyName": "Unknown_8c:70:5a:f4:fc:a8", "GuestDevice": "", "IsBeacon": 2, "SampleSetInstanceID": 0, "TR181Instance": 1, "ConnectionID": "NOKIA-0AAF", "ConnectionType": "Wi-Fi 5G" } ]
2025-11-06T13:52:36.02689 SmiExtMessage: actionType=3, msgLength=3182
2025-11-06T13:52:36.02689 SmiExtMessage: actionType=1, msgLength=1591
2025-11-06T13:52:36.02692 EventMgr send event NewLanhostAdded, payload is [ { "IPAddress": "192.168.1.123", "AddressSource": "Static", "LeaseTimeRemaining": 0, "MACAddress": "26:14:fc:84:a1:e3", "Layer2Interface": "InternetGatewayDevice.LANDevice.1.WLANConfiguration.5", "VendorClassID": "", "hostname": "", "ClientID": "", "UserClassID": "", "InterfaceType": "802.11ac", "Active": 1, "LastActiveTime": "06\/11\/2025 02:52:35 PM", "FrendlyName": "", "GuestDevice": "", "IsBeacon": 2, "SampleSetInstanceID": 0, "TR181Instance": 0, "ConnectionID": "NOKIA-0AAF", "ConnectionType": "Wi-Fi 5G" } ]hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:52:44.51544 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:44.51545 [33m[2025/11/06 14:49:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:44.51545 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:52:44.51546 [33m[2025/11/06 14:49:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:44.51546 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=23, path \n"
2025-11-06T13:52:44.51547 [33m[2025/11/06 14:49:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548654193312 successfully."
2025-11-06T13:52:44.51547 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654193312\n"
2025-11-06T13:52:44.51548 [33m[2025/11/06 14:49:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:44.51548 [33m[2025/11/06 14:52:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:44.51550 [33m[2025/11/06 14:52:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:44.51552 [33m[2025/11/06 14:52:44hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.51899 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.51993 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:52:44.51995 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:52:44.52367 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.53046 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:52:44.53639 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.53804 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.53893 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:52:44.53894 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:52:44.54272 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.55135 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:52:44.56064 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.56251 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.56352 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:52:44.56353 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:52:44.56750 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.57461 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:52:44.57916 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:52:44.57917 [33m[2025/11/06 14:52:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:44.57918 [33m[2025/11/06 14:52:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:44.57918 [33m[2025/11/06 14:52:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:44.57919 [33m[2025/11/06 14:52:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:52:44.57919 [33m[2025/11/06 14:52:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:44.57920 [33m[2025/11/06 14:52:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:44.57920 [33m[2025/11/06 14:52:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:44.57921 [33m[2025/11/06 14:52:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:52:44.57922 [33m[2025/11/06 14:52:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:44.57924 [33m[2025/11/06 14:52:44:   smi_tr69.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.58314 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.58411 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:52:44.58413 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:52:44.58811 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:44.59460 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:52:44.60145 Unable to open file /usr/etc//boeng_cfg
2025-11-06T13:52:44.60194 :  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:44.60195 [33m[2025/11/06 14:52:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:44.60196 [33m[2025/11/06 14:52:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:52:44.60196 [33m[2025/11/06 14:52:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:44.60197 [33m[2025/11/06 14:52:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:44.60198 [33m[2025/11/06 14:52:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:44.60199 [33m[2025/11/06 14:52:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:52:44.60199 [33m[2025/11/06 14:52:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:44.60200 [33m[2025/11/06 14:52:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:44.60201 [33m[2025/11/06 14:52:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:44.60204 [33m[2025/11/06 14:52:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=Unable to open file /usr/etc//boeng_cfg
2025-11-06T13:52:45.38683 14:52:45 Warn: ignored an event of type "Attrib"
2025-11-06T13:52:45.38932 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T13:52:45.39890 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T13:52:45.40196 14:52:45 Warn: ignored an event of type "Attrib"
2025-11-06T13:52:45.40548 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T13:52:45.41916 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T13:52:54.55304 <UbusCall> is called by 17133
2025-11-06T13:52:54.57549 17133 <UbusRealCall> ubus callback is received!
2025-11-06T13:52:54.57988 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.58155 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.58242 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:52:54.58245 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:52:54.58620 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.59435 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:52:54.60245  successfully."
2025-11-06T13:52:54.60246 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:52:54.60247 [33m[2025/11/06 14:49:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:54.60247 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:52:54.60248 [33m[2025/11/06 14:49:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:52:54.60248 [33m[2025/11/06 14:49:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:52:54.60249 [33m[2025/11/06 14:49:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:54.60249 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:52:54.60250 [33m[2025/11/06 14:52:54:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:52:54.60251 [33m[2025/11/06 14:52:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:54.60253 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608[dbus][20028: 0x7f816b4f88][4890.926720][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:52:54.81503 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.81727 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.81843 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:52:54.81852 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:52:54.82308 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.83094 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:52:54.84036 548654336672\n"
2025-11-06T13:52:54.84037 [33m[2025/11/06 14:52:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:54.84038 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:54.84038 [33m[2025/11/06 14:52:54:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:54.84039 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:52:54.84039 [33m[2025/11/06 14:52:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:54.84040 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:54.84041 [33m[2025/11/06 14:52:54:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:54.84041 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:52:54.84043 [33m[2025/11/06 14:52:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:54.84044 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:54.84048 [33m[2025/11/06 14:52:54:   smi_util.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.84432 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.84520 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:52:54.84522 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:52:54.84889 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.85512 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:52:54.92578 <UbusCall> is called by 17163
2025-11-06T13:52:54.94750 17163 <UbusRealCall> ubus callback is received!
2025-11-06T13:52:54.95191 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.95372 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.95462 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:52:54.95464 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:52:54.95840 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:54.96604 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:52:55.06638 :  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:55.06639 [33m[2025/11/06 14:52:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:55.06639 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:52:55.06640 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:55.06640 [33m[2025/11/06 14:52:54:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:55.06641 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:52:55.06641 [33m[2025/11/06 14:52:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:55.06642 [33m[2025/11/06 14:52:55:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:52:55.06642 [33m[2025/11/06 14:52:55:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:52:55.06644 [33m[2025/11/06 14:52:55:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:52:55.06646 [33m[2025/11/06 14:52:55:   hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:55.07101 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:55.07192 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:52:55.07194 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:52:55.07574 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:55.08246 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:52:55.09367 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:55.09570 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:55.09679 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:52:55.09680 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:52:55.10115 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:52:55.10841 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:52:55.19451 Client connected with the following information:
2025-11-06T13:52:55.19452 	Socket: 21
2025-11-06T13:52:55.19452 	Address: 192.168.1.123
2025-11-06T13:52:55.19453 
2025-11-06T13:52:55.19453 Checking whether client is valid ...
2025-11-06T13:52:55.20023 
2025-11-06T13:52:55.20024 Client experienced an error: 
2025-11-06T13:52:55.20024 	Didn't receive any headers from the client.
2025-11-06T13:52:55.20025 Shutting him down ...
2025-11-06T13:52:55.20025 
2025-11-06T13:52:55.21353 Client connected with the following information:
2025-11-06T13:52:55.21354 	Socket: 26
2025-11-06T13:52:55.21355 	Address: 192.168.1.123
2025-11-06T13:52:55.21355 
2025-11-06T13:52:55.21356 Checking whether client is valid ...
2025-11-06T13:52:55.23871 Note: Unnecessary use of -X or --request, POST is already inferred.
2025-11-06T13:52:55.23919   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
2025-11-06T13:52:55.23932                                  Dload  Upload   Total   Spent    Left  Speed
2025-11-06T13:52:55.23943   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0> POST /websoc_session_app.cgi HTTP/1.1
2025-11-06T13:52:55.23976 > Host: 127.0.0.1
2025-11-06T13:52:55.23978 > User-Agent: curl/7.79.1
2025-11-06T13:52:55.23979 > Accept: */*
2025-11-06T13:52:55.23979 > Content-Type: application/x-www-form-urlencoded
2025-11-06T13:52:55.23980 > Content-Length: 100
2025-11-06T13:52:55.23980 > 
2025-11-06T13:52:55.23982 } [100 bytes data]
2025-11-06T13:52:55.26376 <UbusCall> is called by 17197
2025-11-06T13:52:55.30881 17197 <UbusRealCall> ubus callback is received!
2025-11-06T13:52:55.31411 [dbus][20028: 0x7f816b4f88][4891.477870][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:52:55.31537 < HTTP/1.1 200 OK
2025-11-06T13:52:55.31538 < Access-Control-Allow-Origin: http://localhost:8080
2025-11-06T13:52:55.31540 < Access-Control-Allow-Credentials: true
2025-11-06T13:52:55.31541 < Cache-Control: no-store,max-age=0;
2025-11-06T13:52:55.31541 < Cache-Control: private,max-age=0;
2025-11-06T13:52:55.31542 < Cache-Control: no-store,max-age=0
2025-11-06T13:52:55.31542 < X-Frame-Options: SAMEORIGIN
2025-11-06T13:52:55.31543 < X-Content-Type-Options: nosniff
2025-11-06T13:52:55.31543 < X-XSS-Protection: 1; mode=block
2025-11-06T13:52:55.31545 < Content-Security-Policy: default-src 'self' 'unsafe-inline' 'unsafe-eval'
2025-11-06T13:52:55.31545 < Strict-Transport-Security: max-age=7776000; includeSubdomains
2025-11-06T13:52:55.31546 < Content-type: text/html;charset=UTF-8
2025-11-06T13:52:55.31546 < Content-Length: 23
2025-11-06T13:52:55.31546 < Date: Thu, 06 Nov 2025 13:52:54 GMT
2025-11-06T13:52:55.31547 < 
2025-11-06T13:52:55.31548 { [23 bytes data]
2025-11-06T13:52:55.31550 100   123  100    23  100   100    299   1303 --:--:-- --:--:-- --:--:--  1618
2025-11-06T13:52:55.31847 > \n"
2025-11-06T13:52:55.42172 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:52:55.42173 [33m[2025/11/06 14:52:54:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:52:55.42174 [33m[2025/11/06 14:52:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:52:55.42174 [33m[2025/11/06 14:52:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:55.42175 [33m[2025/11/06 14:52:55:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:52:55.42175 [33m[2025/11/06 14:52:55:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:52:55.42176 [33m[2025/11/06 14:52:55:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:52:55.42176 [33m[2025/11/06 14:52:55:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:52:55.42178 [33m[2025/11/06 14:52:55:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:52:55.42180 [33m[2025/11/06 14:52:55:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:52:55.43361 [33m[2025/11/06 14:52:55[dbus][20028: 0x7f816b4f88][4891.597328][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:52:56.22504 [dbus][20028: 0x7f816b4f88][4892.388812][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:53:24.24828 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:53:24.24829 [33m[2025/11/06 14:52:55:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:53:24.24830 [33m[2025/11/06 14:52:56:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:53:24.24830 [33m[2025/11/06 14:52:56:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:53:24.24831 [33m[2025/11/06 14:52:56:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:53:24.24831 [33m[2025/11/06 14:52:56:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:53:24.24832 [33m[2025/11/06 14:53:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:53:24.24833 [33m[2025/11/06 14:53:14:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:53:24.24833 [33m[2025/11/06 14:53:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:53:24.24835 [33m[2025/11/06 14:53:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:53:24.24837 [33m[2025/11/06 14:53:24:   smi_tr69.cppsmi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:53:24.30181 [33m[2025/11/06 14:52:55:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:53:24.30182 [33m[2025/11/06 14:52:55:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:53:24.30182 [33m[2025/11/06 14:52:55:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:53:24.30183 [33m[2025/11/06 14:52:55:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:53:24.30183 [33m[2025/11/06 14:53:24:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:53:24.30184 [33m[2025/11/06 14:53:24:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:53:24.30184 [33m[2025/11/06 14:53:24:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:53:24.30186 [33m[2025/11/06 14:53:24:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:53:24.30187 [33m[2025/11/06 14:53:24:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:53:24.30189 [33m[2025/11/06 14:53:24:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:53:24.30327 [33m[2025/11/06 14:53:24:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:53:24.30328 [33m[2025/11/06 14:53:24:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:53:24.30328 [33m[2025/11/06 14:53:24:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:53:24.30329 [33m[2025/11/06 14:53:24:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:53:24.30329 [33m[2025/11/06 14:53:24:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:53:24.30330 [33m[2025/11/06 14:53:24:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:53:24.30330 [33m[2025/11/06 14:53:24:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:53:24.30331 [33m[2025/11/06 14:53:24:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:53:24.30332 [33m[2025/11/06 14:53:24:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:53:24.30334 [33m[2025/11/06 14:53:24:   smi_tr69.cpp: 344][0m INFO: "Receive set message"
2025-11-06T13:53:24.41006 1762437204: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:53:24.41032 1762437204: New client connected from 127.0.0.1 as mosq-oEbpjkLs2mxnDay8Qb (p2, c1, k60).
2025-11-06T13:53:24.41063 1762437204: Client mosq-oEbpjkLs2mxnDay8Qb disconnected.
2025-11-06T13:53:24.69020 [dbus][20028: 0x7f816b4f88][4920.854011][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:53:25.30450 /bin/cp -p -- /configs//onboardingflag /swr/configs_backup//
2025-11-06T13:53:25.31031 /bin/fsync /swr/configs_backup//onboardingflag
2025-11-06T13:53:25.60708 14:53:25 Warn: ignored an event of type "Attrib"
2025-11-06T13:53:25.60997 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T13:53:25.61818 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T13:53:25.62225 14:53:25 Warn: ignored an event of type "Attrib"
2025-11-06T13:53:25.62994 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T13:53:25.64001 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T13:53:43.97314 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:53:45.07978 rai0
2025-11-06T13:53:45.07979 
2025-11-06T13:53:45.07980  wrq.ifr_name = rai4
2025-11-06T13:53:45.07980 
2025-11-06T13:53:45.07981  wrq.ifr_name = rai0
2025-11-06T13:53:45.07981 
2025-11-06T13:53:45.07981  wrq.ifr_name = rai0
2025-11-06T13:53:45.07982 
2025-11-06T13:53:45.07982  wrq.ifr_name = rai4
2025-11-06T13:53:45.07983 
2025-11-06T13:53:45.07983  wrq.ifr_name = rai0
2025-11-06T13:53:45.07984 
2025-11-06T13:53:45.07984  wrq.ifr_name = rai0
2025-11-06T13:53:45.07984 
2025-11-06T13:53:45.07985  wrq.ifr_name = rai4
2025-11-06T13:53:45.07985 
2025-11-06T13:53:45.07986  wrq.ifr_name = rai0
2025-11-06T13:53:45.07986 
2025-11-06T13:53:45.07986  wrq.ifr_name = rai0
2025-11-06T13:53:45.07987 
2025-11-06T13:53:45.07987  wrq.ifr_name = rai4
2025-11-06T13:53:45.07988 
2025-11-06T13:53:45.07988  wrq.ifr_name = rai0
2025-11-06T13:53:45.07988 
2025-11-06T13:53:45.07989  wrq.ifr_name = rai0
2025-11-06T13:53:45.07989 
2025-11-06T13:53:45.07990  wrq.ifr_name = rai4
2025-11-06T13:53:45.07990 
2025-11-06T13:53:45.07990  wrq.ifr_name = rai0
2025-11-06T13:53:45.07992 
2025-11-06T13:53:45.07992  wrq.ifr_name = rai0
2025-11-06T13:53:45.07993 
2025-11-06T13:53:45.07993  wrq.ifr_name = rai4
2025-11-06T13:53:45.07994 
2025-11-06T13:53:45.07994  wrq.ifr_name = rai0
2025-11-06T13:53:45.07994 
2025-11-06T13:53:45.07995  wrq.ifr_name = rai0
2025-11-06T13:53:45.07995 
2025-11-06T13:53:45.07996  wrq.ifr_name = rai4
2025-11-06T13:53:45.07996 
2025-11-06T13:53:45.07996  wrq.ifr_name = rai0
2025-11-06T13:53:45.07997 
2025-11-06T13:53:45.07997  wrq.ifr_name = rai0
2025-11-06T13:53:45.07998 
2025-11-06T13:53:45.07998  wrq.ifr_name = rai0
2025-11-06T13:53:45.07998 
2025-11-06T13:53:45.07999  wrq.ifr_name = rai4
2025-11-06T13:53:45.07999 
2025-11-06T13:53:45.08000  wrq.ifr_name = rai0
2025-11-06T13:53:45.08000 
2025-11-06T13:53:45.08000  wrq.ifr_name = rai0
2025-11-06T13:53:45.08001 
2025-11-06T13:53:45.08001  wrq.ifr_name = rai4
2025-11-06T13:53:45.08002 
2025-11-06T13:53:45.08002  wrq.ifr_name = rai0
2025-11-06T13:53:45.08002 
2025-11-06T13:53:45.08003  wrq.ifr_name = rai0
2025-11-06T13:53:45.08004 
2025-11-06T13:53:45.08004  wrq.ifr_name = rai4
2025-11-06T13:53:45.08004 
2025-11-06T13:53:45.08005  wrq.ifr_name = rai0
2025-11-06T13:53:45.08005 
2025-11-06T13:53:45.08006  wrq.ifr_name = rai0
2025-11-06T13:53:45.08006 
2025-11-06T13:53:45.08006  wrq.ifr_name = rai0
2025-11-06T13:53:45.08007 
2025-11-06T13:53:45.08007  wrq.ifr_name = rai0
2025-11-06T13:53:45.08008 
2025-11-06T13:53:45.08008  wrq.ifr_name = rai0
2025-11-06T13:53:45.08009 
2025-11-06T13:53:45.08009  wrq.ifr_name = rai4
2025-11-06T13:53:45.08009 
2025-11-06T13:53:45.08010  wrq.ifr_name = rai0
2025-11-06T13:53:45.08010 
2025-11-06T13:53:45.08011  wrq.ifr_name = rai0
2025-11-06T13:53:45.08011 
2025-11-06T13:53:45.08011  wrq.ifr_name = rai0
2025-11-06T13:53:45.08012 
2025-11-06T13:53:45.08012  wrq.ifr_name = rai4
2025-11-06T13:53:45.08013 
2025-11-06T13:53:45.08013  wrq.ifr_name = rai0
2025-11-06T13:53:45.08013 
2025-11-06T13:53:45.08014  wrq.ifr_name = rai0
2025-11-06T13:53:45.08014 
2025-11-06T13:53:45.08015  wrq.ifr_name = rai0
2025-11-06T13:53:45.08017 
2025-11-06T13:53:45.08017  wrq.ifr_name = rai4
2025-11-06T13:53:45.08018 
2025-11-06T13:53:45.08018  wrq.ifr_name = rai0
2025-11-06T13:53:45.08019 
2025-11-06T13:53:45.08019  wrq.ifr_name = rai0
2025-11-06T13:53:45.08020 
2025-11-06T13:53:45.08021  wrq.ifr_name = rai4
2025-11-06T13:53:45.08022 
2025-11-06T13:53:50.37008  wrq.ifr_name = :  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:53:50.37009 [33m[2025/11/06 14:53:24:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:53:50.37010 [33m[2025/11/06 14:53:24:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:53:50.37011 [33m[2025/11/06 14:53:24:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:53:50.37011 [33m[2025/11/06 14:53:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:53:50.37012 [33m[2025/11/06 14:53:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:53:50.37013 [33m[2025/11/06 14:53:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:53:50.37013 [33m[2025/11/06 14:53:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:53:50.37014 [33m[2025/11/06 14:53:50:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:53:50.37017 [33m[2025/11/06 14:53:50:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:53:50.37019 [33m[2025/11/06 14:53:50:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=Enter wdev_btm_resp_event_process
2025-11-06T13:54:06.13893 548617640608\n"
2025-11-06T13:54:06.13894 [33m[2025/11/06 14:53:50:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:54:06.13894 [33m[2025/11/06 14:53:55:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:54:06.13895 [33m[2025/11/06 14:53:55:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:54:06.13896 [33m[2025/11/06 14:53:55:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:54:06.13896 [33m[2025/11/06 14:53:55:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:54:06.13897 [33m[2025/11/06 14:54:00:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:54:06.13897 [33m[2025/11/06 14:54:00:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:54:06.13898 [33m[2025/11/06 14:54:00:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:54:06.13900 [33m[2025/11/06 14:54:00:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:54:06.13901 [33m[2025/11/06 14:54:06:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:54:06.13903 [33m[2025/11/06 14:54:06:   smi_util.cpp[dbus][20028: 0x7f816b4f88][4962.310500][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:54:13.72078 [dbus][20028: 0x7f816b4f88][4969.884520][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:54:21.19222 :  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:54:21.19223 [33m[2025/11/06 14:54:06:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:54:21.19223 [33m[2025/11/06 14:54:06:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:54:21.19224 [33m[2025/11/06 14:54:15:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:54:21.19224 [33m[2025/11/06 14:54:15:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:54:21.19225 [33m[2025/11/06 14:54:15:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:54:21.19225 [33m[2025/11/06 14:54:15:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:54:21.19226 [33m[2025/11/06 14:54:21:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:54:21.19226 [33m[2025/11/06 14:54:21:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:54:21.19229 [33m[2025/11/06 14:54:21:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:54:21.19232 [33m[2025/11/06 14:54:21:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:54:27.64017 [33m[2025/11/06 14:54:21:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:54:27.64018 [33m[2025/11/06 14:54:21:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:54:27.64019 [33m[2025/11/06 14:54:21:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:54:27.64019 [33m[2025/11/06 14:54:21:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:54:27.64020 [33m[2025/11/06 14:54:22:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:54:27.64020 [33m[2025/11/06 14:54:22:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:54:27.64021 [33m[2025/11/06 14:54:22:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:54:27.64021 [33m[2025/11/06 14:54:22:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:54:27.64023 [33m[2025/11/06 14:54:27:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:54:27.64025 [33m[2025/11/06 14:54:27:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:54:44.16089  successfully."
2025-11-06T13:54:44.16090 [33m[2025/11/06 14:54:27:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:54:44.16091 [33m[2025/11/06 14:54:27:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:54:44.16091 [33m[2025/11/06 14:54:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:54:44.16092 [33m[2025/11/06 14:54:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:54:44.16092 [33m[2025/11/06 14:54:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:54:44.16093 [33m[2025/11/06 14:54:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:54:44.16094 [33m[2025/11/06 14:54:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:54:44.16094 [33m[2025/11/06 14:54:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:54:44.16096 [33m[2025/11/06 14:54:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:54:44.16098 [33m[2025/11/06 14:54:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608[dbus][20028: 0x7f816b4f88][5000.353733][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:55:02.68746 \n"
2025-11-06T13:55:02.68747 [33m[2025/11/06 14:54:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:55:02.68748 [33m[2025/11/06 14:54:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:55:02.68748 [33m[2025/11/06 14:54:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:55:02.68749 [33m[2025/11/06 14:54:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:55:02.68750 [33m[2025/11/06 14:54:57:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:55:02.68750 [33m[2025/11/06 14:54:57:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:55:02.68751 [33m[2025/11/06 14:54:57:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:55:02.68751 [33m[2025/11/06 14:54:57:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:55:02.68755 [33m[2025/11/06 14:55:02:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:55:02.68757 [33m[2025/11/06 14:55:02:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:55:09.06421 [33m[2025/11/06 14:55:02:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:55:09.06422 [33m[2025/11/06 14:55:02:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:55:09.06423 [33m[2025/11/06 14:55:03:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:55:09.06424 [33m[2025/11/06 14:55:03:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:55:09.06424 [33m[2025/11/06 14:55:03:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:55:09.06425 [33m[2025/11/06 14:55:03:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:55:09.06426 [33m[2025/11/06 14:55:08:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:55:09.06427 [33m[2025/11/06 14:55:08:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:55:09.06427 [33m[2025/11/06 14:55:08:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:55:09.06431 [33m[2025/11/06 14:55:08:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:55:19.24512 [33m[2025/11/06 14:55:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:55:19.24514 [33m[2025/11/06 14:55:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:55:19.24514 [33m[2025/11/06 14:55:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:55:19.24515 [33m[2025/11/06 14:55:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:55:19.24515 [33m[2025/11/06 14:55:13:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:55:19.24516 [33m[2025/11/06 14:55:13:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:55:19.24517 [33m[2025/11/06 14:55:13:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:55:19.24517 [33m[2025/11/06 14:55:13:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:55:19.24518 [33m[2025/11/06 14:55:19:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:55:19.24520 [33m[2025/11/06 14:55:19:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:55:19.24522 [33m[2025/11/06 14:55:19:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:55:19.25325 [dbus][20028: 0x7f816b4f88][5035.417051][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:55:43.97239 hal_platform_get_accesscontrol_value get check_expire_web_app.cgi failed
2025-11-06T13:55:50.96796 Enter wdev_btm_resp_event_process
2025-11-06T13:56:10.83573 [33m[2025/11/06 14:55:19:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:56:10.83574 [33m[2025/11/06 14:55:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:56:10.83575 [33m[2025/11/06 14:55:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:56:10.83575 [33m[2025/11/06 14:55:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:56:10.83576 [33m[2025/11/06 14:55:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:56:10.83577 [33m[2025/11/06 14:55:40:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:56:10.83577 [33m[2025/11/06 14:55:40:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:56:10.83578 [33m[2025/11/06 14:55:40:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:56:10.83581 [33m[2025/11/06 14:55:40:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:56:10.83584 [33m[2025/11/06 14:56:10:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:56:21.51216 [33m[2025/11/06 14:56:10:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:56:21.51217 [33m[2025/11/06 14:56:10:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:56:21.51218 [33m[2025/11/06 14:56:10:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:56:21.51218 [33m[2025/11/06 14:56:16:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:56:21.51219 [33m[2025/11/06 14:56:16:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:56:21.51220 [33m[2025/11/06 14:56:16:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:56:21.51220 [33m[2025/11/06 14:56:16:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:56:21.51221 [33m[2025/11/06 14:56:21:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:56:21.51221 [33m[2025/11/06 14:56:21:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:56:21.51225 [33m[2025/11/06 14:56:21:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608rai0
2025-11-06T13:56:22.97523 
2025-11-06T13:56:22.97524  wrq.ifr_name = rai0
2025-11-06T13:56:22.97525 
2025-11-06T13:56:22.97525  wrq.ifr_name = rai0
2025-11-06T13:56:22.97525 
2025-11-06T13:56:22.97526  wrq.ifr_name = rai4
2025-11-06T13:56:22.97526 
2025-11-06T13:56:22.97527  wrq.ifr_name = rai0
2025-11-06T13:56:22.97527 
2025-11-06T13:56:22.97528  wrq.ifr_name = rai0
2025-11-06T13:56:22.97528 
2025-11-06T13:56:22.97528  wrq.ifr_name = rai0
2025-11-06T13:56:22.97529 
2025-11-06T13:56:22.97529  wrq.ifr_name = rai0
2025-11-06T13:56:22.97530 
2025-11-06T13:56:22.97530  wrq.ifr_name = rai4
2025-11-06T13:56:22.97530 
2025-11-06T13:56:22.97531  wrq.ifr_name = rai0
2025-11-06T13:56:22.97531 
2025-11-06T13:56:22.97532  wrq.ifr_name = rai0
2025-11-06T13:56:22.97532 
2025-11-06T13:56:22.97532  wrq.ifr_name = rai4
2025-11-06T13:56:22.97533 
2025-11-06T13:56:22.97533  wrq.ifr_name = rai0
2025-11-06T13:56:22.97535 
2025-11-06T13:56:22.97535  wrq.ifr_name = rai0
2025-11-06T13:56:22.97536 
2025-11-06T13:56:22.97536  wrq.ifr_name = rai4
2025-11-06T13:56:22.97536 
2025-11-06T13:56:22.97537  wrq.ifr_name = rai0
2025-11-06T13:56:22.97537 
2025-11-06T13:56:22.97538  wrq.ifr_name = rai0
2025-11-06T13:56:22.97538 
2025-11-06T13:56:22.97538  wrq.ifr_name = rai4
2025-11-06T13:56:22.97539 
2025-11-06T13:56:22.97539  wrq.ifr_name = rai0
2025-11-06T13:56:22.97540 
2025-11-06T13:56:22.97540  wrq.ifr_name = rai0
2025-11-06T13:56:22.97540 
2025-11-06T13:56:22.97541  wrq.ifr_name = rai0
2025-11-06T13:56:22.97541 
2025-11-06T13:56:22.97541  wrq.ifr_name = rai0
2025-11-06T13:56:22.97542 
2025-11-06T13:56:22.97542  wrq.ifr_name = rai4
2025-11-06T13:56:22.97543 
2025-11-06T13:56:22.97543  wrq.ifr_name = rai0
2025-11-06T13:56:22.97544 
2025-11-06T13:56:22.97544  wrq.ifr_name = rai0
2025-11-06T13:56:22.97544 
2025-11-06T13:56:22.97545  wrq.ifr_name = rai0
2025-11-06T13:56:22.97545 
2025-11-06T13:56:22.97545  wrq.ifr_name = rai4
2025-11-06T13:56:22.97546 
2025-11-06T13:56:22.97547  wrq.ifr_name = rai0
2025-11-06T13:56:22.97547 
2025-11-06T13:56:22.97547  wrq.ifr_name = rai0
2025-11-06T13:56:22.97548 
2025-11-06T13:56:22.97548  wrq.ifr_name = rai0
2025-11-06T13:56:22.97549 
2025-11-06T13:56:22.97549  wrq.ifr_name = rai0
2025-11-06T13:56:22.97549 
2025-11-06T13:56:22.97550  wrq.ifr_name = rai0
2025-11-06T13:56:22.97550 
2025-11-06T13:56:22.97551  wrq.ifr_name = rai4
2025-11-06T13:56:22.97551 
2025-11-06T13:56:22.97551  wrq.ifr_name = rai0
2025-11-06T13:56:22.97552 
2025-11-06T13:56:22.97552  wrq.ifr_name = rai0
2025-11-06T13:56:22.97553 
2025-11-06T13:56:22.97553  wrq.ifr_name = rai4
2025-11-06T13:56:22.97553 
2025-11-06T13:56:22.97554  wrq.ifr_name = rai0
2025-11-06T13:56:22.97554 
2025-11-06T13:56:22.97555  wrq.ifr_name = rai0
2025-11-06T13:56:22.97555 
2025-11-06T13:56:22.97555  wrq.ifr_name = rai4
2025-11-06T13:56:22.97556 
2025-11-06T13:56:22.97556  wrq.ifr_name = rai0
2025-11-06T13:56:22.97557 
2025-11-06T13:56:22.97557  wrq.ifr_name = rai0
2025-11-06T13:56:22.97559 
2025-11-06T13:56:22.97560  wrq.ifr_name = rai4
2025-11-06T13:56:22.97560 
2025-11-06T13:56:22.97561  wrq.ifr_name = rai0
2025-11-06T13:56:22.97561 
2025-11-06T13:56:22.97561  wrq.ifr_name = rai0
2025-11-06T13:56:22.97562 
2025-11-06T13:56:22.97562  wrq.ifr_name = rai4
2025-11-06T13:56:22.97563 
2025-11-06T13:56:22.97563  wrq.ifr_name = rai0
2025-11-06T13:56:22.97563 
2025-11-06T13:56:22.97565  wrq.ifr_name = rai0
2025-11-06T13:56:22.97566 
2025-11-06T13:56:23.82670  wrq.ifr_name = Client:
2025-11-06T13:56:23.82673 	Socket: 26
2025-11-06T13:56:23.82675 	Address: 192.168.1.123
2025-11-06T13:56:23.82677 reports that he is shutting down.
2025-11-06T13:56:23.82679 
2025-11-06T13:56:23.82825 Shutting client down..
2025-11-06T13:56:23.82828 
2025-11-06T13:56:23.92697 > [dbus][20028: 0x7f816b4f88][5100.090798][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:56:33.49488 \n"
2025-11-06T13:56:33.49489 [33m[2025/11/06 14:56:21:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:56:33.49490 [33m[2025/11/06 14:56:23:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:56:33.49491 [33m[2025/11/06 14:56:23:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:56:33.49491 [33m[2025/11/06 14:56:23:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:56:33.49492 [33m[2025/11/06 14:56:23:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:56:33.49492 [33m[2025/11/06 14:56:27:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:56:33.49493 [33m[2025/11/06 14:56:27:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:56:33.49494 [33m[2025/11/06 14:56:27:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:56:33.49494 [33m[2025/11/06 14:56:27:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:56:33.49496 [33m[2025/11/06 14:56:33:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:56:33.49498 [33m[2025/11/06 14:56:33:   smi_util.cpp:  [dbus][20028: 0x7f816b4f88][5109.666634][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:57:22.23346 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T13:57:22.23962 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T13:57:31.11325 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T13:57:31.11326 
2025-11-06T13:57:31.11326 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T13:57:31.11428 1762437451: Socket error on client mosq-COlRH2iCafyu9I1j4O, disconnecting.
2025-11-06T13:57:31.15895 1762437451: New connection from 127.0.0.1 on port 1883.
2025-11-06T13:57:31.15908 1762437451: New client connected from 127.0.0.1 as mosq-jIcDWvGto4Aaj4rnwf (p2, c1, k60).
2025-11-06T13:57:34.11363 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T13:57:34.11367 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T13:57:36.95130 Enter wdev_btm_resp_event_process
2025-11-06T13:58:09.03478 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.03690 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.03787 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:58:09.03789 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:58:09.04165 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.04859 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:58:09.05825 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.06003 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.06094 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:58:09.06096 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:58:09.06467 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.07182 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:58:09.08011 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.08012 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.08013 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.08013 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.08014 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.08014 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.08015 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.08015 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.08016 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.08017 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.08019 [33m[2025/11/06 14:58:09hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.08378 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.08487 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:58:09.08488 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:58:09.08924 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.09805 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:58:09.10381 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.10550 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.10639 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:58:09.10640 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:58:09.11010 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.11834 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:58:09.12689 Unable to open file /usr/etc//boeng_cfg
2025-11-06T13:58:09.13129 :   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.13130 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.13131 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.13132 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.13132 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.13133 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.13134 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.13134 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.13135 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.13138 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.13141 [33m[2025/11/06 14:58:09:   smi_tr69.cppUnable to open file /usr/etc//boeng_cfg
2025-11-06T13:58:09.26432 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.26598 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.26704 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:58:09.26705 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:58:09.27080 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.27998 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:58:09.28888 :  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.28889 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.28890 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.28890 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.28891 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.28891 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.28892 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.28892 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.28893 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.28895 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.28897 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.29273 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.29367 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:58:09.29368 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:58:09.29747 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.30737 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:58:09.40611 <UbusCall> is called by 23771
2025-11-06T13:58:09.42995 23771 <UbusRealCall> ubus callback is received!
2025-11-06T13:58:09.43441 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.43629 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.43728 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:58:09.43731 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:58:09.44136 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.44931 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:58:09.56706 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.56884 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.56977 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:58:09.56981 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:58:09.57357 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.58098 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:58:09.58984 548654336672\n"
2025-11-06T13:58:09.58985 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.58985 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.58986 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.58986 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.58987 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.58987 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.58988 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.58988 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.58990 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.58990 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.58992 [33m[2025/11/06 14:58:09:   smi_util.cpphal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.59365 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.59461 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:58:09.59464 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:58:09.59887 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.60848 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:58:09.75119 29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:09.75120 [33m[2025/11/06 14:56:33:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.75120 [33m[2025/11/06 14:56:33:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:09.75121 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:09.75121 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:09.75122 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.75122 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:09.75123 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:09.75123 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:09.75125 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.75127 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.78257 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.78351 hal_platform_get_hw_info get ProductClass failed
2025-11-06T13:58:09.78352 hal_platform_get_hw_info get Default ProductClass failed
2025-11-06T13:58:09.78729 hal_platform_get_hw_info shalgf=U8d5c67B#94a7M8f5T@b7s32Ka75edcK
2025-11-06T13:58:09.79466 hal_swm_get_permanent_info:<<ret=0, read value[2022-11-01T00:10:14+01:00] 
2025-11-06T13:58:09.95491 :  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.95492 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.95493 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.95493 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.95494 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.95494 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.95495 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.95495 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.95496 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.95499 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.95501 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.98910 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.98911 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.98912 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.98913 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.98913 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.98914 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:09.98914 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548654336672\n"
2025-11-06T13:58:09.98916 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:09.98917 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=22, path \n"
2025-11-06T13:58:09.98919 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548654336672 successfully."
2025-11-06T13:58:10.30081 [33m[2025/11/06 14:58:09Client connected with the following information:
2025-11-06T13:58:10.30082 	Socket: 21
2025-11-06T13:58:10.30082 	Address: 192.168.1.123
2025-11-06T13:58:10.30083 
2025-11-06T13:58:10.30083 Checking whether client is valid ...
2025-11-06T13:58:10.31354 Note: Unnecessary use of -X or --request, POST is already inferred.
2025-11-06T13:58:10.31413   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
2025-11-06T13:58:10.31433                                  Dload  Upload   Total   Spent    Left  Speed
2025-11-06T13:58:10.31447   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0> POST /websoc_session_app.cgi HTTP/1.1
2025-11-06T13:58:10.31489 > Host: 127.0.0.1
2025-11-06T13:58:10.31499 > User-Agent: curl/7.79.1
2025-11-06T13:58:10.31512 > Accept: */*
2025-11-06T13:58:10.31521 > Content-Type: application/x-www-form-urlencoded
2025-11-06T13:58:10.31531 > Content-Length: 100
2025-11-06T13:58:10.31540 > 
2025-11-06T13:58:10.31550 } [100 bytes data]
2025-11-06T13:58:10.33369 <UbusCall> is called by 23859
2025-11-06T13:58:10.35531 23859 <UbusRealCall> ubus callback is received!
2025-11-06T13:58:10.35967 [dbus][20028: 0x7f816b4f88][5206.523488][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:58:10.36053 < HTTP/1.1 200 OK
2025-11-06T13:58:10.36060 < Access-Control-Allow-Origin: http://localhost:8080
2025-11-06T13:58:10.36061 < Access-Control-Allow-Credentials: true
2025-11-06T13:58:10.36061 < Cache-Control: no-store,max-age=0;
2025-11-06T13:58:10.36062 < Cache-Control: private,max-age=0;
2025-11-06T13:58:10.36065 < Cache-Control: no-store,max-age=0
2025-11-06T13:58:10.36066 < X-Frame-Options: SAMEORIGIN
2025-11-06T13:58:10.36066 < X-Content-Type-Options: nosniff
2025-11-06T13:58:10.36067 < X-XSS-Protection: 1; mode=block
2025-11-06T13:58:10.36067 < Content-Security-Policy: default-src 'self' 'unsafe-inline' 'unsafe-eval'
2025-11-06T13:58:10.36068 < Strict-Transport-Security: max-age=7776000; includeSubdomains
2025-11-06T13:58:10.36068 < Content-type: text/html;charset=UTF-8
2025-11-06T13:58:10.36070 < Content-Length: 23
2025-11-06T13:58:10.36070 < Date: Thu, 06 Nov 2025 13:58:09 GMT
2025-11-06T13:58:10.36071 < 
2025-11-06T13:58:10.36072 { [23 bytes data]
2025-11-06T13:58:10.36074 100   123  100    23  100   100    488   2124 --:--:-- --:--:-- --:--:--  2673
2025-11-06T13:58:10.36388 > [dbus][20028: 0x7f816b4f88][5206.622464][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:58:11.37596 548617640608\n"
2025-11-06T13:58:11.37597 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:11.37598 [33m[2025/11/06 14:58:09:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:11.37598 [33m[2025/11/06 14:58:09:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:11.37599 [33m[2025/11/06 14:58:09:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:11.37599 [33m[2025/11/06 14:58:10:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:11.37600 [33m[2025/11/06 14:58:10:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:11.37600 [33m[2025/11/06 14:58:10:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:11.37601 [33m[2025/11/06 14:58:10:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:11.37603 [33m[2025/11/06 14:58:11:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:11.37605 [33m[2025/11/06 14:58:11:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:11.45090 [33m[2025/11/06 14:58:11[dbus][20028: 0x7f816b4f88][5207.614699][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:58:16.22727 14:58:16 Warn: ignored an event of type "Attrib"
2025-11-06T13:58:16.23721 14:58:16 Warn: ignored an event of type "Attrib"
2025-11-06T13:58:16.23914 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T13:58:16.24715 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T13:58:16.25516 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T13:58:16.26687 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T13:58:36.77068 :   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:36.77069 [33m[2025/11/06 14:58:11:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:36.77070 [33m[2025/11/06 14:58:11:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:36.77070 [33m[2025/11/06 14:58:11:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:36.77071 [33m[2025/11/06 14:58:11:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:36.77071 [33m[2025/11/06 14:58:11:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:36.77072 [33m[2025/11/06 14:58:31:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:36.77072 [33m[2025/11/06 14:58:31:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:36.77073 [33m[2025/11/06 14:58:31:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:36.77076 [33m[2025/11/06 14:58:31:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:36.77078 [33m[2025/11/06 14:58:36:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:41.99647 [33m[2025/11/06 14:58:36:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:41.99648 [33m[2025/11/06 14:58:36:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:41.99648 [33m[2025/11/06 14:58:36:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:41.99649 [33m[2025/11/06 14:58:40:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:41.99649 [33m[2025/11/06 14:58:40:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:41.99650 [33m[2025/11/06 14:58:40:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:41.99650 [33m[2025/11/06 14:58:40:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:41.99651 [33m[2025/11/06 14:58:41:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:41.99653 [33m[2025/11/06 14:58:41:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:41.99655 [33m[2025/11/06 14:58:41:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:47.08743 [33m[2025/11/06 14:58:41:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:47.08743 [33m[2025/11/06 14:58:43:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:47.08744 [33m[2025/11/06 14:58:43:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:47.08745 [33m[2025/11/06 14:58:43:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:47.08745 [33m[2025/11/06 14:58:43:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:47.08746 [33m[2025/11/06 14:58:43:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:47.08747 [33m[2025/11/06 14:58:43:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:58:47.08747 [33m[2025/11/06 14:58:43:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:58:47.08749 [33m[2025/11/06 14:58:43:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:58:47.08750 [33m[2025/11/06 14:58:47:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:58:47.08752 [33m[2025/11/06 14:58:47:   smi_util.cpp[dbus][20028: 0x7f816b4f88][5248.732475][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:58:53.02049 rai0
2025-11-06T13:58:53.02050 
2025-11-06T13:58:53.02051  wrq.ifr_name = rai4
2025-11-06T13:58:53.02051 
2025-11-06T13:58:53.02052  wrq.ifr_name = rai0
2025-11-06T13:58:53.02052 
2025-11-06T13:58:53.02053  wrq.ifr_name = rai0
2025-11-06T13:58:53.02053 
2025-11-06T13:58:53.02053  wrq.ifr_name = rai0
2025-11-06T13:58:53.02054 
2025-11-06T13:58:53.02054  wrq.ifr_name = rai0
2025-11-06T13:58:53.02055 
2025-11-06T13:58:53.02055  wrq.ifr_name = rai4
2025-11-06T13:58:53.02055 
2025-11-06T13:58:53.02056  wrq.ifr_name = rai0
2025-11-06T13:58:53.02056 
2025-11-06T13:58:53.02057  wrq.ifr_name = rai0
2025-11-06T13:58:53.02057 
2025-11-06T13:58:53.02063  wrq.ifr_name = rai4
2025-11-06T13:58:53.02063 
2025-11-06T13:58:53.02064  wrq.ifr_name = rai0
2025-11-06T13:58:53.02064 
2025-11-06T13:58:53.02065  wrq.ifr_name = rai0
2025-11-06T13:58:53.02065 
2025-11-06T13:58:53.02065  wrq.ifr_name = rai4
2025-11-06T13:58:53.02066 
2025-11-06T13:58:53.02066  wrq.ifr_name = rai0
2025-11-06T13:58:53.02067 
2025-11-06T13:58:53.02067  wrq.ifr_name = rai0
2025-11-06T13:58:53.02069 
2025-11-06T13:58:53.02069  wrq.ifr_name = rai4
2025-11-06T13:58:53.02069 
2025-11-06T13:58:53.02070  wrq.ifr_name = rai0
2025-11-06T13:58:53.02070 
2025-11-06T13:58:53.02071  wrq.ifr_name = rai0
2025-11-06T13:58:53.02074 
2025-11-06T13:58:53.02074  wrq.ifr_name = rai4
2025-11-06T13:58:53.02075 
2025-11-06T13:58:53.02075  wrq.ifr_name = rai0
2025-11-06T13:58:53.02076 
2025-11-06T13:58:53.02076  wrq.ifr_name = rai0
2025-11-06T13:58:53.02076 
2025-11-06T13:58:53.02077  wrq.ifr_name = rai4
2025-11-06T13:58:53.02077 
2025-11-06T13:58:53.02078  wrq.ifr_name = rai0
2025-11-06T13:58:53.02078 
2025-11-06T13:58:53.02078  wrq.ifr_name = rai0
2025-11-06T13:58:53.02079 
2025-11-06T13:58:53.02079  wrq.ifr_name = rai4
2025-11-06T13:58:53.02080 
2025-11-06T13:58:53.02080  wrq.ifr_name = rai0
2025-11-06T13:58:53.02080 
2025-11-06T13:58:53.02081  wrq.ifr_name = rai0
2025-11-06T13:58:53.02081 
2025-11-06T13:58:53.02082  wrq.ifr_name = rai4
2025-11-06T13:58:53.02082 
2025-11-06T13:58:53.02082  wrq.ifr_name = rai0
2025-11-06T13:58:53.02085 
2025-11-06T13:58:53.02086  wrq.ifr_name = rai0
2025-11-06T13:58:53.02086 
2025-11-06T13:58:53.02086  wrq.ifr_name = rai4
2025-11-06T13:58:53.02087 
2025-11-06T13:58:53.02087  wrq.ifr_name = rai0
2025-11-06T13:58:53.02088 
2025-11-06T13:58:53.02088  wrq.ifr_name = rai0
2025-11-06T13:58:53.02088 
2025-11-06T13:58:53.02089  wrq.ifr_name = rai0
2025-11-06T13:58:53.02089 
2025-11-06T13:58:53.02090  wrq.ifr_name = rai0
2025-11-06T13:58:53.02090 
2025-11-06T13:58:53.02091  wrq.ifr_name = rai0
2025-11-06T13:58:53.02091 
2025-11-06T13:58:53.02091  wrq.ifr_name = rai4
2025-11-06T13:58:53.02092 
2025-11-06T13:58:53.02092  wrq.ifr_name = rai0
2025-11-06T13:58:53.02093 
2025-11-06T13:58:53.02093  wrq.ifr_name = rai0
2025-11-06T13:58:53.02093 
2025-11-06T13:58:53.02094  wrq.ifr_name = rai0
2025-11-06T13:58:53.02094 
2025-11-06T13:58:53.02095  wrq.ifr_name = rai4
2025-11-06T13:58:53.02095 
2025-11-06T13:58:53.02095  wrq.ifr_name = rai0
2025-11-06T13:58:53.02096 
2025-11-06T13:58:53.02096  wrq.ifr_name = rai0
2025-11-06T13:58:53.02097 
2025-11-06T13:58:53.02097  wrq.ifr_name = rai4
2025-11-06T13:58:53.02098 
2025-11-06T13:58:53.02098  wrq.ifr_name = rai0
2025-11-06T13:58:53.02099 
2025-11-06T13:58:53.02099  wrq.ifr_name = rai0
2025-11-06T13:58:53.02099 
2025-11-06T13:58:53.02102  wrq.ifr_name = rai0
2025-11-06T13:58:53.02102 
2025-11-06T13:59:08.81325  wrq.ifr_name = :  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:59:08.81326 [33m[2025/11/06 14:58:47:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:59:08.81327 [33m[2025/11/06 14:58:47:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:59:08.81328 [33m[2025/11/06 14:58:52:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:59:08.81328 [33m[2025/11/06 14:58:52:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:59:08.81329 [33m[2025/11/06 14:58:52:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:59:08.81329 [33m[2025/11/06 14:58:52:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:59:08.81330 [33m[2025/11/06 14:59:08:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:59:08.81331 [33m[2025/11/06 14:59:08:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:59:08.81333 [33m[2025/11/06 14:59:08:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:59:08.81335 [33m[2025/11/06 14:59:08:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=Enter wdev_btm_resp_event_process
2025-11-06T13:59:30.33139 [dbus][20028: 0x7f816b4f88][5286.495177][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:59:35.32763 [dbus][20028: 0x7f816b4f88][5291.491412][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:59:38.32045 548617640608\n"
2025-11-06T13:59:38.32046 [33m[2025/11/06 14:59:14:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:59:38.32047 [33m[2025/11/06 14:59:14:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:59:38.32048 [33m[2025/11/06 14:59:14:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:59:38.32048 [33m[2025/11/06 14:59:14:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:59:38.32049 [33m[2025/11/06 14:59:35:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:59:38.32050 [33m[2025/11/06 14:59:35:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:59:38.32050 [33m[2025/11/06 14:59:35:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:59:38.32051 [33m[2025/11/06 14:59:35:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:59:38.32055 [33m[2025/11/06 14:59:38:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:59:38.32057 [33m[2025/11/06 14:59:38:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:59:40.45304 [33m[2025/11/06 14:59:38[dbus][20028: 0x7f816b4f88][5296.616843][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T13:59:49.79652 :   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:59:49.79653 [33m[2025/11/06 14:59:38:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:59:49.79653 [33m[2025/11/06 14:59:40:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:59:49.79654 [33m[2025/11/06 14:59:40:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:59:49.79655 [33m[2025/11/06 14:59:40:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:59:49.79655 [33m[2025/11/06 14:59:40:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:59:49.79656 [33m[2025/11/06 14:59:44:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:59:49.79656 [33m[2025/11/06 14:59:44:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:59:49.79657 [33m[2025/11/06 14:59:44:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:59:49.79659 [33m[2025/11/06 14:59:44:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:59:49.79661 [33m[2025/11/06 14:59:49:   smi_tr69.cppClient:
2025-11-06T13:59:55.09260 	Socket: 21
2025-11-06T13:59:55.09261 	Address: 192.168.1.123
2025-11-06T13:59:55.09261 reports that he is shutting down.
2025-11-06T13:59:55.09262 
2025-11-06T13:59:55.09291 Shutting client down..
2025-11-06T13:59:55.09292 
2025-11-06T13:59:55.15058 > :  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:59:55.15060 [33m[2025/11/06 14:59:49:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:59:55.15061 [33m[2025/11/06 14:59:49:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:59:55.15061 [33m[2025/11/06 14:59:49:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:59:55.15062 [33m[2025/11/06 14:59:54:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:59:55.15062 [33m[2025/11/06 14:59:54:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:59:55.15063 [33m[2025/11/06 14:59:54:   smi_tr69.cpp:  98][0m INFO: "Create handleRpcMessage thread successfully, threadID=548617640608\n"
2025-11-06T13:59:55.15063 [33m[2025/11/06 14:59:54:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:59:55.15064 [33m[2025/11/06 14:59:55:   smi_tr69.cpp:  84][0m INFO: "accept   client_fd=24, path \n"
2025-11-06T13:59:55.15065 [33m[2025/11/06 14:59:55:   smi_util.cpp:  29][0m INFO: "Create thread = 548617640608 successfully."
2025-11-06T13:59:55.15069 [33m[2025/11/06 14:59:55:   smi_tr69.cpp: 358][0m INFO: "Receive get message"
2025-11-06T13:59:55.15862 [dbus][20028: 0x7f816b4f88][5311.322417][wa][dbus-daemon][do_reading:911]Disconnected from remote app
2025-11-06T14:01:11.06333 Enter wdev_btm_resp_event_process
2025-11-06T14:01:52.90220 rai0
2025-11-06T14:01:52.90221 
2025-11-06T14:01:52.90222  wrq.ifr_name = rai4
2025-11-06T14:01:52.90222 
2025-11-06T14:01:52.90223  wrq.ifr_name = rai0
2025-11-06T14:01:52.90223 
2025-11-06T14:01:52.90223  wrq.ifr_name = rai0
2025-11-06T14:01:52.90224 
2025-11-06T14:01:52.90224  wrq.ifr_name = rai4
2025-11-06T14:01:52.90225 
2025-11-06T14:01:52.90225  wrq.ifr_name = rai0
2025-11-06T14:01:52.90225 
2025-11-06T14:01:52.90226  wrq.ifr_name = rai0
2025-11-06T14:01:52.90226 
2025-11-06T14:01:52.90227  wrq.ifr_name = rai4
2025-11-06T14:01:52.90227 
2025-11-06T14:01:52.90228  wrq.ifr_name = rai0
2025-11-06T14:01:52.90228 
2025-11-06T14:01:52.90228  wrq.ifr_name = rai0
2025-11-06T14:01:52.90229 
2025-11-06T14:01:52.90229  wrq.ifr_name = rai4
2025-11-06T14:01:52.90230 
2025-11-06T14:01:52.90230  wrq.ifr_name = rai0
2025-11-06T14:01:52.90230 
2025-11-06T14:01:52.90231  wrq.ifr_name = rai0
2025-11-06T14:01:52.90231 
2025-11-06T14:01:52.90232  wrq.ifr_name = rai4
2025-11-06T14:01:52.90232 
2025-11-06T14:01:52.90232  wrq.ifr_name = rai0
2025-11-06T14:01:52.90234 
2025-11-06T14:01:52.90234  wrq.ifr_name = rai0
2025-11-06T14:01:52.90235 
2025-11-06T14:01:52.90235  wrq.ifr_name = rai0
2025-11-06T14:01:52.90236 
2025-11-06T14:01:52.90236  wrq.ifr_name = rai0
2025-11-06T14:01:52.90236 
2025-11-06T14:01:52.90237  wrq.ifr_name = rai0
2025-11-06T14:01:52.90237 
2025-11-06T14:01:52.90238  wrq.ifr_name = rai4
2025-11-06T14:01:52.90238 
2025-11-06T14:01:52.90239  wrq.ifr_name = rai0
2025-11-06T14:01:52.90239 
2025-11-06T14:01:52.90239  wrq.ifr_name = rai0
2025-11-06T14:01:52.90240 
2025-11-06T14:01:52.90240  wrq.ifr_name = rai4
2025-11-06T14:01:52.90241 
2025-11-06T14:01:52.90241  wrq.ifr_name = rai0
2025-11-06T14:01:52.90241 
2025-11-06T14:01:52.90242  wrq.ifr_name = rai0
2025-11-06T14:01:52.90242 
2025-11-06T14:01:52.90243  wrq.ifr_name = rai4
2025-11-06T14:01:52.90243 
2025-11-06T14:01:52.90243  wrq.ifr_name = rai0
2025-11-06T14:01:52.90244 
2025-11-06T14:01:52.90244  wrq.ifr_name = rai0
2025-11-06T14:01:52.90245 
2025-11-06T14:01:52.90245  wrq.ifr_name = rai4
2025-11-06T14:01:52.90246 
2025-11-06T14:01:52.90246  wrq.ifr_name = rai0
2025-11-06T14:01:52.90247 
2025-11-06T14:01:52.90247  wrq.ifr_name = rai0
2025-11-06T14:01:52.90247 
2025-11-06T14:01:52.90248  wrq.ifr_name = rai4
2025-11-06T14:01:52.90248 
2025-11-06T14:01:52.90249  wrq.ifr_name = rai0
2025-11-06T14:01:52.90249 
2025-11-06T14:01:52.90249  wrq.ifr_name = rai0
2025-11-06T14:01:52.90250 
2025-11-06T14:01:52.90250  wrq.ifr_name = rai4
2025-11-06T14:01:52.90251 
2025-11-06T14:01:52.90251  wrq.ifr_name = rai0
2025-11-06T14:01:52.90252 
2025-11-06T14:01:52.90252  wrq.ifr_name = rai0
2025-11-06T14:01:52.90252 
2025-11-06T14:01:52.90253  wrq.ifr_name = rai4
2025-11-06T14:01:52.90253 
2025-11-06T14:01:52.90254  wrq.ifr_name = rai0
2025-11-06T14:01:52.90254 
2025-11-06T14:01:52.90254  wrq.ifr_name = rai0
2025-11-06T14:01:52.90255 
2025-11-06T14:01:52.90255  wrq.ifr_name = rai4
2025-11-06T14:01:52.90256 
2025-11-06T14:01:52.90256  wrq.ifr_name = rai0
2025-11-06T14:01:52.90256 
2025-11-06T14:01:52.90257  wrq.ifr_name = rai0
2025-11-06T14:01:52.90258 
2025-11-06T14:01:52.90258  wrq.ifr_name = rai4
2025-11-06T14:01:52.90258 
2025-11-06T14:01:52.90259  wrq.ifr_name = rai0
2025-11-06T14:01:52.90259 
2025-11-06T14:01:52.90260  wrq.ifr_name = rai0
2025-11-06T14:01:52.90260 
2025-11-06T14:01:52.90262  wrq.ifr_name = rai4
2025-11-06T14:01:52.90262 
2025-11-06T14:02:31.11341  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:02:31.11344 
2025-11-06T14:02:31.11346 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:02:31.11740 1762437751: Socket error on client mosq-jIcDWvGto4Aaj4rnwf, disconnecting.
2025-11-06T14:02:31.15519 1762437751: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:02:31.15531 1762437751: New client connected from 127.0.0.1 as mosq-jNOQCmK2ScdeLEPrRp (p2, c1, k60).
2025-11-06T14:02:32.21758 
2025-11-06T14:02:32.21759 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21759 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21760 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21760 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21761 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21761 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21761 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21762 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21762 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21763 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21763 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21764 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21764 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21765 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21765 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21766 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21766 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21767 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21768 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21769 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21769 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21770 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21770 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21771 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21771 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21772 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21772 rgw_getWanStats wan_name=eth0
2025-11-06T14:02:32.21773 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21773 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21774 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21774 port_name is not eth0 or eth1!
2025-11-06T14:02:32.21776 port_name is not eth0 or eth1!
2025-11-06T14:02:34.11382 port_name is not eth0 or eth1!timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:02:34.11385 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:02:55.10771 Enter wdev_btm_resp_event_process
2025-11-06T14:04:41.09658 Enter wdev_btm_resp_event_process
2025-11-06T14:04:53.00098 rai0
2025-11-06T14:04:53.00099 
2025-11-06T14:04:53.00099  wrq.ifr_name = rai0
2025-11-06T14:04:53.00100 
2025-11-06T14:04:53.00100  wrq.ifr_name = rai4
2025-11-06T14:04:53.00100 
2025-11-06T14:04:53.00101  wrq.ifr_name = rai0
2025-11-06T14:04:53.00101 
2025-11-06T14:04:53.00102  wrq.ifr_name = rai0
2025-11-06T14:04:53.00102 
2025-11-06T14:04:53.00103  wrq.ifr_name = rai4
2025-11-06T14:04:53.00103 
2025-11-06T14:04:53.00103  wrq.ifr_name = rai0
2025-11-06T14:04:53.00104 
2025-11-06T14:04:53.00104  wrq.ifr_name = rai0
2025-11-06T14:04:53.00105 
2025-11-06T14:04:53.00105  wrq.ifr_name = rai4
2025-11-06T14:04:53.00106 
2025-11-06T14:04:53.00106  wrq.ifr_name = rai0
2025-11-06T14:04:53.00106 
2025-11-06T14:04:53.00107  wrq.ifr_name = rai0
2025-11-06T14:04:53.00107 
2025-11-06T14:04:53.00108  wrq.ifr_name = rai4
2025-11-06T14:04:53.00108 
2025-11-06T14:04:53.00108  wrq.ifr_name = rai0
2025-11-06T14:04:53.00109 
2025-11-06T14:04:53.00109  wrq.ifr_name = rai0
2025-11-06T14:04:53.00110 
2025-11-06T14:04:53.00110  wrq.ifr_name = rai4
2025-11-06T14:04:53.00111 
2025-11-06T14:04:53.00112  wrq.ifr_name = rai0
2025-11-06T14:04:53.00112 
2025-11-06T14:04:53.00113  wrq.ifr_name = rai0
2025-11-06T14:04:53.00113 
2025-11-06T14:04:53.00114  wrq.ifr_name = rai4
2025-11-06T14:04:53.00114 
2025-11-06T14:04:53.00114  wrq.ifr_name = rai0
2025-11-06T14:04:53.00115 
2025-11-06T14:04:53.00115  wrq.ifr_name = rai0
2025-11-06T14:04:53.00116 
2025-11-06T14:04:53.00116  wrq.ifr_name = rai4
2025-11-06T14:04:53.00117 
2025-11-06T14:04:53.00117  wrq.ifr_name = rai0
2025-11-06T14:04:53.00117 
2025-11-06T14:04:53.00118  wrq.ifr_name = rai0
2025-11-06T14:04:53.00118 
2025-11-06T14:04:53.00119  wrq.ifr_name = rai4
2025-11-06T14:04:53.00119 
2025-11-06T14:04:53.00119  wrq.ifr_name = rai0
2025-11-06T14:04:53.00120 
2025-11-06T14:04:53.00120  wrq.ifr_name = rai0
2025-11-06T14:04:53.00121 
2025-11-06T14:04:53.00121  wrq.ifr_name = rai4
2025-11-06T14:04:53.00121 
2025-11-06T14:04:53.00122  wrq.ifr_name = rai0
2025-11-06T14:04:53.00122 
2025-11-06T14:04:53.00123  wrq.ifr_name = rai0
2025-11-06T14:04:53.00125 
2025-11-06T14:04:53.00126  wrq.ifr_name = rai4
2025-11-06T14:04:53.00126 
2025-11-06T14:04:53.00127  wrq.ifr_name = rai0
2025-11-06T14:04:53.00127 
2025-11-06T14:04:53.00127  wrq.ifr_name = rai0
2025-11-06T14:04:53.00128 
2025-11-06T14:04:53.00128  wrq.ifr_name = rai4
2025-11-06T14:04:53.00129 
2025-11-06T14:04:53.00129  wrq.ifr_name = rai0
2025-11-06T14:04:53.00129 
2025-11-06T14:04:53.00130  wrq.ifr_name = rai0
2025-11-06T14:04:53.00130 
2025-11-06T14:04:53.00131  wrq.ifr_name = rai4
2025-11-06T14:04:53.00131 
2025-11-06T14:04:53.00131  wrq.ifr_name = rai0
2025-11-06T14:04:53.00132 
2025-11-06T14:04:53.00132  wrq.ifr_name = rai0
2025-11-06T14:04:53.00133 
2025-11-06T14:04:53.00133  wrq.ifr_name = rai4
2025-11-06T14:04:53.00134 
2025-11-06T14:04:53.00134  wrq.ifr_name = rai0
2025-11-06T14:04:53.00134 
2025-11-06T14:04:53.00135  wrq.ifr_name = rai0
2025-11-06T14:04:53.00135 
2025-11-06T14:04:53.00136  wrq.ifr_name = rai4
2025-11-06T14:04:53.00136 
2025-11-06T14:04:53.00136  wrq.ifr_name = rai0
2025-11-06T14:04:53.00137 
2025-11-06T14:04:53.00138  wrq.ifr_name = rai0
2025-11-06T14:04:53.00138 
2025-11-06T14:04:53.00138  wrq.ifr_name = rai4
2025-11-06T14:04:53.00139 
2025-11-06T14:04:53.00139  wrq.ifr_name = rai0
2025-11-06T14:04:53.00140 
2025-11-06T14:04:53.00142  wrq.ifr_name = rai0
2025-11-06T14:04:53.00142 
2025-11-06T14:06:27.17596  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:06:52.24332 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T14:06:52.25032 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T14:07:31.11353 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:07:31.11356 
2025-11-06T14:07:31.11358 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:07:31.11457 1762438051: Socket error on client mosq-jNOQCmK2ScdeLEPrRp, disconnecting.
2025-11-06T14:07:31.15200 1762438051: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:07:31.15218 1762438051: New client connected from 127.0.0.1 as mosq-GrJtfgUTbf502Erj6m (p2, c1, k60).
2025-11-06T14:07:34.11371 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:07:34.11374 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:08:07.99950 rai4
2025-11-06T14:08:07.99951 
2025-11-06T14:08:07.99952  wrq.ifr_name = rai0
2025-11-06T14:08:07.99952 
2025-11-06T14:08:07.99953  wrq.ifr_name = rai0
2025-11-06T14:08:07.99953 
2025-11-06T14:08:07.99953  wrq.ifr_name = rai4
2025-11-06T14:08:07.99954 
2025-11-06T14:08:07.99954  wrq.ifr_name = rai0
2025-11-06T14:08:07.99955 
2025-11-06T14:08:07.99955  wrq.ifr_name = rai0
2025-11-06T14:08:07.99955 
2025-11-06T14:08:07.99956  wrq.ifr_name = rai4
2025-11-06T14:08:07.99956 
2025-11-06T14:08:07.99957  wrq.ifr_name = rai0
2025-11-06T14:08:07.99957 
2025-11-06T14:08:07.99958  wrq.ifr_name = rai0
2025-11-06T14:08:07.99958 
2025-11-06T14:08:07.99958  wrq.ifr_name = rai4
2025-11-06T14:08:07.99959 
2025-11-06T14:08:07.99959  wrq.ifr_name = rai0
2025-11-06T14:08:07.99960 
2025-11-06T14:08:07.99960  wrq.ifr_name = rai0
2025-11-06T14:08:07.99960 
2025-11-06T14:08:07.99961  wrq.ifr_name = rai4
2025-11-06T14:08:07.99961 
2025-11-06T14:08:07.99962  wrq.ifr_name = rai0
2025-11-06T14:08:07.99962 
2025-11-06T14:08:07.99963  wrq.ifr_name = rai0
2025-11-06T14:08:07.99968 
2025-11-06T14:08:07.99969  wrq.ifr_name = rai4
2025-11-06T14:08:07.99969 
2025-11-06T14:08:07.99970  wrq.ifr_name = rai0
2025-11-06T14:08:07.99970 
2025-11-06T14:08:07.99971  wrq.ifr_name = rai0
2025-11-06T14:08:07.99971 
2025-11-06T14:08:07.99971  wrq.ifr_name = rai4
2025-11-06T14:08:07.99972 
2025-11-06T14:08:07.99972  wrq.ifr_name = rai0
2025-11-06T14:08:07.99973 
2025-11-06T14:08:07.99973  wrq.ifr_name = rai0
2025-11-06T14:08:07.99974 
2025-11-06T14:08:07.99974  wrq.ifr_name = rai4
2025-11-06T14:08:07.99974 
2025-11-06T14:08:07.99975  wrq.ifr_name = rai0
2025-11-06T14:08:07.99975 
2025-11-06T14:08:07.99976  wrq.ifr_name = rai0
2025-11-06T14:08:07.99976 
2025-11-06T14:08:07.99976  wrq.ifr_name = rai4
2025-11-06T14:08:07.99977 
2025-11-06T14:08:07.99977  wrq.ifr_name = rai0
2025-11-06T14:08:07.99978 
2025-11-06T14:08:07.99978  wrq.ifr_name = rai0
2025-11-06T14:08:07.99979 
2025-11-06T14:08:07.99979  wrq.ifr_name = rai4
2025-11-06T14:08:07.99979 
2025-11-06T14:08:07.99980  wrq.ifr_name = rai0
2025-11-06T14:08:07.99982 
2025-11-06T14:08:07.99983  wrq.ifr_name = rai0
2025-11-06T14:08:07.99983 
2025-11-06T14:08:07.99984  wrq.ifr_name = rai4
2025-11-06T14:08:07.99984 
2025-11-06T14:08:07.99984  wrq.ifr_name = rai0
2025-11-06T14:08:07.99985 
2025-11-06T14:08:07.99985  wrq.ifr_name = rai0
2025-11-06T14:08:07.99986 
2025-11-06T14:08:07.99986  wrq.ifr_name = rai4
2025-11-06T14:08:07.99987 
2025-11-06T14:08:07.99987  wrq.ifr_name = rai0
2025-11-06T14:08:07.99987 
2025-11-06T14:08:07.99988  wrq.ifr_name = rai0
2025-11-06T14:08:07.99988 
2025-11-06T14:08:07.99989  wrq.ifr_name = rai4
2025-11-06T14:08:07.99989 
2025-11-06T14:08:07.99989  wrq.ifr_name = rai0
2025-11-06T14:08:07.99990 
2025-11-06T14:08:07.99990  wrq.ifr_name = rai0
2025-11-06T14:08:07.99991 
2025-11-06T14:08:07.99991  wrq.ifr_name = rai4
2025-11-06T14:08:07.99992 
2025-11-06T14:08:07.99992  wrq.ifr_name = rai0
2025-11-06T14:08:07.99992 
2025-11-06T14:08:07.99993  wrq.ifr_name = rai0
2025-11-06T14:08:07.99993 
2025-11-06T14:08:07.99994  wrq.ifr_name = rai4
2025-11-06T14:08:07.99994 
2025-11-06T14:08:07.99995  wrq.ifr_name = rai0
2025-11-06T14:08:07.99995 
2025-11-06T14:08:07.99996  wrq.ifr_name = rai0
2025-11-06T14:08:07.99996 
2025-11-06T14:08:07.99997  wrq.ifr_name = rai4
2025-11-06T14:08:07.99997 
2025-11-06T14:08:07.99999  wrq.ifr_name = rai0
2025-11-06T14:08:08.00000 
2025-11-06T14:08:13.16500  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:09:59.14815 Enter wdev_btm_resp_event_process
2025-11-06T14:11:22.92023 rai0
2025-11-06T14:11:22.92024 
2025-11-06T14:11:22.92025  wrq.ifr_name = rai4
2025-11-06T14:11:22.92025 
2025-11-06T14:11:22.92026  wrq.ifr_name = rai0
2025-11-06T14:11:22.92026 
2025-11-06T14:11:22.92026  wrq.ifr_name = rai0
2025-11-06T14:11:22.92027 
2025-11-06T14:11:22.92027  wrq.ifr_name = rai4
2025-11-06T14:11:22.92028 
2025-11-06T14:11:22.92028  wrq.ifr_name = rai0
2025-11-06T14:11:22.92028 
2025-11-06T14:11:22.92029  wrq.ifr_name = rai0
2025-11-06T14:11:22.92029 
2025-11-06T14:11:22.92030  wrq.ifr_name = rai4
2025-11-06T14:11:22.92030 
2025-11-06T14:11:22.92030  wrq.ifr_name = rai0
2025-11-06T14:11:22.92031 
2025-11-06T14:11:22.92031  wrq.ifr_name = rai0
2025-11-06T14:11:22.92032 
2025-11-06T14:11:22.92032  wrq.ifr_name = rai4
2025-11-06T14:11:22.92032 
2025-11-06T14:11:22.92033  wrq.ifr_name = rai0
2025-11-06T14:11:22.92033 
2025-11-06T14:11:22.92038  wrq.ifr_name = rai0
2025-11-06T14:11:22.92038 
2025-11-06T14:11:22.92039  wrq.ifr_name = rai4
2025-11-06T14:11:22.92039 
2025-11-06T14:11:22.92040  wrq.ifr_name = rai0
2025-11-06T14:11:22.92041 
2025-11-06T14:11:22.92042  wrq.ifr_name = rai0
2025-11-06T14:11:22.92042 
2025-11-06T14:11:22.92043  wrq.ifr_name = rai4
2025-11-06T14:11:22.92043 
2025-11-06T14:11:22.92043  wrq.ifr_name = rai0
2025-11-06T14:11:22.92044 
2025-11-06T14:11:22.92044  wrq.ifr_name = rai0
2025-11-06T14:11:22.92045 
2025-11-06T14:11:22.92045  wrq.ifr_name = rai4
2025-11-06T14:11:22.92045 
2025-11-06T14:11:22.92046  wrq.ifr_name = rai0
2025-11-06T14:11:22.92046 
2025-11-06T14:11:22.92047  wrq.ifr_name = rai0
2025-11-06T14:11:22.92047 
2025-11-06T14:11:22.92047  wrq.ifr_name = rai4
2025-11-06T14:11:22.92048 
2025-11-06T14:11:22.92048  wrq.ifr_name = rai0
2025-11-06T14:11:22.92049 
2025-11-06T14:11:22.92049  wrq.ifr_name = rai0
2025-11-06T14:11:22.92049 
2025-11-06T14:11:22.92050  wrq.ifr_name = rai4
2025-11-06T14:11:22.92050 
2025-11-06T14:11:22.92051  wrq.ifr_name = rai0
2025-11-06T14:11:22.92051 
2025-11-06T14:11:22.92051  wrq.ifr_name = rai0
2025-11-06T14:11:22.92052 
2025-11-06T14:11:22.92052  wrq.ifr_name = rai4
2025-11-06T14:11:22.92055 
2025-11-06T14:11:22.92055  wrq.ifr_name = rai0
2025-11-06T14:11:22.92055 
2025-11-06T14:11:22.92056  wrq.ifr_name = rai0
2025-11-06T14:11:22.92056 
2025-11-06T14:11:22.92057  wrq.ifr_name = rai4
2025-11-06T14:11:22.92057 
2025-11-06T14:11:22.92057  wrq.ifr_name = rai0
2025-11-06T14:11:22.92058 
2025-11-06T14:11:22.92058  wrq.ifr_name = rai0
2025-11-06T14:11:22.92059 
2025-11-06T14:11:22.92059  wrq.ifr_name = rai4
2025-11-06T14:11:22.92059 
2025-11-06T14:11:22.92060  wrq.ifr_name = rai0
2025-11-06T14:11:22.92060 
2025-11-06T14:11:22.92061  wrq.ifr_name = rai0
2025-11-06T14:11:22.92061 
2025-11-06T14:11:22.92061  wrq.ifr_name = rai4
2025-11-06T14:11:22.92062 
2025-11-06T14:11:22.92062  wrq.ifr_name = rai0
2025-11-06T14:11:22.92063 
2025-11-06T14:11:22.92063  wrq.ifr_name = rai0
2025-11-06T14:11:22.92063 
2025-11-06T14:11:22.92064  wrq.ifr_name = rai4
2025-11-06T14:11:22.92064 
2025-11-06T14:11:22.92065  wrq.ifr_name = rai0
2025-11-06T14:11:22.92065 
2025-11-06T14:11:22.92065  wrq.ifr_name = rai0
2025-11-06T14:11:22.92066 
2025-11-06T14:11:22.92067  wrq.ifr_name = rai4
2025-11-06T14:11:22.92067 
2025-11-06T14:11:22.92067  wrq.ifr_name = rai0
2025-11-06T14:11:22.92068 
2025-11-06T14:11:22.92068  wrq.ifr_name = rai0
2025-11-06T14:11:22.92069 
2025-11-06T14:11:22.92071  wrq.ifr_name = rai4
2025-11-06T14:11:22.92071 
2025-11-06T14:11:45.23729  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:12:31.11350 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:12:31.11351 
2025-11-06T14:12:31.11354 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:12:31.11445 1762438351: Socket error on client mosq-GrJtfgUTbf502Erj6m, disconnecting.
2025-11-06T14:12:31.15192 1762438351: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:12:31.15201 1762438351: New client connected from 127.0.0.1 as mosq-W5OqrfbOmoGTIB0lnG (p2, c1, k60).
2025-11-06T14:12:34.11359 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:12:34.11360 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:13:31.26461 Enter wdev_btm_resp_event_process
2025-11-06T14:14:23.04458 rai0
2025-11-06T14:14:23.04459 
2025-11-06T14:14:23.04459  wrq.ifr_name = rai0
2025-11-06T14:14:23.04460 
2025-11-06T14:14:23.04460  wrq.ifr_name = rai4
2025-11-06T14:14:23.04461 
2025-11-06T14:14:23.04461  wrq.ifr_name = rai0
2025-11-06T14:14:23.04461 
2025-11-06T14:14:23.04462  wrq.ifr_name = rai0
2025-11-06T14:14:23.04462 
2025-11-06T14:14:23.04463  wrq.ifr_name = rai4
2025-11-06T14:14:23.04463 
2025-11-06T14:14:23.04463  wrq.ifr_name = rai0
2025-11-06T14:14:23.04464 
2025-11-06T14:14:23.04464  wrq.ifr_name = rai0
2025-11-06T14:14:23.04465 
2025-11-06T14:14:23.04465  wrq.ifr_name = rai4
2025-11-06T14:14:23.04465 
2025-11-06T14:14:23.04466  wrq.ifr_name = rai0
2025-11-06T14:14:23.04466 
2025-11-06T14:14:23.04467  wrq.ifr_name = rai0
2025-11-06T14:14:23.04467 
2025-11-06T14:14:23.04468  wrq.ifr_name = rai4
2025-11-06T14:14:23.04468 
2025-11-06T14:14:23.04468  wrq.ifr_name = rai0
2025-11-06T14:14:23.04469 
2025-11-06T14:14:23.04469  wrq.ifr_name = rai0
2025-11-06T14:14:23.04470 
2025-11-06T14:14:23.04470  wrq.ifr_name = rai4
2025-11-06T14:14:23.04472 
2025-11-06T14:14:23.04472  wrq.ifr_name = rai0
2025-11-06T14:14:23.04472 
2025-11-06T14:14:23.04473  wrq.ifr_name = rai0
2025-11-06T14:14:23.04473 
2025-11-06T14:14:23.04474  wrq.ifr_name = rai4
2025-11-06T14:14:23.04474 
2025-11-06T14:14:23.04474  wrq.ifr_name = rai0
2025-11-06T14:14:23.04475 
2025-11-06T14:14:23.04475  wrq.ifr_name = rai0
2025-11-06T14:14:23.04476 
2025-11-06T14:14:23.04476  wrq.ifr_name = rai4
2025-11-06T14:14:23.04476 
2025-11-06T14:14:23.04477  wrq.ifr_name = rai0
2025-11-06T14:14:23.04477 
2025-11-06T14:14:23.04478  wrq.ifr_name = rai0
2025-11-06T14:14:23.04478 
2025-11-06T14:14:23.04478  wrq.ifr_name = rai4
2025-11-06T14:14:23.04479 
2025-11-06T14:14:23.04479  wrq.ifr_name = rai0
2025-11-06T14:14:23.04480 
2025-11-06T14:14:23.04480  wrq.ifr_name = rai0
2025-11-06T14:14:23.04481 
2025-11-06T14:14:23.04481  wrq.ifr_name = rai4
2025-11-06T14:14:23.04481 
2025-11-06T14:14:23.04482  wrq.ifr_name = rai0
2025-11-06T14:14:23.04482 
2025-11-06T14:14:23.04483  wrq.ifr_name = rai0
2025-11-06T14:14:23.04485 
2025-11-06T14:14:23.04485  wrq.ifr_name = rai4
2025-11-06T14:14:23.04486 
2025-11-06T14:14:23.04486  wrq.ifr_name = rai0
2025-11-06T14:14:23.04487 
2025-11-06T14:14:23.04487  wrq.ifr_name = rai0
2025-11-06T14:14:23.04487 
2025-11-06T14:14:23.04488  wrq.ifr_name = rai4
2025-11-06T14:14:23.04488 
2025-11-06T14:14:23.04489  wrq.ifr_name = rai0
2025-11-06T14:14:23.04489 
2025-11-06T14:14:23.04490  wrq.ifr_name = rai0
2025-11-06T14:14:23.04490 
2025-11-06T14:14:23.04490  wrq.ifr_name = rai4
2025-11-06T14:14:23.04491 
2025-11-06T14:14:23.04491  wrq.ifr_name = rai0
2025-11-06T14:14:23.04492 
2025-11-06T14:14:23.04492  wrq.ifr_name = rai0
2025-11-06T14:14:23.04492 
2025-11-06T14:14:23.04493  wrq.ifr_name = rai4
2025-11-06T14:14:23.04493 
2025-11-06T14:14:23.04494  wrq.ifr_name = rai0
2025-11-06T14:14:23.04494 
2025-11-06T14:14:23.04494  wrq.ifr_name = rai0
2025-11-06T14:14:23.04495 
2025-11-06T14:14:23.04495  wrq.ifr_name = rai4
2025-11-06T14:14:23.04496 
2025-11-06T14:14:23.04496  wrq.ifr_name = rai0
2025-11-06T14:14:23.04497 
2025-11-06T14:14:23.04497  wrq.ifr_name = rai0
2025-11-06T14:14:23.04498 
2025-11-06T14:14:23.04498  wrq.ifr_name = rai4
2025-11-06T14:14:23.04498 
2025-11-06T14:14:23.04499  wrq.ifr_name = rai0
2025-11-06T14:14:23.04499 
2025-11-06T14:14:23.04501  wrq.ifr_name = rai0
2025-11-06T14:14:23.04502 
2025-11-06T14:15:17.20331  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:16:22.25804 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T14:16:22.26356 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T14:17:03.29755 Enter wdev_btm_resp_event_process
2025-11-06T14:17:31.11353 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:17:31.11356 
2025-11-06T14:17:31.11358 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:17:31.11679 1762438651: Socket error on client mosq-W5OqrfbOmoGTIB0lnG, disconnecting.
2025-11-06T14:17:31.15484 1762438651: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:17:31.15498 1762438651: New client connected from 127.0.0.1 as mosq-zQY3he6f2n5vFibzeJ (p2, c1, k60).
2025-11-06T14:17:34.11374 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:17:34.11378 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:17:37.85806 rai4
2025-11-06T14:17:37.85807 
2025-11-06T14:17:37.85808  wrq.ifr_name = rai0
2025-11-06T14:17:37.85808 
2025-11-06T14:17:37.85808  wrq.ifr_name = rai0
2025-11-06T14:17:37.85809 
2025-11-06T14:17:37.85809  wrq.ifr_name = rai4
2025-11-06T14:17:37.85810 
2025-11-06T14:17:37.85810  wrq.ifr_name = rai0
2025-11-06T14:17:37.85810 
2025-11-06T14:17:37.85811  wrq.ifr_name = rai0
2025-11-06T14:17:37.85811 
2025-11-06T14:17:37.85812  wrq.ifr_name = rai4
2025-11-06T14:17:37.85812 
2025-11-06T14:17:37.85812  wrq.ifr_name = rai0
2025-11-06T14:17:37.85813 
2025-11-06T14:17:37.85813  wrq.ifr_name = rai0
2025-11-06T14:17:37.85814 
2025-11-06T14:17:37.85814  wrq.ifr_name = rai4
2025-11-06T14:17:37.85814 
2025-11-06T14:17:37.85815  wrq.ifr_name = rai0
2025-11-06T14:17:37.85815 
2025-11-06T14:17:37.85816  wrq.ifr_name = rai0
2025-11-06T14:17:37.85816 
2025-11-06T14:17:37.85816  wrq.ifr_name = rai4
2025-11-06T14:17:37.85817 
2025-11-06T14:17:37.85817  wrq.ifr_name = rai0
2025-11-06T14:17:37.85818 
2025-11-06T14:17:37.85818  wrq.ifr_name = rai0
2025-11-06T14:17:37.85819 
2025-11-06T14:17:37.85820  wrq.ifr_name = rai4
2025-11-06T14:17:37.85820 
2025-11-06T14:17:37.85821  wrq.ifr_name = rai0
2025-11-06T14:17:37.85821 
2025-11-06T14:17:37.85822  wrq.ifr_name = rai0
2025-11-06T14:17:37.85822 
2025-11-06T14:17:37.85822  wrq.ifr_name = rai4
2025-11-06T14:17:37.85823 
2025-11-06T14:17:37.85823  wrq.ifr_name = rai0
2025-11-06T14:17:37.85824 
2025-11-06T14:17:37.85824  wrq.ifr_name = rai0
2025-11-06T14:17:37.85824 
2025-11-06T14:17:37.85825  wrq.ifr_name = rai4
2025-11-06T14:17:37.85825 
2025-11-06T14:17:37.85826  wrq.ifr_name = rai0
2025-11-06T14:17:37.85826 
2025-11-06T14:17:37.85826  wrq.ifr_name = rai0
2025-11-06T14:17:37.85827 
2025-11-06T14:17:37.85827  wrq.ifr_name = rai4
2025-11-06T14:17:37.85828 
2025-11-06T14:17:37.85828  wrq.ifr_name = rai0
2025-11-06T14:17:37.85828 
2025-11-06T14:17:37.85829  wrq.ifr_name = rai0
2025-11-06T14:17:37.85829 
2025-11-06T14:17:37.85830  wrq.ifr_name = rai4
2025-11-06T14:17:37.85830 
2025-11-06T14:17:37.85830  wrq.ifr_name = rai0
2025-11-06T14:17:37.85833 
2025-11-06T14:17:37.85833  wrq.ifr_name = rai0
2025-11-06T14:17:37.85834 
2025-11-06T14:17:37.85834  wrq.ifr_name = rai4
2025-11-06T14:17:37.85835 
2025-11-06T14:17:37.85835  wrq.ifr_name = rai0
2025-11-06T14:17:37.85835 
2025-11-06T14:17:37.85836  wrq.ifr_name = rai0
2025-11-06T14:17:37.85836 
2025-11-06T14:17:37.85837  wrq.ifr_name = rai4
2025-11-06T14:17:37.85837 
2025-11-06T14:17:37.85837  wrq.ifr_name = rai0
2025-11-06T14:17:37.85838 
2025-11-06T14:17:37.85838  wrq.ifr_name = rai0
2025-11-06T14:17:37.85839 
2025-11-06T14:17:37.85839  wrq.ifr_name = rai4
2025-11-06T14:17:37.85839 
2025-11-06T14:17:37.85840  wrq.ifr_name = rai0
2025-11-06T14:17:37.85840 
2025-11-06T14:17:37.85841  wrq.ifr_name = rai0
2025-11-06T14:17:37.85841 
2025-11-06T14:17:37.85841  wrq.ifr_name = rai4
2025-11-06T14:17:37.85842 
2025-11-06T14:17:37.85842  wrq.ifr_name = rai0
2025-11-06T14:17:37.85843 
2025-11-06T14:17:37.85843  wrq.ifr_name = rai0
2025-11-06T14:17:37.85843 
2025-11-06T14:17:37.85844  wrq.ifr_name = rai4
2025-11-06T14:17:37.85845 
2025-11-06T14:17:37.85845  wrq.ifr_name = rai0
2025-11-06T14:17:37.85845 
2025-11-06T14:17:37.85846  wrq.ifr_name = rai0
2025-11-06T14:17:37.85846 
2025-11-06T14:17:37.85847  wrq.ifr_name = rai4
2025-11-06T14:17:37.85847 
2025-11-06T14:17:37.85849  wrq.ifr_name = rai0
2025-11-06T14:17:37.85849 
2025-11-06T14:18:33.73456  wrq.ifr_name = 
2025-11-06T14:18:33.73458 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73459 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73459 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73460 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73461 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73462 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73463 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73464 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73464 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73465 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73466 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73467 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73468 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73468 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73469 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73470 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73471 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73473 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73474 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73475 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73476 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73477 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73477 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73478 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73479 rgw_getWanStats wan_name=eth0
2025-11-06T14:18:33.73480 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73481 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73481 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73482 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73483 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73486 port_name is not eth0 or eth1!
2025-11-06T14:18:33.73487 port_name is not eth0 or eth1!
2025-11-06T14:18:49.27331 port_name is not eth0 or eth1!Enter wdev_btm_resp_event_process
2025-11-06T14:20:35.26799 Enter wdev_btm_resp_event_process
2025-11-06T14:20:37.97204 rai0
2025-11-06T14:20:37.97205 
2025-11-06T14:20:37.97205  wrq.ifr_name = rai4
2025-11-06T14:20:37.97206 
2025-11-06T14:20:37.97206  wrq.ifr_name = rai0
2025-11-06T14:20:37.97206 
2025-11-06T14:20:37.97207  wrq.ifr_name = rai0
2025-11-06T14:20:37.97207 
2025-11-06T14:20:37.97208  wrq.ifr_name = rai4
2025-11-06T14:20:37.97208 
2025-11-06T14:20:37.97208  wrq.ifr_name = rai0
2025-11-06T14:20:37.97209 
2025-11-06T14:20:37.97209  wrq.ifr_name = rai0
2025-11-06T14:20:37.97210 
2025-11-06T14:20:37.97210  wrq.ifr_name = rai4
2025-11-06T14:20:37.97210 
2025-11-06T14:20:37.97211  wrq.ifr_name = rai0
2025-11-06T14:20:37.97211 
2025-11-06T14:20:37.97212  wrq.ifr_name = rai0
2025-11-06T14:20:37.97212 
2025-11-06T14:20:37.97212  wrq.ifr_name = rai4
2025-11-06T14:20:37.97213 
2025-11-06T14:20:37.97213  wrq.ifr_name = rai0
2025-11-06T14:20:37.97214 
2025-11-06T14:20:37.97214  wrq.ifr_name = rai0
2025-11-06T14:20:37.97214 
2025-11-06T14:20:37.97215  wrq.ifr_name = rai4
2025-11-06T14:20:37.97215 
2025-11-06T14:20:37.97216  wrq.ifr_name = rai0
2025-11-06T14:20:37.97217 
2025-11-06T14:20:37.97217  wrq.ifr_name = rai0
2025-11-06T14:20:37.97218 
2025-11-06T14:20:37.97218  wrq.ifr_name = rai4
2025-11-06T14:20:37.97219 
2025-11-06T14:20:37.97219  wrq.ifr_name = rai0
2025-11-06T14:20:37.97219 
2025-11-06T14:20:37.97220  wrq.ifr_name = rai0
2025-11-06T14:20:37.97220 
2025-11-06T14:20:37.97221  wrq.ifr_name = rai4
2025-11-06T14:20:37.97221 
2025-11-06T14:20:37.97221  wrq.ifr_name = rai0
2025-11-06T14:20:37.97222 
2025-11-06T14:20:37.97222  wrq.ifr_name = rai0
2025-11-06T14:20:37.97223 
2025-11-06T14:20:37.97223  wrq.ifr_name = rai4
2025-11-06T14:20:37.97223 
2025-11-06T14:20:37.97224  wrq.ifr_name = rai0
2025-11-06T14:20:37.97224 
2025-11-06T14:20:37.97225  wrq.ifr_name = rai0
2025-11-06T14:20:37.97225 
2025-11-06T14:20:37.97225  wrq.ifr_name = rai4
2025-11-06T14:20:37.97228 
2025-11-06T14:20:37.97228  wrq.ifr_name = rai0
2025-11-06T14:20:37.97229 
2025-11-06T14:20:37.97229  wrq.ifr_name = rai0
2025-11-06T14:20:37.97229 
2025-11-06T14:20:37.97230  wrq.ifr_name = rai4
2025-11-06T14:20:37.97231 
2025-11-06T14:20:37.97231  wrq.ifr_name = rai0
2025-11-06T14:20:37.97232 
2025-11-06T14:20:37.97232  wrq.ifr_name = rai0
2025-11-06T14:20:37.97232 
2025-11-06T14:20:37.97233  wrq.ifr_name = rai4
2025-11-06T14:20:37.97233 
2025-11-06T14:20:37.97234  wrq.ifr_name = rai0
2025-11-06T14:20:37.97234 
2025-11-06T14:20:37.97234  wrq.ifr_name = rai0
2025-11-06T14:20:37.97235 
2025-11-06T14:20:37.97235  wrq.ifr_name = rai4
2025-11-06T14:20:37.97236 
2025-11-06T14:20:37.97236  wrq.ifr_name = rai0
2025-11-06T14:20:37.97236 
2025-11-06T14:20:37.97237  wrq.ifr_name = rai0
2025-11-06T14:20:37.97237 
2025-11-06T14:20:37.97238  wrq.ifr_name = rai4
2025-11-06T14:20:37.97238 
2025-11-06T14:20:37.97238  wrq.ifr_name = rai0
2025-11-06T14:20:37.97239 
2025-11-06T14:20:37.97239  wrq.ifr_name = rai0
2025-11-06T14:20:37.97240 
2025-11-06T14:20:37.97240  wrq.ifr_name = rai4
2025-11-06T14:20:37.97240 
2025-11-06T14:20:37.97241  wrq.ifr_name = rai0
2025-11-06T14:20:37.97241 
2025-11-06T14:20:37.97241  wrq.ifr_name = rai0
2025-11-06T14:20:37.97242 
2025-11-06T14:20:37.97243  wrq.ifr_name = rai4
2025-11-06T14:20:37.97243 
2025-11-06T14:20:37.97243  wrq.ifr_name = rai0
2025-11-06T14:20:37.97244 
2025-11-06T14:20:37.97244  wrq.ifr_name = rai0
2025-11-06T14:20:37.97245 
2025-11-06T14:20:37.97246  wrq.ifr_name = rai4
2025-11-06T14:20:37.97247 
2025-11-06T14:22:21.35630  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:22:31.11317 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:22:31.11318 
2025-11-06T14:22:31.11322 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:22:31.11497 1762438951: Socket error on client mosq-zQY3he6f2n5vFibzeJ, disconnecting.
2025-11-06T14:22:31.15675 1762438951: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:22:31.15692 1762438951: New client connected from 127.0.0.1 as mosq-gnTVvA75QXl2nEszMa (p2, c1, k60).
2025-11-06T14:22:34.11328 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:22:34.11329 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:23:38.07705 rai0
2025-11-06T14:23:38.07706 
2025-11-06T14:23:38.07706  wrq.ifr_name = rai0
2025-11-06T14:23:38.07707 
2025-11-06T14:23:38.07707  wrq.ifr_name = rai4
2025-11-06T14:23:38.07707 
2025-11-06T14:23:38.07708  wrq.ifr_name = rai0
2025-11-06T14:23:38.07708 
2025-11-06T14:23:38.07709  wrq.ifr_name = rai0
2025-11-06T14:23:38.07709 
2025-11-06T14:23:38.07709  wrq.ifr_name = rai4
2025-11-06T14:23:38.07710 
2025-11-06T14:23:38.07710  wrq.ifr_name = rai0
2025-11-06T14:23:38.07711 
2025-11-06T14:23:38.07711  wrq.ifr_name = rai0
2025-11-06T14:23:38.07712 
2025-11-06T14:23:38.07712  wrq.ifr_name = rai4
2025-11-06T14:23:38.07712 
2025-11-06T14:23:38.07713  wrq.ifr_name = rai0
2025-11-06T14:23:38.07713 
2025-11-06T14:23:38.07714  wrq.ifr_name = rai0
2025-11-06T14:23:38.07714 
2025-11-06T14:23:38.07714  wrq.ifr_name = rai4
2025-11-06T14:23:38.07715 
2025-11-06T14:23:38.07715  wrq.ifr_name = rai0
2025-11-06T14:23:38.07716 
2025-11-06T14:23:38.07716  wrq.ifr_name = rai0
2025-11-06T14:23:38.07716 
2025-11-06T14:23:38.07717  wrq.ifr_name = rai4
2025-11-06T14:23:38.07718 
2025-11-06T14:23:38.07719  wrq.ifr_name = rai0
2025-11-06T14:23:38.07719 
2025-11-06T14:23:38.07719  wrq.ifr_name = rai0
2025-11-06T14:23:38.07720 
2025-11-06T14:23:38.07720  wrq.ifr_name = rai4
2025-11-06T14:23:38.07721 
2025-11-06T14:23:38.07721  wrq.ifr_name = rai0
2025-11-06T14:23:38.07722 
2025-11-06T14:23:38.07722  wrq.ifr_name = rai0
2025-11-06T14:23:38.07722 
2025-11-06T14:23:38.07723  wrq.ifr_name = rai4
2025-11-06T14:23:38.07723 
2025-11-06T14:23:38.07724  wrq.ifr_name = rai0
2025-11-06T14:23:38.07724 
2025-11-06T14:23:38.07724  wrq.ifr_name = rai0
2025-11-06T14:23:38.07725 
2025-11-06T14:23:38.07725  wrq.ifr_name = rai4
2025-11-06T14:23:38.07726 
2025-11-06T14:23:38.07726  wrq.ifr_name = rai0
2025-11-06T14:23:38.07726 
2025-11-06T14:23:38.07727  wrq.ifr_name = rai0
2025-11-06T14:23:38.07727 
2025-11-06T14:23:38.07728  wrq.ifr_name = rai4
2025-11-06T14:23:38.07728 
2025-11-06T14:23:38.07728  wrq.ifr_name = rai0
2025-11-06T14:23:38.07729 
2025-11-06T14:23:38.07729  wrq.ifr_name = rai0
2025-11-06T14:23:38.07730 
2025-11-06T14:23:38.07730  wrq.ifr_name = rai4
2025-11-06T14:23:38.07731 
2025-11-06T14:23:38.07731  wrq.ifr_name = rai0
2025-11-06T14:23:38.07732 
2025-11-06T14:23:38.07732  wrq.ifr_name = rai0
2025-11-06T14:23:38.07732 
2025-11-06T14:23:38.07733  wrq.ifr_name = rai4
2025-11-06T14:23:38.07733 
2025-11-06T14:23:38.07734  wrq.ifr_name = rai0
2025-11-06T14:23:38.07734 
2025-11-06T14:23:38.07734  wrq.ifr_name = rai0
2025-11-06T14:23:38.07735 
2025-11-06T14:23:38.07735  wrq.ifr_name = rai4
2025-11-06T14:23:38.07736 
2025-11-06T14:23:38.07736  wrq.ifr_name = rai0
2025-11-06T14:23:38.07736 
2025-11-06T14:23:38.07737  wrq.ifr_name = rai0
2025-11-06T14:23:38.07737 
2025-11-06T14:23:38.07738  wrq.ifr_name = rai4
2025-11-06T14:23:38.07738 
2025-11-06T14:23:38.07738  wrq.ifr_name = rai0
2025-11-06T14:23:38.07739 
2025-11-06T14:23:38.07739  wrq.ifr_name = rai0
2025-11-06T14:23:38.07740 
2025-11-06T14:23:38.07740  wrq.ifr_name = rai4
2025-11-06T14:23:38.07740 
2025-11-06T14:23:38.07741  wrq.ifr_name = rai0
2025-11-06T14:23:38.07742 
2025-11-06T14:23:38.07742  wrq.ifr_name = rai0
2025-11-06T14:23:38.07742 
2025-11-06T14:23:38.07743  wrq.ifr_name = rai4
2025-11-06T14:23:38.07743 
2025-11-06T14:23:38.07744  wrq.ifr_name = rai0
2025-11-06T14:23:38.07744 
2025-11-06T14:23:38.07746  wrq.ifr_name = rai0
2025-11-06T14:23:38.07746 
2025-11-06T14:24:07.33158  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:24:46.14641 timer.c:229 timer_server_inserttimer [3235] INFO:add timerfd=20
2025-11-06T14:24:46.14641 
2025-11-06T14:24:46.14648 timer.c:257 timer_server_inserttimer [3235] INFO:timer start success and add in table
2025-11-06T14:24:46.14655 timer.c:268 timer_server_removetimer [3235] INFO:start del timerfd=21
2025-11-06T14:24:46.14659 timer.c:275 timer_server_removetimer [3235] INFO:found and delete fd:21
2025-11-06T14:24:47.15755 cp: can't stat '/configs//nonpersistant/events.bak': No such file or directory
2025-11-06T14:24:47.15985 /bin/cp -p -- /configs//nonpersistant/events /swr/configs_backup//nonpersistant/
2025-11-06T14:24:47.16649 /bin/fsync /swr/configs_backup//nonpersistant/events
2025-11-06T14:24:57.64789 15:24:57 Warn: ignored an event of type "Attrib"
2025-11-06T14:24:57.66518 /bin/cp -p -- /configs//config_encryption.cfg /swr/configs_backup//
2025-11-06T14:24:57.66766 15:24:57 Warn: ignored an event of type "Attrib"
2025-11-06T14:24:57.67284 /bin/cp -p -- /configs//config_encryption.cfg.bak /swr/configs_backup//
2025-11-06T14:24:57.67841 /bin/fsync /swr/configs_backup//config_encryption.cfg
2025-11-06T14:24:57.68523 /bin/fsync /swr/configs_backup//config_encryption.cfg.bak
2025-11-06T14:25:52.27363 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T14:25:52.28009 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T14:25:53.31181 Enter wdev_btm_resp_event_process
2025-11-06T14:26:53.05230 rai4
2025-11-06T14:26:53.05231 
2025-11-06T14:26:53.05231  wrq.ifr_name = rai0
2025-11-06T14:26:53.05232 
2025-11-06T14:26:53.05232  wrq.ifr_name = rai0
2025-11-06T14:26:53.05233 
2025-11-06T14:26:53.05233  wrq.ifr_name = rai4
2025-11-06T14:26:53.05234 
2025-11-06T14:26:53.05234  wrq.ifr_name = rai0
2025-11-06T14:26:53.05234 
2025-11-06T14:26:53.05235  wrq.ifr_name = rai0
2025-11-06T14:26:53.05235 
2025-11-06T14:26:53.05236  wrq.ifr_name = rai4
2025-11-06T14:26:53.05236 
2025-11-06T14:26:53.05236  wrq.ifr_name = rai0
2025-11-06T14:26:53.05237 
2025-11-06T14:26:53.05237  wrq.ifr_name = rai0
2025-11-06T14:26:53.05238 
2025-11-06T14:26:53.05238  wrq.ifr_name = rai4
2025-11-06T14:26:53.05238 
2025-11-06T14:26:53.05239  wrq.ifr_name = rai0
2025-11-06T14:26:53.05239 
2025-11-06T14:26:53.05240  wrq.ifr_name = rai0
2025-11-06T14:26:53.05240 
2025-11-06T14:26:53.05240  wrq.ifr_name = rai4
2025-11-06T14:26:53.05241 
2025-11-06T14:26:53.05241  wrq.ifr_name = rai0
2025-11-06T14:26:53.05242 
2025-11-06T14:26:53.05242  wrq.ifr_name = rai0
2025-11-06T14:26:53.05244 
2025-11-06T14:26:53.05244  wrq.ifr_name = rai4
2025-11-06T14:26:53.05244 
2025-11-06T14:26:53.05245  wrq.ifr_name = rai0
2025-11-06T14:26:53.05245 
2025-11-06T14:26:53.05246  wrq.ifr_name = rai0
2025-11-06T14:26:53.05246 
2025-11-06T14:26:53.05246  wrq.ifr_name = rai4
2025-11-06T14:26:53.05247 
2025-11-06T14:26:53.05247  wrq.ifr_name = rai0
2025-11-06T14:26:53.05248 
2025-11-06T14:26:53.05248  wrq.ifr_name = rai0
2025-11-06T14:26:53.05249 
2025-11-06T14:26:53.05249  wrq.ifr_name = rai4
2025-11-06T14:26:53.05249 
2025-11-06T14:26:53.05250  wrq.ifr_name = rai0
2025-11-06T14:26:53.05250 
2025-11-06T14:26:53.05251  wrq.ifr_name = rai0
2025-11-06T14:26:53.05251 
2025-11-06T14:26:53.05251  wrq.ifr_name = rai4
2025-11-06T14:26:53.05252 
2025-11-06T14:26:53.05252  wrq.ifr_name = rai0
2025-11-06T14:26:53.05253 
2025-11-06T14:26:53.05253  wrq.ifr_name = rai0
2025-11-06T14:26:53.05253 
2025-11-06T14:26:53.05254  wrq.ifr_name = rai4
2025-11-06T14:26:53.05254 
2025-11-06T14:26:53.05255  wrq.ifr_name = rai0
2025-11-06T14:26:53.05255 
2025-11-06T14:26:53.05256  wrq.ifr_name = rai0
2025-11-06T14:26:53.05256 
2025-11-06T14:26:53.05257  wrq.ifr_name = rai4
2025-11-06T14:26:53.05257 
2025-11-06T14:26:53.05257  wrq.ifr_name = rai0
2025-11-06T14:26:53.05258 
2025-11-06T14:26:53.05258  wrq.ifr_name = rai0
2025-11-06T14:26:53.05259 
2025-11-06T14:26:53.05259  wrq.ifr_name = rai4
2025-11-06T14:26:53.05259 
2025-11-06T14:26:53.05260  wrq.ifr_name = rai0
2025-11-06T14:26:53.05260 
2025-11-06T14:26:53.05261  wrq.ifr_name = rai0
2025-11-06T14:26:53.05261 
2025-11-06T14:26:53.05261  wrq.ifr_name = rai4
2025-11-06T14:26:53.05262 
2025-11-06T14:26:53.05262  wrq.ifr_name = rai0
2025-11-06T14:26:53.05263 
2025-11-06T14:26:53.05263  wrq.ifr_name = rai0
2025-11-06T14:26:53.05263 
2025-11-06T14:26:53.05264  wrq.ifr_name = rai4
2025-11-06T14:26:53.05264 
2025-11-06T14:26:53.05265  wrq.ifr_name = rai0
2025-11-06T14:26:53.05265 
2025-11-06T14:26:53.05265  wrq.ifr_name = rai0
2025-11-06T14:26:53.05266 
2025-11-06T14:26:53.05266  wrq.ifr_name = rai4
2025-11-06T14:26:53.05268 
2025-11-06T14:26:53.05269  wrq.ifr_name = rai0
2025-11-06T14:26:53.05269 
2025-11-06T14:26:53.05270  wrq.ifr_name = rai0
2025-11-06T14:26:53.05270 
2025-11-06T14:26:53.05271  wrq.ifr_name = rai4
2025-11-06T14:26:53.05271 
2025-11-06T14:26:53.05273  wrq.ifr_name = rai0
2025-11-06T14:26:53.05273 
2025-11-06T14:27:31.11320  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:27:31.11321 
2025-11-06T14:27:31.11329 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:27:31.11651 1762439251: Socket error on client mosq-gnTVvA75QXl2nEszMa, disconnecting.
2025-11-06T14:27:31.15296 1762439251: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:27:31.15318 1762439251: New client connected from 127.0.0.1 as mosq-zQGMbEdXDG026i3AP3 (p2, c1, k60).
2025-11-06T14:27:34.11340 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:27:34.11341 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:27:39.40430 Enter wdev_btm_resp_event_process
2025-11-06T14:29:25.39136 Enter wdev_btm_resp_event_process
2025-11-06T14:30:07.96472 rai0
2025-11-06T14:30:07.96473 
2025-11-06T14:30:07.96473  wrq.ifr_name = rai4
2025-11-06T14:30:07.96474 
2025-11-06T14:30:07.96474  wrq.ifr_name = rai0
2025-11-06T14:30:07.96475 
2025-11-06T14:30:07.96475  wrq.ifr_name = rai0
2025-11-06T14:30:07.96476 
2025-11-06T14:30:07.96476  wrq.ifr_name = rai4
2025-11-06T14:30:07.96476 
2025-11-06T14:30:07.96477  wrq.ifr_name = rai0
2025-11-06T14:30:07.96477 
2025-11-06T14:30:07.96478  wrq.ifr_name = rai0
2025-11-06T14:30:07.96478 
2025-11-06T14:30:07.96478  wrq.ifr_name = rai4
2025-11-06T14:30:07.96479 
2025-11-06T14:30:07.96479  wrq.ifr_name = rai0
2025-11-06T14:30:07.96480 
2025-11-06T14:30:07.96480  wrq.ifr_name = rai0
2025-11-06T14:30:07.96480 
2025-11-06T14:30:07.96481  wrq.ifr_name = rai4
2025-11-06T14:30:07.96481 
2025-11-06T14:30:07.96482  wrq.ifr_name = rai0
2025-11-06T14:30:07.96482 
2025-11-06T14:30:07.96483  wrq.ifr_name = rai0
2025-11-06T14:30:07.96483 
2025-11-06T14:30:07.96483  wrq.ifr_name = rai4
2025-11-06T14:30:07.96484 
2025-11-06T14:30:07.96484  wrq.ifr_name = rai0
2025-11-06T14:30:07.96486 
2025-11-06T14:30:07.96486  wrq.ifr_name = rai0
2025-11-06T14:30:07.96486 
2025-11-06T14:30:07.96487  wrq.ifr_name = rai4
2025-11-06T14:30:07.96487 
2025-11-06T14:30:07.96488  wrq.ifr_name = rai0
2025-11-06T14:30:07.96488 
2025-11-06T14:30:07.96488  wrq.ifr_name = rai0
2025-11-06T14:30:07.96489 
2025-11-06T14:30:07.96489  wrq.ifr_name = rai4
2025-11-06T14:30:07.96490 
2025-11-06T14:30:07.96490  wrq.ifr_name = rai0
2025-11-06T14:30:07.96490 
2025-11-06T14:30:07.96491  wrq.ifr_name = rai0
2025-11-06T14:30:07.96491 
2025-11-06T14:30:07.96492  wrq.ifr_name = rai4
2025-11-06T14:30:07.96492 
2025-11-06T14:30:07.96493  wrq.ifr_name = rai0
2025-11-06T14:30:07.96493 
2025-11-06T14:30:07.96493  wrq.ifr_name = rai0
2025-11-06T14:30:07.96494 
2025-11-06T14:30:07.96494  wrq.ifr_name = rai4
2025-11-06T14:30:07.96495 
2025-11-06T14:30:07.96495  wrq.ifr_name = rai0
2025-11-06T14:30:07.96495 
2025-11-06T14:30:07.96496  wrq.ifr_name = rai0
2025-11-06T14:30:07.96496 
2025-11-06T14:30:07.96497  wrq.ifr_name = rai4
2025-11-06T14:30:07.96497 
2025-11-06T14:30:07.96498  wrq.ifr_name = rai0
2025-11-06T14:30:07.96506 
2025-11-06T14:30:07.96506  wrq.ifr_name = rai0
2025-11-06T14:30:07.96506 
2025-11-06T14:30:07.96507  wrq.ifr_name = rai4
2025-11-06T14:30:07.96507 
2025-11-06T14:30:07.96508  wrq.ifr_name = rai0
2025-11-06T14:30:07.96508 
2025-11-06T14:30:07.96509  wrq.ifr_name = rai0
2025-11-06T14:30:07.96509 
2025-11-06T14:30:07.96509  wrq.ifr_name = rai4
2025-11-06T14:30:07.96510 
2025-11-06T14:30:07.96510  wrq.ifr_name = rai0
2025-11-06T14:30:07.96511 
2025-11-06T14:30:07.96511  wrq.ifr_name = rai0
2025-11-06T14:30:07.96511 
2025-11-06T14:30:07.96512  wrq.ifr_name = rai4
2025-11-06T14:30:07.96512 
2025-11-06T14:30:07.96513  wrq.ifr_name = rai0
2025-11-06T14:30:07.96513 
2025-11-06T14:30:07.96513  wrq.ifr_name = rai0
2025-11-06T14:30:07.96514 
2025-11-06T14:30:07.96514  wrq.ifr_name = rai4
2025-11-06T14:30:07.96515 
2025-11-06T14:30:07.96515  wrq.ifr_name = rai0
2025-11-06T14:30:07.96515 
2025-11-06T14:30:07.96516  wrq.ifr_name = rai0
2025-11-06T14:30:07.96519 
2025-11-06T14:30:07.96519  wrq.ifr_name = rai4
2025-11-06T14:30:07.96519 
2025-11-06T14:30:07.96520  wrq.ifr_name = rai0
2025-11-06T14:30:07.96520 
2025-11-06T14:30:07.96521  wrq.ifr_name = rai0
2025-11-06T14:30:07.96521 
2025-11-06T14:30:07.96523  wrq.ifr_name = rai4
2025-11-06T14:30:07.96524 
2025-11-06T14:31:11.47112  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:32:31.11336 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:32:31.11337 
2025-11-06T14:32:31.11342 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:32:31.11437 1762439551: Socket error on client mosq-zQGMbEdXDG026i3AP3, disconnecting.
2025-11-06T14:32:31.15644 1762439551: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:32:31.15654 1762439551: New client connected from 127.0.0.1 as mosq-BVqSM9HbY2vKMPV2nq (p2, c1, k60).
2025-11-06T14:32:34.11367 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:32:34.11371 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:32:57.45623 Enter wdev_btm_resp_event_process
2025-11-06T14:33:08.07074 rai0
2025-11-06T14:33:08.07075 
2025-11-06T14:33:08.07076  wrq.ifr_name = rai0
2025-11-06T14:33:08.07076 
2025-11-06T14:33:08.07077  wrq.ifr_name = rai4
2025-11-06T14:33:08.07077 
2025-11-06T14:33:08.07078  wrq.ifr_name = rai0
2025-11-06T14:33:08.07078 
2025-11-06T14:33:08.07078  wrq.ifr_name = rai0
2025-11-06T14:33:08.07079 
2025-11-06T14:33:08.07079  wrq.ifr_name = rai4
2025-11-06T14:33:08.07080 
2025-11-06T14:33:08.07080  wrq.ifr_name = rai0
2025-11-06T14:33:08.07080 
2025-11-06T14:33:08.07081  wrq.ifr_name = rai0
2025-11-06T14:33:08.07081 
2025-11-06T14:33:08.07082  wrq.ifr_name = rai4
2025-11-06T14:33:08.07082 
2025-11-06T14:33:08.07083  wrq.ifr_name = rai0
2025-11-06T14:33:08.07083 
2025-11-06T14:33:08.07083  wrq.ifr_name = rai0
2025-11-06T14:33:08.07084 
2025-11-06T14:33:08.07084  wrq.ifr_name = rai4
2025-11-06T14:33:08.07085 
2025-11-06T14:33:08.07085  wrq.ifr_name = rai0
2025-11-06T14:33:08.07085 
2025-11-06T14:33:08.07086  wrq.ifr_name = rai0
2025-11-06T14:33:08.07086 
2025-11-06T14:33:08.07087  wrq.ifr_name = rai4
2025-11-06T14:33:08.07088 
2025-11-06T14:33:08.07089  wrq.ifr_name = rai0
2025-11-06T14:33:08.07089 
2025-11-06T14:33:08.07089  wrq.ifr_name = rai0
2025-11-06T14:33:08.07090 
2025-11-06T14:33:08.07090  wrq.ifr_name = rai4
2025-11-06T14:33:08.07091 
2025-11-06T14:33:08.07091  wrq.ifr_name = rai0
2025-11-06T14:33:08.07091 
2025-11-06T14:33:08.07092  wrq.ifr_name = rai0
2025-11-06T14:33:08.07092 
2025-11-06T14:33:08.07093  wrq.ifr_name = rai4
2025-11-06T14:33:08.07093 
2025-11-06T14:33:08.07094  wrq.ifr_name = rai0
2025-11-06T14:33:08.07094 
2025-11-06T14:33:08.07094  wrq.ifr_name = rai0
2025-11-06T14:33:08.07095 
2025-11-06T14:33:08.07095  wrq.ifr_name = rai4
2025-11-06T14:33:08.07096 
2025-11-06T14:33:08.07096  wrq.ifr_name = rai0
2025-11-06T14:33:08.07096 
2025-11-06T14:33:08.07097  wrq.ifr_name = rai0
2025-11-06T14:33:08.07097 
2025-11-06T14:33:08.07098  wrq.ifr_name = rai4
2025-11-06T14:33:08.07098 
2025-11-06T14:33:08.07098  wrq.ifr_name = rai0
2025-11-06T14:33:08.07099 
2025-11-06T14:33:08.07099  wrq.ifr_name = rai0
2025-11-06T14:33:08.07100 
2025-11-06T14:33:08.07101  wrq.ifr_name = rai4
2025-11-06T14:33:08.07101 
2025-11-06T14:33:08.07101  wrq.ifr_name = rai0
2025-11-06T14:33:08.07102 
2025-11-06T14:33:08.07102  wrq.ifr_name = rai0
2025-11-06T14:33:08.07103 
2025-11-06T14:33:08.07103  wrq.ifr_name = rai4
2025-11-06T14:33:08.07103 
2025-11-06T14:33:08.07104  wrq.ifr_name = rai0
2025-11-06T14:33:08.07104 
2025-11-06T14:33:08.07105  wrq.ifr_name = rai0
2025-11-06T14:33:08.07105 
2025-11-06T14:33:08.07106  wrq.ifr_name = rai4
2025-11-06T14:33:08.07106 
2025-11-06T14:33:08.07106  wrq.ifr_name = rai0
2025-11-06T14:33:08.07107 
2025-11-06T14:33:08.07107  wrq.ifr_name = rai0
2025-11-06T14:33:08.07108 
2025-11-06T14:33:08.07108  wrq.ifr_name = rai4
2025-11-06T14:33:08.07108 
2025-11-06T14:33:08.07109  wrq.ifr_name = rai0
2025-11-06T14:33:08.07109 
2025-11-06T14:33:08.07110  wrq.ifr_name = rai0
2025-11-06T14:33:08.07110 
2025-11-06T14:33:08.07110  wrq.ifr_name = rai4
2025-11-06T14:33:08.07111 
2025-11-06T14:33:08.07111  wrq.ifr_name = rai0
2025-11-06T14:33:08.07114 
2025-11-06T14:33:08.07114  wrq.ifr_name = rai0
2025-11-06T14:33:08.07115 
2025-11-06T14:33:08.07115  wrq.ifr_name = rai4
2025-11-06T14:33:08.07116 
2025-11-06T14:33:08.07116  wrq.ifr_name = rai0
2025-11-06T14:33:08.07116 
2025-11-06T14:33:08.07118  wrq.ifr_name = rai0
2025-11-06T14:33:08.07119 
2025-11-06T14:34:35.30337  wrq.ifr_name = 
2025-11-06T14:34:35.30339 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30340 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30341 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30341 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30342 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30343 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30344 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30344 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30345 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30346 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30347 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30348 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30348 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30349 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30350 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30351 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30351 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30354 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30355 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30356 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30357 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30357 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30358 rgw_getWanStats wan_name=eth0
2025-11-06T14:34:35.30359 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30360 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30360 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30361 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30362 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30363 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30363 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30366 port_name is not eth0 or eth1!
2025-11-06T14:34:35.30367 port_name is not eth0 or eth1!
2025-11-06T14:34:43.54370 port_name is not eth0 or eth1!Enter wdev_btm_resp_event_process
2025-11-06T14:35:22.29756 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T14:35:22.30324 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T14:36:23.07407 rai4
2025-11-06T14:36:23.07407 
2025-11-06T14:36:23.07408  wrq.ifr_name = rai0
2025-11-06T14:36:23.07408 
2025-11-06T14:36:23.07409  wrq.ifr_name = rai0
2025-11-06T14:36:23.07409 
2025-11-06T14:36:23.07410  wrq.ifr_name = rai4
2025-11-06T14:36:23.07410 
2025-11-06T14:36:23.07410  wrq.ifr_name = rai0
2025-11-06T14:36:23.07411 
2025-11-06T14:36:23.07411  wrq.ifr_name = rai0
2025-11-06T14:36:23.07412 
2025-11-06T14:36:23.07412  wrq.ifr_name = rai4
2025-11-06T14:36:23.07412 
2025-11-06T14:36:23.07413  wrq.ifr_name = rai0
2025-11-06T14:36:23.07413 
2025-11-06T14:36:23.07414  wrq.ifr_name = rai0
2025-11-06T14:36:23.07414 
2025-11-06T14:36:23.07415  wrq.ifr_name = rai4
2025-11-06T14:36:23.07415 
2025-11-06T14:36:23.07415  wrq.ifr_name = rai0
2025-11-06T14:36:23.07416 
2025-11-06T14:36:23.07416  wrq.ifr_name = rai0
2025-11-06T14:36:23.07417 
2025-11-06T14:36:23.07417  wrq.ifr_name = rai4
2025-11-06T14:36:23.07417 
2025-11-06T14:36:23.07418  wrq.ifr_name = rai0
2025-11-06T14:36:23.07418 
2025-11-06T14:36:23.07419  wrq.ifr_name = rai0
2025-11-06T14:36:23.07422 
2025-11-06T14:36:23.07422  wrq.ifr_name = rai4
2025-11-06T14:36:23.07423 
2025-11-06T14:36:23.07423  wrq.ifr_name = rai0
2025-11-06T14:36:23.07424 
2025-11-06T14:36:23.07424  wrq.ifr_name = rai0
2025-11-06T14:36:23.07424 
2025-11-06T14:36:23.07425  wrq.ifr_name = rai4
2025-11-06T14:36:23.07425 
2025-11-06T14:36:23.07426  wrq.ifr_name = rai0
2025-11-06T14:36:23.07426 
2025-11-06T14:36:23.07426  wrq.ifr_name = rai0
2025-11-06T14:36:23.07427 
2025-11-06T14:36:23.07427  wrq.ifr_name = rai4
2025-11-06T14:36:23.07428 
2025-11-06T14:36:23.07428  wrq.ifr_name = rai0
2025-11-06T14:36:23.07428 
2025-11-06T14:36:23.07429  wrq.ifr_name = rai0
2025-11-06T14:36:23.07429 
2025-11-06T14:36:23.07430  wrq.ifr_name = rai4
2025-11-06T14:36:23.07430 
2025-11-06T14:36:23.07430  wrq.ifr_name = rai0
2025-11-06T14:36:23.07431 
2025-11-06T14:36:23.07431  wrq.ifr_name = rai0
2025-11-06T14:36:23.07432 
2025-11-06T14:36:23.07432  wrq.ifr_name = rai4
2025-11-06T14:36:23.07432 
2025-11-06T14:36:23.07433  wrq.ifr_name = rai0
2025-11-06T14:36:23.07434 
2025-11-06T14:36:23.07434  wrq.ifr_name = rai0
2025-11-06T14:36:23.07439 
2025-11-06T14:36:23.07439  wrq.ifr_name = rai4
2025-11-06T14:36:23.07440 
2025-11-06T14:36:23.07440  wrq.ifr_name = rai0
2025-11-06T14:36:23.07441 
2025-11-06T14:36:23.07441  wrq.ifr_name = rai0
2025-11-06T14:36:23.07441 
2025-11-06T14:36:23.07442  wrq.ifr_name = rai4
2025-11-06T14:36:23.07442 
2025-11-06T14:36:23.07443  wrq.ifr_name = rai0
2025-11-06T14:36:23.07443 
2025-11-06T14:36:23.07443  wrq.ifr_name = rai0
2025-11-06T14:36:23.07444 
2025-11-06T14:36:23.07444  wrq.ifr_name = rai4
2025-11-06T14:36:23.07445 
2025-11-06T14:36:23.07445  wrq.ifr_name = rai0
2025-11-06T14:36:23.07445 
2025-11-06T14:36:23.07446  wrq.ifr_name = rai0
2025-11-06T14:36:23.07446 
2025-11-06T14:36:23.07447  wrq.ifr_name = rai4
2025-11-06T14:36:23.07447 
2025-11-06T14:36:23.07447  wrq.ifr_name = rai0
2025-11-06T14:36:23.07448 
2025-11-06T14:36:23.07448  wrq.ifr_name = rai0
2025-11-06T14:36:23.07449 
2025-11-06T14:36:23.07449  wrq.ifr_name = rai4
2025-11-06T14:36:23.07450 
2025-11-06T14:36:23.07450  wrq.ifr_name = rai0
2025-11-06T14:36:23.07451 
2025-11-06T14:36:23.07451  wrq.ifr_name = rai0
2025-11-06T14:36:23.07452 
2025-11-06T14:36:23.07452  wrq.ifr_name = rai4
2025-11-06T14:36:23.07452 
2025-11-06T14:36:23.07454  wrq.ifr_name = rai0
2025-11-06T14:36:23.07455 
2025-11-06T14:36:29.53505  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:37:31.11353 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:37:31.11356 
2025-11-06T14:37:31.11358 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:37:31.11765 1762439851: Socket error on client mosq-BVqSM9HbY2vKMPV2nq, disconnecting.
2025-11-06T14:37:31.15314 1762439851: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:37:31.15326 1762439851: New client connected from 127.0.0.1 as mosq-oKH99au5XCTQkoWQr4 (p2, c1, k60).
2025-11-06T14:37:34.11371 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:37:34.11375 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:38:15.61516 Enter wdev_btm_resp_event_process
2025-11-06T14:39:37.77551 rai0
2025-11-06T14:39:37.77552 
2025-11-06T14:39:37.77552  wrq.ifr_name = rai4
2025-11-06T14:39:37.77552 
2025-11-06T14:39:37.77553  wrq.ifr_name = rai0
2025-11-06T14:39:37.77553 
2025-11-06T14:39:37.77554  wrq.ifr_name = rai0
2025-11-06T14:39:37.77554 
2025-11-06T14:39:37.77554  wrq.ifr_name = rai4
2025-11-06T14:39:37.77555 
2025-11-06T14:39:37.77555  wrq.ifr_name = rai0
2025-11-06T14:39:37.77556 
2025-11-06T14:39:37.77556  wrq.ifr_name = rai0
2025-11-06T14:39:37.77556 
2025-11-06T14:39:37.77557  wrq.ifr_name = rai4
2025-11-06T14:39:37.77557 
2025-11-06T14:39:37.77558  wrq.ifr_name = rai0
2025-11-06T14:39:37.77558 
2025-11-06T14:39:37.77558  wrq.ifr_name = rai0
2025-11-06T14:39:37.77559 
2025-11-06T14:39:37.77559  wrq.ifr_name = rai4
2025-11-06T14:39:37.77560 
2025-11-06T14:39:37.77560  wrq.ifr_name = rai0
2025-11-06T14:39:37.77560 
2025-11-06T14:39:37.77561  wrq.ifr_name = rai0
2025-11-06T14:39:37.77561 
2025-11-06T14:39:37.77562  wrq.ifr_name = rai4
2025-11-06T14:39:37.77562 
2025-11-06T14:39:37.77562  wrq.ifr_name = rai0
2025-11-06T14:39:37.77566 
2025-11-06T14:39:37.77566  wrq.ifr_name = rai0
2025-11-06T14:39:37.77566 
2025-11-06T14:39:37.77567  wrq.ifr_name = rai4
2025-11-06T14:39:37.77567 
2025-11-06T14:39:37.77568  wrq.ifr_name = rai0
2025-11-06T14:39:37.77568 
2025-11-06T14:39:37.77568  wrq.ifr_name = rai0
2025-11-06T14:39:37.77569 
2025-11-06T14:39:37.77569  wrq.ifr_name = rai4
2025-11-06T14:39:37.77570 
2025-11-06T14:39:37.77570  wrq.ifr_name = rai0
2025-11-06T14:39:37.77570 
2025-11-06T14:39:37.77571  wrq.ifr_name = rai0
2025-11-06T14:39:37.77571 
2025-11-06T14:39:37.77572  wrq.ifr_name = rai4
2025-11-06T14:39:37.77572 
2025-11-06T14:39:37.77572  wrq.ifr_name = rai0
2025-11-06T14:39:37.77573 
2025-11-06T14:39:37.77573  wrq.ifr_name = rai0
2025-11-06T14:39:37.77574 
2025-11-06T14:39:37.77574  wrq.ifr_name = rai4
2025-11-06T14:39:37.77574 
2025-11-06T14:39:37.77575  wrq.ifr_name = rai0
2025-11-06T14:39:37.77575 
2025-11-06T14:39:37.77576  wrq.ifr_name = rai0
2025-11-06T14:39:37.77576 
2025-11-06T14:39:37.77576  wrq.ifr_name = rai4
2025-11-06T14:39:37.77577 
2025-11-06T14:39:37.77578  wrq.ifr_name = rai0
2025-11-06T14:39:37.77578 
2025-11-06T14:39:37.77579  wrq.ifr_name = rai0
2025-11-06T14:39:37.77579 
2025-11-06T14:39:37.77579  wrq.ifr_name = rai4
2025-11-06T14:39:37.77580 
2025-11-06T14:39:37.77580  wrq.ifr_name = rai0
2025-11-06T14:39:37.77581 
2025-11-06T14:39:37.77581  wrq.ifr_name = rai0
2025-11-06T14:39:37.77581 
2025-11-06T14:39:37.77582  wrq.ifr_name = rai4
2025-11-06T14:39:37.77582 
2025-11-06T14:39:37.77582  wrq.ifr_name = rai0
2025-11-06T14:39:37.77583 
2025-11-06T14:39:37.77583  wrq.ifr_name = rai0
2025-11-06T14:39:37.77584 
2025-11-06T14:39:37.77584  wrq.ifr_name = rai4
2025-11-06T14:39:37.77585 
2025-11-06T14:39:37.77585  wrq.ifr_name = rai0
2025-11-06T14:39:37.77585 
2025-11-06T14:39:37.77586  wrq.ifr_name = rai0
2025-11-06T14:39:37.77586 
2025-11-06T14:39:37.77586  wrq.ifr_name = rai4
2025-11-06T14:39:37.77587 
2025-11-06T14:39:37.77587  wrq.ifr_name = rai0
2025-11-06T14:39:37.77588 
2025-11-06T14:39:37.77588  wrq.ifr_name = rai0
2025-11-06T14:39:37.77589 
2025-11-06T14:39:37.77589  wrq.ifr_name = rai4
2025-11-06T14:39:37.77590 
2025-11-06T14:39:37.77590  wrq.ifr_name = rai0
2025-11-06T14:39:37.77590 
2025-11-06T14:39:37.77591  wrq.ifr_name = rai0
2025-11-06T14:39:37.77591 
2025-11-06T14:39:37.77593  wrq.ifr_name = rai4
2025-11-06T14:39:37.77594 
2025-11-06T14:40:01.59987  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:41:47.59076 Enter wdev_btm_resp_event_process
2025-11-06T14:42:31.11316 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:42:31.11317 
2025-11-06T14:42:31.11320 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:42:31.11546 1762440151: Socket error on client mosq-oKH99au5XCTQkoWQr4, disconnecting.
2025-11-06T14:42:31.15092 1762440151: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:42:31.15102 1762440151: New client connected from 127.0.0.1 as mosq-r7BnYWMoPH5sYVNEBb (p2, c1, k60).
2025-11-06T14:42:34.11335 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:42:34.11336 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:42:37.87071 rai0
2025-11-06T14:42:37.87072 
2025-11-06T14:42:37.87072  wrq.ifr_name = rai0
2025-11-06T14:42:37.87073 
2025-11-06T14:42:37.87073  wrq.ifr_name = rai4
2025-11-06T14:42:37.87073 
2025-11-06T14:42:37.87074  wrq.ifr_name = rai0
2025-11-06T14:42:37.87074 
2025-11-06T14:42:37.87075  wrq.ifr_name = rai0
2025-11-06T14:42:37.87075 
2025-11-06T14:42:37.87076  wrq.ifr_name = rai4
2025-11-06T14:42:37.87076 
2025-11-06T14:42:37.87076  wrq.ifr_name = rai0
2025-11-06T14:42:37.87077 
2025-11-06T14:42:37.87077  wrq.ifr_name = rai0
2025-11-06T14:42:37.87078 
2025-11-06T14:42:37.87078  wrq.ifr_name = rai4
2025-11-06T14:42:37.87078 
2025-11-06T14:42:37.87079  wrq.ifr_name = rai0
2025-11-06T14:42:37.87079 
2025-11-06T14:42:37.87080  wrq.ifr_name = rai0
2025-11-06T14:42:37.87080 
2025-11-06T14:42:37.87080  wrq.ifr_name = rai4
2025-11-06T14:42:37.87081 
2025-11-06T14:42:37.87081  wrq.ifr_name = rai0
2025-11-06T14:42:37.87082 
2025-11-06T14:42:37.87082  wrq.ifr_name = rai0
2025-11-06T14:42:37.87082 
2025-11-06T14:42:37.87083  wrq.ifr_name = rai4
2025-11-06T14:42:37.87086 
2025-11-06T14:42:37.87086  wrq.ifr_name = rai0
2025-11-06T14:42:37.87087 
2025-11-06T14:42:37.87087  wrq.ifr_name = rai0
2025-11-06T14:42:37.87088 
2025-11-06T14:42:37.87088  wrq.ifr_name = rai4
2025-11-06T14:42:37.87088 
2025-11-06T14:42:37.87089  wrq.ifr_name = rai0
2025-11-06T14:42:37.87089 
2025-11-06T14:42:37.87090  wrq.ifr_name = rai0
2025-11-06T14:42:37.87090 
2025-11-06T14:42:37.87090  wrq.ifr_name = rai4
2025-11-06T14:42:37.87091 
2025-11-06T14:42:37.87091  wrq.ifr_name = rai0
2025-11-06T14:42:37.87092 
2025-11-06T14:42:37.87092  wrq.ifr_name = rai0
2025-11-06T14:42:37.87092 
2025-11-06T14:42:37.87093  wrq.ifr_name = rai4
2025-11-06T14:42:37.87093 
2025-11-06T14:42:37.87094  wrq.ifr_name = rai0
2025-11-06T14:42:37.87094 
2025-11-06T14:42:37.87094  wrq.ifr_name = rai0
2025-11-06T14:42:37.87095 
2025-11-06T14:42:37.87095  wrq.ifr_name = rai4
2025-11-06T14:42:37.87096 
2025-11-06T14:42:37.87096  wrq.ifr_name = rai0
2025-11-06T14:42:37.87096 
2025-11-06T14:42:37.87097  wrq.ifr_name = rai0
2025-11-06T14:42:37.87098 
2025-11-06T14:42:37.87098  wrq.ifr_name = rai4
2025-11-06T14:42:37.87098 
2025-11-06T14:42:37.87099  wrq.ifr_name = rai0
2025-11-06T14:42:37.87099 
2025-11-06T14:42:37.87100  wrq.ifr_name = rai0
2025-11-06T14:42:37.87100 
2025-11-06T14:42:37.87100  wrq.ifr_name = rai4
2025-11-06T14:42:37.87101 
2025-11-06T14:42:37.87101  wrq.ifr_name = rai0
2025-11-06T14:42:37.87102 
2025-11-06T14:42:37.87102  wrq.ifr_name = rai0
2025-11-06T14:42:37.87102 
2025-11-06T14:42:37.87103  wrq.ifr_name = rai4
2025-11-06T14:42:37.87103 
2025-11-06T14:42:37.87104  wrq.ifr_name = rai0
2025-11-06T14:42:37.87104 
2025-11-06T14:42:37.87104  wrq.ifr_name = rai0
2025-11-06T14:42:37.87105 
2025-11-06T14:42:37.87105  wrq.ifr_name = rai4
2025-11-06T14:42:37.87106 
2025-11-06T14:42:37.87106  wrq.ifr_name = rai0
2025-11-06T14:42:37.87106 
2025-11-06T14:42:37.87107  wrq.ifr_name = rai0
2025-11-06T14:42:37.87107 
2025-11-06T14:42:37.87108  wrq.ifr_name = rai4
2025-11-06T14:42:37.87108 
2025-11-06T14:42:37.87108  wrq.ifr_name = rai0
2025-11-06T14:42:37.87109 
2025-11-06T14:42:37.87110  wrq.ifr_name = rai0
2025-11-06T14:42:37.87110 
2025-11-06T14:42:37.87110  wrq.ifr_name = rai4
2025-11-06T14:42:37.87111 
2025-11-06T14:42:37.87111  wrq.ifr_name = rai0
2025-11-06T14:42:37.87112 
2025-11-06T14:42:37.87113  wrq.ifr_name = rai0
2025-11-06T14:42:37.87114 
2025-11-06T14:43:33.68711  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:44:52.30810 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T14:44:52.31542 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T14:45:19.65464 Enter wdev_btm_resp_event_process
2025-11-06T14:45:38.08743 rai4
2025-11-06T14:45:38.08744 
2025-11-06T14:45:38.08744  wrq.ifr_name = rai0
2025-11-06T14:45:38.08745 
2025-11-06T14:45:38.08745  wrq.ifr_name = rai0
2025-11-06T14:45:38.08746 
2025-11-06T14:45:38.08746  wrq.ifr_name = rai4
2025-11-06T14:45:38.08746 
2025-11-06T14:45:38.08747  wrq.ifr_name = rai0
2025-11-06T14:45:38.08747 
2025-11-06T14:45:38.08748  wrq.ifr_name = rai0
2025-11-06T14:45:38.08748 
2025-11-06T14:45:38.08748  wrq.ifr_name = rai4
2025-11-06T14:45:38.08749 
2025-11-06T14:45:38.08749  wrq.ifr_name = rai0
2025-11-06T14:45:38.08750 
2025-11-06T14:45:38.08750  wrq.ifr_name = rai0
2025-11-06T14:45:38.08751 
2025-11-06T14:45:38.08751  wrq.ifr_name = rai4
2025-11-06T14:45:38.08751 
2025-11-06T14:45:38.08752  wrq.ifr_name = rai0
2025-11-06T14:45:38.08752 
2025-11-06T14:45:38.08753  wrq.ifr_name = rai0
2025-11-06T14:45:38.08753 
2025-11-06T14:45:38.08753  wrq.ifr_name = rai4
2025-11-06T14:45:38.08754 
2025-11-06T14:45:38.08754  wrq.ifr_name = rai0
2025-11-06T14:45:38.08755 
2025-11-06T14:45:38.08755  wrq.ifr_name = rai0
2025-11-06T14:45:38.08758 
2025-11-06T14:45:38.08759  wrq.ifr_name = rai4
2025-11-06T14:45:38.08759 
2025-11-06T14:45:38.08759  wrq.ifr_name = rai0
2025-11-06T14:45:38.08760 
2025-11-06T14:45:38.08760  wrq.ifr_name = rai0
2025-11-06T14:45:38.08761 
2025-11-06T14:45:38.08761  wrq.ifr_name = rai4
2025-11-06T14:45:38.08761 
2025-11-06T14:45:38.08762  wrq.ifr_name = rai0
2025-11-06T14:45:38.08762 
2025-11-06T14:45:38.08763  wrq.ifr_name = rai0
2025-11-06T14:45:38.08763 
2025-11-06T14:45:38.08763  wrq.ifr_name = rai4
2025-11-06T14:45:38.08764 
2025-11-06T14:45:38.08764  wrq.ifr_name = rai0
2025-11-06T14:45:38.08765 
2025-11-06T14:45:38.08765  wrq.ifr_name = rai0
2025-11-06T14:45:38.08766 
2025-11-06T14:45:38.08766  wrq.ifr_name = rai4
2025-11-06T14:45:38.08766 
2025-11-06T14:45:38.08767  wrq.ifr_name = rai0
2025-11-06T14:45:38.08767 
2025-11-06T14:45:38.08768  wrq.ifr_name = rai0
2025-11-06T14:45:38.08768 
2025-11-06T14:45:38.08768  wrq.ifr_name = rai4
2025-11-06T14:45:38.08769 
2025-11-06T14:45:38.08769  wrq.ifr_name = rai0
2025-11-06T14:45:38.08770 
2025-11-06T14:45:38.08770  wrq.ifr_name = rai0
2025-11-06T14:45:38.08771 
2025-11-06T14:45:38.08771  wrq.ifr_name = rai4
2025-11-06T14:45:38.08772 
2025-11-06T14:45:38.08772  wrq.ifr_name = rai0
2025-11-06T14:45:38.08772 
2025-11-06T14:45:38.08773  wrq.ifr_name = rai0
2025-11-06T14:45:38.08773 
2025-11-06T14:45:38.08774  wrq.ifr_name = rai4
2025-11-06T14:45:38.08774 
2025-11-06T14:45:38.08774  wrq.ifr_name = rai0
2025-11-06T14:45:38.08775 
2025-11-06T14:45:38.08775  wrq.ifr_name = rai0
2025-11-06T14:45:38.08776 
2025-11-06T14:45:38.08776  wrq.ifr_name = rai4
2025-11-06T14:45:38.08776 
2025-11-06T14:45:38.08777  wrq.ifr_name = rai0
2025-11-06T14:45:38.08777 
2025-11-06T14:45:38.08778  wrq.ifr_name = rai0
2025-11-06T14:45:38.08778 
2025-11-06T14:45:38.08779  wrq.ifr_name = rai4
2025-11-06T14:45:38.08779 
2025-11-06T14:45:38.08779  wrq.ifr_name = rai0
2025-11-06T14:45:38.08780 
2025-11-06T14:45:38.08780  wrq.ifr_name = rai0
2025-11-06T14:45:38.08781 
2025-11-06T14:45:38.08781  wrq.ifr_name = rai4
2025-11-06T14:45:38.08786 
2025-11-06T14:45:38.08786  wrq.ifr_name = rai0
2025-11-06T14:45:38.08787 
2025-11-06T14:45:38.08787  wrq.ifr_name = rai0
2025-11-06T14:45:38.08788 
2025-11-06T14:45:38.08788  wrq.ifr_name = rai4
2025-11-06T14:45:38.08788 
2025-11-06T14:45:38.08790  wrq.ifr_name = rai0
2025-11-06T14:45:38.08791 
2025-11-06T14:47:05.64671  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:47:31.11325 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:47:31.11327 
2025-11-06T14:47:31.11327 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:47:31.11410 1762440451: Socket error on client mosq-r7BnYWMoPH5sYVNEBb, disconnecting.
2025-11-06T14:47:31.15618 1762440451: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:47:31.15636 1762440451: New client connected from 127.0.0.1 as mosq-1G17Brany61monarnR (p2, c1, k60).
2025-11-06T14:47:34.11336 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:47:34.11337 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:48:51.72810 Enter wdev_btm_resp_event_process
2025-11-06T14:48:53.00690 rai0
2025-11-06T14:48:53.00691 
2025-11-06T14:48:53.00691  wrq.ifr_name = rai4
2025-11-06T14:48:53.00691 
2025-11-06T14:48:53.00692  wrq.ifr_name = rai0
2025-11-06T14:48:53.00692 
2025-11-06T14:48:53.00693  wrq.ifr_name = rai0
2025-11-06T14:48:53.00693 
2025-11-06T14:48:53.00694  wrq.ifr_name = rai4
2025-11-06T14:48:53.00694 
2025-11-06T14:48:53.00694  wrq.ifr_name = rai0
2025-11-06T14:48:53.00695 
2025-11-06T14:48:53.00695  wrq.ifr_name = rai0
2025-11-06T14:48:53.00696 
2025-11-06T14:48:53.00696  wrq.ifr_name = rai4
2025-11-06T14:48:53.00696 
2025-11-06T14:48:53.00697  wrq.ifr_name = rai0
2025-11-06T14:48:53.00697 
2025-11-06T14:48:53.00698  wrq.ifr_name = rai0
2025-11-06T14:48:53.00698 
2025-11-06T14:48:53.00699  wrq.ifr_name = rai4
2025-11-06T14:48:53.00699 
2025-11-06T14:48:53.00699  wrq.ifr_name = rai0
2025-11-06T14:48:53.00700 
2025-11-06T14:48:53.00700  wrq.ifr_name = rai0
2025-11-06T14:48:53.00701 
2025-11-06T14:48:53.00701  wrq.ifr_name = rai4
2025-11-06T14:48:53.00701 
2025-11-06T14:48:53.00702  wrq.ifr_name = rai0
2025-11-06T14:48:53.00705 
2025-11-06T14:48:53.00705  wrq.ifr_name = rai0
2025-11-06T14:48:53.00706 
2025-11-06T14:48:53.00706  wrq.ifr_name = rai4
2025-11-06T14:48:53.00707 
2025-11-06T14:48:53.00707  wrq.ifr_name = rai0
2025-11-06T14:48:53.00707 
2025-11-06T14:48:53.00708  wrq.ifr_name = rai0
2025-11-06T14:48:53.00708 
2025-11-06T14:48:53.00709  wrq.ifr_name = rai4
2025-11-06T14:48:53.00709 
2025-11-06T14:48:53.00709  wrq.ifr_name = rai0
2025-11-06T14:48:53.00710 
2025-11-06T14:48:53.00710  wrq.ifr_name = rai0
2025-11-06T14:48:53.00711 
2025-11-06T14:48:53.00711  wrq.ifr_name = rai4
2025-11-06T14:48:53.00712 
2025-11-06T14:48:53.00712  wrq.ifr_name = rai0
2025-11-06T14:48:53.00712 
2025-11-06T14:48:53.00713  wrq.ifr_name = rai0
2025-11-06T14:48:53.00713 
2025-11-06T14:48:53.00714  wrq.ifr_name = rai4
2025-11-06T14:48:53.00714 
2025-11-06T14:48:53.00714  wrq.ifr_name = rai0
2025-11-06T14:48:53.00715 
2025-11-06T14:48:53.00719  wrq.ifr_name = rai0
2025-11-06T14:48:53.00720 
2025-11-06T14:48:53.00720  wrq.ifr_name = rai4
2025-11-06T14:48:53.00721 
2025-11-06T14:48:53.00722  wrq.ifr_name = rai0
2025-11-06T14:48:53.00722 
2025-11-06T14:48:53.00723  wrq.ifr_name = rai0
2025-11-06T14:48:53.00723 
2025-11-06T14:48:53.00723  wrq.ifr_name = rai4
2025-11-06T14:48:53.00724 
2025-11-06T14:48:53.00724  wrq.ifr_name = rai0
2025-11-06T14:48:53.00725 
2025-11-06T14:48:53.00725  wrq.ifr_name = rai0
2025-11-06T14:48:53.00725 
2025-11-06T14:48:53.00726  wrq.ifr_name = rai4
2025-11-06T14:48:53.00726 
2025-11-06T14:48:53.00727  wrq.ifr_name = rai0
2025-11-06T14:48:53.00727 
2025-11-06T14:48:53.00727  wrq.ifr_name = rai0
2025-11-06T14:48:53.00728 
2025-11-06T14:48:53.00728  wrq.ifr_name = rai4
2025-11-06T14:48:53.00729 
2025-11-06T14:48:53.00729  wrq.ifr_name = rai0
2025-11-06T14:48:53.00729 
2025-11-06T14:48:53.00730  wrq.ifr_name = rai0
2025-11-06T14:48:53.00730 
2025-11-06T14:48:53.00731  wrq.ifr_name = rai4
2025-11-06T14:48:53.00731 
2025-11-06T14:48:53.00731  wrq.ifr_name = rai0
2025-11-06T14:48:53.00732 
2025-11-06T14:48:53.00732  wrq.ifr_name = rai0
2025-11-06T14:48:53.00733 
2025-11-06T14:48:53.00733  wrq.ifr_name = rai4
2025-11-06T14:48:53.00734 
2025-11-06T14:48:53.00734  wrq.ifr_name = rai0
2025-11-06T14:48:53.00735 
2025-11-06T14:48:53.00735  wrq.ifr_name = rai0
2025-11-06T14:48:53.00736 
2025-11-06T14:48:53.00738  wrq.ifr_name = rai4
2025-11-06T14:48:53.00738 
2025-11-06T14:50:36.74333  wrq.ifr_name = 
2025-11-06T14:50:36.74335 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74335 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74336 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74336 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74336 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74337 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74337 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74338 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74338 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74339 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74339 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74339 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74340 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74340 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74341 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74341 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74342 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74343 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74344 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74344 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74345 rgw_getWanStats wan_name=eth0
2025-11-06T14:50:36.74345 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74346 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74346 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74346 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74347 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74347 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74348 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74348 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74349 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74352 port_name is not eth0 or eth1!
2025-11-06T14:50:36.74353 port_name is not eth0 or eth1!
2025-11-06T14:50:37.71888 port_name is not eth0 or eth1!Enter wdev_btm_resp_event_process
2025-11-06T14:51:53.11169 rai0
2025-11-06T14:51:53.11170 
2025-11-06T14:51:53.11170  wrq.ifr_name = rai0
2025-11-06T14:51:53.11171 
2025-11-06T14:51:53.11171  wrq.ifr_name = rai4
2025-11-06T14:51:53.11172 
2025-11-06T14:51:53.11172  wrq.ifr_name = rai0
2025-11-06T14:51:53.11172 
2025-11-06T14:51:53.11173  wrq.ifr_name = rai0
2025-11-06T14:51:53.11173 
2025-11-06T14:51:53.11174  wrq.ifr_name = rai4
2025-11-06T14:51:53.11174 
2025-11-06T14:51:53.11174  wrq.ifr_name = rai0
2025-11-06T14:51:53.11175 
2025-11-06T14:51:53.11175  wrq.ifr_name = rai0
2025-11-06T14:51:53.11176 
2025-11-06T14:51:53.11176  wrq.ifr_name = rai4
2025-11-06T14:51:53.11176 
2025-11-06T14:51:53.11177  wrq.ifr_name = rai0
2025-11-06T14:51:53.11177 
2025-11-06T14:51:53.11178  wrq.ifr_name = rai0
2025-11-06T14:51:53.11178 
2025-11-06T14:51:53.11178  wrq.ifr_name = rai4
2025-11-06T14:51:53.11179 
2025-11-06T14:51:53.11179  wrq.ifr_name = rai0
2025-11-06T14:51:53.11180 
2025-11-06T14:51:53.11180  wrq.ifr_name = rai0
2025-11-06T14:51:53.11180 
2025-11-06T14:51:53.11181  wrq.ifr_name = rai4
2025-11-06T14:51:53.11182 
2025-11-06T14:51:53.11183  wrq.ifr_name = rai0
2025-11-06T14:51:53.11183 
2025-11-06T14:51:53.11183  wrq.ifr_name = rai0
2025-11-06T14:51:53.11184 
2025-11-06T14:51:53.11184  wrq.ifr_name = rai4
2025-11-06T14:51:53.11185 
2025-11-06T14:51:53.11185  wrq.ifr_name = rai0
2025-11-06T14:51:53.11185 
2025-11-06T14:51:53.11186  wrq.ifr_name = rai0
2025-11-06T14:51:53.11186 
2025-11-06T14:51:53.11187  wrq.ifr_name = rai4
2025-11-06T14:51:53.11187 
2025-11-06T14:51:53.11187  wrq.ifr_name = rai0
2025-11-06T14:51:53.11188 
2025-11-06T14:51:53.11188  wrq.ifr_name = rai0
2025-11-06T14:51:53.11189 
2025-11-06T14:51:53.11189  wrq.ifr_name = rai4
2025-11-06T14:51:53.11189 
2025-11-06T14:51:53.11190  wrq.ifr_name = rai0
2025-11-06T14:51:53.11190 
2025-11-06T14:51:53.11191  wrq.ifr_name = rai0
2025-11-06T14:51:53.11191 
2025-11-06T14:51:53.11191  wrq.ifr_name = rai4
2025-11-06T14:51:53.11192 
2025-11-06T14:51:53.11192  wrq.ifr_name = rai0
2025-11-06T14:51:53.11193 
2025-11-06T14:51:53.11193  wrq.ifr_name = rai0
2025-11-06T14:51:53.11194 
2025-11-06T14:51:53.11194  wrq.ifr_name = rai4
2025-11-06T14:51:53.11195 
2025-11-06T14:51:53.11195  wrq.ifr_name = rai0
2025-11-06T14:51:53.11195 
2025-11-06T14:51:53.11196  wrq.ifr_name = rai0
2025-11-06T14:51:53.11196 
2025-11-06T14:51:53.11197  wrq.ifr_name = rai4
2025-11-06T14:51:53.11197 
2025-11-06T14:51:53.11197  wrq.ifr_name = rai0
2025-11-06T14:51:53.11198 
2025-11-06T14:51:53.11198  wrq.ifr_name = rai0
2025-11-06T14:51:53.11199 
2025-11-06T14:51:53.11199  wrq.ifr_name = rai4
2025-11-06T14:51:53.11199 
2025-11-06T14:51:53.11200  wrq.ifr_name = rai0
2025-11-06T14:51:53.11200 
2025-11-06T14:51:53.11201  wrq.ifr_name = rai0
2025-11-06T14:51:53.11201 
2025-11-06T14:51:53.11201  wrq.ifr_name = rai4
2025-11-06T14:51:53.11202 
2025-11-06T14:51:53.11202  wrq.ifr_name = rai0
2025-11-06T14:51:53.11203 
2025-11-06T14:51:53.11203  wrq.ifr_name = rai0
2025-11-06T14:51:53.11203 
2025-11-06T14:51:53.11204  wrq.ifr_name = rai4
2025-11-06T14:51:53.11204 
2025-11-06T14:51:53.11205  wrq.ifr_name = rai0
2025-11-06T14:51:53.11205 
2025-11-06T14:51:53.11206  wrq.ifr_name = rai0
2025-11-06T14:51:53.11206 
2025-11-06T14:51:53.11206  wrq.ifr_name = rai4
2025-11-06T14:51:53.11207 
2025-11-06T14:51:53.11207  wrq.ifr_name = rai0
2025-11-06T14:51:53.11208 
2025-11-06T14:51:53.11211  wrq.ifr_name = rai0
2025-11-06T14:51:53.11212 
2025-11-06T14:52:23.70280  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:52:31.11344 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:52:31.11347 
2025-11-06T14:52:31.11356 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:52:31.11675 1762440751: Socket error on client mosq-1G17Brany61monarnR, disconnecting.
2025-11-06T14:52:31.15554 1762440751: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:52:31.15559 1762440751: New client connected from 127.0.0.1 as mosq-SLEWZeX4uQQQgn8JY0 (p2, c1, k60).
2025-11-06T14:52:34.11354 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:52:34.11355 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:54:09.78364 Enter wdev_btm_resp_event_process
2025-11-06T14:54:22.32782 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T14:54:22.33348 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T14:55:08.12521 rai4
2025-11-06T14:55:08.12522 
2025-11-06T14:55:08.12523  wrq.ifr_name = rai0
2025-11-06T14:55:08.12523 
2025-11-06T14:55:08.12524  wrq.ifr_name = rai0
2025-11-06T14:55:08.12524 
2025-11-06T14:55:08.12525  wrq.ifr_name = rai4
2025-11-06T14:55:08.12525 
2025-11-06T14:55:08.12525  wrq.ifr_name = rai0
2025-11-06T14:55:08.12526 
2025-11-06T14:55:08.12526  wrq.ifr_name = rai0
2025-11-06T14:55:08.12527 
2025-11-06T14:55:08.12527  wrq.ifr_name = rai4
2025-11-06T14:55:08.12527 
2025-11-06T14:55:08.12528  wrq.ifr_name = rai0
2025-11-06T14:55:08.12528 
2025-11-06T14:55:08.12529  wrq.ifr_name = rai0
2025-11-06T14:55:08.12529 
2025-11-06T14:55:08.12530  wrq.ifr_name = rai4
2025-11-06T14:55:08.12530 
2025-11-06T14:55:08.12530  wrq.ifr_name = rai0
2025-11-06T14:55:08.12531 
2025-11-06T14:55:08.12531  wrq.ifr_name = rai0
2025-11-06T14:55:08.12532 
2025-11-06T14:55:08.12532  wrq.ifr_name = rai4
2025-11-06T14:55:08.12532 
2025-11-06T14:55:08.12533  wrq.ifr_name = rai0
2025-11-06T14:55:08.12533 
2025-11-06T14:55:08.12534  wrq.ifr_name = rai0
2025-11-06T14:55:08.12535 
2025-11-06T14:55:08.12535  wrq.ifr_name = rai4
2025-11-06T14:55:08.12536 
2025-11-06T14:55:08.12536  wrq.ifr_name = rai0
2025-11-06T14:55:08.12537 
2025-11-06T14:55:08.12537  wrq.ifr_name = rai0
2025-11-06T14:55:08.12538 
2025-11-06T14:55:08.12538  wrq.ifr_name = rai4
2025-11-06T14:55:08.12538 
2025-11-06T14:55:08.12539  wrq.ifr_name = rai0
2025-11-06T14:55:08.12539 
2025-11-06T14:55:08.12540  wrq.ifr_name = rai0
2025-11-06T14:55:08.12540 
2025-11-06T14:55:08.12540  wrq.ifr_name = rai4
2025-11-06T14:55:08.12541 
2025-11-06T14:55:08.12541  wrq.ifr_name = rai0
2025-11-06T14:55:08.12542 
2025-11-06T14:55:08.12542  wrq.ifr_name = rai0
2025-11-06T14:55:08.12542 
2025-11-06T14:55:08.12543  wrq.ifr_name = rai4
2025-11-06T14:55:08.12543 
2025-11-06T14:55:08.12544  wrq.ifr_name = rai0
2025-11-06T14:55:08.12544 
2025-11-06T14:55:08.12544  wrq.ifr_name = rai0
2025-11-06T14:55:08.12545 
2025-11-06T14:55:08.12545  wrq.ifr_name = rai4
2025-11-06T14:55:08.12546 
2025-11-06T14:55:08.12546  wrq.ifr_name = rai0
2025-11-06T14:55:08.12547 
2025-11-06T14:55:08.12547  wrq.ifr_name = rai0
2025-11-06T14:55:08.12548 
2025-11-06T14:55:08.12548  wrq.ifr_name = rai4
2025-11-06T14:55:08.12549 
2025-11-06T14:55:08.12549  wrq.ifr_name = rai0
2025-11-06T14:55:08.12549 
2025-11-06T14:55:08.12550  wrq.ifr_name = rai0
2025-11-06T14:55:08.12550 
2025-11-06T14:55:08.12551  wrq.ifr_name = rai4
2025-11-06T14:55:08.12551 
2025-11-06T14:55:08.12551  wrq.ifr_name = rai0
2025-11-06T14:55:08.12552 
2025-11-06T14:55:08.12552  wrq.ifr_name = rai0
2025-11-06T14:55:08.12553 
2025-11-06T14:55:08.12553  wrq.ifr_name = rai4
2025-11-06T14:55:08.12553 
2025-11-06T14:55:08.12554  wrq.ifr_name = rai0
2025-11-06T14:55:08.12554 
2025-11-06T14:55:08.12555  wrq.ifr_name = rai0
2025-11-06T14:55:08.12555 
2025-11-06T14:55:08.12555  wrq.ifr_name = rai4
2025-11-06T14:55:08.12556 
2025-11-06T14:55:08.12556  wrq.ifr_name = rai0
2025-11-06T14:55:08.12557 
2025-11-06T14:55:08.12557  wrq.ifr_name = rai0
2025-11-06T14:55:08.12557 
2025-11-06T14:55:08.12558  wrq.ifr_name = rai4
2025-11-06T14:55:08.12560 
2025-11-06T14:55:08.12561  wrq.ifr_name = rai0
2025-11-06T14:55:08.12561 
2025-11-06T14:55:08.12562  wrq.ifr_name = rai0
2025-11-06T14:55:08.12562 
2025-11-06T14:55:08.12562  wrq.ifr_name = rai4
2025-11-06T14:55:08.12563 
2025-11-06T14:55:08.12565  wrq.ifr_name = rai0
2025-11-06T14:55:08.12565 
2025-11-06T14:55:55.77822  wrq.ifr_name = Enter wdev_btm_resp_event_process
2025-11-06T14:57:31.11321 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T14:57:31.11322 
2025-11-06T14:57:31.11326 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T14:57:31.11424 1762441051: Socket error on client mosq-SLEWZeX4uQQQgn8JY0, disconnecting.
2025-11-06T14:57:31.15718 1762441051: New connection from 127.0.0.1 on port 1883.
2025-11-06T14:57:31.15726 1762441051: New client connected from 127.0.0.1 as mosq-NrcjaVVorKx8tCcFyT (p2, c1, k60).
2025-11-06T14:57:34.11329 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T14:57:34.11330 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T14:58:23.04205 rai0
2025-11-06T14:58:23.04205 
2025-11-06T14:58:23.04206  wrq.ifr_name = rai4
2025-11-06T14:58:23.04206 
2025-11-06T14:58:23.04207  wrq.ifr_name = rai0
2025-11-06T14:58:23.04207 
2025-11-06T14:58:23.04208  wrq.ifr_name = rai0
2025-11-06T14:58:23.04208 
2025-11-06T14:58:23.04208  wrq.ifr_name = rai4
2025-11-06T14:58:23.04209 
2025-11-06T14:58:23.04209  wrq.ifr_name = rai0
2025-11-06T14:58:23.04210 
2025-11-06T14:58:23.04210  wrq.ifr_name = rai0
2025-11-06T14:58:23.04210 
2025-11-06T14:58:23.04211  wrq.ifr_name = rai4
2025-11-06T14:58:23.04211 
2025-11-06T14:58:23.04212  wrq.ifr_name = rai0
2025-11-06T14:58:23.04212 
2025-11-06T14:58:23.04212  wrq.ifr_name = rai0
2025-11-06T14:58:23.04213 
2025-11-06T14:58:23.04213  wrq.ifr_name = rai4
2025-11-06T14:58:23.04214 
2025-11-06T14:58:23.04214  wrq.ifr_name = rai0
2025-11-06T14:58:23.04215 
2025-11-06T14:58:23.04215  wrq.ifr_name = rai0
2025-11-06T14:58:23.04215 
2025-11-06T14:58:23.04216  wrq.ifr_name = rai4
2025-11-06T14:58:23.04216 
2025-11-06T14:58:23.04217  wrq.ifr_name = rai0
2025-11-06T14:58:23.04218 
2025-11-06T14:58:23.04218  wrq.ifr_name = rai0
2025-11-06T14:58:23.04219 
2025-11-06T14:58:23.04219  wrq.ifr_name = rai4
2025-11-06T14:58:23.04220 
2025-11-06T14:58:23.04220  wrq.ifr_name = rai0
2025-11-06T14:58:23.04220 
2025-11-06T14:58:23.04221  wrq.ifr_name = rai0
2025-11-06T14:58:23.04221 
2025-11-06T14:58:23.04222  wrq.ifr_name = rai4
2025-11-06T14:58:23.04222 
2025-11-06T14:58:23.04222  wrq.ifr_name = rai0
2025-11-06T14:58:23.04223 
2025-11-06T14:58:23.04223  wrq.ifr_name = rai0
2025-11-06T14:58:23.04224 
2025-11-06T14:58:23.04224  wrq.ifr_name = rai4
2025-11-06T14:58:23.04225 
2025-11-06T14:58:23.04225  wrq.ifr_name = rai0
2025-11-06T14:58:23.04225 
2025-11-06T14:58:23.04226  wrq.ifr_name = rai0
2025-11-06T14:58:23.04226 
2025-11-06T14:58:23.04227  wrq.ifr_name = rai4
2025-11-06T14:58:23.04227 
2025-11-06T14:58:23.04227  wrq.ifr_name = rai0
2025-11-06T14:58:23.04228 
2025-11-06T14:58:23.04228  wrq.ifr_name = rai0
2025-11-06T14:58:23.04229 
2025-11-06T14:58:23.04229  wrq.ifr_name = rai4
2025-11-06T14:58:23.04230 
2025-11-06T14:58:23.04230  wrq.ifr_name = rai0
2025-11-06T14:58:23.04231 
2025-11-06T14:58:23.04231  wrq.ifr_name = rai0
2025-11-06T14:58:23.04231 
2025-11-06T14:58:23.04232  wrq.ifr_name = rai4
2025-11-06T14:58:23.04232 
2025-11-06T14:58:23.04233  wrq.ifr_name = rai0
2025-11-06T14:58:23.04233 
2025-11-06T14:58:23.04233  wrq.ifr_name = rai0
2025-11-06T14:58:23.04234 
2025-11-06T14:58:23.04234  wrq.ifr_name = rai4
2025-11-06T14:58:23.04235 
2025-11-06T14:58:23.04235  wrq.ifr_name = rai0
2025-11-06T14:58:23.04235 
2025-11-06T14:58:23.04236  wrq.ifr_name = rai0
2025-11-06T14:58:23.04236 
2025-11-06T14:58:23.04237  wrq.ifr_name = rai4
2025-11-06T14:58:23.04237 
2025-11-06T14:58:23.04237  wrq.ifr_name = rai0
2025-11-06T14:58:23.04238 
2025-11-06T14:58:23.04238  wrq.ifr_name = rai0
2025-11-06T14:58:23.04239 
2025-11-06T14:58:23.04239  wrq.ifr_name = rai4
2025-11-06T14:58:23.04239 
2025-11-06T14:58:23.04240  wrq.ifr_name = rai0
2025-11-06T14:58:23.04240 
2025-11-06T14:58:23.04241  wrq.ifr_name = rai0
2025-11-06T14:58:23.04243 
2025-11-06T14:58:23.04244  wrq.ifr_name = rai4
2025-11-06T14:58:23.04244 
2025-11-06T14:58:23.04244  wrq.ifr_name = rai0
2025-11-06T14:58:23.04245 
2025-11-06T14:58:23.04245  wrq.ifr_name = rai0
2025-11-06T14:58:23.04246 
2025-11-06T14:58:23.04247  wrq.ifr_name = rai4
2025-11-06T14:58:23.04248 
2025-11-06T15:01:23.14799  wrq.ifr_name = rai0
2025-11-06T15:01:23.14800 
2025-11-06T15:01:23.14800  wrq.ifr_name = rai0
2025-11-06T15:01:23.14800 
2025-11-06T15:01:23.14801  wrq.ifr_name = rai4
2025-11-06T15:01:23.14801 
2025-11-06T15:01:23.14802  wrq.ifr_name = rai0
2025-11-06T15:01:23.14802 
2025-11-06T15:01:23.14802  wrq.ifr_name = rai0
2025-11-06T15:01:23.14803 
2025-11-06T15:01:23.14803  wrq.ifr_name = rai4
2025-11-06T15:01:23.14804 
2025-11-06T15:01:23.14804  wrq.ifr_name = rai0
2025-11-06T15:01:23.14805 
2025-11-06T15:01:23.14805  wrq.ifr_name = rai0
2025-11-06T15:01:23.14805 
2025-11-06T15:01:23.14806  wrq.ifr_name = rai4
2025-11-06T15:01:23.14806 
2025-11-06T15:01:23.14807  wrq.ifr_name = rai0
2025-11-06T15:01:23.14807 
2025-11-06T15:01:23.14807  wrq.ifr_name = rai0
2025-11-06T15:01:23.14808 
2025-11-06T15:01:23.14808  wrq.ifr_name = rai4
2025-11-06T15:01:23.14809 
2025-11-06T15:01:23.14809  wrq.ifr_name = rai0
2025-11-06T15:01:23.14809 
2025-11-06T15:01:23.14810  wrq.ifr_name = rai0
2025-11-06T15:01:23.14810 
2025-11-06T15:01:23.14812  wrq.ifr_name = rai4
2025-11-06T15:01:23.14816 
2025-11-06T15:01:23.14816  wrq.ifr_name = rai0
2025-11-06T15:01:23.14817 
2025-11-06T15:01:23.14817  wrq.ifr_name = rai0
2025-11-06T15:01:23.14818 
2025-11-06T15:01:23.14818  wrq.ifr_name = rai4
2025-11-06T15:01:23.14818 
2025-11-06T15:01:23.14819  wrq.ifr_name = rai0
2025-11-06T15:01:23.14819 
2025-11-06T15:01:23.14820  wrq.ifr_name = rai0
2025-11-06T15:01:23.14820 
2025-11-06T15:01:23.14821  wrq.ifr_name = rai4
2025-11-06T15:01:23.14821 
2025-11-06T15:01:23.14821  wrq.ifr_name = rai0
2025-11-06T15:01:23.14822 
2025-11-06T15:01:23.14822  wrq.ifr_name = rai0
2025-11-06T15:01:23.14823 
2025-11-06T15:01:23.14823  wrq.ifr_name = rai4
2025-11-06T15:01:23.14823 
2025-11-06T15:01:23.14824  wrq.ifr_name = rai0
2025-11-06T15:01:23.14824 
2025-11-06T15:01:23.14825  wrq.ifr_name = rai0
2025-11-06T15:01:23.14825 
2025-11-06T15:01:23.14825  wrq.ifr_name = rai4
2025-11-06T15:01:23.14826 
2025-11-06T15:01:23.14826  wrq.ifr_name = rai0
2025-11-06T15:01:23.14827 
2025-11-06T15:01:23.14828  wrq.ifr_name = rai0
2025-11-06T15:01:23.14828 
2025-11-06T15:01:23.14828  wrq.ifr_name = rai4
2025-11-06T15:01:23.14829 
2025-11-06T15:01:23.14829  wrq.ifr_name = rai0
2025-11-06T15:01:23.14830 
2025-11-06T15:01:23.14830  wrq.ifr_name = rai0
2025-11-06T15:01:23.14830 
2025-11-06T15:01:23.14831  wrq.ifr_name = rai4
2025-11-06T15:01:23.14831 
2025-11-06T15:01:23.14832  wrq.ifr_name = rai0
2025-11-06T15:01:23.14832 
2025-11-06T15:01:23.14833  wrq.ifr_name = rai0
2025-11-06T15:01:23.14833 
2025-11-06T15:01:23.14833  wrq.ifr_name = rai4
2025-11-06T15:01:23.14834 
2025-11-06T15:01:23.14834  wrq.ifr_name = rai0
2025-11-06T15:01:23.14835 
2025-11-06T15:01:23.14835  wrq.ifr_name = rai0
2025-11-06T15:01:23.14835 
2025-11-06T15:01:23.14836  wrq.ifr_name = rai4
2025-11-06T15:01:23.14836 
2025-11-06T15:01:23.14837  wrq.ifr_name = rai0
2025-11-06T15:01:23.14837 
2025-11-06T15:01:23.14837  wrq.ifr_name = rai0
2025-11-06T15:01:23.14838 
2025-11-06T15:01:23.14838  wrq.ifr_name = rai4
2025-11-06T15:01:23.14839 
2025-11-06T15:01:23.14839  wrq.ifr_name = rai0
2025-11-06T15:01:23.14840 
2025-11-06T15:01:23.14840  wrq.ifr_name = rai0
2025-11-06T15:01:23.14841 
2025-11-06T15:01:23.14841  wrq.ifr_name = rai4
2025-11-06T15:01:23.14841 
2025-11-06T15:01:23.14843  wrq.ifr_name = rai0
2025-11-06T15:01:23.14844 
2025-11-06T15:01:23.14844  wrq.ifr_name = rai0
2025-11-06T15:01:23.14845 
2025-11-06T15:02:31.11347  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:02:31.11350 
2025-11-06T15:02:31.11360 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:02:31.11727 1762441351: Socket error on client mosq-NrcjaVVorKx8tCcFyT, disconnecting.
2025-11-06T15:02:31.15473 1762441351: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:02:31.15485 1762441351: New client connected from 127.0.0.1 as mosq-59mbvQdkbWtiPxoyfY (p2, c1, k60).
2025-11-06T15:02:34.11352 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:02:34.11353 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:03:52.34415 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T15:03:52.35021 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T15:04:37.88305 rai4
2025-11-06T15:04:37.88306 
2025-11-06T15:04:37.88306  wrq.ifr_name = rai0
2025-11-06T15:04:37.88307 
2025-11-06T15:04:37.88307  wrq.ifr_name = rai0
2025-11-06T15:04:37.88308 
2025-11-06T15:04:37.88308  wrq.ifr_name = rai4
2025-11-06T15:04:37.88309 
2025-11-06T15:04:37.88309  wrq.ifr_name = rai0
2025-11-06T15:04:37.88309 
2025-11-06T15:04:37.88310  wrq.ifr_name = rai0
2025-11-06T15:04:37.88310 
2025-11-06T15:04:37.88311  wrq.ifr_name = rai4
2025-11-06T15:04:37.88311 
2025-11-06T15:04:37.88311  wrq.ifr_name = rai0
2025-11-06T15:04:37.88312 
2025-11-06T15:04:37.88312  wrq.ifr_name = rai0
2025-11-06T15:04:37.88313 
2025-11-06T15:04:37.88313  wrq.ifr_name = rai4
2025-11-06T15:04:37.88314 
2025-11-06T15:04:37.88314  wrq.ifr_name = rai0
2025-11-06T15:04:37.88314 
2025-11-06T15:04:37.88315  wrq.ifr_name = rai0
2025-11-06T15:04:37.88315 
2025-11-06T15:04:37.88316  wrq.ifr_name = rai4
2025-11-06T15:04:37.88316 
2025-11-06T15:04:37.88316  wrq.ifr_name = rai0
2025-11-06T15:04:37.88317 
2025-11-06T15:04:37.88317  wrq.ifr_name = rai0
2025-11-06T15:04:37.88319 
2025-11-06T15:04:37.88319  wrq.ifr_name = rai4
2025-11-06T15:04:37.88320 
2025-11-06T15:04:37.88320  wrq.ifr_name = rai0
2025-11-06T15:04:37.88321 
2025-11-06T15:04:37.88321  wrq.ifr_name = rai0
2025-11-06T15:04:37.88321 
2025-11-06T15:04:37.88322  wrq.ifr_name = rai4
2025-11-06T15:04:37.88322 
2025-11-06T15:04:37.88323  wrq.ifr_name = rai0
2025-11-06T15:04:37.88323 
2025-11-06T15:04:37.88323  wrq.ifr_name = rai0
2025-11-06T15:04:37.88324 
2025-11-06T15:04:37.88324  wrq.ifr_name = rai4
2025-11-06T15:04:37.88325 
2025-11-06T15:04:37.88325  wrq.ifr_name = rai0
2025-11-06T15:04:37.88325 
2025-11-06T15:04:37.88326  wrq.ifr_name = rai0
2025-11-06T15:04:37.88326 
2025-11-06T15:04:37.88327  wrq.ifr_name = rai4
2025-11-06T15:04:37.88327 
2025-11-06T15:04:37.88327  wrq.ifr_name = rai0
2025-11-06T15:04:37.88328 
2025-11-06T15:04:37.88328  wrq.ifr_name = rai0
2025-11-06T15:04:37.88329 
2025-11-06T15:04:37.88329  wrq.ifr_name = rai4
2025-11-06T15:04:37.88330 
2025-11-06T15:04:37.88330  wrq.ifr_name = rai0
2025-11-06T15:04:37.88331 
2025-11-06T15:04:37.88331  wrq.ifr_name = rai0
2025-11-06T15:04:37.88332 
2025-11-06T15:04:37.88332  wrq.ifr_name = rai4
2025-11-06T15:04:37.88332 
2025-11-06T15:04:37.88333  wrq.ifr_name = rai0
2025-11-06T15:04:37.88333 
2025-11-06T15:04:37.88334  wrq.ifr_name = rai0
2025-11-06T15:04:37.88334 
2025-11-06T15:04:37.88334  wrq.ifr_name = rai4
2025-11-06T15:04:37.88335 
2025-11-06T15:04:37.88335  wrq.ifr_name = rai0
2025-11-06T15:04:37.88336 
2025-11-06T15:04:37.88336  wrq.ifr_name = rai0
2025-11-06T15:04:37.88336 
2025-11-06T15:04:37.88337  wrq.ifr_name = rai4
2025-11-06T15:04:37.88337 
2025-11-06T15:04:37.88338  wrq.ifr_name = rai0
2025-11-06T15:04:37.88338 
2025-11-06T15:04:37.88338  wrq.ifr_name = rai0
2025-11-06T15:04:37.88339 
2025-11-06T15:04:37.88339  wrq.ifr_name = rai4
2025-11-06T15:04:37.88340 
2025-11-06T15:04:37.88340  wrq.ifr_name = rai0
2025-11-06T15:04:37.88340 
2025-11-06T15:04:37.88341  wrq.ifr_name = rai0
2025-11-06T15:04:37.88341 
2025-11-06T15:04:37.88342  wrq.ifr_name = rai4
2025-11-06T15:04:37.88352 
2025-11-06T15:04:37.88352  wrq.ifr_name = rai0
2025-11-06T15:04:37.88353 
2025-11-06T15:04:37.88353  wrq.ifr_name = rai0
2025-11-06T15:04:37.88354 
2025-11-06T15:04:37.88354  wrq.ifr_name = rai4
2025-11-06T15:04:37.88354 
2025-11-06T15:04:37.88357  wrq.ifr_name = rai0
2025-11-06T15:04:37.88357 
2025-11-06T15:06:38.29287  wrq.ifr_name = 
2025-11-06T15:06:38.29288 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29289 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29290 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29290 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29291 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29292 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29292 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29293 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29294 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29294 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29295 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29296 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29296 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29297 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29297 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29298 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29299 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29301 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29302 rgw_getWanStats wan_name=eth0
2025-11-06T15:06:38.29302 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29303 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29304 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29304 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29305 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29305 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29306 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29307 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29307 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29308 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29309 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29311 port_name is not eth0 or eth1!
2025-11-06T15:06:38.29312 port_name is not eth0 or eth1!
2025-11-06T15:07:31.11354 port_name is not eth0 or eth1!timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:07:31.11357 
2025-11-06T15:07:31.11359 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:07:31.11637 1762441651: Socket error on client mosq-59mbvQdkbWtiPxoyfY, disconnecting.
2025-11-06T15:07:31.15165 1762441651: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:07:31.15176 1762441651: New client connected from 127.0.0.1 as mosq-3iBLUGeQqk5dHAe8pY (p2, c1, k60).
2025-11-06T15:07:34.11358 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:07:34.11360 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:07:38.05832 rai0
2025-11-06T15:07:38.05833 
2025-11-06T15:07:38.05833  wrq.ifr_name = rai4
2025-11-06T15:07:38.05834 
2025-11-06T15:07:38.05834  wrq.ifr_name = rai0
2025-11-06T15:07:38.05835 
2025-11-06T15:07:38.05835  wrq.ifr_name = rai0
2025-11-06T15:07:38.05836 
2025-11-06T15:07:38.05836  wrq.ifr_name = rai4
2025-11-06T15:07:38.05836 
2025-11-06T15:07:38.05837  wrq.ifr_name = rai0
2025-11-06T15:07:38.05837 
2025-11-06T15:07:38.05838  wrq.ifr_name = rai0
2025-11-06T15:07:38.05838 
2025-11-06T15:07:38.05839  wrq.ifr_name = rai4
2025-11-06T15:07:38.05839 
2025-11-06T15:07:38.05839  wrq.ifr_name = rai0
2025-11-06T15:07:38.05840 
2025-11-06T15:07:38.05840  wrq.ifr_name = rai0
2025-11-06T15:07:38.05841 
2025-11-06T15:07:38.05841  wrq.ifr_name = rai4
2025-11-06T15:07:38.05841 
2025-11-06T15:07:38.05842  wrq.ifr_name = rai0
2025-11-06T15:07:38.05842 
2025-11-06T15:07:38.05843  wrq.ifr_name = rai0
2025-11-06T15:07:38.05843 
2025-11-06T15:07:38.05844  wrq.ifr_name = rai4
2025-11-06T15:07:38.05844 
2025-11-06T15:07:38.05844  wrq.ifr_name = rai0
2025-11-06T15:07:38.05846 
2025-11-06T15:07:38.05846  wrq.ifr_name = rai0
2025-11-06T15:07:38.05847 
2025-11-06T15:07:38.05847  wrq.ifr_name = rai4
2025-11-06T15:07:38.05848 
2025-11-06T15:07:38.05848  wrq.ifr_name = rai0
2025-11-06T15:07:38.05848 
2025-11-06T15:07:38.05849  wrq.ifr_name = rai0
2025-11-06T15:07:38.05849 
2025-11-06T15:07:38.05850  wrq.ifr_name = rai4
2025-11-06T15:07:38.05850 
2025-11-06T15:07:38.05851  wrq.ifr_name = rai0
2025-11-06T15:07:38.05851 
2025-11-06T15:07:38.05851  wrq.ifr_name = rai0
2025-11-06T15:07:38.05852 
2025-11-06T15:07:38.05852  wrq.ifr_name = rai4
2025-11-06T15:07:38.05853 
2025-11-06T15:07:38.05853  wrq.ifr_name = rai0
2025-11-06T15:07:38.05853 
2025-11-06T15:07:38.05854  wrq.ifr_name = rai0
2025-11-06T15:07:38.05854 
2025-11-06T15:07:38.05855  wrq.ifr_name = rai4
2025-11-06T15:07:38.05855 
2025-11-06T15:07:38.05856  wrq.ifr_name = rai0
2025-11-06T15:07:38.05856 
2025-11-06T15:07:38.05856  wrq.ifr_name = rai0
2025-11-06T15:07:38.05862 
2025-11-06T15:07:38.05862  wrq.ifr_name = rai4
2025-11-06T15:07:38.05865 
2025-11-06T15:07:38.05865  wrq.ifr_name = rai0
2025-11-06T15:07:38.05866 
2025-11-06T15:07:38.05866  wrq.ifr_name = rai0
2025-11-06T15:07:38.05867 
2025-11-06T15:07:38.05867  wrq.ifr_name = rai4
2025-11-06T15:07:38.05867 
2025-11-06T15:07:38.05868  wrq.ifr_name = rai0
2025-11-06T15:07:38.05868 
2025-11-06T15:07:38.05869  wrq.ifr_name = rai0
2025-11-06T15:07:38.05869 
2025-11-06T15:07:38.05869  wrq.ifr_name = rai4
2025-11-06T15:07:38.05870 
2025-11-06T15:07:38.05870  wrq.ifr_name = rai0
2025-11-06T15:07:38.05871 
2025-11-06T15:07:38.05871  wrq.ifr_name = rai0
2025-11-06T15:07:38.05872 
2025-11-06T15:07:38.05872  wrq.ifr_name = rai4
2025-11-06T15:07:38.05872 
2025-11-06T15:07:38.05873  wrq.ifr_name = rai0
2025-11-06T15:07:38.05873 
2025-11-06T15:07:38.05874  wrq.ifr_name = rai0
2025-11-06T15:07:38.05874 
2025-11-06T15:07:38.05874  wrq.ifr_name = rai4
2025-11-06T15:07:38.05875 
2025-11-06T15:07:38.05875  wrq.ifr_name = rai0
2025-11-06T15:07:38.05876 
2025-11-06T15:07:38.05876  wrq.ifr_name = rai0
2025-11-06T15:07:38.05877 
2025-11-06T15:07:38.05877  wrq.ifr_name = rai4
2025-11-06T15:07:38.05878 
2025-11-06T15:07:38.05878  wrq.ifr_name = rai0
2025-11-06T15:07:38.05879 
2025-11-06T15:07:38.05879  wrq.ifr_name = rai0
2025-11-06T15:07:38.05879 
2025-11-06T15:07:38.05882  wrq.ifr_name = rai4
2025-11-06T15:07:38.05882 
2025-11-06T15:10:38.15293  wrq.ifr_name = rai0
2025-11-06T15:10:38.15294 
2025-11-06T15:10:38.15294  wrq.ifr_name = rai0
2025-11-06T15:10:38.15295 
2025-11-06T15:10:38.15295  wrq.ifr_name = rai4
2025-11-06T15:10:38.15296 
2025-11-06T15:10:38.15296  wrq.ifr_name = rai0
2025-11-06T15:10:38.15297 
2025-11-06T15:10:38.15297  wrq.ifr_name = rai0
2025-11-06T15:10:38.15297 
2025-11-06T15:10:38.15298  wrq.ifr_name = rai4
2025-11-06T15:10:38.15298 
2025-11-06T15:10:38.15299  wrq.ifr_name = rai0
2025-11-06T15:10:38.15299 
2025-11-06T15:10:38.15299  wrq.ifr_name = rai0
2025-11-06T15:10:38.15300 
2025-11-06T15:10:38.15300  wrq.ifr_name = rai4
2025-11-06T15:10:38.15301 
2025-11-06T15:10:38.15301  wrq.ifr_name = rai0
2025-11-06T15:10:38.15301 
2025-11-06T15:10:38.15302  wrq.ifr_name = rai0
2025-11-06T15:10:38.15302 
2025-11-06T15:10:38.15303  wrq.ifr_name = rai4
2025-11-06T15:10:38.15303 
2025-11-06T15:10:38.15303  wrq.ifr_name = rai0
2025-11-06T15:10:38.15304 
2025-11-06T15:10:38.15304  wrq.ifr_name = rai0
2025-11-06T15:10:38.15305 
2025-11-06T15:10:38.15306  wrq.ifr_name = rai4
2025-11-06T15:10:38.15306 
2025-11-06T15:10:38.15307  wrq.ifr_name = rai0
2025-11-06T15:10:38.15307 
2025-11-06T15:10:38.15308  wrq.ifr_name = rai0
2025-11-06T15:10:38.15308 
2025-11-06T15:10:38.15308  wrq.ifr_name = rai4
2025-11-06T15:10:38.15309 
2025-11-06T15:10:38.15309  wrq.ifr_name = rai0
2025-11-06T15:10:38.15310 
2025-11-06T15:10:38.15310  wrq.ifr_name = rai0
2025-11-06T15:10:38.15310 
2025-11-06T15:10:38.15311  wrq.ifr_name = rai4
2025-11-06T15:10:38.15311 
2025-11-06T15:10:38.15312  wrq.ifr_name = rai0
2025-11-06T15:10:38.15312 
2025-11-06T15:10:38.15312  wrq.ifr_name = rai0
2025-11-06T15:10:38.15313 
2025-11-06T15:10:38.15313  wrq.ifr_name = rai4
2025-11-06T15:10:38.15314 
2025-11-06T15:10:38.15314  wrq.ifr_name = rai0
2025-11-06T15:10:38.15314 
2025-11-06T15:10:38.15315  wrq.ifr_name = rai0
2025-11-06T15:10:38.15315 
2025-11-06T15:10:38.15316  wrq.ifr_name = rai4
2025-11-06T15:10:38.15316 
2025-11-06T15:10:38.15316  wrq.ifr_name = rai0
2025-11-06T15:10:38.15317 
2025-11-06T15:10:38.15319  wrq.ifr_name = rai0
2025-11-06T15:10:38.15320 
2025-11-06T15:10:38.15320  wrq.ifr_name = rai4
2025-11-06T15:10:38.15321 
2025-11-06T15:10:38.15321  wrq.ifr_name = rai0
2025-11-06T15:10:38.15321 
2025-11-06T15:10:38.15322  wrq.ifr_name = rai0
2025-11-06T15:10:38.15322 
2025-11-06T15:10:38.15323  wrq.ifr_name = rai4
2025-11-06T15:10:38.15323 
2025-11-06T15:10:38.15323  wrq.ifr_name = rai0
2025-11-06T15:10:38.15324 
2025-11-06T15:10:38.15324  wrq.ifr_name = rai0
2025-11-06T15:10:38.15325 
2025-11-06T15:10:38.15325  wrq.ifr_name = rai4
2025-11-06T15:10:38.15325 
2025-11-06T15:10:38.15326  wrq.ifr_name = rai0
2025-11-06T15:10:38.15326 
2025-11-06T15:10:38.15330  wrq.ifr_name = rai0
2025-11-06T15:10:38.15331 
2025-11-06T15:10:38.15331  wrq.ifr_name = rai4
2025-11-06T15:10:38.15332 
2025-11-06T15:10:38.15332  wrq.ifr_name = rai0
2025-11-06T15:10:38.15332 
2025-11-06T15:10:38.15333  wrq.ifr_name = rai0
2025-11-06T15:10:38.15333 
2025-11-06T15:10:38.15334  wrq.ifr_name = rai4
2025-11-06T15:10:38.15334 
2025-11-06T15:10:38.15335  wrq.ifr_name = rai0
2025-11-06T15:10:38.15335 
2025-11-06T15:10:38.15336  wrq.ifr_name = rai0
2025-11-06T15:10:38.15336 
2025-11-06T15:10:38.15337  wrq.ifr_name = rai4
2025-11-06T15:10:38.15337 
2025-11-06T15:10:38.15339  wrq.ifr_name = rai0
2025-11-06T15:10:38.15340 
2025-11-06T15:10:38.15340  wrq.ifr_name = rai0
2025-11-06T15:10:38.15340 
2025-11-06T15:12:31.11317  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:12:31.11318 
2025-11-06T15:12:31.11321 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:12:31.11498 1762441951: Socket error on client mosq-3iBLUGeQqk5dHAe8pY, disconnecting.
2025-11-06T15:12:31.15694 1762441951: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:12:31.15707 1762441951: New client connected from 127.0.0.1 as mosq-3R0dStYvbOD3BVDmqV (p2, c1, k60).
2025-11-06T15:12:34.11325 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:12:34.11326 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:13:22.35762 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T15:13:22.36333 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T15:13:53.15127 rai4
2025-11-06T15:13:53.15128 
2025-11-06T15:13:53.15128  wrq.ifr_name = rai0
2025-11-06T15:13:53.15128 
2025-11-06T15:13:53.15129  wrq.ifr_name = rai0
2025-11-06T15:13:53.15129 
2025-11-06T15:13:53.15130  wrq.ifr_name = rai4
2025-11-06T15:13:53.15130 
2025-11-06T15:13:53.15130  wrq.ifr_name = rai0
2025-11-06T15:13:53.15131 
2025-11-06T15:13:53.15131  wrq.ifr_name = rai0
2025-11-06T15:13:53.15132 
2025-11-06T15:13:53.15132  wrq.ifr_name = rai4
2025-11-06T15:13:53.15132 
2025-11-06T15:13:53.15133  wrq.ifr_name = rai0
2025-11-06T15:13:53.15133 
2025-11-06T15:13:53.15134  wrq.ifr_name = rai0
2025-11-06T15:13:53.15134 
2025-11-06T15:13:53.15134  wrq.ifr_name = rai4
2025-11-06T15:13:53.15135 
2025-11-06T15:13:53.15135  wrq.ifr_name = rai0
2025-11-06T15:13:53.15136 
2025-11-06T15:13:53.15136  wrq.ifr_name = rai0
2025-11-06T15:13:53.15136 
2025-11-06T15:13:53.15137  wrq.ifr_name = rai4
2025-11-06T15:13:53.15137 
2025-11-06T15:13:53.15138  wrq.ifr_name = rai0
2025-11-06T15:13:53.15138 
2025-11-06T15:13:53.15138  wrq.ifr_name = rai0
2025-11-06T15:13:53.15144 
2025-11-06T15:13:53.15145  wrq.ifr_name = rai4
2025-11-06T15:13:53.15145 
2025-11-06T15:13:53.15146  wrq.ifr_name = rai0
2025-11-06T15:13:53.15146 
2025-11-06T15:13:53.15147  wrq.ifr_name = rai0
2025-11-06T15:13:53.15147 
2025-11-06T15:13:53.15147  wrq.ifr_name = rai4
2025-11-06T15:13:53.15148 
2025-11-06T15:13:53.15148  wrq.ifr_name = rai0
2025-11-06T15:13:53.15149 
2025-11-06T15:13:53.15149  wrq.ifr_name = rai0
2025-11-06T15:13:53.15149 
2025-11-06T15:13:53.15150  wrq.ifr_name = rai4
2025-11-06T15:13:53.15150 
2025-11-06T15:13:53.15151  wrq.ifr_name = rai0
2025-11-06T15:13:53.15151 
2025-11-06T15:13:53.15151  wrq.ifr_name = rai0
2025-11-06T15:13:53.15152 
2025-11-06T15:13:53.15152  wrq.ifr_name = rai4
2025-11-06T15:13:53.15153 
2025-11-06T15:13:53.15153  wrq.ifr_name = rai0
2025-11-06T15:13:53.15154 
2025-11-06T15:13:53.15154  wrq.ifr_name = rai0
2025-11-06T15:13:53.15154 
2025-11-06T15:13:53.15155  wrq.ifr_name = rai4
2025-11-06T15:13:53.15155 
2025-11-06T15:13:53.15156  wrq.ifr_name = rai0
2025-11-06T15:13:53.15158 
2025-11-06T15:13:53.15159  wrq.ifr_name = rai0
2025-11-06T15:13:53.15159 
2025-11-06T15:13:53.15160  wrq.ifr_name = rai4
2025-11-06T15:13:53.15160 
2025-11-06T15:13:53.15160  wrq.ifr_name = rai0
2025-11-06T15:13:53.15161 
2025-11-06T15:13:53.15161  wrq.ifr_name = rai0
2025-11-06T15:13:53.15162 
2025-11-06T15:13:53.15162  wrq.ifr_name = rai4
2025-11-06T15:13:53.15162 
2025-11-06T15:13:53.15163  wrq.ifr_name = rai0
2025-11-06T15:13:53.15163 
2025-11-06T15:13:53.15164  wrq.ifr_name = rai0
2025-11-06T15:13:53.15164 
2025-11-06T15:13:53.15164  wrq.ifr_name = rai4
2025-11-06T15:13:53.15165 
2025-11-06T15:13:53.15165  wrq.ifr_name = rai0
2025-11-06T15:13:53.15166 
2025-11-06T15:13:53.15166  wrq.ifr_name = rai0
2025-11-06T15:13:53.15166 
2025-11-06T15:13:53.15167  wrq.ifr_name = rai4
2025-11-06T15:13:53.15167 
2025-11-06T15:13:53.15168  wrq.ifr_name = rai0
2025-11-06T15:13:53.15168 
2025-11-06T15:13:53.15168  wrq.ifr_name = rai0
2025-11-06T15:13:53.15169 
2025-11-06T15:13:53.15169  wrq.ifr_name = rai4
2025-11-06T15:13:53.15170 
2025-11-06T15:13:53.15170  wrq.ifr_name = rai0
2025-11-06T15:13:53.15171 
2025-11-06T15:13:53.15171  wrq.ifr_name = rai0
2025-11-06T15:13:53.15172 
2025-11-06T15:13:53.15172  wrq.ifr_name = rai4
2025-11-06T15:13:53.15172 
2025-11-06T15:13:53.15174  wrq.ifr_name = rai0
2025-11-06T15:13:53.15175 
2025-11-06T15:17:08.06484  wrq.ifr_name = rai0
2025-11-06T15:17:08.06485 
2025-11-06T15:17:08.06486  wrq.ifr_name = rai4
2025-11-06T15:17:08.06486 
2025-11-06T15:17:08.06486  wrq.ifr_name = rai0
2025-11-06T15:17:08.06487 
2025-11-06T15:17:08.06487  wrq.ifr_name = rai0
2025-11-06T15:17:08.06488 
2025-11-06T15:17:08.06488  wrq.ifr_name = rai4
2025-11-06T15:17:08.06489 
2025-11-06T15:17:08.06489  wrq.ifr_name = rai0
2025-11-06T15:17:08.06489 
2025-11-06T15:17:08.06497  wrq.ifr_name = rai0
2025-11-06T15:17:08.06497 
2025-11-06T15:17:08.06498  wrq.ifr_name = rai4
2025-11-06T15:17:08.06498 
2025-11-06T15:17:08.06499  wrq.ifr_name = rai0
2025-11-06T15:17:08.06499 
2025-11-06T15:17:08.06499  wrq.ifr_name = rai0
2025-11-06T15:17:08.06500 
2025-11-06T15:17:08.06500  wrq.ifr_name = rai4
2025-11-06T15:17:08.06501 
2025-11-06T15:17:08.06501  wrq.ifr_name = rai0
2025-11-06T15:17:08.06502 
2025-11-06T15:17:08.06502  wrq.ifr_name = rai0
2025-11-06T15:17:08.06502 
2025-11-06T15:17:08.06503  wrq.ifr_name = rai4
2025-11-06T15:17:08.06503 
2025-11-06T15:17:08.06505  wrq.ifr_name = rai0
2025-11-06T15:17:08.06505 
2025-11-06T15:17:08.06506  wrq.ifr_name = rai0
2025-11-06T15:17:08.06506 
2025-11-06T15:17:08.06507  wrq.ifr_name = rai4
2025-11-06T15:17:08.06507 
2025-11-06T15:17:08.06507  wrq.ifr_name = rai0
2025-11-06T15:17:08.06508 
2025-11-06T15:17:08.06508  wrq.ifr_name = rai0
2025-11-06T15:17:08.06509 
2025-11-06T15:17:08.06509  wrq.ifr_name = rai4
2025-11-06T15:17:08.06509 
2025-11-06T15:17:08.06510  wrq.ifr_name = rai0
2025-11-06T15:17:08.06510 
2025-11-06T15:17:08.06511  wrq.ifr_name = rai0
2025-11-06T15:17:08.06511 
2025-11-06T15:17:08.06512  wrq.ifr_name = rai4
2025-11-06T15:17:08.06512 
2025-11-06T15:17:08.06512  wrq.ifr_name = rai0
2025-11-06T15:17:08.06513 
2025-11-06T15:17:08.06513  wrq.ifr_name = rai0
2025-11-06T15:17:08.06514 
2025-11-06T15:17:08.06514  wrq.ifr_name = rai4
2025-11-06T15:17:08.06514 
2025-11-06T15:17:08.06515  wrq.ifr_name = rai0
2025-11-06T15:17:08.06515 
2025-11-06T15:17:08.06516  wrq.ifr_name = rai0
2025-11-06T15:17:08.06516 
2025-11-06T15:17:08.06517  wrq.ifr_name = rai4
2025-11-06T15:17:08.06517 
2025-11-06T15:17:08.06518  wrq.ifr_name = rai0
2025-11-06T15:17:08.06518 
2025-11-06T15:17:08.06519  wrq.ifr_name = rai0
2025-11-06T15:17:08.06519 
2025-11-06T15:17:08.06519  wrq.ifr_name = rai4
2025-11-06T15:17:08.06520 
2025-11-06T15:17:08.06520  wrq.ifr_name = rai0
2025-11-06T15:17:08.06521 
2025-11-06T15:17:08.06521  wrq.ifr_name = rai0
2025-11-06T15:17:08.06521 
2025-11-06T15:17:08.06522  wrq.ifr_name = rai4
2025-11-06T15:17:08.06522 
2025-11-06T15:17:08.06523  wrq.ifr_name = rai0
2025-11-06T15:17:08.06523 
2025-11-06T15:17:08.06524  wrq.ifr_name = rai0
2025-11-06T15:17:08.06524 
2025-11-06T15:17:08.06524  wrq.ifr_name = rai4
2025-11-06T15:17:08.06525 
2025-11-06T15:17:08.06525  wrq.ifr_name = rai0
2025-11-06T15:17:08.06526 
2025-11-06T15:17:08.06526  wrq.ifr_name = rai0
2025-11-06T15:17:08.06526 
2025-11-06T15:17:08.06527  wrq.ifr_name = rai4
2025-11-06T15:17:08.06527 
2025-11-06T15:17:08.06528  wrq.ifr_name = rai0
2025-11-06T15:17:08.06528 
2025-11-06T15:17:08.06531  wrq.ifr_name = rai0
2025-11-06T15:17:08.06531 
2025-11-06T15:17:08.06532  wrq.ifr_name = rai4
2025-11-06T15:17:08.06532 
2025-11-06T15:17:08.06532  wrq.ifr_name = rai0
2025-11-06T15:17:08.06533 
2025-11-06T15:17:08.06535  wrq.ifr_name = rai0
2025-11-06T15:17:08.06535 
2025-11-06T15:17:08.06536  wrq.ifr_name = rai4
2025-11-06T15:17:08.06536 
2025-11-06T15:17:31.11362  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:17:31.11366 
2025-11-06T15:17:31.11368 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:17:31.11683 1762442251: Socket error on client mosq-3R0dStYvbOD3BVDmqV, disconnecting.
2025-11-06T15:17:31.15442 1762442251: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:17:31.15453 1762442251: New client connected from 127.0.0.1 as mosq-inzxJQhDF6A9Em8NJK (p2, c1, k60).
2025-11-06T15:17:34.11393 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:17:34.11397 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:20:08.16846 rai0
2025-11-06T15:20:08.16847 
2025-11-06T15:20:08.16847  wrq.ifr_name = rai0
2025-11-06T15:20:08.16848 
2025-11-06T15:20:08.16848  wrq.ifr_name = rai4
2025-11-06T15:20:08.16849 
2025-11-06T15:20:08.16853  wrq.ifr_name = rai0
2025-11-06T15:20:08.16854 
2025-11-06T15:20:08.16854  wrq.ifr_name = rai0
2025-11-06T15:20:08.16854 
2025-11-06T15:20:08.16855  wrq.ifr_name = rai4
2025-11-06T15:20:08.16855 
2025-11-06T15:20:08.16856  wrq.ifr_name = rai0
2025-11-06T15:20:08.16856 
2025-11-06T15:20:08.16857  wrq.ifr_name = rai0
2025-11-06T15:20:08.16857 
2025-11-06T15:20:08.16857  wrq.ifr_name = rai4
2025-11-06T15:20:08.16858 
2025-11-06T15:20:08.16858  wrq.ifr_name = rai0
2025-11-06T15:20:08.16859 
2025-11-06T15:20:08.16859  wrq.ifr_name = rai0
2025-11-06T15:20:08.16859 
2025-11-06T15:20:08.16860  wrq.ifr_name = rai4
2025-11-06T15:20:08.16860 
2025-11-06T15:20:08.16861  wrq.ifr_name = rai0
2025-11-06T15:20:08.16861 
2025-11-06T15:20:08.16861  wrq.ifr_name = rai0
2025-11-06T15:20:08.16862 
2025-11-06T15:20:08.16862  wrq.ifr_name = rai4
2025-11-06T15:20:08.16864 
2025-11-06T15:20:08.16864  wrq.ifr_name = rai0
2025-11-06T15:20:08.16865 
2025-11-06T15:20:08.16865  wrq.ifr_name = rai0
2025-11-06T15:20:08.16865 
2025-11-06T15:20:08.16866  wrq.ifr_name = rai4
2025-11-06T15:20:08.16866 
2025-11-06T15:20:08.16867  wrq.ifr_name = rai0
2025-11-06T15:20:08.16867 
2025-11-06T15:20:08.16867  wrq.ifr_name = rai0
2025-11-06T15:20:08.16868 
2025-11-06T15:20:08.16868  wrq.ifr_name = rai4
2025-11-06T15:20:08.16869 
2025-11-06T15:20:08.16869  wrq.ifr_name = rai0
2025-11-06T15:20:08.16870 
2025-11-06T15:20:08.16870  wrq.ifr_name = rai0
2025-11-06T15:20:08.16870 
2025-11-06T15:20:08.16871  wrq.ifr_name = rai4
2025-11-06T15:20:08.16871 
2025-11-06T15:20:08.16872  wrq.ifr_name = rai0
2025-11-06T15:20:08.16872 
2025-11-06T15:20:08.16872  wrq.ifr_name = rai0
2025-11-06T15:20:08.16873 
2025-11-06T15:20:08.16873  wrq.ifr_name = rai4
2025-11-06T15:20:08.16874 
2025-11-06T15:20:08.16874  wrq.ifr_name = rai0
2025-11-06T15:20:08.16874 
2025-11-06T15:20:08.16875  wrq.ifr_name = rai0
2025-11-06T15:20:08.16877 
2025-11-06T15:20:08.16878  wrq.ifr_name = rai4
2025-11-06T15:20:08.16878 
2025-11-06T15:20:08.16879  wrq.ifr_name = rai0
2025-11-06T15:20:08.16879 
2025-11-06T15:20:08.16879  wrq.ifr_name = rai0
2025-11-06T15:20:08.16880 
2025-11-06T15:20:08.16880  wrq.ifr_name = rai4
2025-11-06T15:20:08.16881 
2025-11-06T15:20:08.16881  wrq.ifr_name = rai0
2025-11-06T15:20:08.16882 
2025-11-06T15:20:08.16882  wrq.ifr_name = rai0
2025-11-06T15:20:08.16882 
2025-11-06T15:20:08.16883  wrq.ifr_name = rai4
2025-11-06T15:20:08.16883 
2025-11-06T15:20:08.16884  wrq.ifr_name = rai0
2025-11-06T15:20:08.16884 
2025-11-06T15:20:08.16884  wrq.ifr_name = rai0
2025-11-06T15:20:08.16885 
2025-11-06T15:20:08.16885  wrq.ifr_name = rai4
2025-11-06T15:20:08.16886 
2025-11-06T15:20:08.16886  wrq.ifr_name = rai0
2025-11-06T15:20:08.16886 
2025-11-06T15:20:08.16887  wrq.ifr_name = rai0
2025-11-06T15:20:08.16887 
2025-11-06T15:20:08.16888  wrq.ifr_name = rai4
2025-11-06T15:20:08.16888 
2025-11-06T15:20:08.16888  wrq.ifr_name = rai0
2025-11-06T15:20:08.16889 
2025-11-06T15:20:08.16890  wrq.ifr_name = rai0
2025-11-06T15:20:08.16890 
2025-11-06T15:20:08.16891  wrq.ifr_name = rai4
2025-11-06T15:20:08.16891 
2025-11-06T15:20:08.16891  wrq.ifr_name = rai0
2025-11-06T15:20:08.16892 
2025-11-06T15:20:08.16894  wrq.ifr_name = rai0
2025-11-06T15:20:08.16894 
2025-11-06T15:22:31.11355  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:22:31.11358 
2025-11-06T15:22:31.11391 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:22:31.11720 1762442551: Socket error on client mosq-inzxJQhDF6A9Em8NJK, disconnecting.
2025-11-06T15:22:31.15436 1762442551: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:22:31.15456 1762442551: New client connected from 127.0.0.1 as mosq-WnoxveWA636aEJZUr9 (p2, c1, k60).
2025-11-06T15:22:34.11420 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:22:34.11423 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:22:39.82111 
2025-11-06T15:22:39.82112 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82113 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82113 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82114 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82114 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82114 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82115 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82115 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82116 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82116 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82117 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82117 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82117 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82118 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82118 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82119 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82119 rgw_getWanStats wan_name=eth0
2025-11-06T15:22:39.82120 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82121 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82122 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82122 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82123 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82123 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82123 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82124 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82124 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82125 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82125 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82125 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82126 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82126 port_name is not eth0 or eth1!
2025-11-06T15:22:39.82128 port_name is not eth0 or eth1!
2025-11-06T15:22:52.37904 port_name is not eth0 or eth1!/bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T15:22:52.38522 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T15:23:23.17573 rai4
2025-11-06T15:23:23.17574 
2025-11-06T15:23:23.17574  wrq.ifr_name = rai0
2025-11-06T15:23:23.17575 
2025-11-06T15:23:23.17575  wrq.ifr_name = rai0
2025-11-06T15:23:23.17576 
2025-11-06T15:23:23.17576  wrq.ifr_name = rai4
2025-11-06T15:23:23.17576 
2025-11-06T15:23:23.17577  wrq.ifr_name = rai0
2025-11-06T15:23:23.17577 
2025-11-06T15:23:23.17578  wrq.ifr_name = rai0
2025-11-06T15:23:23.17578 
2025-11-06T15:23:23.17578  wrq.ifr_name = rai4
2025-11-06T15:23:23.17579 
2025-11-06T15:23:23.17579  wrq.ifr_name = rai0
2025-11-06T15:23:23.17580 
2025-11-06T15:23:23.17580  wrq.ifr_name = rai0
2025-11-06T15:23:23.17580 
2025-11-06T15:23:23.17581  wrq.ifr_name = rai4
2025-11-06T15:23:23.17581 
2025-11-06T15:23:23.17582  wrq.ifr_name = rai0
2025-11-06T15:23:23.17582 
2025-11-06T15:23:23.17582  wrq.ifr_name = rai0
2025-11-06T15:23:23.17583 
2025-11-06T15:23:23.17583  wrq.ifr_name = rai4
2025-11-06T15:23:23.17584 
2025-11-06T15:23:23.17584  wrq.ifr_name = rai0
2025-11-06T15:23:23.17584 
2025-11-06T15:23:23.17585  wrq.ifr_name = rai0
2025-11-06T15:23:23.17586 
2025-11-06T15:23:23.17587  wrq.ifr_name = rai4
2025-11-06T15:23:23.17587 
2025-11-06T15:23:23.17588  wrq.ifr_name = rai0
2025-11-06T15:23:23.17588 
2025-11-06T15:23:23.17588  wrq.ifr_name = rai0
2025-11-06T15:23:23.17589 
2025-11-06T15:23:23.17589  wrq.ifr_name = rai4
2025-11-06T15:23:23.17590 
2025-11-06T15:23:23.17590  wrq.ifr_name = rai0
2025-11-06T15:23:23.17591 
2025-11-06T15:23:23.17591  wrq.ifr_name = rai0
2025-11-06T15:23:23.17591 
2025-11-06T15:23:23.17592  wrq.ifr_name = rai4
2025-11-06T15:23:23.17592 
2025-11-06T15:23:23.17592  wrq.ifr_name = rai0
2025-11-06T15:23:23.17593 
2025-11-06T15:23:23.17593  wrq.ifr_name = rai0
2025-11-06T15:23:23.17594 
2025-11-06T15:23:23.17594  wrq.ifr_name = rai4
2025-11-06T15:23:23.17595 
2025-11-06T15:23:23.17595  wrq.ifr_name = rai0
2025-11-06T15:23:23.17595 
2025-11-06T15:23:23.17596  wrq.ifr_name = rai0
2025-11-06T15:23:23.17596 
2025-11-06T15:23:23.17596  wrq.ifr_name = rai4
2025-11-06T15:23:23.17597 
2025-11-06T15:23:23.17597  wrq.ifr_name = rai0
2025-11-06T15:23:23.17598 
2025-11-06T15:23:23.17598  wrq.ifr_name = rai0
2025-11-06T15:23:23.17599 
2025-11-06T15:23:23.17599  wrq.ifr_name = rai4
2025-11-06T15:23:23.17600 
2025-11-06T15:23:23.17600  wrq.ifr_name = rai0
2025-11-06T15:23:23.17600 
2025-11-06T15:23:23.17601  wrq.ifr_name = rai0
2025-11-06T15:23:23.17601 
2025-11-06T15:23:23.17602  wrq.ifr_name = rai4
2025-11-06T15:23:23.17602 
2025-11-06T15:23:23.17602  wrq.ifr_name = rai0
2025-11-06T15:23:23.17603 
2025-11-06T15:23:23.17603  wrq.ifr_name = rai0
2025-11-06T15:23:23.17604 
2025-11-06T15:23:23.17604  wrq.ifr_name = rai4
2025-11-06T15:23:23.17604 
2025-11-06T15:23:23.17605  wrq.ifr_name = rai0
2025-11-06T15:23:23.17605 
2025-11-06T15:23:23.17608  wrq.ifr_name = rai0
2025-11-06T15:23:23.17608 
2025-11-06T15:23:23.17609  wrq.ifr_name = rai4
2025-11-06T15:23:23.17609 
2025-11-06T15:23:23.17610  wrq.ifr_name = rai0
2025-11-06T15:23:23.17610 
2025-11-06T15:23:23.17610  wrq.ifr_name = rai0
2025-11-06T15:23:23.17611 
2025-11-06T15:23:23.17611  wrq.ifr_name = rai4
2025-11-06T15:23:23.17612 
2025-11-06T15:23:23.17613  wrq.ifr_name = rai0
2025-11-06T15:23:23.17613 
2025-11-06T15:23:23.17614  wrq.ifr_name = rai0
2025-11-06T15:23:23.17614 
2025-11-06T15:23:23.17614  wrq.ifr_name = rai4
2025-11-06T15:23:23.17615 
2025-11-06T15:23:23.17617  wrq.ifr_name = rai0
2025-11-06T15:23:23.17617 
2025-11-06T15:26:37.80992  wrq.ifr_name = rai0
2025-11-06T15:26:37.80993 
2025-11-06T15:26:37.80993  wrq.ifr_name = rai4
2025-11-06T15:26:37.80994 
2025-11-06T15:26:37.80994  wrq.ifr_name = rai0
2025-11-06T15:26:37.80995 
2025-11-06T15:26:37.80995  wrq.ifr_name = rai0
2025-11-06T15:26:37.80995 
2025-11-06T15:26:37.80996  wrq.ifr_name = rai4
2025-11-06T15:26:37.80996 
2025-11-06T15:26:37.80997  wrq.ifr_name = rai0
2025-11-06T15:26:37.80997 
2025-11-06T15:26:37.80998  wrq.ifr_name = rai0
2025-11-06T15:26:37.80998 
2025-11-06T15:26:37.80998  wrq.ifr_name = rai4
2025-11-06T15:26:37.80999 
2025-11-06T15:26:37.80999  wrq.ifr_name = rai0
2025-11-06T15:26:37.81000 
2025-11-06T15:26:37.81000  wrq.ifr_name = rai0
2025-11-06T15:26:37.81001 
2025-11-06T15:26:37.81001  wrq.ifr_name = rai4
2025-11-06T15:26:37.81002 
2025-11-06T15:26:37.81002  wrq.ifr_name = rai0
2025-11-06T15:26:37.81002 
2025-11-06T15:26:37.81003  wrq.ifr_name = rai0
2025-11-06T15:26:37.81003 
2025-11-06T15:26:37.81004  wrq.ifr_name = rai4
2025-11-06T15:26:37.81004 
2025-11-06T15:26:37.81007  wrq.ifr_name = rai0
2025-11-06T15:26:37.81008 
2025-11-06T15:26:37.81008  wrq.ifr_name = rai0
2025-11-06T15:26:37.81009 
2025-11-06T15:26:37.81009  wrq.ifr_name = rai4
2025-11-06T15:26:37.81010 
2025-11-06T15:26:37.81010  wrq.ifr_name = rai0
2025-11-06T15:26:37.81011 
2025-11-06T15:26:37.81011  wrq.ifr_name = rai0
2025-11-06T15:26:37.81011 
2025-11-06T15:26:37.81012  wrq.ifr_name = rai4
2025-11-06T15:26:37.81012 
2025-11-06T15:26:37.81013  wrq.ifr_name = rai0
2025-11-06T15:26:37.81013 
2025-11-06T15:26:37.81014  wrq.ifr_name = rai0
2025-11-06T15:26:37.81014 
2025-11-06T15:26:37.81015  wrq.ifr_name = rai4
2025-11-06T15:26:37.81015 
2025-11-06T15:26:37.81015  wrq.ifr_name = rai0
2025-11-06T15:26:37.81016 
2025-11-06T15:26:37.81016  wrq.ifr_name = rai0
2025-11-06T15:26:37.81017 
2025-11-06T15:26:37.81017  wrq.ifr_name = rai4
2025-11-06T15:26:37.81018 
2025-11-06T15:26:37.81018  wrq.ifr_name = rai0
2025-11-06T15:26:37.81018 
2025-11-06T15:26:37.81019  wrq.ifr_name = rai0
2025-11-06T15:26:37.81019 
2025-11-06T15:26:37.81020  wrq.ifr_name = rai4
2025-11-06T15:26:37.81021 
2025-11-06T15:26:37.81021  wrq.ifr_name = rai0
2025-11-06T15:26:37.81022 
2025-11-06T15:26:37.81022  wrq.ifr_name = rai0
2025-11-06T15:26:37.81022 
2025-11-06T15:26:37.81023  wrq.ifr_name = rai4
2025-11-06T15:26:37.81023 
2025-11-06T15:26:37.81024  wrq.ifr_name = rai0
2025-11-06T15:26:37.81024 
2025-11-06T15:26:37.81025  wrq.ifr_name = rai0
2025-11-06T15:26:37.81025 
2025-11-06T15:26:37.81025  wrq.ifr_name = rai4
2025-11-06T15:26:37.81026 
2025-11-06T15:26:37.81026  wrq.ifr_name = rai0
2025-11-06T15:26:37.81027 
2025-11-06T15:26:37.81027  wrq.ifr_name = rai0
2025-11-06T15:26:37.81028 
2025-11-06T15:26:37.81028  wrq.ifr_name = rai4
2025-11-06T15:26:37.81028 
2025-11-06T15:26:37.81029  wrq.ifr_name = rai0
2025-11-06T15:26:37.81029 
2025-11-06T15:26:37.81030  wrq.ifr_name = rai0
2025-11-06T15:26:37.81030 
2025-11-06T15:26:37.81031  wrq.ifr_name = rai4
2025-11-06T15:26:37.81031 
2025-11-06T15:26:37.81031  wrq.ifr_name = rai0
2025-11-06T15:26:37.81032 
2025-11-06T15:26:37.81033  wrq.ifr_name = rai0
2025-11-06T15:26:37.81033 
2025-11-06T15:26:37.81034  wrq.ifr_name = rai4
2025-11-06T15:26:37.81034 
2025-11-06T15:26:37.81034  wrq.ifr_name = rai0
2025-11-06T15:26:37.81035 
2025-11-06T15:26:37.81037  wrq.ifr_name = rai0
2025-11-06T15:26:37.81037 
2025-11-06T15:26:37.81038  wrq.ifr_name = rai4
2025-11-06T15:26:37.81038 
2025-11-06T15:27:31.11324  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:27:31.11325 
2025-11-06T15:27:31.11333 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:27:31.11744 1762442851: Socket error on client mosq-WnoxveWA636aEJZUr9, disconnecting.
2025-11-06T15:27:31.14921 1762442851: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:27:31.14941 1762442851: New client connected from 127.0.0.1 as mosq-2BscBhzCWudmRYscec (p2, c1, k60).
2025-11-06T15:27:34.11373 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:27:34.11376 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:29:37.91073 rai0
2025-11-06T15:29:37.91074 
2025-11-06T15:29:37.91074  wrq.ifr_name = rai0
2025-11-06T15:29:37.91075 
2025-11-06T15:29:37.91075  wrq.ifr_name = rai4
2025-11-06T15:29:37.91075 
2025-11-06T15:29:37.91076  wrq.ifr_name = rai0
2025-11-06T15:29:37.91076 
2025-11-06T15:29:37.91077  wrq.ifr_name = rai0
2025-11-06T15:29:37.91077 
2025-11-06T15:29:37.91077  wrq.ifr_name = rai4
2025-11-06T15:29:37.91078 
2025-11-06T15:29:37.91078  wrq.ifr_name = rai0
2025-11-06T15:29:37.91079 
2025-11-06T15:29:37.91079  wrq.ifr_name = rai0
2025-11-06T15:29:37.91079 
2025-11-06T15:29:37.91080  wrq.ifr_name = rai4
2025-11-06T15:29:37.91080 
2025-11-06T15:29:37.91081  wrq.ifr_name = rai0
2025-11-06T15:29:37.91081 
2025-11-06T15:29:37.91081  wrq.ifr_name = rai0
2025-11-06T15:29:37.91082 
2025-11-06T15:29:37.91082  wrq.ifr_name = rai4
2025-11-06T15:29:37.91083 
2025-11-06T15:29:37.91083  wrq.ifr_name = rai0
2025-11-06T15:29:37.91083 
2025-11-06T15:29:37.91084  wrq.ifr_name = rai0
2025-11-06T15:29:37.91084 
2025-11-06T15:29:37.91085  wrq.ifr_name = rai4
2025-11-06T15:29:37.91088 
2025-11-06T15:29:37.91088  wrq.ifr_name = rai0
2025-11-06T15:29:37.91088 
2025-11-06T15:29:37.91089  wrq.ifr_name = rai0
2025-11-06T15:29:37.91089 
2025-11-06T15:29:37.91090  wrq.ifr_name = rai4
2025-11-06T15:29:37.91090 
2025-11-06T15:29:37.91090  wrq.ifr_name = rai0
2025-11-06T15:29:37.91091 
2025-11-06T15:29:37.91091  wrq.ifr_name = rai0
2025-11-06T15:29:37.91092 
2025-11-06T15:29:37.91092  wrq.ifr_name = rai4
2025-11-06T15:29:37.91092 
2025-11-06T15:29:37.91093  wrq.ifr_name = rai0
2025-11-06T15:29:37.91093 
2025-11-06T15:29:37.91094  wrq.ifr_name = rai0
2025-11-06T15:29:37.91094 
2025-11-06T15:29:37.91094  wrq.ifr_name = rai4
2025-11-06T15:29:37.91095 
2025-11-06T15:29:37.91095  wrq.ifr_name = rai0
2025-11-06T15:29:37.91096 
2025-11-06T15:29:37.91096  wrq.ifr_name = rai0
2025-11-06T15:29:37.91096 
2025-11-06T15:29:37.91097  wrq.ifr_name = rai4
2025-11-06T15:29:37.91097 
2025-11-06T15:29:37.91098  wrq.ifr_name = rai0
2025-11-06T15:29:37.91098 
2025-11-06T15:29:37.91098  wrq.ifr_name = rai0
2025-11-06T15:29:37.91099 
2025-11-06T15:29:37.91100  wrq.ifr_name = rai4
2025-11-06T15:29:37.91100 
2025-11-06T15:29:37.91101  wrq.ifr_name = rai0
2025-11-06T15:29:37.91101 
2025-11-06T15:29:37.91101  wrq.ifr_name = rai0
2025-11-06T15:29:37.91102 
2025-11-06T15:29:37.91102  wrq.ifr_name = rai4
2025-11-06T15:29:37.91103 
2025-11-06T15:29:37.91103  wrq.ifr_name = rai0
2025-11-06T15:29:37.91103 
2025-11-06T15:29:37.91104  wrq.ifr_name = rai0
2025-11-06T15:29:37.91104 
2025-11-06T15:29:37.91105  wrq.ifr_name = rai4
2025-11-06T15:29:37.91105 
2025-11-06T15:29:37.91105  wrq.ifr_name = rai0
2025-11-06T15:29:37.91106 
2025-11-06T15:29:37.91106  wrq.ifr_name = rai0
2025-11-06T15:29:37.91107 
2025-11-06T15:29:37.91107  wrq.ifr_name = rai4
2025-11-06T15:29:37.91107 
2025-11-06T15:29:37.91108  wrq.ifr_name = rai0
2025-11-06T15:29:37.91108 
2025-11-06T15:29:37.91109  wrq.ifr_name = rai0
2025-11-06T15:29:37.91109 
2025-11-06T15:29:37.91109  wrq.ifr_name = rai4
2025-11-06T15:29:37.91110 
2025-11-06T15:29:37.91110  wrq.ifr_name = rai0
2025-11-06T15:29:37.91111 
2025-11-06T15:29:37.91111  wrq.ifr_name = rai0
2025-11-06T15:29:37.91112 
2025-11-06T15:29:37.91112  wrq.ifr_name = rai4
2025-11-06T15:29:37.91112 
2025-11-06T15:29:37.91113  wrq.ifr_name = rai0
2025-11-06T15:29:37.91113 
2025-11-06T15:29:37.91115  wrq.ifr_name = rai0
2025-11-06T15:29:37.91116 
2025-11-06T15:32:22.39885  wrq.ifr_name = /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T15:32:22.40546 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T15:32:31.11353 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:32:31.11356 
2025-11-06T15:32:31.11365 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:32:31.11686 1762443151: Socket error on client mosq-2BscBhzCWudmRYscec, disconnecting.
2025-11-06T15:32:31.15772 1762443151: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:32:31.15777 1762443151: New client connected from 127.0.0.1 as mosq-qRvq7DrfaaBCWWrb2B (p2, c1, k60).
2025-11-06T15:32:34.11372 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:32:34.11376 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:32:38.19183 rai4
2025-11-06T15:32:38.19183 
2025-11-06T15:32:38.19184  wrq.ifr_name = rai0
2025-11-06T15:32:38.19184 
2025-11-06T15:32:38.19185  wrq.ifr_name = rai0
2025-11-06T15:32:38.19185 
2025-11-06T15:32:38.19186  wrq.ifr_name = rai4
2025-11-06T15:32:38.19186 
2025-11-06T15:32:38.19186  wrq.ifr_name = rai0
2025-11-06T15:32:38.19187 
2025-11-06T15:32:38.19187  wrq.ifr_name = rai0
2025-11-06T15:32:38.19188 
2025-11-06T15:32:38.19188  wrq.ifr_name = rai4
2025-11-06T15:32:38.19188 
2025-11-06T15:32:38.19189  wrq.ifr_name = rai0
2025-11-06T15:32:38.19189 
2025-11-06T15:32:38.19190  wrq.ifr_name = rai0
2025-11-06T15:32:38.19190 
2025-11-06T15:32:38.19190  wrq.ifr_name = rai4
2025-11-06T15:32:38.19191 
2025-11-06T15:32:38.19191  wrq.ifr_name = rai0
2025-11-06T15:32:38.19192 
2025-11-06T15:32:38.19192  wrq.ifr_name = rai0
2025-11-06T15:32:38.19192 
2025-11-06T15:32:38.19193  wrq.ifr_name = rai4
2025-11-06T15:32:38.19193 
2025-11-06T15:32:38.19194  wrq.ifr_name = rai0
2025-11-06T15:32:38.19194 
2025-11-06T15:32:38.19194  wrq.ifr_name = rai0
2025-11-06T15:32:38.19198 
2025-11-06T15:32:38.19198  wrq.ifr_name = rai4
2025-11-06T15:32:38.19199 
2025-11-06T15:32:38.19199  wrq.ifr_name = rai0
2025-11-06T15:32:38.19199 
2025-11-06T15:32:38.19200  wrq.ifr_name = rai0
2025-11-06T15:32:38.19200 
2025-11-06T15:32:38.19201  wrq.ifr_name = rai4
2025-11-06T15:32:38.19201 
2025-11-06T15:32:38.19201  wrq.ifr_name = rai0
2025-11-06T15:32:38.19202 
2025-11-06T15:32:38.19202  wrq.ifr_name = rai0
2025-11-06T15:32:38.19203 
2025-11-06T15:32:38.19203  wrq.ifr_name = rai4
2025-11-06T15:32:38.19203 
2025-11-06T15:32:38.19204  wrq.ifr_name = rai0
2025-11-06T15:32:38.19204 
2025-11-06T15:32:38.19205  wrq.ifr_name = rai0
2025-11-06T15:32:38.19205 
2025-11-06T15:32:38.19205  wrq.ifr_name = rai4
2025-11-06T15:32:38.19206 
2025-11-06T15:32:38.19206  wrq.ifr_name = rai0
2025-11-06T15:32:38.19207 
2025-11-06T15:32:38.19207  wrq.ifr_name = rai0
2025-11-06T15:32:38.19207 
2025-11-06T15:32:38.19208  wrq.ifr_name = rai4
2025-11-06T15:32:38.19208 
2025-11-06T15:32:38.19209  wrq.ifr_name = rai0
2025-11-06T15:32:38.19209 
2025-11-06T15:32:38.19210  wrq.ifr_name = rai0
2025-11-06T15:32:38.19210 
2025-11-06T15:32:38.19211  wrq.ifr_name = rai4
2025-11-06T15:32:38.19211 
2025-11-06T15:32:38.19211  wrq.ifr_name = rai0
2025-11-06T15:32:38.19212 
2025-11-06T15:32:38.19212  wrq.ifr_name = rai0
2025-11-06T15:32:38.19213 
2025-11-06T15:32:38.19213  wrq.ifr_name = rai4
2025-11-06T15:32:38.19213 
2025-11-06T15:32:38.19214  wrq.ifr_name = rai0
2025-11-06T15:32:38.19214 
2025-11-06T15:32:38.19215  wrq.ifr_name = rai0
2025-11-06T15:32:38.19215 
2025-11-06T15:32:38.19215  wrq.ifr_name = rai4
2025-11-06T15:32:38.19216 
2025-11-06T15:32:38.19216  wrq.ifr_name = rai0
2025-11-06T15:32:38.19217 
2025-11-06T15:32:38.19217  wrq.ifr_name = rai0
2025-11-06T15:32:38.19217 
2025-11-06T15:32:38.19218  wrq.ifr_name = rai4
2025-11-06T15:32:38.19218 
2025-11-06T15:32:38.19219  wrq.ifr_name = rai0
2025-11-06T15:32:38.19219 
2025-11-06T15:32:38.19219  wrq.ifr_name = rai0
2025-11-06T15:32:38.19220 
2025-11-06T15:32:38.19220  wrq.ifr_name = rai4
2025-11-06T15:32:38.19221 
2025-11-06T15:32:38.19221  wrq.ifr_name = rai0
2025-11-06T15:32:38.19222 
2025-11-06T15:32:38.19222  wrq.ifr_name = rai0
2025-11-06T15:32:38.19222 
2025-11-06T15:32:38.19223  wrq.ifr_name = rai4
2025-11-06T15:32:38.19223 
2025-11-06T15:32:38.19225  wrq.ifr_name = rai0
2025-11-06T15:32:38.19226 
2025-11-06T15:35:53.11721  wrq.ifr_name = rai0
2025-11-06T15:35:53.11722 
2025-11-06T15:35:53.11722  wrq.ifr_name = rai4
2025-11-06T15:35:53.11723 
2025-11-06T15:35:53.11723  wrq.ifr_name = rai0
2025-11-06T15:35:53.11723 
2025-11-06T15:35:53.11724  wrq.ifr_name = rai0
2025-11-06T15:35:53.11724 
2025-11-06T15:35:53.11725  wrq.ifr_name = rai4
2025-11-06T15:35:53.11725 
2025-11-06T15:35:53.11725  wrq.ifr_name = rai0
2025-11-06T15:35:53.11726 
2025-11-06T15:35:53.11726  wrq.ifr_name = rai0
2025-11-06T15:35:53.11727 
2025-11-06T15:35:53.11727  wrq.ifr_name = rai4
2025-11-06T15:35:53.11727 
2025-11-06T15:35:53.11728  wrq.ifr_name = rai0
2025-11-06T15:35:53.11728 
2025-11-06T15:35:53.11729  wrq.ifr_name = rai0
2025-11-06T15:35:53.11729 
2025-11-06T15:35:53.11729  wrq.ifr_name = rai4
2025-11-06T15:35:53.11730 
2025-11-06T15:35:53.11730  wrq.ifr_name = rai0
2025-11-06T15:35:53.11731 
2025-11-06T15:35:53.11731  wrq.ifr_name = rai0
2025-11-06T15:35:53.11731 
2025-11-06T15:35:53.11732  wrq.ifr_name = rai4
2025-11-06T15:35:53.11732 
2025-11-06T15:35:53.11735  wrq.ifr_name = rai0
2025-11-06T15:35:53.11736 
2025-11-06T15:35:53.11736  wrq.ifr_name = rai0
2025-11-06T15:35:53.11737 
2025-11-06T15:35:53.11737  wrq.ifr_name = rai4
2025-11-06T15:35:53.11738 
2025-11-06T15:35:53.11738  wrq.ifr_name = rai0
2025-11-06T15:35:53.11738 
2025-11-06T15:35:53.11739  wrq.ifr_name = rai0
2025-11-06T15:35:53.11739 
2025-11-06T15:35:53.11740  wrq.ifr_name = rai4
2025-11-06T15:35:53.11740 
2025-11-06T15:35:53.11740  wrq.ifr_name = rai0
2025-11-06T15:35:53.11741 
2025-11-06T15:35:53.11741  wrq.ifr_name = rai0
2025-11-06T15:35:53.11742 
2025-11-06T15:35:53.11742  wrq.ifr_name = rai4
2025-11-06T15:35:53.11742 
2025-11-06T15:35:53.11743  wrq.ifr_name = rai0
2025-11-06T15:35:53.11743 
2025-11-06T15:35:53.11744  wrq.ifr_name = rai0
2025-11-06T15:35:53.11744 
2025-11-06T15:35:53.11744  wrq.ifr_name = rai4
2025-11-06T15:35:53.11745 
2025-11-06T15:35:53.11745  wrq.ifr_name = rai0
2025-11-06T15:35:53.11746 
2025-11-06T15:35:53.11746  wrq.ifr_name = rai0
2025-11-06T15:35:53.11746 
2025-11-06T15:35:53.11747  wrq.ifr_name = rai4
2025-11-06T15:35:53.11748 
2025-11-06T15:35:53.11748  wrq.ifr_name = rai0
2025-11-06T15:35:53.11748 
2025-11-06T15:35:53.11749  wrq.ifr_name = rai0
2025-11-06T15:35:53.11749 
2025-11-06T15:35:53.11750  wrq.ifr_name = rai4
2025-11-06T15:35:53.11750 
2025-11-06T15:35:53.11750  wrq.ifr_name = rai0
2025-11-06T15:35:53.11751 
2025-11-06T15:35:53.11751  wrq.ifr_name = rai0
2025-11-06T15:35:53.11752 
2025-11-06T15:35:53.11752  wrq.ifr_name = rai4
2025-11-06T15:35:53.11752 
2025-11-06T15:35:53.11753  wrq.ifr_name = rai0
2025-11-06T15:35:53.11753 
2025-11-06T15:35:53.11754  wrq.ifr_name = rai0
2025-11-06T15:35:53.11754 
2025-11-06T15:35:53.11754  wrq.ifr_name = rai4
2025-11-06T15:35:53.11755 
2025-11-06T15:35:53.11755  wrq.ifr_name = rai0
2025-11-06T15:35:53.11756 
2025-11-06T15:35:53.11756  wrq.ifr_name = rai0
2025-11-06T15:35:53.11756 
2025-11-06T15:35:53.11757  wrq.ifr_name = rai4
2025-11-06T15:35:53.11757 
2025-11-06T15:35:53.11758  wrq.ifr_name = rai0
2025-11-06T15:35:53.11758 
2025-11-06T15:35:53.11759  wrq.ifr_name = rai0
2025-11-06T15:35:53.11759 
2025-11-06T15:35:53.11760  wrq.ifr_name = rai4
2025-11-06T15:35:53.11760 
2025-11-06T15:35:53.11760  wrq.ifr_name = rai0
2025-11-06T15:35:53.11761 
2025-11-06T15:35:53.11763  wrq.ifr_name = rai0
2025-11-06T15:35:53.11763 
2025-11-06T15:35:53.11763  wrq.ifr_name = rai4
2025-11-06T15:35:53.11764 
2025-11-06T15:37:31.11354  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:37:31.11357 
2025-11-06T15:37:31.11359 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:37:31.11663 1762443451: Socket error on client mosq-qRvq7DrfaaBCWWrb2B, disconnecting.
2025-11-06T15:37:31.15303 1762443451: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:37:31.15316 1762443451: New client connected from 127.0.0.1 as mosq-195Jdf1yt5gBLajcAU (p2, c1, k60).
2025-11-06T15:37:34.11389 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:37:34.11393 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:38:41.35261 
2025-11-06T15:38:41.35262 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35263 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35263 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35263 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35264 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35264 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35265 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35265 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35266 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35266 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35266 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35267 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35267 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35268 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35268 rgw_getWanStats wan_name=eth0
2025-11-06T15:38:41.35269 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35269 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35269 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35272 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35273 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35273 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35274 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35274 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35275 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35275 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35275 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35276 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35276 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35277 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35277 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35278 port_name is not eth0 or eth1!
2025-11-06T15:38:41.35280 port_name is not eth0 or eth1!
2025-11-06T15:38:53.22245 port_name is not eth0 or eth1!rai0
2025-11-06T15:38:53.22246 
2025-11-06T15:38:53.22246  wrq.ifr_name = rai0
2025-11-06T15:38:53.22247 
2025-11-06T15:38:53.22247  wrq.ifr_name = rai4
2025-11-06T15:38:53.22248 
2025-11-06T15:38:53.22248  wrq.ifr_name = rai0
2025-11-06T15:38:53.22248 
2025-11-06T15:38:53.22249  wrq.ifr_name = rai0
2025-11-06T15:38:53.22249 
2025-11-06T15:38:53.22250  wrq.ifr_name = rai4
2025-11-06T15:38:53.22250 
2025-11-06T15:38:53.22250  wrq.ifr_name = rai0
2025-11-06T15:38:53.22251 
2025-11-06T15:38:53.22251  wrq.ifr_name = rai0
2025-11-06T15:38:53.22252 
2025-11-06T15:38:53.22252  wrq.ifr_name = rai4
2025-11-06T15:38:53.22252 
2025-11-06T15:38:53.22253  wrq.ifr_name = rai0
2025-11-06T15:38:53.22253 
2025-11-06T15:38:53.22254  wrq.ifr_name = rai0
2025-11-06T15:38:53.22254 
2025-11-06T15:38:53.22254  wrq.ifr_name = rai4
2025-11-06T15:38:53.22255 
2025-11-06T15:38:53.22255  wrq.ifr_name = rai0
2025-11-06T15:38:53.22256 
2025-11-06T15:38:53.22256  wrq.ifr_name = rai0
2025-11-06T15:38:53.22256 
2025-11-06T15:38:53.22258  wrq.ifr_name = rai4
2025-11-06T15:38:53.22258 
2025-11-06T15:38:53.22259  wrq.ifr_name = rai0
2025-11-06T15:38:53.22259 
2025-11-06T15:38:53.22259  wrq.ifr_name = rai0
2025-11-06T15:38:53.22260 
2025-11-06T15:38:53.22260  wrq.ifr_name = rai4
2025-11-06T15:38:53.22261 
2025-11-06T15:38:53.22261  wrq.ifr_name = rai0
2025-11-06T15:38:53.22261 
2025-11-06T15:38:53.22262  wrq.ifr_name = rai0
2025-11-06T15:38:53.22262 
2025-11-06T15:38:53.22263  wrq.ifr_name = rai4
2025-11-06T15:38:53.22263 
2025-11-06T15:38:53.22263  wrq.ifr_name = rai0
2025-11-06T15:38:53.22264 
2025-11-06T15:38:53.22264  wrq.ifr_name = rai0
2025-11-06T15:38:53.22265 
2025-11-06T15:38:53.22265  wrq.ifr_name = rai4
2025-11-06T15:38:53.22265 
2025-11-06T15:38:53.22266  wrq.ifr_name = rai0
2025-11-06T15:38:53.22266 
2025-11-06T15:38:53.22267  wrq.ifr_name = rai0
2025-11-06T15:38:53.22267 
2025-11-06T15:38:53.22267  wrq.ifr_name = rai4
2025-11-06T15:38:53.22268 
2025-11-06T15:38:53.22268  wrq.ifr_name = rai0
2025-11-06T15:38:53.22269 
2025-11-06T15:38:53.22269  wrq.ifr_name = rai0
2025-11-06T15:38:53.22270 
2025-11-06T15:38:53.22270  wrq.ifr_name = rai4
2025-11-06T15:38:53.22271 
2025-11-06T15:38:53.22271  wrq.ifr_name = rai0
2025-11-06T15:38:53.22271 
2025-11-06T15:38:53.22272  wrq.ifr_name = rai0
2025-11-06T15:38:53.22272 
2025-11-06T15:38:53.22273  wrq.ifr_name = rai4
2025-11-06T15:38:53.22273 
2025-11-06T15:38:53.22273  wrq.ifr_name = rai0
2025-11-06T15:38:53.22274 
2025-11-06T15:38:53.22274  wrq.ifr_name = rai0
2025-11-06T15:38:53.22275 
2025-11-06T15:38:53.22275  wrq.ifr_name = rai4
2025-11-06T15:38:53.22275 
2025-11-06T15:38:53.22276  wrq.ifr_name = rai0
2025-11-06T15:38:53.22276 
2025-11-06T15:38:53.22277  wrq.ifr_name = rai0
2025-11-06T15:38:53.22277 
2025-11-06T15:38:53.22277  wrq.ifr_name = rai4
2025-11-06T15:38:53.22278 
2025-11-06T15:38:53.22278  wrq.ifr_name = rai0
2025-11-06T15:38:53.22279 
2025-11-06T15:38:53.22279  wrq.ifr_name = rai0
2025-11-06T15:38:53.22279 
2025-11-06T15:38:53.22280  wrq.ifr_name = rai4
2025-11-06T15:38:53.22280 
2025-11-06T15:38:53.22283  wrq.ifr_name = rai0
2025-11-06T15:38:53.22283 
2025-11-06T15:38:53.22283  wrq.ifr_name = rai0
2025-11-06T15:38:53.22284 
2025-11-06T15:38:53.22286  wrq.ifr_name = rai4
2025-11-06T15:38:53.22286 
2025-11-06T15:38:53.22287  wrq.ifr_name = rai0
2025-11-06T15:38:53.22287 
2025-11-06T15:38:53.22287  wrq.ifr_name = rai0
2025-11-06T15:38:53.22288 
2025-11-06T15:41:52.41253  wrq.ifr_name = /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T15:41:52.41840 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T15:42:08.21523 rai4
2025-11-06T15:42:08.21524 
2025-11-06T15:42:08.21524  wrq.ifr_name = rai0
2025-11-06T15:42:08.21525 
2025-11-06T15:42:08.21525  wrq.ifr_name = rai0
2025-11-06T15:42:08.21526 
2025-11-06T15:42:08.21526  wrq.ifr_name = rai4
2025-11-06T15:42:08.21526 
2025-11-06T15:42:08.21527  wrq.ifr_name = rai0
2025-11-06T15:42:08.21527 
2025-11-06T15:42:08.21528  wrq.ifr_name = rai0
2025-11-06T15:42:08.21528 
2025-11-06T15:42:08.21528  wrq.ifr_name = rai4
2025-11-06T15:42:08.21529 
2025-11-06T15:42:08.21529  wrq.ifr_name = rai0
2025-11-06T15:42:08.21530 
2025-11-06T15:42:08.21530  wrq.ifr_name = rai0
2025-11-06T15:42:08.21531 
2025-11-06T15:42:08.21531  wrq.ifr_name = rai4
2025-11-06T15:42:08.21531 
2025-11-06T15:42:08.21532  wrq.ifr_name = rai0
2025-11-06T15:42:08.21532 
2025-11-06T15:42:08.21533  wrq.ifr_name = rai0
2025-11-06T15:42:08.21533 
2025-11-06T15:42:08.21533  wrq.ifr_name = rai4
2025-11-06T15:42:08.21534 
2025-11-06T15:42:08.21534  wrq.ifr_name = rai0
2025-11-06T15:42:08.21535 
2025-11-06T15:42:08.21535  wrq.ifr_name = rai0
2025-11-06T15:42:08.21536 
2025-11-06T15:42:08.21537  wrq.ifr_name = rai4
2025-11-06T15:42:08.21537 
2025-11-06T15:42:08.21538  wrq.ifr_name = rai0
2025-11-06T15:42:08.21538 
2025-11-06T15:42:08.21538  wrq.ifr_name = rai0
2025-11-06T15:42:08.21539 
2025-11-06T15:42:08.21539  wrq.ifr_name = rai4
2025-11-06T15:42:08.21540 
2025-11-06T15:42:08.21540  wrq.ifr_name = rai0
2025-11-06T15:42:08.21541 
2025-11-06T15:42:08.21541  wrq.ifr_name = rai0
2025-11-06T15:42:08.21541 
2025-11-06T15:42:08.21542  wrq.ifr_name = rai4
2025-11-06T15:42:08.21542 
2025-11-06T15:42:08.21543  wrq.ifr_name = rai0
2025-11-06T15:42:08.21543 
2025-11-06T15:42:08.21543  wrq.ifr_name = rai0
2025-11-06T15:42:08.21544 
2025-11-06T15:42:08.21544  wrq.ifr_name = rai4
2025-11-06T15:42:08.21545 
2025-11-06T15:42:08.21545  wrq.ifr_name = rai0
2025-11-06T15:42:08.21545 
2025-11-06T15:42:08.21546  wrq.ifr_name = rai0
2025-11-06T15:42:08.21546 
2025-11-06T15:42:08.21547  wrq.ifr_name = rai4
2025-11-06T15:42:08.21547 
2025-11-06T15:42:08.21547  wrq.ifr_name = rai0
2025-11-06T15:42:08.21548 
2025-11-06T15:42:08.21549  wrq.ifr_name = rai0
2025-11-06T15:42:08.21549 
2025-11-06T15:42:08.21549  wrq.ifr_name = rai4
2025-11-06T15:42:08.21550 
2025-11-06T15:42:08.21550  wrq.ifr_name = rai0
2025-11-06T15:42:08.21551 
2025-11-06T15:42:08.21551  wrq.ifr_name = rai0
2025-11-06T15:42:08.21551 
2025-11-06T15:42:08.21552  wrq.ifr_name = rai4
2025-11-06T15:42:08.21552 
2025-11-06T15:42:08.21553  wrq.ifr_name = rai0
2025-11-06T15:42:08.21553 
2025-11-06T15:42:08.21554  wrq.ifr_name = rai0
2025-11-06T15:42:08.21554 
2025-11-06T15:42:08.21554  wrq.ifr_name = rai4
2025-11-06T15:42:08.21555 
2025-11-06T15:42:08.21555  wrq.ifr_name = rai0
2025-11-06T15:42:08.21556 
2025-11-06T15:42:08.21556  wrq.ifr_name = rai0
2025-11-06T15:42:08.21556 
2025-11-06T15:42:08.21557  wrq.ifr_name = rai4
2025-11-06T15:42:08.21557 
2025-11-06T15:42:08.21558  wrq.ifr_name = rai0
2025-11-06T15:42:08.21558 
2025-11-06T15:42:08.21558  wrq.ifr_name = rai0
2025-11-06T15:42:08.21559 
2025-11-06T15:42:08.21559  wrq.ifr_name = rai4
2025-11-06T15:42:08.21560 
2025-11-06T15:42:08.21560  wrq.ifr_name = rai0
2025-11-06T15:42:08.21561 
2025-11-06T15:42:08.21561  wrq.ifr_name = rai0
2025-11-06T15:42:08.21562 
2025-11-06T15:42:08.21562  wrq.ifr_name = rai4
2025-11-06T15:42:08.21562 
2025-11-06T15:42:08.21566  wrq.ifr_name = rai0
2025-11-06T15:42:08.21567 
2025-11-06T15:42:31.11343  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:42:31.11346 
2025-11-06T15:42:31.11355 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:42:31.11742 1762443751: Socket error on client mosq-195Jdf1yt5gBLajcAU, disconnecting.
2025-11-06T15:42:31.15379 1762443751: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:42:31.15391 1762443751: New client connected from 127.0.0.1 as mosq-Psa2MEd3IPoFgTlKFV (p2, c1, k60).
2025-11-06T15:42:34.11353 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:42:34.11355 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:45:23.12411 rai0
2025-11-06T15:45:23.12412 
2025-11-06T15:45:23.12412  wrq.ifr_name = rai4
2025-11-06T15:45:23.12412 
2025-11-06T15:45:23.12413  wrq.ifr_name = rai0
2025-11-06T15:45:23.12413 
2025-11-06T15:45:23.12414  wrq.ifr_name = rai0
2025-11-06T15:45:23.12414 
2025-11-06T15:45:23.12415  wrq.ifr_name = rai4
2025-11-06T15:45:23.12415 
2025-11-06T15:45:23.12415  wrq.ifr_name = rai0
2025-11-06T15:45:23.12416 
2025-11-06T15:45:23.12416  wrq.ifr_name = rai0
2025-11-06T15:45:23.12417 
2025-11-06T15:45:23.12417  wrq.ifr_name = rai4
2025-11-06T15:45:23.12417 
2025-11-06T15:45:23.12418  wrq.ifr_name = rai0
2025-11-06T15:45:23.12418 
2025-11-06T15:45:23.12419  wrq.ifr_name = rai0
2025-11-06T15:45:23.12419 
2025-11-06T15:45:23.12419  wrq.ifr_name = rai4
2025-11-06T15:45:23.12420 
2025-11-06T15:45:23.12420  wrq.ifr_name = rai0
2025-11-06T15:45:23.12421 
2025-11-06T15:45:23.12421  wrq.ifr_name = rai0
2025-11-06T15:45:23.12421 
2025-11-06T15:45:23.12422  wrq.ifr_name = rai4
2025-11-06T15:45:23.12422 
2025-11-06T15:45:23.12423  wrq.ifr_name = rai0
2025-11-06T15:45:23.12424 
2025-11-06T15:45:23.12425  wrq.ifr_name = rai0
2025-11-06T15:45:23.12425 
2025-11-06T15:45:23.12425  wrq.ifr_name = rai4
2025-11-06T15:45:23.12426 
2025-11-06T15:45:23.12426  wrq.ifr_name = rai0
2025-11-06T15:45:23.12427 
2025-11-06T15:45:23.12427  wrq.ifr_name = rai0
2025-11-06T15:45:23.12427 
2025-11-06T15:45:23.12428  wrq.ifr_name = rai4
2025-11-06T15:45:23.12428 
2025-11-06T15:45:23.12429  wrq.ifr_name = rai0
2025-11-06T15:45:23.12429 
2025-11-06T15:45:23.12429  wrq.ifr_name = rai0
2025-11-06T15:45:23.12430 
2025-11-06T15:45:23.12430  wrq.ifr_name = rai4
2025-11-06T15:45:23.12431 
2025-11-06T15:45:23.12431  wrq.ifr_name = rai0
2025-11-06T15:45:23.12431 
2025-11-06T15:45:23.12432  wrq.ifr_name = rai0
2025-11-06T15:45:23.12432 
2025-11-06T15:45:23.12433  wrq.ifr_name = rai4
2025-11-06T15:45:23.12433 
2025-11-06T15:45:23.12433  wrq.ifr_name = rai0
2025-11-06T15:45:23.12434 
2025-11-06T15:45:23.12434  wrq.ifr_name = rai0
2025-11-06T15:45:23.12435 
2025-11-06T15:45:23.12435  wrq.ifr_name = rai4
2025-11-06T15:45:23.12436 
2025-11-06T15:45:23.12436  wrq.ifr_name = rai0
2025-11-06T15:45:23.12437 
2025-11-06T15:45:23.12437  wrq.ifr_name = rai0
2025-11-06T15:45:23.12437 
2025-11-06T15:45:23.12438  wrq.ifr_name = rai4
2025-11-06T15:45:23.12438 
2025-11-06T15:45:23.12439  wrq.ifr_name = rai0
2025-11-06T15:45:23.12439 
2025-11-06T15:45:23.12439  wrq.ifr_name = rai0
2025-11-06T15:45:23.12440 
2025-11-06T15:45:23.12440  wrq.ifr_name = rai4
2025-11-06T15:45:23.12441 
2025-11-06T15:45:23.12441  wrq.ifr_name = rai0
2025-11-06T15:45:23.12441 
2025-11-06T15:45:23.12442  wrq.ifr_name = rai0
2025-11-06T15:45:23.12442 
2025-11-06T15:45:23.12443  wrq.ifr_name = rai4
2025-11-06T15:45:23.12443 
2025-11-06T15:45:23.12443  wrq.ifr_name = rai0
2025-11-06T15:45:23.12444 
2025-11-06T15:45:23.12444  wrq.ifr_name = rai0
2025-11-06T15:45:23.12445 
2025-11-06T15:45:23.12445  wrq.ifr_name = rai4
2025-11-06T15:45:23.12445 
2025-11-06T15:45:23.12446  wrq.ifr_name = rai0
2025-11-06T15:45:23.12446 
2025-11-06T15:45:23.12447  wrq.ifr_name = rai0
2025-11-06T15:45:23.12447 
2025-11-06T15:45:23.12448  wrq.ifr_name = rai4
2025-11-06T15:45:23.12448 
2025-11-06T15:45:23.12449  wrq.ifr_name = rai0
2025-11-06T15:45:23.12449 
2025-11-06T15:45:23.12449  wrq.ifr_name = rai0
2025-11-06T15:45:23.12450 
2025-11-06T15:45:23.12453  wrq.ifr_name = rai4
2025-11-06T15:45:23.12454 
2025-11-06T15:47:31.11360  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:47:31.11363 
2025-11-06T15:47:31.11365 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:47:31.11745 1762444051: Socket error on client mosq-Psa2MEd3IPoFgTlKFV, disconnecting.
2025-11-06T15:47:31.15439 1762444051: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:47:31.15450 1762444051: New client connected from 127.0.0.1 as mosq-KgQlYkcOyZ4dx1lOFo (p2, c1, k60).
2025-11-06T15:47:34.11357 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:47:34.11358 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:48:23.23217 rai0
2025-11-06T15:48:23.23218 
2025-11-06T15:48:23.23218  wrq.ifr_name = rai0
2025-11-06T15:48:23.23219 
2025-11-06T15:48:23.23219  wrq.ifr_name = rai4
2025-11-06T15:48:23.23219 
2025-11-06T15:48:23.23220  wrq.ifr_name = rai0
2025-11-06T15:48:23.23220 
2025-11-06T15:48:23.23221  wrq.ifr_name = rai0
2025-11-06T15:48:23.23221 
2025-11-06T15:48:23.23221  wrq.ifr_name = rai4
2025-11-06T15:48:23.23222 
2025-11-06T15:48:23.23222  wrq.ifr_name = rai0
2025-11-06T15:48:23.23223 
2025-11-06T15:48:23.23223  wrq.ifr_name = rai0
2025-11-06T15:48:23.23223 
2025-11-06T15:48:23.23224  wrq.ifr_name = rai4
2025-11-06T15:48:23.23224 
2025-11-06T15:48:23.23225  wrq.ifr_name = rai0
2025-11-06T15:48:23.23225 
2025-11-06T15:48:23.23225  wrq.ifr_name = rai0
2025-11-06T15:48:23.23226 
2025-11-06T15:48:23.23226  wrq.ifr_name = rai4
2025-11-06T15:48:23.23227 
2025-11-06T15:48:23.23227  wrq.ifr_name = rai0
2025-11-06T15:48:23.23227 
2025-11-06T15:48:23.23228  wrq.ifr_name = rai0
2025-11-06T15:48:23.23228 
2025-11-06T15:48:23.23229  wrq.ifr_name = rai4
2025-11-06T15:48:23.23230 
2025-11-06T15:48:23.23230  wrq.ifr_name = rai0
2025-11-06T15:48:23.23231 
2025-11-06T15:48:23.23231  wrq.ifr_name = rai0
2025-11-06T15:48:23.23232 
2025-11-06T15:48:23.23232  wrq.ifr_name = rai4
2025-11-06T15:48:23.23232 
2025-11-06T15:48:23.23233  wrq.ifr_name = rai0
2025-11-06T15:48:23.23233 
2025-11-06T15:48:23.23234  wrq.ifr_name = rai0
2025-11-06T15:48:23.23234 
2025-11-06T15:48:23.23234  wrq.ifr_name = rai4
2025-11-06T15:48:23.23235 
2025-11-06T15:48:23.23235  wrq.ifr_name = rai0
2025-11-06T15:48:23.23236 
2025-11-06T15:48:23.23236  wrq.ifr_name = rai0
2025-11-06T15:48:23.23236 
2025-11-06T15:48:23.23237  wrq.ifr_name = rai4
2025-11-06T15:48:23.23237 
2025-11-06T15:48:23.23238  wrq.ifr_name = rai0
2025-11-06T15:48:23.23242 
2025-11-06T15:48:23.23243  wrq.ifr_name = rai0
2025-11-06T15:48:23.23243 
2025-11-06T15:48:23.23243  wrq.ifr_name = rai4
2025-11-06T15:48:23.23244 
2025-11-06T15:48:23.23244  wrq.ifr_name = rai0
2025-11-06T15:48:23.23245 
2025-11-06T15:48:23.23245  wrq.ifr_name = rai0
2025-11-06T15:48:23.23246 
2025-11-06T15:48:23.23247  wrq.ifr_name = rai4
2025-11-06T15:48:23.23247 
2025-11-06T15:48:23.23247  wrq.ifr_name = rai0
2025-11-06T15:48:23.23248 
2025-11-06T15:48:23.23248  wrq.ifr_name = rai0
2025-11-06T15:48:23.23249 
2025-11-06T15:48:23.23249  wrq.ifr_name = rai4
2025-11-06T15:48:23.23249 
2025-11-06T15:48:23.23250  wrq.ifr_name = rai0
2025-11-06T15:48:23.23250 
2025-11-06T15:48:23.23251  wrq.ifr_name = rai0
2025-11-06T15:48:23.23251 
2025-11-06T15:48:23.23251  wrq.ifr_name = rai4
2025-11-06T15:48:23.23252 
2025-11-06T15:48:23.23252  wrq.ifr_name = rai0
2025-11-06T15:48:23.23253 
2025-11-06T15:48:23.23253  wrq.ifr_name = rai0
2025-11-06T15:48:23.23253 
2025-11-06T15:48:23.23254  wrq.ifr_name = rai4
2025-11-06T15:48:23.23254 
2025-11-06T15:48:23.23255  wrq.ifr_name = rai0
2025-11-06T15:48:23.23255 
2025-11-06T15:48:23.23255  wrq.ifr_name = rai0
2025-11-06T15:48:23.23256 
2025-11-06T15:48:23.23256  wrq.ifr_name = rai4
2025-11-06T15:48:23.23257 
2025-11-06T15:48:23.23257  wrq.ifr_name = rai0
2025-11-06T15:48:23.23260 
2025-11-06T15:48:23.23260  wrq.ifr_name = rai0
2025-11-06T15:48:23.23260 
2025-11-06T15:48:23.23261  wrq.ifr_name = rai4
2025-11-06T15:48:23.23261 
2025-11-06T15:48:23.23262  wrq.ifr_name = rai0
2025-11-06T15:48:23.23262 
2025-11-06T15:48:23.23264  wrq.ifr_name = rai0
2025-11-06T15:48:23.23265 
2025-11-06T15:51:22.42509  wrq.ifr_name = /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T15:51:22.43250 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T15:51:37.92411 rai4
2025-11-06T15:51:37.92412 
2025-11-06T15:51:37.92413  wrq.ifr_name = rai0
2025-11-06T15:51:37.92413 
2025-11-06T15:51:37.92413  wrq.ifr_name = rai0
2025-11-06T15:51:37.92414 
2025-11-06T15:51:37.92414  wrq.ifr_name = rai4
2025-11-06T15:51:37.92415 
2025-11-06T15:51:37.92415  wrq.ifr_name = rai0
2025-11-06T15:51:37.92415 
2025-11-06T15:51:37.92416  wrq.ifr_name = rai0
2025-11-06T15:51:37.92416 
2025-11-06T15:51:37.92417  wrq.ifr_name = rai4
2025-11-06T15:51:37.92417 
2025-11-06T15:51:37.92417  wrq.ifr_name = rai0
2025-11-06T15:51:37.92418 
2025-11-06T15:51:37.92418  wrq.ifr_name = rai0
2025-11-06T15:51:37.92419 
2025-11-06T15:51:37.92419  wrq.ifr_name = rai4
2025-11-06T15:51:37.92420 
2025-11-06T15:51:37.92420  wrq.ifr_name = rai0
2025-11-06T15:51:37.92420 
2025-11-06T15:51:37.92421  wrq.ifr_name = rai0
2025-11-06T15:51:37.92421 
2025-11-06T15:51:37.92422  wrq.ifr_name = rai4
2025-11-06T15:51:37.92422 
2025-11-06T15:51:37.92422  wrq.ifr_name = rai0
2025-11-06T15:51:37.92423 
2025-11-06T15:51:37.92423  wrq.ifr_name = rai0
2025-11-06T15:51:37.92425 
2025-11-06T15:51:37.92425  wrq.ifr_name = rai4
2025-11-06T15:51:37.92425 
2025-11-06T15:51:37.92426  wrq.ifr_name = rai0
2025-11-06T15:51:37.92426 
2025-11-06T15:51:37.92427  wrq.ifr_name = rai0
2025-11-06T15:51:37.92427 
2025-11-06T15:51:37.92427  wrq.ifr_name = rai4
2025-11-06T15:51:37.92428 
2025-11-06T15:51:37.92428  wrq.ifr_name = rai0
2025-11-06T15:51:37.92429 
2025-11-06T15:51:37.92429  wrq.ifr_name = rai0
2025-11-06T15:51:37.92429 
2025-11-06T15:51:37.92430  wrq.ifr_name = rai4
2025-11-06T15:51:37.92430 
2025-11-06T15:51:37.92431  wrq.ifr_name = rai0
2025-11-06T15:51:37.92431 
2025-11-06T15:51:37.92431  wrq.ifr_name = rai0
2025-11-06T15:51:37.92432 
2025-11-06T15:51:37.92432  wrq.ifr_name = rai4
2025-11-06T15:51:37.92433 
2025-11-06T15:51:37.92433  wrq.ifr_name = rai0
2025-11-06T15:51:37.92433 
2025-11-06T15:51:37.92434  wrq.ifr_name = rai0
2025-11-06T15:51:37.92434 
2025-11-06T15:51:37.92435  wrq.ifr_name = rai4
2025-11-06T15:51:37.92435 
2025-11-06T15:51:37.92435  wrq.ifr_name = rai0
2025-11-06T15:51:37.92436 
2025-11-06T15:51:37.92437  wrq.ifr_name = rai0
2025-11-06T15:51:37.92437 
2025-11-06T15:51:37.92437  wrq.ifr_name = rai4
2025-11-06T15:51:37.92438 
2025-11-06T15:51:37.92438  wrq.ifr_name = rai0
2025-11-06T15:51:37.92439 
2025-11-06T15:51:37.92439  wrq.ifr_name = rai0
2025-11-06T15:51:37.92439 
2025-11-06T15:51:37.92440  wrq.ifr_name = rai4
2025-11-06T15:51:37.92440 
2025-11-06T15:51:37.92441  wrq.ifr_name = rai0
2025-11-06T15:51:37.92441 
2025-11-06T15:51:37.92441  wrq.ifr_name = rai0
2025-11-06T15:51:37.92442 
2025-11-06T15:51:37.92442  wrq.ifr_name = rai4
2025-11-06T15:51:37.92443 
2025-11-06T15:51:37.92443  wrq.ifr_name = rai0
2025-11-06T15:51:37.92443 
2025-11-06T15:51:37.92444  wrq.ifr_name = rai0
2025-11-06T15:51:37.92444 
2025-11-06T15:51:37.92445  wrq.ifr_name = rai4
2025-11-06T15:51:37.92445 
2025-11-06T15:51:37.92445  wrq.ifr_name = rai0
2025-11-06T15:51:37.92446 
2025-11-06T15:51:37.92446  wrq.ifr_name = rai0
2025-11-06T15:51:37.92447 
2025-11-06T15:51:37.92447  wrq.ifr_name = rai4
2025-11-06T15:51:37.92448 
2025-11-06T15:51:37.92448  wrq.ifr_name = rai0
2025-11-06T15:51:37.92449 
2025-11-06T15:51:37.92449  wrq.ifr_name = rai0
2025-11-06T15:51:37.92449 
2025-11-06T15:51:37.92450  wrq.ifr_name = rai4
2025-11-06T15:51:37.92450 
2025-11-06T15:51:37.92452  wrq.ifr_name = rai0
2025-11-06T15:51:37.92453 
2025-11-06T15:52:31.11321  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:52:31.11322 
2025-11-06T15:52:31.11327 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:52:31.11563 1762444351: Socket error on client mosq-KgQlYkcOyZ4dx1lOFo, disconnecting.
2025-11-06T15:52:31.16194 1762444351: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:52:31.16205 1762444351: New client connected from 127.0.0.1 as mosq-dkwRHtKIg6mXSiT9BW (p2, c1, k60).
2025-11-06T15:52:34.11343 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:52:34.11346 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:54:38.14348 rai0
2025-11-06T15:54:38.14349 
2025-11-06T15:54:38.14350  wrq.ifr_name = rai4
2025-11-06T15:54:38.14350 
2025-11-06T15:54:38.14351  wrq.ifr_name = rai0
2025-11-06T15:54:38.14351 
2025-11-06T15:54:38.14351  wrq.ifr_name = rai0
2025-11-06T15:54:38.14352 
2025-11-06T15:54:38.14352  wrq.ifr_name = rai4
2025-11-06T15:54:38.14353 
2025-11-06T15:54:38.14353  wrq.ifr_name = rai0
2025-11-06T15:54:38.14354 
2025-11-06T15:54:38.14354  wrq.ifr_name = rai0
2025-11-06T15:54:38.14354 
2025-11-06T15:54:38.14355  wrq.ifr_name = rai4
2025-11-06T15:54:38.14355 
2025-11-06T15:54:38.14356  wrq.ifr_name = rai0
2025-11-06T15:54:38.14356 
2025-11-06T15:54:38.14356  wrq.ifr_name = rai0
2025-11-06T15:54:38.14357 
2025-11-06T15:54:38.14357  wrq.ifr_name = rai4
2025-11-06T15:54:38.14358 
2025-11-06T15:54:38.14358  wrq.ifr_name = rai0
2025-11-06T15:54:38.14358 
2025-11-06T15:54:38.14359  wrq.ifr_name = rai0
2025-11-06T15:54:38.14359 
2025-11-06T15:54:38.14360  wrq.ifr_name = rai4
2025-11-06T15:54:38.14360 
2025-11-06T15:54:38.14360  wrq.ifr_name = rai0
2025-11-06T15:54:38.14362 
2025-11-06T15:54:38.14362  wrq.ifr_name = rai0
2025-11-06T15:54:38.14363 
2025-11-06T15:54:38.14363  wrq.ifr_name = rai4
2025-11-06T15:54:38.14363 
2025-11-06T15:54:38.14364  wrq.ifr_name = rai0
2025-11-06T15:54:38.14364 
2025-11-06T15:54:38.14365  wrq.ifr_name = rai0
2025-11-06T15:54:38.14365 
2025-11-06T15:54:38.14365  wrq.ifr_name = rai4
2025-11-06T15:54:38.14366 
2025-11-06T15:54:38.14366  wrq.ifr_name = rai0
2025-11-06T15:54:38.14367 
2025-11-06T15:54:38.14367  wrq.ifr_name = rai0
2025-11-06T15:54:38.14367 
2025-11-06T15:54:38.14368  wrq.ifr_name = rai4
2025-11-06T15:54:38.14368 
2025-11-06T15:54:38.14369  wrq.ifr_name = rai0
2025-11-06T15:54:38.14369 
2025-11-06T15:54:38.14369  wrq.ifr_name = rai0
2025-11-06T15:54:38.14370 
2025-11-06T15:54:38.14370  wrq.ifr_name = rai4
2025-11-06T15:54:38.14371 
2025-11-06T15:54:38.14371  wrq.ifr_name = rai0
2025-11-06T15:54:38.14371 
2025-11-06T15:54:38.14372  wrq.ifr_name = rai0
2025-11-06T15:54:38.14372 
2025-11-06T15:54:38.14373  wrq.ifr_name = rai4
2025-11-06T15:54:38.14373 
2025-11-06T15:54:38.14374  wrq.ifr_name = rai0
2025-11-06T15:54:38.14374 
2025-11-06T15:54:38.14374  wrq.ifr_name = rai0
2025-11-06T15:54:38.14375 
2025-11-06T15:54:38.14375  wrq.ifr_name = rai4
2025-11-06T15:54:38.14376 
2025-11-06T15:54:38.14376  wrq.ifr_name = rai0
2025-11-06T15:54:38.14377 
2025-11-06T15:54:38.14377  wrq.ifr_name = rai0
2025-11-06T15:54:38.14377 
2025-11-06T15:54:38.14378  wrq.ifr_name = rai4
2025-11-06T15:54:38.14378 
2025-11-06T15:54:38.14379  wrq.ifr_name = rai0
2025-11-06T15:54:38.14379 
2025-11-06T15:54:38.14379  wrq.ifr_name = rai0
2025-11-06T15:54:38.14380 
2025-11-06T15:54:38.14380  wrq.ifr_name = rai4
2025-11-06T15:54:38.14381 
2025-11-06T15:54:38.14381  wrq.ifr_name = rai0
2025-11-06T15:54:38.14381 
2025-11-06T15:54:38.14382  wrq.ifr_name = rai0
2025-11-06T15:54:38.14382 
2025-11-06T15:54:38.14382  wrq.ifr_name = rai4
2025-11-06T15:54:38.14383 
2025-11-06T15:54:38.14383  wrq.ifr_name = rai0
2025-11-06T15:54:38.14384 
2025-11-06T15:54:38.14384  wrq.ifr_name = rai0
2025-11-06T15:54:38.14385 
2025-11-06T15:54:38.14385  wrq.ifr_name = rai4
2025-11-06T15:54:38.14386 
2025-11-06T15:54:38.14386  wrq.ifr_name = rai0
2025-11-06T15:54:38.14386 
2025-11-06T15:54:38.14387  wrq.ifr_name = rai0
2025-11-06T15:54:38.14387 
2025-11-06T15:54:38.14389  wrq.ifr_name = rai4
2025-11-06T15:54:38.14389 
2025-11-06T15:54:42.86920  wrq.ifr_name = 
2025-11-06T15:54:42.86921 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86922 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86922 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86922 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86923 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86923 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86924 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86924 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86925 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86925 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86925 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86926 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86926 rgw_getWanStats wan_name=eth0
2025-11-06T15:54:42.86927 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86927 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86928 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86928 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86930 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86930 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86931 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86931 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86935 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86935 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86936 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86936 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86937 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86937 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86938 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86938 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86938 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86941 port_name is not eth0 or eth1!
2025-11-06T15:54:42.86941 port_name is not eth0 or eth1!
2025-11-06T15:57:31.11343 port_name is not eth0 or eth1!timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T15:57:31.11346 
2025-11-06T15:57:31.11356 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T15:57:31.11611 1762444651: Socket error on client mosq-dkwRHtKIg6mXSiT9BW, disconnecting.
2025-11-06T15:57:31.15239 1762444651: New connection from 127.0.0.1 on port 1883.
2025-11-06T15:57:31.15249 1762444651: New client connected from 127.0.0.1 as mosq-dQ65gFjPKGe2g1JOm1 (p2, c1, k60).
2025-11-06T15:57:34.11374 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T15:57:34.11377 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T15:57:38.25900 rai0
2025-11-06T15:57:38.25901 
2025-11-06T15:57:38.25901  wrq.ifr_name = rai0
2025-11-06T15:57:38.25902 
2025-11-06T15:57:38.25902  wrq.ifr_name = rai4
2025-11-06T15:57:38.25902 
2025-11-06T15:57:38.25903  wrq.ifr_name = rai0
2025-11-06T15:57:38.25903 
2025-11-06T15:57:38.25904  wrq.ifr_name = rai0
2025-11-06T15:57:38.25904 
2025-11-06T15:57:38.25905  wrq.ifr_name = rai4
2025-11-06T15:57:38.25905 
2025-11-06T15:57:38.25905  wrq.ifr_name = rai0
2025-11-06T15:57:38.25906 
2025-11-06T15:57:38.25906  wrq.ifr_name = rai0
2025-11-06T15:57:38.25907 
2025-11-06T15:57:38.25907  wrq.ifr_name = rai4
2025-11-06T15:57:38.25907 
2025-11-06T15:57:38.25908  wrq.ifr_name = rai0
2025-11-06T15:57:38.25908 
2025-11-06T15:57:38.25909  wrq.ifr_name = rai0
2025-11-06T15:57:38.25909 
2025-11-06T15:57:38.25909  wrq.ifr_name = rai4
2025-11-06T15:57:38.25910 
2025-11-06T15:57:38.25910  wrq.ifr_name = rai0
2025-11-06T15:57:38.25911 
2025-11-06T15:57:38.25911  wrq.ifr_name = rai0
2025-11-06T15:57:38.25911 
2025-11-06T15:57:38.25912  wrq.ifr_name = rai4
2025-11-06T15:57:38.25913 
2025-11-06T15:57:38.25914  wrq.ifr_name = rai0
2025-11-06T15:57:38.25914 
2025-11-06T15:57:38.25914  wrq.ifr_name = rai0
2025-11-06T15:57:38.25915 
2025-11-06T15:57:38.25915  wrq.ifr_name = rai4
2025-11-06T15:57:38.25916 
2025-11-06T15:57:38.25916  wrq.ifr_name = rai0
2025-11-06T15:57:38.25917 
2025-11-06T15:57:38.25917  wrq.ifr_name = rai0
2025-11-06T15:57:38.25917 
2025-11-06T15:57:38.25918  wrq.ifr_name = rai4
2025-11-06T15:57:38.25918 
2025-11-06T15:57:38.25918  wrq.ifr_name = rai0
2025-11-06T15:57:38.25919 
2025-11-06T15:57:38.25919  wrq.ifr_name = rai0
2025-11-06T15:57:38.25920 
2025-11-06T15:57:38.25920  wrq.ifr_name = rai4
2025-11-06T15:57:38.25921 
2025-11-06T15:57:38.25921  wrq.ifr_name = rai0
2025-11-06T15:57:38.25921 
2025-11-06T15:57:38.25922  wrq.ifr_name = rai0
2025-11-06T15:57:38.25922 
2025-11-06T15:57:38.25922  wrq.ifr_name = rai4
2025-11-06T15:57:38.25923 
2025-11-06T15:57:38.25923  wrq.ifr_name = rai0
2025-11-06T15:57:38.25924 
2025-11-06T15:57:38.25924  wrq.ifr_name = rai0
2025-11-06T15:57:38.25926 
2025-11-06T15:57:38.25927  wrq.ifr_name = rai4
2025-11-06T15:57:38.25927 
2025-11-06T15:57:38.25927  wrq.ifr_name = rai0
2025-11-06T15:57:38.25928 
2025-11-06T15:57:38.25928  wrq.ifr_name = rai0
2025-11-06T15:57:38.25929 
2025-11-06T15:57:38.25929  wrq.ifr_name = rai4
2025-11-06T15:57:38.25929 
2025-11-06T15:57:38.25930  wrq.ifr_name = rai0
2025-11-06T15:57:38.25930 
2025-11-06T15:57:38.25931  wrq.ifr_name = rai0
2025-11-06T15:57:38.25931 
2025-11-06T15:57:38.25931  wrq.ifr_name = rai4
2025-11-06T15:57:38.25932 
2025-11-06T15:57:38.25932  wrq.ifr_name = rai0
2025-11-06T15:57:38.25933 
2025-11-06T15:57:38.25933  wrq.ifr_name = rai0
2025-11-06T15:57:38.25933 
2025-11-06T15:57:38.25934  wrq.ifr_name = rai4
2025-11-06T15:57:38.25934 
2025-11-06T15:57:38.25935  wrq.ifr_name = rai0
2025-11-06T15:57:38.25935 
2025-11-06T15:57:38.25935  wrq.ifr_name = rai0
2025-11-06T15:57:38.25936 
2025-11-06T15:57:38.25936  wrq.ifr_name = rai4
2025-11-06T15:57:38.25937 
2025-11-06T15:57:38.25937  wrq.ifr_name = rai0
2025-11-06T15:57:38.25938 
2025-11-06T15:57:38.25938  wrq.ifr_name = rai0
2025-11-06T15:57:38.25939 
2025-11-06T15:57:38.25939  wrq.ifr_name = rai4
2025-11-06T15:57:38.25939 
2025-11-06T15:57:38.25940  wrq.ifr_name = rai0
2025-11-06T15:57:38.25940 
2025-11-06T15:57:38.25942  wrq.ifr_name = rai0
2025-11-06T15:57:38.25943 
2025-11-06T16:00:52.44289  wrq.ifr_name = /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T16:00:52.44884 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T16:00:53.25290 rai4
2025-11-06T16:00:53.25291 
2025-11-06T16:00:53.25291  wrq.ifr_name = rai0
2025-11-06T16:00:53.25292 
2025-11-06T16:00:53.25292  wrq.ifr_name = rai0
2025-11-06T16:00:53.25293 
2025-11-06T16:00:53.25293  wrq.ifr_name = rai4
2025-11-06T16:00:53.25294 
2025-11-06T16:00:53.25294  wrq.ifr_name = rai0
2025-11-06T16:00:53.25294 
2025-11-06T16:00:53.25295  wrq.ifr_name = rai0
2025-11-06T16:00:53.25295 
2025-11-06T16:00:53.25296  wrq.ifr_name = rai4
2025-11-06T16:00:53.25296 
2025-11-06T16:00:53.25296  wrq.ifr_name = rai0
2025-11-06T16:00:53.25297 
2025-11-06T16:00:53.25297  wrq.ifr_name = rai0
2025-11-06T16:00:53.25298 
2025-11-06T16:00:53.25298  wrq.ifr_name = rai4
2025-11-06T16:00:53.25299 
2025-11-06T16:00:53.25299  wrq.ifr_name = rai0
2025-11-06T16:00:53.25299 
2025-11-06T16:00:53.25300  wrq.ifr_name = rai0
2025-11-06T16:00:53.25300 
2025-11-06T16:00:53.25301  wrq.ifr_name = rai4
2025-11-06T16:00:53.25301 
2025-11-06T16:00:53.25301  wrq.ifr_name = rai0
2025-11-06T16:00:53.25302 
2025-11-06T16:00:53.25302  wrq.ifr_name = rai0
2025-11-06T16:00:53.25304 
2025-11-06T16:00:53.25304  wrq.ifr_name = rai4
2025-11-06T16:00:53.25305 
2025-11-06T16:00:53.25305  wrq.ifr_name = rai0
2025-11-06T16:00:53.25305 
2025-11-06T16:00:53.25306  wrq.ifr_name = rai0
2025-11-06T16:00:53.25306 
2025-11-06T16:00:53.25307  wrq.ifr_name = rai4
2025-11-06T16:00:53.25307 
2025-11-06T16:00:53.25307  wrq.ifr_name = rai0
2025-11-06T16:00:53.25308 
2025-11-06T16:00:53.25308  wrq.ifr_name = rai0
2025-11-06T16:00:53.25309 
2025-11-06T16:00:53.25309  wrq.ifr_name = rai4
2025-11-06T16:00:53.25310 
2025-11-06T16:00:53.25310  wrq.ifr_name = rai0
2025-11-06T16:00:53.25310 
2025-11-06T16:00:53.25311  wrq.ifr_name = rai0
2025-11-06T16:00:53.25311 
2025-11-06T16:00:53.25312  wrq.ifr_name = rai4
2025-11-06T16:00:53.25312 
2025-11-06T16:00:53.25312  wrq.ifr_name = rai0
2025-11-06T16:00:53.25313 
2025-11-06T16:00:53.25313  wrq.ifr_name = rai0
2025-11-06T16:00:53.25314 
2025-11-06T16:00:53.25314  wrq.ifr_name = rai4
2025-11-06T16:00:53.25315 
2025-11-06T16:00:53.25315  wrq.ifr_name = rai0
2025-11-06T16:00:53.25317 
2025-11-06T16:00:53.25318  wrq.ifr_name = rai0
2025-11-06T16:00:53.25318 
2025-11-06T16:00:53.25319  wrq.ifr_name = rai4
2025-11-06T16:00:53.25319 
2025-11-06T16:00:53.25320  wrq.ifr_name = rai0
2025-11-06T16:00:53.25320 
2025-11-06T16:00:53.25320  wrq.ifr_name = rai0
2025-11-06T16:00:53.25321 
2025-11-06T16:00:53.25321  wrq.ifr_name = rai4
2025-11-06T16:00:53.25322 
2025-11-06T16:00:53.25322  wrq.ifr_name = rai0
2025-11-06T16:00:53.25323 
2025-11-06T16:00:53.25323  wrq.ifr_name = rai0
2025-11-06T16:00:53.25323 
2025-11-06T16:00:53.25324  wrq.ifr_name = rai4
2025-11-06T16:00:53.25324 
2025-11-06T16:00:53.25325  wrq.ifr_name = rai0
2025-11-06T16:00:53.25325 
2025-11-06T16:00:53.25325  wrq.ifr_name = rai0
2025-11-06T16:00:53.25326 
2025-11-06T16:00:53.25326  wrq.ifr_name = rai4
2025-11-06T16:00:53.25327 
2025-11-06T16:00:53.25327  wrq.ifr_name = rai0
2025-11-06T16:00:53.25327 
2025-11-06T16:00:53.25328  wrq.ifr_name = rai0
2025-11-06T16:00:53.25328 
2025-11-06T16:00:53.25329  wrq.ifr_name = rai4
2025-11-06T16:00:53.25330 
2025-11-06T16:00:53.25330  wrq.ifr_name = rai0
2025-11-06T16:00:53.25330 
2025-11-06T16:00:53.25331  wrq.ifr_name = rai0
2025-11-06T16:00:53.25331 
2025-11-06T16:00:53.25332  wrq.ifr_name = rai4
2025-11-06T16:00:53.25332 
2025-11-06T16:00:53.25334  wrq.ifr_name = rai0
2025-11-06T16:00:53.25334 
2025-11-06T16:02:31.11325  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T16:02:31.11326 
2025-11-06T16:02:31.11337 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T16:02:31.11800 1762444951: Socket error on client mosq-dQ65gFjPKGe2g1JOm1, disconnecting.
2025-11-06T16:02:31.14959 1762444951: New connection from 127.0.0.1 on port 1883.
2025-11-06T16:02:31.14978 1762444951: New client connected from 127.0.0.1 as mosq-xxQwxXfFMaycFPpnpB (p2, c1, k60).
2025-11-06T16:02:34.11347 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T16:02:34.11351 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T16:04:08.18835 rai0
2025-11-06T16:04:08.18836 
2025-11-06T16:04:08.18837  wrq.ifr_name = rai4
2025-11-06T16:04:08.18837 
2025-11-06T16:04:08.18838  wrq.ifr_name = rai0
2025-11-06T16:04:08.18838 
2025-11-06T16:04:08.18838  wrq.ifr_name = rai0
2025-11-06T16:04:08.18839 
2025-11-06T16:04:08.18839  wrq.ifr_name = rai4
2025-11-06T16:04:08.18840 
2025-11-06T16:04:08.18840  wrq.ifr_name = rai0
2025-11-06T16:04:08.18841 
2025-11-06T16:04:08.18841  wrq.ifr_name = rai0
2025-11-06T16:04:08.18841 
2025-11-06T16:04:08.18842  wrq.ifr_name = rai4
2025-11-06T16:04:08.18842 
2025-11-06T16:04:08.18843  wrq.ifr_name = rai0
2025-11-06T16:04:08.18843 
2025-11-06T16:04:08.18843  wrq.ifr_name = rai0
2025-11-06T16:04:08.18844 
2025-11-06T16:04:08.18844  wrq.ifr_name = rai4
2025-11-06T16:04:08.18845 
2025-11-06T16:04:08.18845  wrq.ifr_name = rai0
2025-11-06T16:04:08.18846 
2025-11-06T16:04:08.18846  wrq.ifr_name = rai0
2025-11-06T16:04:08.18846 
2025-11-06T16:04:08.18847  wrq.ifr_name = rai4
2025-11-06T16:04:08.18847 
2025-11-06T16:04:08.18848  wrq.ifr_name = rai0
2025-11-06T16:04:08.18849 
2025-11-06T16:04:08.18855  wrq.ifr_name = rai0
2025-11-06T16:04:08.18856 
2025-11-06T16:04:08.18856  wrq.ifr_name = rai4
2025-11-06T16:04:08.18857 
2025-11-06T16:04:08.18857  wrq.ifr_name = rai0
2025-11-06T16:04:08.18857 
2025-11-06T16:04:08.18858  wrq.ifr_name = rai0
2025-11-06T16:04:08.18858 
2025-11-06T16:04:08.18859  wrq.ifr_name = rai4
2025-11-06T16:04:08.18859 
2025-11-06T16:04:08.18860  wrq.ifr_name = rai0
2025-11-06T16:04:08.18860 
2025-11-06T16:04:08.18860  wrq.ifr_name = rai0
2025-11-06T16:04:08.18861 
2025-11-06T16:04:08.18861  wrq.ifr_name = rai4
2025-11-06T16:04:08.18862 
2025-11-06T16:04:08.18862  wrq.ifr_name = rai0
2025-11-06T16:04:08.18862 
2025-11-06T16:04:08.18863  wrq.ifr_name = rai0
2025-11-06T16:04:08.18863 
2025-11-06T16:04:08.18864  wrq.ifr_name = rai4
2025-11-06T16:04:08.18864 
2025-11-06T16:04:08.18865  wrq.ifr_name = rai0
2025-11-06T16:04:08.18865 
2025-11-06T16:04:08.18865  wrq.ifr_name = rai0
2025-11-06T16:04:08.18866 
2025-11-06T16:04:08.18866  wrq.ifr_name = rai4
2025-11-06T16:04:08.18869 
2025-11-06T16:04:08.18869  wrq.ifr_name = rai0
2025-11-06T16:04:08.18870 
2025-11-06T16:04:08.18870  wrq.ifr_name = rai0
2025-11-06T16:04:08.18871 
2025-11-06T16:04:08.18871  wrq.ifr_name = rai4
2025-11-06T16:04:08.18872 
2025-11-06T16:04:08.18872  wrq.ifr_name = rai0
2025-11-06T16:04:08.18872 
2025-11-06T16:04:08.18873  wrq.ifr_name = rai0
2025-11-06T16:04:08.18873 
2025-11-06T16:04:08.18874  wrq.ifr_name = rai4
2025-11-06T16:04:08.18874 
2025-11-06T16:04:08.18874  wrq.ifr_name = rai0
2025-11-06T16:04:08.18875 
2025-11-06T16:04:08.18875  wrq.ifr_name = rai0
2025-11-06T16:04:08.18876 
2025-11-06T16:04:08.18876  wrq.ifr_name = rai4
2025-11-06T16:04:08.18877 
2025-11-06T16:04:08.18877  wrq.ifr_name = rai0
2025-11-06T16:04:08.18877 
2025-11-06T16:04:08.18878  wrq.ifr_name = rai0
2025-11-06T16:04:08.18878 
2025-11-06T16:04:08.18879  wrq.ifr_name = rai4
2025-11-06T16:04:08.18879 
2025-11-06T16:04:08.18879  wrq.ifr_name = rai0
2025-11-06T16:04:08.18880 
2025-11-06T16:04:08.18880  wrq.ifr_name = rai0
2025-11-06T16:04:08.18881 
2025-11-06T16:04:08.18881  wrq.ifr_name = rai4
2025-11-06T16:04:08.18882 
2025-11-06T16:04:08.18882  wrq.ifr_name = rai0
2025-11-06T16:04:08.18883 
2025-11-06T16:04:08.18883  wrq.ifr_name = rai0
2025-11-06T16:04:08.18884 
2025-11-06T16:04:08.18886  wrq.ifr_name = rai4
2025-11-06T16:04:08.18886 
2025-11-06T16:07:08.27395  wrq.ifr_name = rai0
2025-11-06T16:07:08.27396 
2025-11-06T16:07:08.27397  wrq.ifr_name = rai0
2025-11-06T16:07:08.27397 
2025-11-06T16:07:08.27398  wrq.ifr_name = rai4
2025-11-06T16:07:08.27398 
2025-11-06T16:07:08.27399  wrq.ifr_name = rai0
2025-11-06T16:07:08.27399 
2025-11-06T16:07:08.27399  wrq.ifr_name = rai0
2025-11-06T16:07:08.27400 
2025-11-06T16:07:08.27400  wrq.ifr_name = rai4
2025-11-06T16:07:08.27401 
2025-11-06T16:07:08.27401  wrq.ifr_name = rai0
2025-11-06T16:07:08.27402 
2025-11-06T16:07:08.27402  wrq.ifr_name = rai0
2025-11-06T16:07:08.27402 
2025-11-06T16:07:08.27403  wrq.ifr_name = rai4
2025-11-06T16:07:08.27403 
2025-11-06T16:07:08.27404  wrq.ifr_name = rai0
2025-11-06T16:07:08.27404 
2025-11-06T16:07:08.27405  wrq.ifr_name = rai0
2025-11-06T16:07:08.27405 
2025-11-06T16:07:08.27405  wrq.ifr_name = rai4
2025-11-06T16:07:08.27406 
2025-11-06T16:07:08.27406  wrq.ifr_name = rai0
2025-11-06T16:07:08.27407 
2025-11-06T16:07:08.27407  wrq.ifr_name = rai0
2025-11-06T16:07:08.27407 
2025-11-06T16:07:08.27409  wrq.ifr_name = rai4
2025-11-06T16:07:08.27409 
2025-11-06T16:07:08.27410  wrq.ifr_name = rai0
2025-11-06T16:07:08.27410 
2025-11-06T16:07:08.27411  wrq.ifr_name = rai0
2025-11-06T16:07:08.27411 
2025-11-06T16:07:08.27412  wrq.ifr_name = rai4
2025-11-06T16:07:08.27412 
2025-11-06T16:07:08.27412  wrq.ifr_name = rai0
2025-11-06T16:07:08.27413 
2025-11-06T16:07:08.27413  wrq.ifr_name = rai0
2025-11-06T16:07:08.27414 
2025-11-06T16:07:08.27414  wrq.ifr_name = rai4
2025-11-06T16:07:08.27414 
2025-11-06T16:07:08.27415  wrq.ifr_name = rai0
2025-11-06T16:07:08.27415 
2025-11-06T16:07:08.27416  wrq.ifr_name = rai0
2025-11-06T16:07:08.27416 
2025-11-06T16:07:08.27416  wrq.ifr_name = rai4
2025-11-06T16:07:08.27417 
2025-11-06T16:07:08.27417  wrq.ifr_name = rai0
2025-11-06T16:07:08.27418 
2025-11-06T16:07:08.27418  wrq.ifr_name = rai0
2025-11-06T16:07:08.27419 
2025-11-06T16:07:08.27419  wrq.ifr_name = rai4
2025-11-06T16:07:08.27419 
2025-11-06T16:07:08.27420  wrq.ifr_name = rai0
2025-11-06T16:07:08.27420 
2025-11-06T16:07:08.27421  wrq.ifr_name = rai0
2025-11-06T16:07:08.27421 
2025-11-06T16:07:08.27422  wrq.ifr_name = rai4
2025-11-06T16:07:08.27422 
2025-11-06T16:07:08.27423  wrq.ifr_name = rai0
2025-11-06T16:07:08.27423 
2025-11-06T16:07:08.27423  wrq.ifr_name = rai0
2025-11-06T16:07:08.27424 
2025-11-06T16:07:08.27424  wrq.ifr_name = rai4
2025-11-06T16:07:08.27425 
2025-11-06T16:07:08.27425  wrq.ifr_name = rai0
2025-11-06T16:07:08.27426 
2025-11-06T16:07:08.27426  wrq.ifr_name = rai0
2025-11-06T16:07:08.27426 
2025-11-06T16:07:08.27427  wrq.ifr_name = rai4
2025-11-06T16:07:08.27427 
2025-11-06T16:07:08.27428  wrq.ifr_name = rai0
2025-11-06T16:07:08.27428 
2025-11-06T16:07:08.27428  wrq.ifr_name = rai0
2025-11-06T16:07:08.27429 
2025-11-06T16:07:08.27429  wrq.ifr_name = rai4
2025-11-06T16:07:08.27430 
2025-11-06T16:07:08.27430  wrq.ifr_name = rai0
2025-11-06T16:07:08.27431 
2025-11-06T16:07:08.27431  wrq.ifr_name = rai0
2025-11-06T16:07:08.27438 
2025-11-06T16:07:08.27439  wrq.ifr_name = rai4
2025-11-06T16:07:08.27439 
2025-11-06T16:07:08.27442  wrq.ifr_name = rai0
2025-11-06T16:07:08.27443 
2025-11-06T16:07:08.27443  wrq.ifr_name = rai0
2025-11-06T16:07:08.27444 
2025-11-06T16:07:08.27444  wrq.ifr_name = rai4
2025-11-06T16:07:08.27444 
2025-11-06T16:07:08.27447  wrq.ifr_name = rai0
2025-11-06T16:07:08.27447 
2025-11-06T16:07:08.27448  wrq.ifr_name = rai0
2025-11-06T16:07:08.27448 
2025-11-06T16:07:31.11322  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T16:07:31.11323 
2025-11-06T16:07:31.11326 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T16:07:31.11424 1762445251: Socket error on client mosq-xxQwxXfFMaycFPpnpB, disconnecting.
2025-11-06T16:07:31.15825 1762445251: New connection from 127.0.0.1 on port 1883.
2025-11-06T16:07:31.15830 1762445251: New client connected from 127.0.0.1 as mosq-d9iy5bbyVLQim0ccGV (p2, c1, k60).
2025-11-06T16:07:34.11345 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T16:07:34.11348 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T16:10:22.45360 /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T16:10:22.46134 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T16:10:23.27806 rai4
2025-11-06T16:10:23.27807 
2025-11-06T16:10:23.27808  wrq.ifr_name = rai0
2025-11-06T16:10:23.27808 
2025-11-06T16:10:23.27809  wrq.ifr_name = rai0
2025-11-06T16:10:23.27809 
2025-11-06T16:10:23.27810  wrq.ifr_name = rai4
2025-11-06T16:10:23.27810 
2025-11-06T16:10:23.27810  wrq.ifr_name = rai0
2025-11-06T16:10:23.27811 
2025-11-06T16:10:23.27811  wrq.ifr_name = rai0
2025-11-06T16:10:23.27812 
2025-11-06T16:10:23.27812  wrq.ifr_name = rai4
2025-11-06T16:10:23.27812 
2025-11-06T16:10:23.27813  wrq.ifr_name = rai0
2025-11-06T16:10:23.27813 
2025-11-06T16:10:23.27814  wrq.ifr_name = rai0
2025-11-06T16:10:23.27814 
2025-11-06T16:10:23.27814  wrq.ifr_name = rai4
2025-11-06T16:10:23.27815 
2025-11-06T16:10:23.27815  wrq.ifr_name = rai0
2025-11-06T16:10:23.27816 
2025-11-06T16:10:23.27816  wrq.ifr_name = rai0
2025-11-06T16:10:23.27816 
2025-11-06T16:10:23.27817  wrq.ifr_name = rai4
2025-11-06T16:10:23.27817 
2025-11-06T16:10:23.27818  wrq.ifr_name = rai0
2025-11-06T16:10:23.27818 
2025-11-06T16:10:23.27818  wrq.ifr_name = rai0
2025-11-06T16:10:23.27820 
2025-11-06T16:10:23.27820  wrq.ifr_name = rai4
2025-11-06T16:10:23.27821 
2025-11-06T16:10:23.27821  wrq.ifr_name = rai0
2025-11-06T16:10:23.27821 
2025-11-06T16:10:23.27822  wrq.ifr_name = rai0
2025-11-06T16:10:23.27822 
2025-11-06T16:10:23.27823  wrq.ifr_name = rai4
2025-11-06T16:10:23.27823 
2025-11-06T16:10:23.27823  wrq.ifr_name = rai0
2025-11-06T16:10:23.27824 
2025-11-06T16:10:23.27824  wrq.ifr_name = rai0
2025-11-06T16:10:23.27825 
2025-11-06T16:10:23.27825  wrq.ifr_name = rai4
2025-11-06T16:10:23.27825 
2025-11-06T16:10:23.27826  wrq.ifr_name = rai0
2025-11-06T16:10:23.27826 
2025-11-06T16:10:23.27827  wrq.ifr_name = rai0
2025-11-06T16:10:23.27827 
2025-11-06T16:10:23.27827  wrq.ifr_name = rai4
2025-11-06T16:10:23.27828 
2025-11-06T16:10:23.27828  wrq.ifr_name = rai0
2025-11-06T16:10:23.27829 
2025-11-06T16:10:23.27829  wrq.ifr_name = rai0
2025-11-06T16:10:23.27829 
2025-11-06T16:10:23.27830  wrq.ifr_name = rai4
2025-11-06T16:10:23.27830 
2025-11-06T16:10:23.27831  wrq.ifr_name = rai0
2025-11-06T16:10:23.27831 
2025-11-06T16:10:23.27832  wrq.ifr_name = rai0
2025-11-06T16:10:23.27832 
2025-11-06T16:10:23.27833  wrq.ifr_name = rai4
2025-11-06T16:10:23.27833 
2025-11-06T16:10:23.27833  wrq.ifr_name = rai0
2025-11-06T16:10:23.27834 
2025-11-06T16:10:23.27834  wrq.ifr_name = rai0
2025-11-06T16:10:23.27835 
2025-11-06T16:10:23.27835  wrq.ifr_name = rai4
2025-11-06T16:10:23.27835 
2025-11-06T16:10:23.27836  wrq.ifr_name = rai0
2025-11-06T16:10:23.27836 
2025-11-06T16:10:23.27837  wrq.ifr_name = rai0
2025-11-06T16:10:23.27837 
2025-11-06T16:10:23.27837  wrq.ifr_name = rai4
2025-11-06T16:10:23.27838 
2025-11-06T16:10:23.27838  wrq.ifr_name = rai0
2025-11-06T16:10:23.27839 
2025-11-06T16:10:23.27839  wrq.ifr_name = rai0
2025-11-06T16:10:23.27839 
2025-11-06T16:10:23.27840  wrq.ifr_name = rai4
2025-11-06T16:10:23.27840 
2025-11-06T16:10:23.27841  wrq.ifr_name = rai0
2025-11-06T16:10:23.27841 
2025-11-06T16:10:23.27841  wrq.ifr_name = rai0
2025-11-06T16:10:23.27842 
2025-11-06T16:10:23.27842  wrq.ifr_name = rai4
2025-11-06T16:10:23.27845 
2025-11-06T16:10:23.27845  wrq.ifr_name = rai0
2025-11-06T16:10:23.27845 
2025-11-06T16:10:23.27846  wrq.ifr_name = rai0
2025-11-06T16:10:23.27846 
2025-11-06T16:10:23.27847  wrq.ifr_name = rai4
2025-11-06T16:10:23.27847 
2025-11-06T16:10:23.27849  wrq.ifr_name = rai0
2025-11-06T16:10:23.27849 
2025-11-06T16:10:44.36336  wrq.ifr_name = 
2025-11-06T16:10:44.36337 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36338 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36338 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36339 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36339 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36340 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36340 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36341 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36341 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36341 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36342 rgw_getWanStats wan_name=eth0
2025-11-06T16:10:44.36342 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36343 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36343 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36344 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36344 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36344 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36346 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36347 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36347 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36348 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36348 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36348 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36349 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36349 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36350 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36350 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36351 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36351 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36351 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36353 port_name is not eth0 or eth1!
2025-11-06T16:10:44.36354 port_name is not eth0 or eth1!
2025-11-06T16:12:31.11353 port_name is not eth0 or eth1!timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T16:12:31.11357 
2025-11-06T16:12:31.11358 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T16:12:31.11589 1762445551: Socket error on client mosq-d9iy5bbyVLQim0ccGV, disconnecting.
2025-11-06T16:12:31.15096 1762445551: New connection from 127.0.0.1 on port 1883.
2025-11-06T16:12:31.15104 1762445551: New client connected from 127.0.0.1 as mosq-FCeysddBcOOjueroN8 (p2, c1, k60).
2025-11-06T16:12:34.11380 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T16:12:34.11383 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T16:13:37.86173 rai0
2025-11-06T16:13:37.86174 
2025-11-06T16:13:37.86175  wrq.ifr_name = rai4
2025-11-06T16:13:37.86175 
2025-11-06T16:13:37.86176  wrq.ifr_name = rai0
2025-11-06T16:13:37.86176 
2025-11-06T16:13:37.86177  wrq.ifr_name = rai0
2025-11-06T16:13:37.86177 
2025-11-06T16:13:37.86177  wrq.ifr_name = rai4
2025-11-06T16:13:37.86178 
2025-11-06T16:13:37.86178  wrq.ifr_name = rai0
2025-11-06T16:13:37.86179 
2025-11-06T16:13:37.86179  wrq.ifr_name = rai0
2025-11-06T16:13:37.86179 
2025-11-06T16:13:37.86180  wrq.ifr_name = rai4
2025-11-06T16:13:37.86180 
2025-11-06T16:13:37.86181  wrq.ifr_name = rai0
2025-11-06T16:13:37.86181 
2025-11-06T16:13:37.86181  wrq.ifr_name = rai0
2025-11-06T16:13:37.86182 
2025-11-06T16:13:37.86182  wrq.ifr_name = rai4
2025-11-06T16:13:37.86183 
2025-11-06T16:13:37.86183  wrq.ifr_name = rai0
2025-11-06T16:13:37.86183 
2025-11-06T16:13:37.86184  wrq.ifr_name = rai0
2025-11-06T16:13:37.86184 
2025-11-06T16:13:37.86185  wrq.ifr_name = rai4
2025-11-06T16:13:37.86185 
2025-11-06T16:13:37.86185  wrq.ifr_name = rai0
2025-11-06T16:13:37.86188 
2025-11-06T16:13:37.86189  wrq.ifr_name = rai0
2025-11-06T16:13:37.86189 
2025-11-06T16:13:37.86190  wrq.ifr_name = rai4
2025-11-06T16:13:37.86190 
2025-11-06T16:13:37.86191  wrq.ifr_name = rai0
2025-11-06T16:13:37.86191 
2025-11-06T16:13:37.86191  wrq.ifr_name = rai0
2025-11-06T16:13:37.86192 
2025-11-06T16:13:37.86192  wrq.ifr_name = rai4
2025-11-06T16:13:37.86193 
2025-11-06T16:13:37.86193  wrq.ifr_name = rai0
2025-11-06T16:13:37.86193 
2025-11-06T16:13:37.86194  wrq.ifr_name = rai0
2025-11-06T16:13:37.86194 
2025-11-06T16:13:37.86195  wrq.ifr_name = rai4
2025-11-06T16:13:37.86195 
2025-11-06T16:13:37.86195  wrq.ifr_name = rai0
2025-11-06T16:13:37.86196 
2025-11-06T16:13:37.86196  wrq.ifr_name = rai0
2025-11-06T16:13:37.86197 
2025-11-06T16:13:37.86197  wrq.ifr_name = rai4
2025-11-06T16:13:37.86197 
2025-11-06T16:13:37.86198  wrq.ifr_name = rai0
2025-11-06T16:13:37.86198 
2025-11-06T16:13:37.86199  wrq.ifr_name = rai0
2025-11-06T16:13:37.86199 
2025-11-06T16:13:37.86199  wrq.ifr_name = rai4
2025-11-06T16:13:37.86200 
2025-11-06T16:13:37.86201  wrq.ifr_name = rai0
2025-11-06T16:13:37.86201 
2025-11-06T16:13:37.86201  wrq.ifr_name = rai0
2025-11-06T16:13:37.86202 
2025-11-06T16:13:37.86202  wrq.ifr_name = rai4
2025-11-06T16:13:37.86203 
2025-11-06T16:13:37.86203  wrq.ifr_name = rai0
2025-11-06T16:13:37.86203 
2025-11-06T16:13:37.86204  wrq.ifr_name = rai0
2025-11-06T16:13:37.86204 
2025-11-06T16:13:37.86205  wrq.ifr_name = rai4
2025-11-06T16:13:37.86205 
2025-11-06T16:13:37.86205  wrq.ifr_name = rai0
2025-11-06T16:13:37.86206 
2025-11-06T16:13:37.86206  wrq.ifr_name = rai0
2025-11-06T16:13:37.86207 
2025-11-06T16:13:37.86207  wrq.ifr_name = rai4
2025-11-06T16:13:37.86207 
2025-11-06T16:13:37.86208  wrq.ifr_name = rai0
2025-11-06T16:13:37.86212 
2025-11-06T16:13:37.86213  wrq.ifr_name = rai0
2025-11-06T16:13:37.86213 
2025-11-06T16:13:37.86214  wrq.ifr_name = rai4
2025-11-06T16:13:37.86214 
2025-11-06T16:13:37.86215  wrq.ifr_name = rai0
2025-11-06T16:13:37.86215 
2025-11-06T16:13:37.86215  wrq.ifr_name = rai0
2025-11-06T16:13:37.86216 
2025-11-06T16:13:37.86217  wrq.ifr_name = rai4
2025-11-06T16:13:37.86217 
2025-11-06T16:13:37.86217  wrq.ifr_name = rai0
2025-11-06T16:13:37.86218 
2025-11-06T16:13:37.86218  wrq.ifr_name = rai0
2025-11-06T16:13:37.86219 
2025-11-06T16:13:37.86221  wrq.ifr_name = rai4
2025-11-06T16:13:37.86221 
2025-11-06T16:16:37.96360  wrq.ifr_name = rai0
2025-11-06T16:16:37.96360 
2025-11-06T16:16:37.96361  wrq.ifr_name = rai0
2025-11-06T16:16:37.96361 
2025-11-06T16:16:37.96362  wrq.ifr_name = rai4
2025-11-06T16:16:37.96362 
2025-11-06T16:16:37.96363  wrq.ifr_name = rai0
2025-11-06T16:16:37.96363 
2025-11-06T16:16:37.96363  wrq.ifr_name = rai0
2025-11-06T16:16:37.96364 
2025-11-06T16:16:37.96364  wrq.ifr_name = rai4
2025-11-06T16:16:37.96365 
2025-11-06T16:16:37.96365  wrq.ifr_name = rai0
2025-11-06T16:16:37.96365 
2025-11-06T16:16:37.96366  wrq.ifr_name = rai0
2025-11-06T16:16:37.96366 
2025-11-06T16:16:37.96367  wrq.ifr_name = rai4
2025-11-06T16:16:37.96367 
2025-11-06T16:16:37.96367  wrq.ifr_name = rai0
2025-11-06T16:16:37.96368 
2025-11-06T16:16:37.96368  wrq.ifr_name = rai0
2025-11-06T16:16:37.96369 
2025-11-06T16:16:37.96369  wrq.ifr_name = rai4
2025-11-06T16:16:37.96369 
2025-11-06T16:16:37.96370  wrq.ifr_name = rai0
2025-11-06T16:16:37.96370 
2025-11-06T16:16:37.96371  wrq.ifr_name = rai0
2025-11-06T16:16:37.96371 
2025-11-06T16:16:37.96374  wrq.ifr_name = rai4
2025-11-06T16:16:37.96375 
2025-11-06T16:16:37.96375  wrq.ifr_name = rai0
2025-11-06T16:16:37.96376 
2025-11-06T16:16:37.96376  wrq.ifr_name = rai0
2025-11-06T16:16:37.96376 
2025-11-06T16:16:37.96377  wrq.ifr_name = rai4
2025-11-06T16:16:37.96377 
2025-11-06T16:16:37.96378  wrq.ifr_name = rai0
2025-11-06T16:16:37.96378 
2025-11-06T16:16:37.96378  wrq.ifr_name = rai0
2025-11-06T16:16:37.96379 
2025-11-06T16:16:37.96379  wrq.ifr_name = rai4
2025-11-06T16:16:37.96380 
2025-11-06T16:16:37.96380  wrq.ifr_name = rai0
2025-11-06T16:16:37.96380 
2025-11-06T16:16:37.96381  wrq.ifr_name = rai0
2025-11-06T16:16:37.96381 
2025-11-06T16:16:37.96382  wrq.ifr_name = rai4
2025-11-06T16:16:37.96382 
2025-11-06T16:16:37.96382  wrq.ifr_name = rai0
2025-11-06T16:16:37.96383 
2025-11-06T16:16:37.96383  wrq.ifr_name = rai0
2025-11-06T16:16:37.96384 
2025-11-06T16:16:37.96384  wrq.ifr_name = rai4
2025-11-06T16:16:37.96384 
2025-11-06T16:16:37.96385  wrq.ifr_name = rai0
2025-11-06T16:16:37.96385 
2025-11-06T16:16:37.96386  wrq.ifr_name = rai0
2025-11-06T16:16:37.96386 
2025-11-06T16:16:37.96387  wrq.ifr_name = rai4
2025-11-06T16:16:37.96387 
2025-11-06T16:16:37.96388  wrq.ifr_name = rai0
2025-11-06T16:16:37.96388 
2025-11-06T16:16:37.96388  wrq.ifr_name = rai0
2025-11-06T16:16:37.96389 
2025-11-06T16:16:37.96389  wrq.ifr_name = rai4
2025-11-06T16:16:37.96390 
2025-11-06T16:16:37.96390  wrq.ifr_name = rai0
2025-11-06T16:16:37.96390 
2025-11-06T16:16:37.96391  wrq.ifr_name = rai0
2025-11-06T16:16:37.96391 
2025-11-06T16:16:37.96392  wrq.ifr_name = rai4
2025-11-06T16:16:37.96392 
2025-11-06T16:16:37.96392  wrq.ifr_name = rai0
2025-11-06T16:16:37.96393 
2025-11-06T16:16:37.96393  wrq.ifr_name = rai0
2025-11-06T16:16:37.96394 
2025-11-06T16:16:37.96394  wrq.ifr_name = rai4
2025-11-06T16:16:37.96394 
2025-11-06T16:16:37.96395  wrq.ifr_name = rai0
2025-11-06T16:16:37.96395 
2025-11-06T16:16:37.96396  wrq.ifr_name = rai0
2025-11-06T16:16:37.96396 
2025-11-06T16:16:37.96396  wrq.ifr_name = rai4
2025-11-06T16:16:37.96397 
2025-11-06T16:16:37.96397  wrq.ifr_name = rai0
2025-11-06T16:16:37.96403 
2025-11-06T16:16:37.96403  wrq.ifr_name = rai0
2025-11-06T16:16:37.96404 
2025-11-06T16:16:37.96404  wrq.ifr_name = rai4
2025-11-06T16:16:37.96404 
2025-11-06T16:16:37.96407  wrq.ifr_name = rai0
2025-11-06T16:16:37.96407 
2025-11-06T16:16:37.96408  wrq.ifr_name = rai0
2025-11-06T16:16:37.96408 
2025-11-06T16:17:31.11321  wrq.ifr_name = timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T16:17:31.11322 
2025-11-06T16:17:31.11326 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T16:17:31.11452 1762445851: Socket error on client mosq-FCeysddBcOOjueroN8, disconnecting.
2025-11-06T16:17:31.15080 1762445851: New connection from 127.0.0.1 on port 1883.
2025-11-06T16:17:31.15091 1762445851: New client connected from 127.0.0.1 as mosq-rx47Mqztb79226A7be (p2, c1, k60).
2025-11-06T16:17:34.11333 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T16:17:34.11335 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
2025-11-06T16:19:38.28187 rai4
2025-11-06T16:19:38.28188 
2025-11-06T16:19:38.28188  wrq.ifr_name = rai0
2025-11-06T16:19:38.28189 
2025-11-06T16:19:38.28189  wrq.ifr_name = rai0
2025-11-06T16:19:38.28190 
2025-11-06T16:19:38.28190  wrq.ifr_name = rai4
2025-11-06T16:19:38.28190 
2025-11-06T16:19:38.28191  wrq.ifr_name = rai0
2025-11-06T16:19:38.28191 
2025-11-06T16:19:38.28192  wrq.ifr_name = rai0
2025-11-06T16:19:38.28192 
2025-11-06T16:19:38.28192  wrq.ifr_name = rai4
2025-11-06T16:19:38.28193 
2025-11-06T16:19:38.28193  wrq.ifr_name = rai0
2025-11-06T16:19:38.28194 
2025-11-06T16:19:38.28194  wrq.ifr_name = rai0
2025-11-06T16:19:38.28194 
2025-11-06T16:19:38.28195  wrq.ifr_name = rai4
2025-11-06T16:19:38.28195 
2025-11-06T16:19:38.28196  wrq.ifr_name = rai0
2025-11-06T16:19:38.28196 
2025-11-06T16:19:38.28196  wrq.ifr_name = rai0
2025-11-06T16:19:38.28197 
2025-11-06T16:19:38.28197  wrq.ifr_name = rai4
2025-11-06T16:19:38.28198 
2025-11-06T16:19:38.28198  wrq.ifr_name = rai0
2025-11-06T16:19:38.28198 
2025-11-06T16:19:38.28199  wrq.ifr_name = rai0
2025-11-06T16:19:38.28202 
2025-11-06T16:19:38.28202  wrq.ifr_name = rai4
2025-11-06T16:19:38.28203 
2025-11-06T16:19:38.28203  wrq.ifr_name = rai0
2025-11-06T16:19:38.28204 
2025-11-06T16:19:38.28204  wrq.ifr_name = rai0
2025-11-06T16:19:38.28205 
2025-11-06T16:19:38.28205  wrq.ifr_name = rai4
2025-11-06T16:19:38.28205 
2025-11-06T16:19:38.28206  wrq.ifr_name = rai0
2025-11-06T16:19:38.28206 
2025-11-06T16:19:38.28207  wrq.ifr_name = rai0
2025-11-06T16:19:38.28207 
2025-11-06T16:19:38.28207  wrq.ifr_name = rai4
2025-11-06T16:19:38.28208 
2025-11-06T16:19:38.28208  wrq.ifr_name = rai0
2025-11-06T16:19:38.28209 
2025-11-06T16:19:38.28209  wrq.ifr_name = rai0
2025-11-06T16:19:38.28209 
2025-11-06T16:19:38.28210  wrq.ifr_name = rai4
2025-11-06T16:19:38.28210 
2025-11-06T16:19:38.28211  wrq.ifr_name = rai0
2025-11-06T16:19:38.28211 
2025-11-06T16:19:38.28211  wrq.ifr_name = rai0
2025-11-06T16:19:38.28212 
2025-11-06T16:19:38.28212  wrq.ifr_name = rai4
2025-11-06T16:19:38.28213 
2025-11-06T16:19:38.28213  wrq.ifr_name = rai0
2025-11-06T16:19:38.28214 
2025-11-06T16:19:38.28214  wrq.ifr_name = rai0
2025-11-06T16:19:38.28215 
2025-11-06T16:19:38.28215  wrq.ifr_name = rai4
2025-11-06T16:19:38.28215 
2025-11-06T16:19:38.28216  wrq.ifr_name = rai0
2025-11-06T16:19:38.28216 
2025-11-06T16:19:38.28217  wrq.ifr_name = rai0
2025-11-06T16:19:38.28217 
2025-11-06T16:19:38.28217  wrq.ifr_name = rai4
2025-11-06T16:19:38.28218 
2025-11-06T16:19:38.28218  wrq.ifr_name = rai0
2025-11-06T16:19:38.28219 
2025-11-06T16:19:38.28219  wrq.ifr_name = rai0
2025-11-06T16:19:38.28219 
2025-11-06T16:19:38.28220  wrq.ifr_name = rai4
2025-11-06T16:19:38.28220 
2025-11-06T16:19:38.28221  wrq.ifr_name = rai0
2025-11-06T16:19:38.28221 
2025-11-06T16:19:38.28221  wrq.ifr_name = rai0
2025-11-06T16:19:38.28222 
2025-11-06T16:19:38.28222  wrq.ifr_name = rai4
2025-11-06T16:19:38.28223 
2025-11-06T16:19:38.28223  wrq.ifr_name = rai0
2025-11-06T16:19:38.28223 
2025-11-06T16:19:38.28224  wrq.ifr_name = rai0
2025-11-06T16:19:38.28224 
2025-11-06T16:19:38.28225  wrq.ifr_name = rai4
2025-11-06T16:19:38.28225 
2025-11-06T16:19:38.28226  wrq.ifr_name = rai0
2025-11-06T16:19:38.28226 
2025-11-06T16:19:38.28226  wrq.ifr_name = rai0
2025-11-06T16:19:38.28227 
2025-11-06T16:19:38.28227  wrq.ifr_name = rai4
2025-11-06T16:19:38.28228 
2025-11-06T16:19:38.28230  wrq.ifr_name = rai0
2025-11-06T16:19:38.28230 
2025-11-06T16:19:52.48248  wrq.ifr_name = /bin/cp -p -- /configs//tmp_uptime /swr/configs_backup//
2025-11-06T16:19:52.48826 /bin/fsync /swr/configs_backup//tmp_uptime
2025-11-06T16:22:31.11353 timer.c:229 timer_server_inserttimer [3236] INFO:add timerfd=15
2025-11-06T16:22:31.11356 
2025-11-06T16:22:31.11358 timer.c:257 timer_server_inserttimer [3236] INFO:timer start success and add in table
2025-11-06T16:22:31.11873 1762446151: Socket error on client mosq-rx47Mqztb79226A7be, disconnecting.
2025-11-06T16:22:31.15541 1762446151: New connection from 127.0.0.1 on port 1883.
2025-11-06T16:22:31.15552 1762446151: New client connected from 127.0.0.1 as mosq-pzaQ0C5blM31Cu4env (p2, c1, k60).
2025-11-06T16:22:34.11365 timer.c:268 timer_server_removetimer [3236] INFO:start del timerfd=15
2025-11-06T16:22:34.11366 timer.c:275 timer_server_removetimer [3236] INFO:found and delete fd:15
