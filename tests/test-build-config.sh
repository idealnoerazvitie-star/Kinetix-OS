#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG="$ROOT/auto/config"
PACKAGES="$ROOT/config/package-lists/kinetix.list.chroot"
sh -n "$CONFIG"
[[ ! -e "$ROOT/config/archives/debian-security.list.chroot" && ! -e "$ROOT/config/archives/debian-security.list.binary" ]] || { echo "Do not duplicate security sources already managed by live-build." >&2; exit 1; }
grep -Fq 'lb config noauto \' "$CONFIG" || { echo "auto/config must call lb config noauto to avoid recursion." >&2; exit 1; }
for option in '--security true' '--updates true' '--apt-secure true' '--apt-indices true' '--distribution "$DISTRO"' '--debian-installer live' '--debian-installer-gui true'; do
  grep -Fq -- "$option" "$CONFIG" || { echo "Missing live-build option: $option" >&2; exit 1; }
done
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/bin"
cat > "$TMP/bin/lb" <<'STUB'
#!/bin/sh
printf '%s\n' "$@" > "$KINETIX_LB_ARGS_FILE"
STUB
chmod +x "$TMP/bin/lb"
export KINETIX_LB_ARGS_FILE="$TMP/lb-args"
PATH="$TMP/bin:$PATH" sh "$CONFIG"
[[ -s "$KINETIX_LB_ARGS_FILE" ]]
[[ "$(sed -n '1p' "$KINETIX_LB_ARGS_FILE")" == config ]]
[[ "$(sed -n '2p' "$KINETIX_LB_ARGS_FILE")" == noauto ]]
grep -Fxq -- '--security' "$KINETIX_LB_ARGS_FILE"
grep -Fxq -- '--updates' "$KINETIX_LB_ARGS_FILE"

awk '
  /^[[:space:]]*#/ || /^[[:space:]]*$/ { next }
  {
    package=$0
    gsub(/^[[:space:]]+|[[:space:]]+$/, "", package)
    if (package in seen) {
      printf "Duplicate package entry on line %d: %s (first on line %d)\n", NR, package, seen[package] > "/dev/stderr"
      failed=1
    } else seen[package]=NR
    if (package !~ /^[a-z0-9][a-z0-9+.-]*$/) {
      printf "Invalid Debian package name on line %d: %s\n", NR, package > "/dev/stderr"
      failed=1
    }
  }
  END { exit failed }
' "$PACKAGES"
echo "Kinetix build configuration and package-list checks passed."
