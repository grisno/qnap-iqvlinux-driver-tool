# Building

The module is an external Linux kernel module. GitHub Actions does not boot the QNAP kernel; it uses the exact QNAP `5.10.60-qnap` build environment as the Kbuild target.

The checked-in buildkit contains the prepared `linux-headers-5.10.60-qnap` tree including:

- generated kernel headers;
- exact `.config`;
- exact `Module.symvers`;
- Kbuild scripts and architecture headers.

Build locally with:

```sh
sh ./scripts/build-module.sh
sh ./scripts/verify-module.sh
```

Expected output metadata:

```text
name:     iqvlinux
version:  1.2.0.3
vermagic: 5.10.60-qnap SMP mod_unload
```

The build helper copies the pristine source to `build/source`, so generated Kbuild files never modify the tracked Intel source tree.
