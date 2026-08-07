#!/bin/sh
set -eu
[ "$(id -u)" = 0 ] || { echo 'ERROR: run as root' >&2; exit 1; }
rm -f /dev/nal
if grep -q '^iqvlinux ' /proc/modules 2>/dev/null; then
    rmmod iqvlinux
fi
echo 'iqvlinux unloaded'
