#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
CHROOT="${1:-$ROOT/chroot}"
EDITION="${KINETIX_EDITION:-auto}"
[[ -d "$CHROOT" && -r "$CHROOT/var/lib/dpkg/status" ]] || {
  echo "Built Debian chroot not found: $CHROOT" >&2
  exit 2
}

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

package_is_installed() {
  [[ "$(dpkg-query --admindir="$CHROOT/var/lib/dpkg" -W -f='${Status}' "$1" 2>/dev/null || true)" == "install ok installed" ]]
}

if [[ "$EDITION" == amd64 ]]; then EDITION=x64; fi
if [[ "$EDITION" == auto ]]; then
  if package_is_installed plasma-desktop; then EDITION=x64
  elif package_is_installed lxqt; then EDITION=x32
  elif package_is_installed xfce4; then EDITION=x86
  else
    echo "Could not detect the desktop edition in $CHROOT. Set KINETIX_EDITION=x32, x86 or x64." >&2
    exit 2
  fi
fi

case "$EDITION" in
  x64) desktop_packages=(plasma-desktop sddm dolphin konsole discover) ;;
  x32) desktop_packages=(lxqt lightdm pcmanfm-qt qterminal) ;;
  x86) desktop_packages=(xfce4 lightdm thunar mousepad) ;;
  *)
    echo "Unsupported KINETIX_EDITION: $EDITION (expected x32, x86 or x64)." >&2
    exit 2
    ;;
esac

echo "Checking common packages for Kinetix $EDITION..."
for package in systemd-sysv live-boot live-config live-config-systemd sudo network-manager bluez pipewire wireplumber python3-yaml rustc; do
  check_package "$package"
done
for package in "${desktop_packages[@]}"; do
  check_package "$package"
done

echo "Checking installed Kinetix command-line tools..."
for path in \
  /usr/local/bin/kinetix-admin \
  /usr/local/bin/kinetix-center \
  /usr/local/bin/kinetix-control-centre \
  /usr/local/bin/kinetix-suite \
  /usr/local/bin/kinetix-media \
  /usr/local/bin/kinetix-bundle \
  /usr/local/bin/kinetix-bundle-centre \
  /usr/local/bin/kinetix-bundle-metadata \
  /usr/local/bin/kinetix-firstboot.sh \
  /usr/local/bin/kinetix-install-check \
  /usr/local/bin/kinetix-native \
  /usr/local/bin/kinetix-pi-config \
  /usr/local/bin/kinetix-user-guide; do
  check_file "$path"
done

if (( failures == 0 )) && [[ "$EUID" -eq 0 ]] && command -v chroot >/dev/null 2>&1; then
  echo "Running installed-command smoke tests inside the chroot..."
  bundle_output="$(chroot "$CHROOT" /usr/local/bin/kinetix-bundle --list)"
  grep -q '^productivity' <<< "$bundle_output"
  grep -q '^gaming' <<< "$bundle_output"
  chroot "$CHROOT" /usr/local/bin/kinetix-native --help | grep -q 'kinetix-native report'
  chroot "$CHROOT" /usr/local/bin/kinetix-center --help | grep -q 'Kinetix core applications'
  chroot "$CHROOT" /usr/local/bin/kinetix-suite --help | grep -q 'Kinetix OS feature suite'
  chroot "$CHROOT" /usr/local/bin/kinetix-install-check --help | grep -q 'read-only'
  chroot "$CHROOT" /usr/local/bin/kinetix-admin --help | grep -q 'set-pi-interface'
elif (( failures == 0 )); then
  echo "Skipping in-chroot command execution (requires root and chroot); package and file checks completed."
fi

if (( failures > 0 )); then
  echo "Built Kinetix $EDITION chroot validation failed with $failures missing components." >&2
  exit 1
fi
echo "Built Kinetix $EDITION chroot passed package and installed-tool checks."
