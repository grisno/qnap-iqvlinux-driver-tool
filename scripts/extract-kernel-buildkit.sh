#!/bin/sh
set -eu
out=${1:-build/kernel}
archive='kernel/qnap-5.10.60-qnap-kernel-buildkit.tar.xz'
sha256sum -c KERNEL_BUILDKIT_SHA256 >&2
rm -rf "$out"
mkdir -p "$out"
tar -xJf "$archive" -C "$out"
printf '%s\n' "$out/linux-headers-5.10.60-qnap"
