#!/bin/sh
set -eu
required='VERSION UPSTREAM_VERSION KERNEL_VERSION ARCH KERNEL_BUILDKIT_SHA256 README.md README.es.md LICENSE NOTICE.md source/COPYING source/src/linux/driver/Makefile source/src/linux/driver/Makefile.intel-original source/src/linux/driver/linuxnaldriver.c source/inc/linux/linuxdefs.h kernel/qnap-5.10.60-qnap-kernel-buildkit.tar.xz'
for f in $required; do
    [ -f "$f" ] || { echo "ERROR: missing $f" >&2; exit 1; }
done
[ "$(tr -d '\r\n' < KERNEL_VERSION)" = '5.10.60-qnap' ] || { echo 'ERROR: KERNEL_VERSION must be 5.10.60-qnap' >&2; exit 1; }
[ "$(tr -d '\r\n' < ARCH)" = 'x86_64' ] || { echo 'ERROR: ARCH must be x86_64' >&2; exit 1; }
sh ./scripts/check-version.sh >/dev/null
sha256sum -c KERNEL_BUILDKIT_SHA256

# Verify the upstream version encoded in Intel source.
grep -q '^#define NAL_OS_SPEC_DRIVER_MAJOR_VERSION 1$' source/inc/linux/linuxdefs.h
grep -q '^#define NAL_OS_SPEC_DRIVER_MINOR_VERSION 2$' source/inc/linux/linuxdefs.h
grep -q '^#define NAL_OS_SPEC_DRIVER_BUILD_VERSION 0$' source/inc/linux/linuxdefs.h
grep -q '^#define NAL_OS_SPEC_DRIVER_FIX_VERSION 3$' source/inc/linux/linuxdefs.h

# Public repository boundary: generated modules/objects and Intel firmware tooling are not committed.
forbidden=$(find . -type f \( -name '*.ko' -o -name '*.o' -o -name '*.mod' -o -name '*.mod.c' -o -name '*.cmd' -o -name 'nvmupdate64e' -o -name '*.eep' -o -name '*.rom' -o -name '*.bin' -o -name 'Module.symvers' -o -name 'modules.order' \) -print)
if [ -n "$forbidden" ]; then
    echo 'ERROR: forbidden generated/firmware artifact found in repository:' >&2
    printf '%s\n' "$forbidden" >&2
    exit 1
fi

for f in scripts/*.sh runtime/*.sh; do sh -n "$f"; done
printf '%s\n' 'Repository validation: PASS'
printf '%s\n' 'No kernel module was compiled.'
