#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
META="$ROOT/scripts/kinetix-bundle-metadata"
INST="$ROOT/config/includes.chroot/usr/local/bin/kinetix-bundle-metadata"
bash -n "$ROOT/scripts/kinetix-bundle-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-bundle-centre"
cmp -s "$ROOT/scripts/kinetix-bundle-centre" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-bundle-centre"
cmp -s "$META" "$INST"
python3 -m py_compile "$META"
cat > "$TMP/catalogue.yaml" <<'YAML'
bundles:
  demo:
    description: Test bundle
    packages: [alpha, beta]
    flatpak: [org.example.App]
    license_note: Per-package licences; inspect upstream notices.
YAML
mkdir -p "$TMP/bin"
cat > "$TMP/bin/apt-get" <<'SH'
#!/usr/bin/env bash
printf "'https://example.invalid/alpha.deb' alpha.deb 1024 MD5Sum:abc\n"
printf "'https://example.invalid/beta.deb' beta.deb 2048 MD5Sum:def\n"
SH
chmod +x "$TMP/bin/apt-get"
PATH="$TMP/bin:$PATH" python3 "$META" demo --config "$TMP/catalogue.yaml" > "$TMP/report.txt"
grep -q 'Source: Debian Trixie APT + Flathub (Flatpak)' "$TMP/report.txt"
grep -q 'Per-package licences' "$TMP/report.txt"
grep -q '3072 bytes' "$TMP/report.txt"
grep -q 'Flatpak downloads: 1 app' "$TMP/report.txt"
grep -q 'No packages were downloaded or installed' "$TMP/report.txt"
if python3 "$META" ../invalid --config "$TMP/catalogue.yaml" >/dev/null 2>&1; then
  echo "Invalid bundle name unexpectedly accepted." >&2; exit 1
fi
if grep -Eiq '(^|[[:space:]])(apt(-get)?[[:space:]]+install|dpkg[[:space:]]+-i|flatpak[[:space:]]+install)' "$META"; then
  echo "Metadata utility contains an installation command." >&2; exit 1
fi
echo "Kinetix Phase VI metadata tests passed."
