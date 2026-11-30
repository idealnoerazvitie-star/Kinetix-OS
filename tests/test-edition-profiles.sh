#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD="$ROOT/scripts/build-iso.sh"
CONFIG="$ROOT/auto/config"
sh -n "$BUILD"
sh -n "$CONFIG"
grep -Fq 'x32) ARCH=i386; DISTRO=bookworm; FLAVOUR=686-pae;' "$BUILD"
grep -Fq 'x86) ARCH=i386; DISTRO=bookworm; FLAVOUR=686-pae;' "$BUILD"
grep -Fq 'x64) ARCH=amd64; DISTRO=trixie; FLAVOUR=amd64;' "$BUILD"
grep -Fq 'KINETIX_DISTRO' "$CONFIG"
for profile in "$ROOT/config/editions/x32-lite.list.chroot" "$ROOT/config/editions/x86-standard.list.chroot"; do
  [[ -s "$profile" ]] || { echo "Missing edition package profile: $profile" >&2; exit 1; }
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
  ' "$profile"
done
grep -Fq 'lxqt' "$ROOT/config/editions/x32-lite.list.chroot"
grep -Fq 'xfce4' "$ROOT/config/editions/x86-standard.list.chroot"
echo "Kinetix edition build profiles passed static checks."
