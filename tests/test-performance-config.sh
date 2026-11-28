#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGES="$ROOT/config/package-lists/kinetix.list.chroot"
ZRAM_CONFIG="$ROOT/config/includes.chroot/etc/default/zramswap"
SYSCTL_CONFIG="$ROOT/config/includes.chroot/etc/sysctl.d/90-kinetix-zram.conf"

grep -Fxq 'zram-tools' "$PACKAGES"
grep -Fxq 'ALGO=lz4' "$ZRAM_CONFIG"
grep -Fxq 'PERCENT=50' "$ZRAM_CONFIG"
grep -Fxq 'PRIORITY=100' "$ZRAM_CONFIG"
grep -Fxq 'vm.swappiness=100' "$SYSCTL_CONFIG"
grep -Fxq 'vm.page-cluster=0' "$SYSCTL_CONFIG"

# Validate that the config uses simple KEY=value assignments understood by zramswap.
bash -n "$ZRAM_CONFIG"
echo "Kinetix ZRAM performance configuration checks passed."
