mkdir -p /dev/block
ln -s /dev/mmcblk0p1 /dev/block/misc
ln -s /dev/mmcblk0p2 /dev/block/para
ln -s /dev/mmcblk0p3 /dev/block/expdb
ln -s /dev/mmcblk0p4 /dev/block/nvcfg
ln -s /dev/mmcblk0p5 /dev/block/nvdata
ln -s /dev/mmcblk0p6 /dev/block/protect1
ln -s /dev/mmcblk0p7 /dev/block/protect2
ln -s /dev/mmcblk0p8 /dev/block/mcf1_a
ln -s /dev/mmcblk0p9 /dev/block/mcf2_a
ln -s /dev/mmcblk0p10 /dev/block/mcf1_b
ln -s /dev/mmcblk0p11 /dev/block/mcf2_b
ln -s /dev/mmcblk0p12 /dev/block/seccfg
ln -s /dev/mmcblk0p13 /dev/block/boot_para
ln -s /dev/mmcblk0p14 /dev/block/proinfo
ln -s /dev/mmcblk0p15 /dev/block/nvram
ln -s /dev/mmcblk0p16 /dev/block/BootConfig
ln -s /dev/mmcblk0p17 /dev/block/Factory_MIM
ln -s /dev/mmcblk0p18 /dev/block/configs
ln -s /dev/mmcblk0p19 /dev/block/swr
ln -s /dev/mmcblk0p20 /dev/block/md1img_a
ln -s /dev/mmcblk0p21 /dev/block/md1dsp_a
ln -s /dev/mmcblk0p22 /dev/block/spmfw_a
ln -s /dev/mmcblk0p23 /dev/block/pi_img_a
ln -s /dev/mmcblk0p24 /dev/block/dpm_a
ln -s /dev/mmcblk0p25 /dev/block/medmcu_a
ln -s /dev/mmcblk0p26 /dev/block/sspm_a
ln -s /dev/mmcblk0p27 /dev/block/mcupm_a
ln -s /dev/mmcblk0p28 /dev/block/lk_a
ln -s /dev/mmcblk0p29 /dev/block/tee_a
ln -s /dev/mmcblk0p30 /dev/block/boot_a
ln -s /dev/mmcblk0p31 /dev/block/rootfs_sig_a
ln -s /dev/mmcblk0p32 /dev/block/rootfs_a
ln -s /dev/mmcblk0p33 /dev/block/md1img_b
ln -s /dev/mmcblk0p34 /dev/block/md1dsp_b
ln -s /dev/mmcblk0p35 /dev/block/spmfw_b
ln -s /dev/mmcblk0p36 /dev/block/pi_img_b
ln -s /dev/mmcblk0p37 /dev/block/dpm_b
ln -s /dev/mmcblk0p38 /dev/block/medmcu_b
ln -s /dev/mmcblk0p39 /dev/block/sspm_b
ln -s /dev/mmcblk0p40 /dev/block/mcupm_b
ln -s /dev/mmcblk0p41 /dev/block/lk_b
ln -s /dev/mmcblk0p42 /dev/block/tee_b
ln -s /dev/mmcblk0p43 /dev/block/boot_b
ln -s /dev/mmcblk0p44 /dev/block/rootfs_sig_b
ln -s /dev/mmcblk0p45 /dev/block/rootfs_b
ln -s /dev/mmcblk0p46 /dev/block/loader_ext_a
ln -s /dev/mmcblk0p47 /dev/block/loader_ext_b
ln -s /dev/mmcblk0p48 /dev/block/container
ln -s /dev/mmcblk0p49 /dev/block/user_data
ln -s /dev/mmcblk0p50 /dev/block/flashinfo
active_slot=$(cat /proc/cmdline | grep -E "bootslot=([^ ]+)" -o | awk -F '=' '{print $2}')
ab_list="mcf1 mcf2 md1img md1dsp spmfw pi_img dpm medmcu sspm mcupm lk tee boot rootfs_sig rootfs loader_ext"
for basename in ${ab_list}
do
    ln -s /dev/block/${basename}_${active_slot} /dev/block/${basename}
done
