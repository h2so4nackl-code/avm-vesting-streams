#!/usr/bin/env bash
# Install one immutable, SHA-256-pinned official SDK into an external tool directory.
set -euo pipefail
dest="$(realpath -m "$1")"
tag=avm-dev-11451d4a83c8-sdk-072352bac1c6
sha256=64075ed80d74058a663defe008e5786c05bca86a2d32b19f18cb6a29c0ae8efa
archive=avm-sdk-linux-x86_64.tar.gz
root=avm-sdk-linux-x86_64

if [[ $(uname -s) != Linux || $(uname -m) != x86_64 ]]; then
    echo 'The pinned AVM SDK bundle needs Linux x86_64 (Windows: WSL2).' >&2
    exit 2
fi
mkdir -p "$dest"
if [[ -e "$dest/$root" || -L "$dest/$root" ]]; then
    echo 'Use a fresh destination or explicitly reuse the already verified SDK directory.' >&2
    exit 2
fi
scratch="$(mktemp -d "$dest/.sdk-0.6.8.XXXXXXXX")"
trap 'rm -rf -- "$scratch"' EXIT
curl -fLSs --retry 2 --max-time 180 \
    "https://github.com/gosh-sh/avm-sdk/releases/download/$tag/$archive" \
    -o "$scratch/$archive"
(cd "$scratch"; printf '%s  %s\n' "$sha256" "$archive" | sha256sum -c -)
tar --no-same-owner --no-same-permissions -xzf "$scratch/$archive" -C "$scratch"
test -x "$scratch/$root/bin/avm-contract-build"
test -x "$scratch/$root/bin/avm-local-stand"
test -f "$scratch/$root/profiles/wasmtime-release-profile.v1"
mv -T -- "$scratch/$root" "$dest/$root"
printf 'Verified AVM SDK 0.6.8 ready: %s\n' "$dest/$root"
