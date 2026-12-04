#!/bin/sh
# SPDX-License-Identifier: AGPL-3.0-or-later
# Prints the latest stable ArtCraft Launcher version whose release carries both Linux tarballs and
# SHA256SUMS.txt, or nothing. Needs gh with GH_TOKEN.
set -eu

release=$(gh api repos/storytold/craft-launcher/releases/latest)
ver=$(printf '%s' "$release" | jq -r .tag_name | sed 's/^v//')
echo "$ver" | grep -qE '^[0-9]+\.[0-9]+\.[0-9]+$' || { echo "unexpected upstream tag: $ver" >&2; exit 1; }

assets=$(printf '%s' "$release" | jq -r '.assets[].name')
for a in SHA256SUMS.txt "artcraft-launcher-$ver-linux-x86_64.tar.gz" "artcraft-launcher-$ver-linux-aarch64.tar.gz"; do
    printf '%s\n' "$assets" | grep -qxF "$a" || { echo "release v$ver has no $a yet" >&2; exit 0; }
done
echo "$ver"
