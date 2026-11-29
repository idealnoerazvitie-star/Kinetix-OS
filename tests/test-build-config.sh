#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG="$ROOT/auto/config"
PACKAGES="$ROOT/config/package-lists/kinetix.list.chroot"
sh -n "$CONFIG"
grep -Eq '^lb config noauto \\\\
for option in '--security true' '--updates true' '--apt-secure true' '--apt-indices true' '--distribution trixie' '--debian-installer live' '--debian-installer-gui true'; do
  grep -Fq -- "$option" "$CONFIG" || { echo "Missing live-build option: $option" >&2; exit 1; }
done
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
 "$CONFIG" || { echo "auto/config must call lb config with noauto to avoid recursive execution." >&2; exit 1; }
for option in '--security true' '--updates true' '--apt-secure true' '--apt-indices true' '--distribution trixie' '--debian-installer live' '--debian-installer-gui true'; do
  grep -Fq -- "$option" "$CONFIG" || { echo "Missing live-build option: $option" >&2; exit 1; }
done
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
