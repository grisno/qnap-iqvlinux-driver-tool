#!/bin/sh
set -u
BASE=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
OUTDIR="$BASE/logs"
mkdir -p "$OUTDIR"
OUT="$OUTDIR/state-$(date +%Y%m%d-%H%M%S).txt"
{
 echo '===== UNAME ====='; uname -a
 echo '===== MODULE ====='; grep '^iqvlinux ' /proc/modules 2>/dev/null || true
 echo '===== DEVICES ====='; grep -E '(^|[[:space:]])nal$' /proc/devices 2>/dev/null || true; ls -l /dev/nal 2>/dev/null || true
 echo '===== PCI ====='; lspci -nnk 2>/dev/null | grep -A4 -B2 -Ei '8086:(15a7|15a8|15a9)|X552|X557' || true
 echo '===== DMESG ====='; dmesg | tail -120
} | tee "$OUT"
echo "$OUT"
