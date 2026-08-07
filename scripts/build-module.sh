#!/bin/sh
set -eu
kernel=$(tr -d '\r\n' < KERNEL_VERSION)
arch=$(tr -d '\r\n' < ARCH)
upstream=$(tr -d '\r\n' < UPSTREAM_VERSION)
[ "$kernel" = '5.10.60-qnap' ] || { echo "ERROR: unsupported target kernel: $kernel" >&2; exit 1; }
[ "$arch" = 'x86_64' ] || { echo "ERROR: unsupported target architecture: $arch" >&2; exit 1; }
[ "$upstream" = '1.2.0.3' ] || { echo "ERROR: unexpected upstream version: $upstream" >&2; exit 1; }
kdir=$(sh ./scripts/extract-kernel-buildkit.sh build/kernel)
rm -rf build/source
mkdir -p build/source
cp -a source/. build/source/
make -C "$kdir" M="$PWD/build/source/src/linux/driver" clean >/dev/null 2>&1 || true
make -C "$kdir" M="$PWD/build/source/src/linux/driver" modules
module='build/source/src/linux/driver/iqvlinux.ko'
[ -f "$module" ] || { echo 'ERROR: iqvlinux.ko was not produced' >&2; exit 1; }
mkdir -p dist
cp "$module" "dist/iqvlinux-v${upstream}-${kernel}-x86_64.ko"
printf '%s\n' "dist/iqvlinux-v${upstream}-${kernel}-x86_64.ko"
