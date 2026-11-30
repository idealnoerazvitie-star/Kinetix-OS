#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT"
EDITION="${KINETIX_EDITION:-${KINETIX_ARCH:-x64}}"
[ "$EDITION" != amd64 ] || EDITION=x64
case "$EDITION" in
  x32) ARCH=i386; DISTRO=bookworm; FLAVOUR=686-pae; PROFILE="$ROOT/config/editions/x32-lite.list.chroot" ;;
  x86) ARCH=i386; DISTRO=bookworm; FLAVOUR=686-pae; PROFILE="$ROOT/config/editions/x86-standard.list.chroot" ;;
  x64) ARCH=amd64; DISTRO=trixie; FLAVOUR=amd64; PROFILE="$ROOT/config/package-lists/kinetix.list.chroot" ;;
  arm64) ARCH=arm64; DISTRO=trixie; FLAVOUR=arm64; PROFILE="$ROOT/config/package-lists/kinetix.list.chroot" ;;
  *) echo "Unsupported KINETIX_EDITION: $EDITION (supported: x32, x86, x64, arm64)." >&2; exit 2 ;;
esac
if [ "$(id -u)" -ne 0 ]; then
  if ! command -v sudo >/dev/null 2>&1; then echo "Run as root, or install sudo and run: sudo env KINETIX_EDITION=$EDITION $0" >&2; exit 1; fi
  exec sudo env KINETIX_EDITION="$EDITION" "$0" "$@"
fi
if [ ! -r /etc/debian_version ]; then echo "Kinetix ISO builds must run in Debian or a Debian-based build environment." >&2; exit 1; fi
missing=""
for tool in lb debootstrap xorriso mksquashfs flock; do command -v "$tool" >/dev/null 2>&1 || missing="$missing $tool"; done
if [ -n "$missing" ]; then
  echo "Missing build tools:$missing" >&2
  echo "Install with: sudo apt update && sudo apt install live-build debootstrap xorriso squashfs-tools" >&2
  exit 1
fi
PACKAGE_LIST="$ROOT/config/package-lists/kinetix.list.chroot"
if [ ! -f auto/config ] || [ ! -f "$PACKAGE_LIST" ] || [ ! -f "$PROFILE" ]; then echo "Repository build configuration or edition package profile is missing." >&2; exit 1; fi
# Serialize builds: edition builds temporarily replace the shared live-build package list.
exec 9>/run/lock/kinetix-os-build.lock
if ! flock -n 9; then
  echo "Another Kinetix OS build is already running. Wait for it to finish." >&2
  exit 1
fi

ORIGINAL_PACKAGE_LIST="$(mktemp)"
cp "$PACKAGE_LIST" "$ORIGINAL_PACKAGE_LIST"
restore_package_list() {
  if [ -n "${ORIGINAL_PACKAGE_LIST:-}" ] && [ -f "$ORIGINAL_PACKAGE_LIST" ]; then
    cp "$ORIGINAL_PACKAGE_LIST" "$PACKAGE_LIST"
    rm -f "$ORIGINAL_PACKAGE_LIST"
  fi
}
trap restore_package_list EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
trap 'exit 129' HUP
if [ "$EDITION" != x64 ] && [ "$EDITION" != arm64 ]; then cp "$PROFILE" "$PACKAGE_LIST"; fi
export KINETIX_EDITION="$EDITION" KINETIX_ARCH="$ARCH" KINETIX_DISTRO="$DISTRO" KINETIX_KERNEL_FLAVOUR="$FLAVOUR"
echo "Building Kinetix OS $EDITION ($DISTRO, $ARCH, kernel $FLAVOUR)"
sh auto/config
lb build
mkdir -p "$ROOT/dist"
BUILT_ISO="$ROOT/live-image-$ARCH.hybrid.iso"
if [ ! -s "$BUILT_ISO" ]; then echo "Build finished, but expected ISO was not found: $BUILT_ISO" >&2; exit 1; fi
OUTPUT="$ROOT/dist/Kinetix-OS-$EDITION.iso"
mv "$BUILT_ISO" "$OUTPUT"
(cd "$ROOT/dist" && sha256sum Kinetix-OS-*.iso > SHA256SUMS)
printf '\nBuild complete: %s\nChecksums: %s/dist/SHA256SUMS\n' "$OUTPUT" "$ROOT"
