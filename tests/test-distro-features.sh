#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGES="$ROOT/config/package-lists/kinetix.list.chroot"
for package in etckeeper power-profiles-daemon timeshift; do
  grep -Fxq "$package" "$PACKAGES" || { echo "Missing package: $package" >&2; exit 1; }
done
for script in \
  "$ROOT/scripts/kinetix-control-centre" \
  "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre" \
  "$ROOT/scripts/kinetix-power-profile" \
  "$ROOT/config/includes.chroot/usr/local/bin/kinetix-power-profile" \
  "$ROOT/scripts/kinetix-config-history" \
  "$ROOT/config/includes.chroot/usr/local/bin/kinetix-config-history"; do
  bash -n "$script"
done
grep -Fq 'power "Power profiles' "$ROOT/scripts/kinetix-control-centre"
grep -Fq 'history "System configuration history' "$ROOT/scripts/kinetix-control-centre"
echo "Distro-inspired feature checks passed."
