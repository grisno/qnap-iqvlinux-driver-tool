# Build audit

The supplied Intel source identifies the module as `1.2.0.3` and GPL licensed.

The original Intel Makefile from 2016 is retained as `Makefile.intel-original`. The active Makefile only adapts the external-module Kbuild entry point (`obj-m`, object list and include paths); no functional Intel C source is modified.

The reference build against the packaged QNAP environment produced:

```text
module:            iqvlinux.ko
version:           1.2.0.3
vermagic:          5.10.60-qnap SMP mod_unload
undefined symbols: 38
missing from exact QNAP Module.symvers: 0
```

A clean reconstruction using the repository source and the QNAP buildkit reproduced the input module byte-for-byte during repository preparation.
