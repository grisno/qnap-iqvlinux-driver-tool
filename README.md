# qnap-iqvlinux-driver-tool

Unofficial Intel `iqvlinux` driver build and diagnostic toolkit for QNAP systems running kernel `5.10.60-qnap` on x86_64.

The repository keeps Intel's GPL-2.0 `iqvlinux` 1.2.0.3 source separate from generated release binaries and builds the kernel module against the exact QNAP kernel ABI metadata.

## Target

| Item | Value |
| --- | --- |
| Project version | `1.0.0` |
| Intel iqvlinux version | `1.2.0.3` |
| Kernel | `5.10.60-qnap` |
| Architecture | `x86_64` |
| Expected vermagic | `5.10.60-qnap SMP mod_unload` |
| CONFIG_MODVERSIONS | disabled |
| Module signing | disabled |

## Repository workflow

A normal push validates repository structure, metadata, shell syntax, source version and the kernel-buildkit checksum. It does **not** compile a kernel module and does not upload an Actions artifact.

Creating a version tag such as `v1.0.0` triggers the release workflow. GitHub Actions extracts the QNAP buildkit, compiles `iqvlinux.ko`, validates its x86_64 ELF type, module version, vermagic and symbol closure against QNAP `Module.symvers`, creates release packages and publishes the GitHub Release.

## Runtime use

After downloading a release package on the target QNAP:

```sh
sh ./runtime/load-iqvlinux.sh
sh ./runtime/status.sh
sh ./runtime/collect-state.sh
sh ./runtime/unload-iqvlinux.sh
```

The loader does not unload `ixgbe`, rebind PCI devices, install the module persistently, or write EEPROM/NVM. It creates `/dev/nal` from the dynamically registered major and sets mode `0600`.

## Intel NVM tools

`nvmupdate64e`, firmware images, update configuration databases, EEPROM dumps and device-specific firmware are **not included**. See `tools/README.md`.

## Security warning

`iqvlinux` grants root-level low-level PCI/MMIO/DMA access through `/dev/nal`. Load it only for controlled diagnostics and unload it afterwards.

## Building

See [docs/BUILDING.md](docs/BUILDING.md).

## License

Intel iqvlinux source and this repository's GPL-compatible build tooling are distributed under GPL-2.0. See [LICENSE](LICENSE) and [NOTICE.md](NOTICE.md).

This is an independent community project and is not affiliated with or supported by Intel or QNAP.
