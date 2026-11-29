#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
SRC="$ROOT/scripts/kinetix-install-check"
INST="$ROOT/config/includes.chroot/usr/local/bin/kinetix-install-check"
bash -n "$SRC" "$INST"
cmp -s "$SRC" "$INST"
bash "$SRC" --help | grep -q 'read-only'
bash "$SRC" --check > "$TMP/check.txt"
grep -q 'Installation readiness report' "$TMP/check.txt"
grep -q 'does not launch the installer' "$TMP/check.txt"
bash "$SRC" --report "$TMP/private/report.txt" > "$TMP/save.txt"
grep -q 'saved to' "$TMP/save.txt"
[[ -s "$TMP/private/report.txt" ]]
[[ "$(stat -c '%a' "$TMP/private/report.txt")" == 600 ]]
bash "$SRC" --gui > "$TMP/gui.txt"
grep -q 'Installation readiness report' "$TMP/gui.txt"
if bash "$SRC" --not-a-real-option >/dev/null 2>&1; then
  echo "Unknown option unexpectedly succeeded." >&2; exit 1
fi
if grep -Eiq '(^|[[:space:]])(parted|mkfs|wipefs|dd|fdisk|sfdisk|sgdisk|apt(-get)?|dpkg|grub-install)([[:space:]]|$)' "$SRC"; then
  echo "Readiness checker contains a potentially mutating command." >&2; exit 1
fi
grep -Fq 'kinetix-install-check' "$ROOT/config/includes.chroot/usr/share/applications/kinetix-install-check.desktop"
grep -Fq 'install-check' "$ROOT/scripts/kinetix-control-centre"
grep -Fq 'install-check' "$ROOT/scripts/kinetix-suite"
cmp -s "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre"
cmp -s "$ROOT/scripts/kinetix-suite" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-suite"
echo "Kinetix Phase V installation-readiness tests passed."
