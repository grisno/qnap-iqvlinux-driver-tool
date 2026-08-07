#!/bin/sh
set -eu
BASE=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
KO="$BASE/module/iqvlinux.ko"
EXPECTED_KERNEL='5.10.60-qnap'
[ "$(id -u)" = 0 ] || { echo "ERROR: run as root" >&2; exit 1; }
[ "$(uname -r)" = "$EXPECTED_KERNEL" ] || { echo "ERROR: expected kernel $EXPECTED_KERNEL, found $(uname -r)" >&2; exit 1; }
[ -f "$KO" ] || { echo "ERROR: missing $KO" >&2; exit 1; }
if grep -q '^iqvlinux ' /proc/modules 2>/dev/null; then
    echo 'iqvlinux already loaded'
else
    insmod "$KO"
fi
MAJOR=$(awk '$2=="nal" {print $1}' /proc/devices | tail -1)
[ -n "$MAJOR" ] || { echo 'ERROR: nal major not registered' >&2; dmesg | tail -40; exit 1; }
if [ -e /dev/nal ]; then
    CURRENT=$(ls -ln /dev/nal | awk '{print $5}' | tr -d ',')
    [ "$CURRENT" = "$MAJOR" ] || rm -f /dev/nal
fi
[ -e /dev/nal ] || mknod /dev/nal c "$MAJOR" 0
chmod 0600 /dev/nal
ls -l /dev/nal
echo 'iqvlinux loaded. Unload it after diagnostics.'
