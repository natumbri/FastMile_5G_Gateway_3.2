#!/bin/bash

echo -e "$2\n$2"| passwd -a sha256 $1 &> /dev/null
#echo $?
