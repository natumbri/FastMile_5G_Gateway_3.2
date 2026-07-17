#!/bin/sh

usbdevid=$(ls /dev/ | grep -o sda1)
if [ "$usbdevid" ];
then
    echo "##### MTK Linux mount info #####"
    mkdir /mnt/usbdir
    mount -t vfat /dev/sda1 /mnt/usbdir
    df -T
    cd /mnt/usbdir/
    echo "##### usb write speed test #####"
    time dd if=/dev/zero of=./usbtestfile bs=5M count=5
    echo "##### usb read speed test #####"
    sh -c "sync && echo 3 > /proc/sys/vm/drop_caches"
    time dd if=./usbtestfile of=/dev/null bs=5M count=5
    rm -rf ./usbtestfile
    cd ../
    umount /mnt/usbdir
    rm -rf /mnt/usbdir
else
    echo "Please plug in usb disk to usb type c port"
    echo "MTK usb test fail"
fi


