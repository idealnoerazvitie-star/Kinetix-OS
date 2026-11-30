#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

ADMIN="$ROOT/scripts/kinetix-admin"
INSTALLED_ADMIN="$ROOT/config/includes.chroot/usr/local/bin/kinetix-admin"
CONTROL="$ROOT/scripts/kinetix-control-centre"
INSTALLED_CONTROL="$ROOT/config/includes.chroot/usr/local/bin/kinetix-control-centre"
PI_CONFIG="$ROOT/scripts/kinetix-pi-config"
INSTALLED_PI_CONFIG="$ROOT/config/includes.chroot/usr/local/bin/kinetix-pi-config"

for file in "$ADMIN" "$INSTALLED_ADMIN" "$CONTROL" "$INSTALLED_CONTROL" "$PI_CONFIG" "$INSTALLED_PI_CONFIG" "$ROOT/scripts/verify-chroot.sh"; do
  bash -n "$file"
done

cmp -s "$ADMIN" "$INSTALLED_ADMIN"
cmp -s "$CONTROL" "$INSTALLED_CONTROL"
cmp -s "$PI_CONFIG" "$INSTALLED_PI_CONFIG"

if grep -Fq '/usr/local/lib/kinetix/kinetix-admin' "$CONTROL" "$PI_CONFIG"; then
  echo "Kinetix launchers still reference the non-installed admin helper path." >&2
  exit 1
fi
grep -Fq 'command -v kinetix-admin' "$CONTROL"
grep -Fq 'command -v kinetix-admin' "$PI_CONFIG"
grep -Fq 'set-pi-interface)' "$ADMIN"
grep -Fq 'set-pi-interface' "$INSTALLED_ADMIN"

# Exercise timezone validation without changing the runner's real timezone.
mkdir -p "$TMP/bin"
cat > "$TMP/bin/id" <<'SH'
#!/bin/sh
if [ "${1:-}" = "-u" ]; then
  echo 0
else
  exec /usr/bin/id "$@"
fi
SH
cat > "$TMP/bin/timedatectl" <<'SH'
#!/bin/sh
printf '%s\n' "$*" >> "$KINETIX_TIMEDATECTL_LOG"
SH
chmod +x "$TMP/bin/id" "$TMP/bin/timedatectl"
export KINETIX_TIMEDATECTL_LOG="$TMP/timedatectl.log"
PATH="$TMP/bin:$PATH" bash "$ADMIN" set-timezone Asia/Dubai
grep -Fxq 'set-timezone Asia/Dubai' "$KINETIX_TIMEDATECTL_LOG"
if PATH="$TMP/bin:$PATH" bash "$ADMIN" set-timezone ../../etc/passwd >/dev/null 2>&1; then
  echo "Timezone traversal was accepted." >&2
  exit 1
fi
[[ "$(wc -l < "$KINETIX_TIMEDATECTL_LOG")" -eq 1 ]]

# Run the chroot verifier against a controlled fake chroot for every edition.
mkdir -p "$TMP/chroot/var/lib/dpkg" "$TMP/bin"
: > "$TMP/chroot/var/lib/dpkg/status"
cat > "$TMP/bin/dpkg-query" <<'SH'
#!/usr/bin/env bash
printf '%s\n' "${@: -1}" >> "$KINETIX_DPKG_QUERY_LOG"
printf 'install ok installed'
SH
cat > "$TMP/bin/chroot" <<'SH'
#!/usr/bin/env bash
case "$2" in
  /usr/local/bin/kinetix-bundle) printf 'productivity\ngaming\n' ;;
  /usr/local/bin/kinetix-native) printf 'kinetix-native report\n' ;;
  /usr/local/bin/kinetix-center) printf 'Kinetix core applications\n' ;;
  /usr/local/bin/kinetix-suite) printf 'Kinetix OS feature suite\n' ;;
  /usr/local/bin/kinetix-install-check) printf 'read-only\n' ;;
  /usr/local/bin/kinetix-admin) printf 'set-pi-interface\n' ;;
  *) echo "Unexpected chroot command: $*" >&2; exit 1 ;;
esac
SH
chmod +x "$TMP/bin/dpkg-query" "$TMP/bin/chroot"
for tool in kinetix-admin kinetix-center kinetix-control-centre kinetix-suite kinetix-media kinetix-bundle kinetix-bundle-centre kinetix-bundle-metadata kinetix-firstboot.sh kinetix-install-check kinetix-native kinetix-pi-config kinetix-user-guide; do
  install -D -m 0755 /dev/null "$TMP/chroot/usr/local/bin/$tool"
done
export KINETIX_DPKG_QUERY_LOG="$TMP/packages.log"
for edition in x32 x86 x64; do
  : > "$KINETIX_DPKG_QUERY_LOG"
  PATH="$TMP/bin:$PATH" KINETIX_EDITION="$edition" bash "$ROOT/scripts/verify-chroot.sh" "$TMP/chroot"
  case "$edition" in
    x32) grep -Fxq lxqt "$KINETIX_DPKG_QUERY_LOG"; grep -Fxq lightdm "$KINETIX_DPKG_QUERY_LOG" ;;
    x86) grep -Fxq xfce4 "$KINETIX_DPKG_QUERY_LOG"; grep -Fxq thunar "$KINETIX_DPKG_QUERY_LOG" ;;
    x64) grep -Fxq plasma-desktop "$KINETIX_DPKG_QUERY_LOG"; grep -Fxq sddm "$KINETIX_DPKG_QUERY_LOG" ;;
  esac
done

if [[ -e "$ROOT/config/hooks/live/1200-vpn-kill-switch.hook.chroot" ]]; then
  echo "Unsafe incomplete VPN firewall hook must not be included in new images." >&2
  exit 1
fi

echo "Kinetix privileged admin, helper wiring and all-edition chroot tests passed."
