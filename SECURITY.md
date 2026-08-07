# Security

`iqvlinux` exposes privileged low-level PCI/MMIO/DMA access through `/dev/nal`.

Use the module only as root for controlled diagnostics, keep `/dev/nal` mode `0600`, do not expose the device node to untrusted processes or containers, and unload the module when it is no longer required.

Do not use this project as an automatic firmware-update mechanism. No NVM updater, firmware image or update configuration is included.
