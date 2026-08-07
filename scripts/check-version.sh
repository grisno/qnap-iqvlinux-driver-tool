#!/bin/sh
set -eu
for f in VERSION UPSTREAM_VERSION; do
    [ -f "$f" ] || { echo "ERROR: $f is missing" >&2; exit 1; }
done
version=$(tr -d '\r\n' < VERSION)
upstream=$(tr -d '\r\n' < UPSTREAM_VERSION)
case "$version" in ''|*[!0-9.]*|.*|*..*|*.) echo "ERROR: invalid VERSION: $version" >&2; exit 1 ;; esac
[ "$upstream" = '1.2.0.3' ] || { echo "ERROR: UPSTREAM_VERSION must be 1.2.0.3" >&2; exit 1; }
if [ "$#" -gt 0 ]; then
    tag=$1
    case "$tag" in v*) tag_version=${tag#v} ;; *) echo "ERROR: release tag must start with v: $tag" >&2; exit 1 ;; esac
    [ "$tag_version" = "$version" ] || { echo "ERROR: tag version $tag_version does not match VERSION ($version)" >&2; exit 1; }
fi
printf 'VERSION=%s\nUPSTREAM_VERSION=%s\n' "$version" "$upstream"
