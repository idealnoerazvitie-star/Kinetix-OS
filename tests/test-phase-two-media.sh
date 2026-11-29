#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PKG="$ROOT/config/package-lists/kinetix.list.chroot"
for script in "$ROOT/scripts/kinetix-media" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-media" "$ROOT/scripts/kinetix-suite" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-suite" "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre"; do bash -n "$script"; done
cmp -s "$ROOT/scripts/kinetix-media" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-media"
cmp -s "$ROOT/scripts/kinetix-suite" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-suite"
cmp -s "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre"
for package in kdenlive audacity obs-studio krita ffmpeg; do grep -Fxq "$package" "$PKG" || { echo "Missing Phase II package: $package" >&2; exit 1; }; done
for module in gaming studio connect sync ai; do grep -Fq "$module" "$ROOT/scripts/kinetix-media"; done
grep -Fq "rclone sync --dry-run" "$ROOT/scripts/kinetix-media"
grep -Fq "ollama pull" "$ROOT/scripts/kinetix-media"
grep -Fq "kdeconnect-cli --device" "$ROOT/scripts/kinetix-media"
grep -Fq "gamemoded -t" "$ROOT/scripts/kinetix-media"
"$ROOT/scripts/kinetix-media" --help | grep -Fq "Usage: kinetix-media"\necho "Kinetix Phase II media and connectivity checks passed."
