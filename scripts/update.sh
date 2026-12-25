#!/bin/bash
# bucket/syake.json を、syake の Release の版と SHA256 に合わせる。使い方: scripts/update.sh 0.4.0
set -euo pipefail
version=$1
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "版の形が違う: $version" >&2; exit 1; }
cd "$(dirname "$0")/.."
f=bucket/syake.json
name=syake-$version-x86_64-pc-windows-msvc
url=https://github.com/ponkore/syake-editor/releases/download/v$version/$name.zip
sum=$(curl -fsSL "$url.sha256" | cut -d' ' -f1)
[[ $sum =~ ^[0-9a-f]{64}$ ]] || { echo "$name.zip の SHA256 を読めない" >&2; exit 1; }
new=$(jq --indent 4 --arg v "$version" --arg u "$url" --arg h "$sum" --arg d "$name" \
  '.version = $v | .architecture["64bit"] |= (.url = $u | .hash = $h | .extract_dir = $d)' "$f" | tr -d '\r')
printf '%s\n' "$new" >"$f"
