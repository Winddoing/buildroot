#!/bin/bash
##########################################################
# Copyright (C) 2026 wqshao All rights reserved.
#  File Name    : post-build.sh
#  Author       : wqshao
#  Created Time : 2026-10-27 19:54:40
#  Description  :
#
# board/<your_vendor>/<your_board>/post-build.sh
#
##########################################################

echo "TARGET_DIR: ${TARGET_DIR}"

# 自动挂载debugfs
fs_auto_mount()
{
    if [ -f "${TARGET_DIR}/etc/fstab" ]; then
        # 避免重复添加
        grep -q $'debugfs\t/sys/kernel/debug' "${TARGET_DIR}/etc/fstab" || \
            echo -e "debugfs\t/sys/kernel/debug\tdebugfs\tdefaults\t0\t0" >> "${TARGET_DIR}/etc/fstab"
    fi
}

fs_auto_mount
