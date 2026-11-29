#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PKG="$ROOT/config/package-lists/kinetix.list.chroot"
for package in etckeeper apt-listchanges power-profiles-daemon timeshift gamemode plasma-systemmonitor ufw rclone lm-sensors smartmontools nvme-cli inxi build-essential rustc cargo python3-venv kdenlive audacity obs-studio krita ffmpeg; do
  grep -Fxq "$package" "$PKG" || { echo "Missing package: $package" >&2; exit 1; }
done
for script in "$ROOT/scripts/kinetix-center" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-center" "$ROOT/scripts/kinetix-media" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-media" "$ROOT/scripts/kinetix-suite" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-suite" "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre"; do
  bash -n "$script"
done
grep -Fq "Choose a backup destination outside your home directory" "$ROOT/scripts/kinetix-suite"
cmp -s "$ROOT/scripts/kinetix-media" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-media"
cmp -s "$ROOT/scripts/kinetix-suite" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-suite"
cmp -s "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre"
for module in store drivers recovery backup gaming studio connect sync monitor appearance updates security terminal welcome cloud ai network developer pi power history; do
  grep -Fq "$module)" "$ROOT/scripts/kinetix-suite" || { echo "Missing module: $module" >&2; exit 1; }
done
echo "Kinetix complete-suite checks passed."
