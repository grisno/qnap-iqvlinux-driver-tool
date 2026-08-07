# Releases

`VERSION` controls the repository release version. `UPSTREAM_VERSION` records the Intel driver version independently.

Before creating a release, update `VERSION`, commit and push the change, then create the matching tag:

```text
VERSION = 1.0.1
Tag     = v1.0.1
```

A mismatched tag is rejected before compilation.

Release assets contain the compiled module, a ready-to-use runtime package, the exact Intel GPL source archive and SHA-256 checksums. GitHub also provides its automatic repository source archives.
