#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
RUST="$ROOT/config/includes.chroot/usr/src/kinetix/kinetix-native.rs"
HOOK="$ROOT/config/hooks/live/0100-compile-kinetix-native.hook.chroot"
for f in "$ROOT/scripts/kinetix-appearance" "$ROOT/scripts/kinetix-system" \
  "$ROOT/config/includes.chroot/usr/local/bin/kinetix-appearance" \
  "$ROOT/config/includes.chroot/usr/local/bin/kinetix-system" \
  "$ROOT/scripts/kinetix-suite" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-suite" \
  "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre" "$HOOK"; do
  bash -n "$f" 2>/dev/null || sh -n "$f"
done
cmp -s "$ROOT/scripts/kinetix-appearance" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-appearance"
cmp -s "$ROOT/scripts/kinetix-system" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-system"
cmp -s "$ROOT/scripts/kinetix-suite" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-suite"
cmp -s "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre"
grep -Fq 'rustc --edition=2021' "$HOOK"
grep -Fq 'plasma-apply-colorscheme' "$RUST"
grep -Fq 'MemAvailable:' "$RUST"
grep -Fq 'kdeglobals' "$RUST"
grep -Fq 'Kinetix Appearance' "$ROOT/config/includes.chroot/usr/share/applications/kinetix-appearance.desktop"
grep -Fq 'Kinetix System' "$ROOT/config/includes.chroot/usr/share/applications/kinetix-system.desktop"
"$ROOT/scripts/kinetix-suite" --help | grep -Fq 'system'
if command -v rustc >/dev/null 2>&1; then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  rustc --edition=2021 -D warnings "$RUST" -o "$tmp/kinetix-native"
  rustc --edition=2021 --test -D warnings "$RUST" -o "$tmp/kinetix-native-tests"
  "$tmp/kinetix-native-tests"
  help_output="$("$tmp/kinetix-native" --help)"
  report_output="$("$tmp/kinetix-native" report)"
  grep -Fq 'kinetix-native report' <<<"$help_output"
  grep -Fq 'Kinetix OS' <<<"$report_output"
else
  echo "rustc unavailable on test host; compile is enforced by the live-build hook."
fi
echo "Kinetix Phase III native desktop checks passed."
