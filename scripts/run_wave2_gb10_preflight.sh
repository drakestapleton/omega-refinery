#!/bin/sh
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# Read-only DGX Spark GB10 hardware preflight for Wave 2/3 (32^4 384-config tomography).
# NEVER touches /dev/vfio/20, NEVER kills active VFIO processes, NEVER touches UEFI NVRAM/SPI flash.
set -eu

if ssh -o ConnectTimeout=5 -o BatchMode=yes spark true >/dev/null 2>&1; then
  SPARK_HOST="spark"
elif ssh -o ConnectTimeout=5 -o BatchMode=yes drakestapleton@192.168.1.108 true >/dev/null 2>&1; then
  SPARK_HOST="drakestapleton@192.168.1.108"
else
  echo "FAIL: unable to reach Spark via 'spark' or 'drakestapleton@192.168.1.108'" >&2
  exit 1
fi

ssh -o ConnectTimeout=8 -o ServerAliveInterval=15 -o ServerAliveCountMax=3 "$SPARK_HOST" '
  efivars_ro="no"
  if mount | grep -E "/sys/firmware/efi/efivars .*\bro\b" >/dev/null 2>&1; then
    efivars_ro="yes"
  fi
  nv_mods=$(lsmod | grep -c "^nvidia" || true)
  vfio_line=$(pgrep -a omega-vfio | head -n 1 || true)
  if [ -n "$vfio_line" ]; then
    vpid=$(printf "%s\n" "$vfio_line" | awk "{print \$1}")
    printf "WAVE2_GB10_LIVE_TOMOGRAPHY\tSTATUS\tBLOCKED_HARDWARE\tvfio_holder_pid=%s\tzero_touch_honored=1\tefivars_ro=%s\tnvidia_mods=%s\n" "$vpid" "$efivars_ro" "$nv_mods"
    exit 0
  fi
  if [ "$nv_mods" -eq 0 ]; then
    printf "WAVE2_GB10_LIVE_TOMOGRAPHY\tSTATUS\tREADY_FOR_VFIO_WINDOW\tvfio_holder_pid=none\tzero_touch_honored=1\tefivars_ro=%s\tnvidia_mods=0\n" "$efivars_ro"
  else
    printf "WAVE2_GB10_LIVE_TOMOGRAPHY\tSTATUS\tNVRM_BOOT_ACTIVE\tvfio_holder_pid=none\tzero_touch_honored=1\tefivars_ro=%s\tnvidia_mods=%s\n" "$efivars_ro" "$nv_mods"
  fi
'
