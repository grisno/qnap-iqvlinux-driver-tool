#!/bin/sh
set -eu
version=$(tr -d '\r\n' < VERSION)
upstream=$(tr -d '\r\n' < UPSTREAM_VERSION)
kernel=$(tr -d '\r\n' < KERNEL_VERSION)
module="dist/iqvlinux-v${upstream}-${kernel}-x86_64.ko"
pkg="qnap-iqvlinux-driver-tool-v${version}-${kernel}-x86_64"
work="dist/$pkg"
zipfile="dist/$pkg.zip"
srcarchive="dist/iqvlinux-${upstream}-upstream-source.tar.gz"
[ -f "$module" ] || { echo "ERROR: missing $module" >&2; exit 1; }
rm -rf "$work" "$zipfile" "$srcarchive"
mkdir -p "$work/module" "$work/runtime" "$work/docs"
cp "$module" "$work/module/iqvlinux.ko"
cp runtime/*.sh "$work/runtime/"
cp README.md README.es.md NOTICE.md LICENSE "$work/"
cp docs/BUILD_AUDIT.md "$work/docs/"
chmod +x "$work"/runtime/*.sh
{
 echo "qnap-iqvlinux-driver-tool $version"
 echo "Intel iqvlinux: $upstream"
 echo "Target kernel: $kernel"
 echo 'Architecture: x86_64'
 echo 'Expected vermagic: 5.10.60-qnap SMP mod_unload'
 echo "Compiler: $(gcc --version | head -n 1)"
 echo "Linker: $(ld --version | head -n 1)"
 echo "Module SHA-256: $(sha256sum "$module" | awk '{print $1}')"
 echo "Kernel buildkit SHA-256: $(sha256sum kernel/qnap-5.10.60-qnap-kernel-buildkit.tar.xz | awk '{print $1}')"
 echo "Build host kernel: $(uname -r) (not the target kernel)"
} > "$work/BUILD-INFO.txt"
(
 cd "$work"
 sha256sum module/iqvlinux.ko runtime/*.sh > SHA256SUMS
)
(
 cd dist
 zip -q -r "$pkg.zip" "$pkg"
)
# Exact clean Intel source used for the build, separate from project source archives.
tar -czf "$srcarchive" -C . source
(
 cd dist
 sha256sum "$pkg.zip" "iqvlinux-v${upstream}-${kernel}-x86_64.ko" "iqvlinux-${upstream}-upstream-source.tar.gz" > SHA256SUMS
)
printf '%s\n' "$zipfile"
