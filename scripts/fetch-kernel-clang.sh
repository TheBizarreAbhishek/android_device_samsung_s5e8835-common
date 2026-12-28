#!/bin/bash
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Fetch AOSP clang r450784d, the compiler of the stock SM-X510 (X510XXSGEZI3)
# kernel, into prebuilts/clang/kernel/linux-x86/clang-r450784d.
# Source: platform/prebuilts/clang/host/linux-x86, branch android13-release,
# pinned to commit f3480869e8aea2016f5c9263a2c73f3c467cc731.
# Run once from the top of the source tree (or with ANDROID_BUILD_TOP set).

set -euo pipefail

TOP="${ANDROID_BUILD_TOP:-$(pwd)}"
DEST="$TOP/prebuilts/clang/kernel/linux-x86/clang-r450784d"
COMMIT="f3480869e8aea2016f5c9263a2c73f3c467cc731"
URL="https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/${COMMIT}/clang-r450784d.tar.gz"
EXPECTED="Android (8490178, based on r450784d) clang version 14.0.6"

if [ ! -d "$TOP/build/make" ]; then
    echo "Run this from the top of the Android source tree." >&2
    exit 1
fi

if [ -x "$DEST/bin/clang" ] && "$DEST/bin/clang" --version | head -1 | grep -qF "$EXPECTED"; then
    echo "clang-r450784d already present: $DEST"
    exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
echo "Downloading clang-r450784d (about 560 MB) from android.googlesource.com ..."
curl -fL --retry 3 -o "$tmp/clang.tar.gz" "$URL"
mkdir -p "$tmp/clang"
tar -xzf "$tmp/clang.tar.gz" -C "$tmp/clang"

version="$("$tmp/clang/bin/clang" --version | head -1)"
case "$version" in
    "$EXPECTED"*) ;;
    *) echo "Unexpected clang version: $version" >&2; exit 1 ;;
esac

rm -rf "$DEST"
mkdir -p "$(dirname "$DEST")"
mv "$tmp/clang" "$DEST"
echo "Installed: $DEST"
echo "$version"
