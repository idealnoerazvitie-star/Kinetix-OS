#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
for script in "$ROOT/scripts/kinetix-center" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-center" "$ROOT/scripts/kinetix-suite" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-suite" "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre"; do
  bash -n "$script"
done
cmp -s "$ROOT/scripts/kinetix-center" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-center"
cmp -s "$ROOT/scripts/kinetix-suite" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-suite"
cmp -s "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre"
for app in store settings update hardware rescue; do
  grep -Fq "  $app)" "$ROOT/scripts/kinetix-center" || { echo "Missing application: $app" >&2; exit 1; }
  grep -Fq "$app" "$ROOT/config/includes.chroot/usr/share/applications/kinetix-center.desktop" || { echo "Desktop launcher missing core app entry: $app" >&2; exit 1; }
done
grep -Fq 'sudo apt-get full-upgrade' "$ROOT/scripts/kinetix-center"
grep -Fq 'timeshift --restore' "$ROOT/scripts/kinetix-center"
grep -Fq 'inxi -Fxxxz' "$ROOT/scripts/kinetix-center"
grep -Fq 'kcm_lookandfeel' "$ROOT/scripts/kinetix-center"
grep -Fq 'Kinetix Core Applications' "$ROOT/config/includes.chroot/usr/share/applications/kinetix-center.desktop"
echo "Kinetix Phase I core application checks passed."
