#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGES="$ROOT/config/package-lists/kinetix.list.chroot"
for package in etckeeper power-profiles-daemon timeshift fontconfig; do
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
cmp -s "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre"
cmp -s "$ROOT/scripts/kinetix-center" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-center"
cmp -s "$ROOT/scripts/kinetix-media" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-media"
grep -Fq 'xfce4-settings-manager' "$ROOT/scripts/kinetix-center"
grep -Fq 'lxqt-config' "$ROOT/scripts/kinetix-center"
grep -Fq 'kinetix-bundle-centre' "$ROOT/scripts/kinetix-media"
cmp -s "$ROOT/scripts/kinetix-appearance" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-appearance"
cmp -s "$ROOT/scripts/kinetix-wallpaper.sh" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-wallpaper"
cmp -s "$ROOT/scripts/kinetix-rice" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-rice"
[[ -x "$ROOT/scripts/kinetix-rice" && -x "$ROOT/config/includes.chroot/usr/local/bin/kinetix-rice" ]]
grep -Fq 'rice "Kinetix Rice Studio"' "$ROOT/scripts/kinetix-control-centre"
grep -Fq 'rice) kinetix-rice menu' "$ROOT/scripts/kinetix-control-centre"
grep -Fq 'xfce4-appearance-settings' "$ROOT/scripts/kinetix-appearance"
grep -Fq 'lxqt-config-appearance' "$ROOT/scripts/kinetix-appearance"
grep -Fq 'xfdesktop-settings' "$ROOT/scripts/kinetix-wallpaper.sh"
grep -Fq 'pcmanfm-qt --desktop-pref' "$ROOT/scripts/kinetix-wallpaper.sh"
echo "Distro-inspired feature checks passed."
