#!/bin/sh
set -eu
upstream=$(tr -d '\r\n' < UPSTREAM_VERSION)
kernel=$(tr -d '\r\n' < KERNEL_VERSION)
module="dist/iqvlinux-v${upstream}-${kernel}-x86_64.ko"
kdir='build/kernel/linux-headers-5.10.60-qnap'
[ -f "$module" ] || { echo "ERROR: missing $module" >&2; exit 1; }
command -v modinfo >/dev/null 2>&1 || { echo 'ERROR: modinfo is required' >&2; exit 1; }
command -v nm >/dev/null 2>&1 || { echo 'ERROR: nm is required' >&2; exit 1; }
[ "$(modinfo -F name "$module")" = 'iqvlinux' ] || { echo 'ERROR: unexpected module name' >&2; exit 1; }
[ "$(modinfo -F version "$module")" = "$upstream" ] || { echo 'ERROR: unexpected module version' >&2; exit 1; }
[ "$(modinfo -F license "$module")" = 'GPL' ] || { echo 'ERROR: unexpected module license' >&2; exit 1; }
vermagic=$(modinfo -F vermagic "$module")
case "$vermagic" in '5.10.60-qnap SMP mod_unload'|'5.10.60-qnap SMP mod_unload '*) ;; *) echo "ERROR: unexpected vermagic: $vermagic" >&2; exit 1 ;; esac
file "$module" | grep -q 'ELF 64-bit LSB relocatable, x86-64' || { echo 'ERROR: module is not x86-64 ELF relocatable' >&2; file "$module" >&2; exit 1; }
nm -u "$module" | awk '{print $NF}' | sort -u > build/undefined-symbols.txt
awk '{print $2}' "$kdir/Module.symvers" | sort -u > build/qnap-symbols.txt
comm -23 build/undefined-symbols.txt build/qnap-symbols.txt > build/missing-symbols.txt
if [ -s build/missing-symbols.txt ]; then
    echo 'ERROR: imports missing from QNAP Module.symvers:' >&2
    cat build/missing-symbols.txt >&2
    exit 1
fi
printf 'Module verification: PASS\n'
printf 'version: %s\n' "$upstream"
printf 'vermagic: %s\n' "$vermagic"
printf 'undefined imports: %s\n' "$(wc -l < build/undefined-symbols.txt | tr -d ' ')"
printf 'missing imports: 0\n'
