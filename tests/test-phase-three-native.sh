#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
RUST="$ROOT/config/includes.chroot/usr/src/kinetix/kinetix-native.rs"
HOOK="$ROOT/config/hooks/live/0100-compile-kinetix-native.hook.chroot"
for f in "$ROOT/scripts/kinetix-appearance" "$ROOT/scripts/kinetix-system" \
  "$ROOT/config/includes.chroot/usr/local/bin/kinetix-appearance" \
  "$ROOT/config/includes.chroot/usr/local/bin/kinetix-system" "$HOOK"; do
  bash -n "$f" 2>/dev/null || sh -n "$f"
done
cmp -s "$ROOT/scripts/kinetix-appearance" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-appearance"
cmp -s "$ROOT/scripts/kinetix-system" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-system"
grep -Fq 'rustc --edition=2021' "$HOOK"
grep -Fq 'plasma-apply-colorscheme' "$RUST"
grep -Fq 'MemAvailable:' "$RUST"
grep -Fq 'kdeglobals' "$RUST"
grep -Fq 'Kinetix Appearance' "$ROOT/config/includes.chroot/usr/share/applications/kinetix-appearance.desktop"
if command -v rustc >/dev/null 2>&1; then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  rustc --edition=2021 -D warnings "$RUST" -o "$tmp/kinetix-native"
  "$tmp/kinetix-native" --help | grep -Fq 'kinetix-native report'
  "$tmp/kinetix-native" report | grep -Fq 'Kinetix OS'
else
  echo "rustc unavailable on test host; compile is enforced by the live-build hook."
fi
echo "Kinetix Phase III native desktop checks passed."
