#!/bin/bash
##########################################################
# Copyright (C) 2026 wqshao All rights reserved.
#  File Name    : dfd-build.sh
#  Author       : wqshao
#  Created Time : 2026-02-04 09:44:23
#  Description  :
#
#  busybox:
#       make busybox-menuconfig
#       make busybox-update-config
##########################################################
set -eo pipefail

KDEFCONFIG="dfd_defconfig"

top=$(pwd)

if [ $# -eq 0 ]; then
        args_list="-db"
else
        args_list=$@
fi

echo -n "Args list: $args_list"

info() { echo -e "\n\e[34m$@\e[0m"; }
warn() { echo -e "\n\e[33m$@\e[0m"; }

set -- $(getopt -q dmbch "$args_list")
while [ -n "$1" ]
do
        case "$1" in
                -d) info "Defconfig"
			set -x
			make $KDEFCONFIG
			set +x
                        shift ;;
                -m) info "Menuconfig"
			set -x
			make menuconfig
			make savedefconfig
			set +x
                        shift ;;
                -b) info "Build Project"
			set -x
                        make -j`nproc`
			set +x
			ls -lsh output/images/
                        shift ;;
                -c) info "Clean project"
			set -x
                        #make distclean
			set +x
                        shift ;;
                -h) info "Help"
			echo "-d defconfig"
			echo "-m menuconfig"
			echo "-b build make"
			echo "-c distclean"
                        shift ;;
                --) shift
                        break ;;
                -*) warn "Nothing to do";;
        esac
done


