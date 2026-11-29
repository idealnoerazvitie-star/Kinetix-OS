#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "\${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
for f in "$ROOT/scripts/kinetix-bundle-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-bundle-centre" \
  "$ROOT/scripts/kinetix-welcome" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-welcome" \
  "$ROOT/scripts/kinetix-firstboot.sh" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-firstboot.sh" \
  "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre" \
  "$ROOT/scripts/kinetix-suite" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-suite"; do
  bash -n "$f"
done
cmp -s "$ROOT/scripts/kinetix-bundle-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-bundle-centre"
cmp -s "$ROOT/scripts/kinetix-welcome" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-welcome"
cmp -s "$ROOT/scripts/kinetix-firstboot.sh" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-firstboot.sh"
cmp -s "$ROOT/scripts/kinetix-control-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre"
cmp -s "$ROOT/scripts/kinetix-suite" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-suite"
KINETIX_BUNDLES_FILE="$ROOT/config/app-bundles.yaml" bash "$ROOT/scripts/kinetix-bundle-centre" --list > "$TMP/bundles"
grep -q $'^gaming\t' "$TMP/bundles"
grep -q $'^raspberry-pi\t' "$TMP/bundles"
KINETIX_BUNDLES_FILE="$ROOT/config/app-bundles.yaml" bash "$ROOT/scripts/kinetix-bundle-centre" --help | grep -q 'Usage:'
bash "$ROOT/scripts/kinetix-welcome" --help | grep -q 'Usage:'
grep -Fq 'kinetix-welcome --first-run' "$ROOT/scripts/kinetix-firstboot.sh"
grep -Fq 'bundle-centre' "$ROOT/scripts/kinetix-control-centre"
grep -Fq 'bundle-centre' "$ROOT/scripts/kinetix-suite"
grep -Fq 'Kinetix Software Centre' "$ROOT/config/includes.chroot/usr/share/applications/kinetix-bundle-centre.desktop"
grep -Fq 'Kinetix Welcome' "$ROOT/config/includes.chroot/usr/share/applications/kinetix-welcome.desktop"
echo "Kinetix Phase IV onboarding and software-centre checks passed."
