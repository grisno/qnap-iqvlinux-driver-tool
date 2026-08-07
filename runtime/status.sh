#!/bin/sh
set -u
echo "kernel: $(uname -r)"
grep '^iqvlinux ' /proc/modules 2>/dev/null || echo 'iqvlinux: not loaded'
awk '$2=="nal" {print "nal major: "$1}' /proc/devices 2>/dev/null || true
ls -l /dev/nal 2>/dev/null || echo '/dev/nal: absent'
dmesg | tail -40 | grep -Ei 'nal|iqv|Intel Pro Diagnostic' || true
