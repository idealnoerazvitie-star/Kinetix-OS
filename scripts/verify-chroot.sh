#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
CHROOT="${1:-$ROOT/chroot}"
[[ -d "$CHROOT" && -r "$CHROOT/var/lib/dpkg/status" ]] || { echo "Built Debian chroot not found: $CHROOT" >&2; exit 2; }

failures=0
check_package() {
  local package="$1" status
  status="$(dpkg-query --admindir="$CHROOT/var/lib/dpkg" -W -f='${Status}' "$package" 2>/dev/null || true)"
  if [[ "$status" != "install ok installed" ]]; then
    printf 'Missing package in built image: %s (status: %s)\n' "$package" "${status:-not installed}" >&2
    failures=$((failures + 1))
  fi
}
check_file() {
  local path="$1"
  if [[ ! -x "$CHROOT$path" ]]; then
    printf 'Missing or non-executable installed Kinetix tool: %s\n' "$path" >&2
    failures=$((failures + 1))
  fi
}

echo "Checking essential installed packages in the built image..."
for package in systemd-sysv plasma-desktop sddm dolphin konsole discover network-manager bluez pipewire wireplumber sudo live-boot live-config python3-yaml rustc; do
  check_package "$package"
done

echo "Checking installed Kinetix command-line tools..."
for path in /usr/local/bin/kinetix-center /usr/local/bin/kinetix-control-centre /usr/local/bin/kinetix-suite /usr/local/bin/kinetix-media /usr/local/bin/kinetix-bundle /usr/local/bin/kinetix-bundle-centre /usr/local/bin/kinetix-bundle-metadata /usr/local/bin/kinetix-firstboot.sh /usr/local/bin/kinetix-install-check /usr/local/bin/kinetix-native /usr/local/lib/kinetix/kinetix-admin; do
  check_file "$path"
done

if (( failures == 0 )); then
  echo "Checking installed application catalogue and native tools..."
  chroot "$CHROOT" /usr/local/bin/kinetix-bundle --list > /tmp/kinetix-built-bundles.txt
  grep -q '^productivity' /tmp/kinetix-built-bundles.txt
  grep -q '^gaming' /tmp/kinetix-built-bundles.txt
  chroot "$CHROOT" /usr/local/bin/kinetix-native --help | grep -q 'kinetix-native report'
  chroot "$CHROOT" /usr/local/bin/kinetix-center --help | grep -q 'Kinetix core applications'
  chroot "$CHROOT" /usr/local/bin/kinetix-suite --help | grep -q 'Kinetix OS feature suite'
  chroot "$CHROOT" /usr/local/bin/kinetix-install-check --help | grep -q 'read-only'
  rm -f /tmp/kinetix-built-bundles.txt
fi

if (( failures > 0 )); then
  echo "Built image validation failed with $failures missing components." >&2
  exit 1
fi
echo "Built Kinetix chroot passed installed-package and command smoke tests."
