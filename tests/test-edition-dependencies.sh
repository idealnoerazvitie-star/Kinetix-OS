#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
[[ "$(dpkg --print-architecture)" == i386 ]] || {
  echo "This package-resolution test must run inside an i386 Debian environment." >&2
  exit 2
}
for profile in "$ROOT/config/editions/x32-lite.list.chroot" "$ROOT/config/editions/x86-standard.list.chroot"; do
  [[ -s "$profile" ]] || { echo "Missing edition package profile: $profile" >&2; exit 1; }
  mapfile -t packages < <(sed -e 's/[[:space:]]*#.*$//' -e '/^[[:space:]]*$/d' "$profile")
  (("${#packages[@]}" > 0)) || { echo "Empty edition package profile: $profile" >&2; exit 1; }
  if grep -Fxq fastfetch "$profile" || ! grep -Fxq neofetch "$profile"; then
    echo "The Bookworm edition must use neofetch, not the Trixie-only fastfetch package: $profile" >&2
    exit 1
  fi
  echo "Resolving ${#packages[@]} packages for $(basename "$profile") as i386..."
  apt-get -s install --no-install-recommends "${packages[@]}" >/dev/null
done
echo "Debian Bookworm i386 edition package profiles resolved successfully."
