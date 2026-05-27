#!/usr/bin/env bash

FILE=boot.bin

while getopts "bB:rt" OPT; do
	case $OPT in
	b)
		if [[ -f run.img ]]; then
			cp run.img 2.run.img
		fi
		
		qemu-img convert -f raw -O qcow2 $FILE run.img
		qemu-img resize -f qcow2 run.img +1M
	;;
	B)
		FILE="$OPTARG"
	;;
	r)
		qemu-img convert -f qcow2 -O raw run.img t.bin
		hexdump -X t.bin
	;;
	t)
		qemu-system-i386 -drive file=run.img,format=qcow2
	;;
	esac

done


