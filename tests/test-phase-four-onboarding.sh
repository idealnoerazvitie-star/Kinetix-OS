#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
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

mkdir -p "$TMP/bin" "$TMP/home"
cat > "$TMP/bin/kdialog" <<'EOF'
#!/usr/bin/env bash
case "$*" in
  *--menu*) echo gaming ;;
  *--warningyesno*) [[ "${KINETIX_TEST_CONFIRM:-no}" == yes ]] ;;
  *) exit 0 ;;
esac
EOF
cat > "$TMP/bin/kinetix-bundle" <<'EOF'
#!/usr/bin/env bash
if [[ "${1:-}" == --dry-run ]]; then echo "Preview only: $2"; else echo "install:$*" >> "$KINETIX_INSTALL_LOG"; fi
EOF
cat > "$TMP/bin/konsole" <<'EOF'
#!/usr/bin/env bash
printf '%s\n' "$*" >> "$KINETIX_KONSOLE_LOG"
EOF
cat > "$TMP/bin/kinetix-welcome" <<'EOF'
#!/usr/bin/env bash
printf '%s\n' "$*" >> "$KINETIX_WELCOME_LOG"
EOF
chmod +x "$TMP/bin/"*
export PATH="$TMP/bin:$PATH"
export KINETIX_BUNDLES_FILE="$ROOT/config/app-bundles.yaml"
export KINETIX_INSTALL_LOG="$TMP/install.log"
export KINETIX_KONSOLE_LOG="$TMP/konsole.log"
bash "$ROOT/scripts/kinetix-bundle-centre"
[[ ! -s "$KINETIX_INSTALL_LOG" ]]
[[ ! -s "$KINETIX_KONSOLE_LOG" ]]
KINETIX_TEST_CONFIRM=yes bash "$ROOT/scripts/kinetix-bundle-centre"
grep -Fq 'sudo kinetix-bundle gaming' "$KINETIX_KONSOLE_LOG"
[[ ! -s "$KINETIX_INSTALL_LOG" ]]

export HOME="$TMP/home"
export XDG_CONFIG_HOME="$TMP/config"
export KINETIX_WELCOME_LOG="$TMP/welcome.log"
bash "$ROOT/scripts/kinetix-firstboot.sh"
grep -Fxq -- '--first-run' "$KINETIX_WELCOME_LOG"
[[ -f "$XDG_CONFIG_HOME/kinetix/firstboot.done" ]]
echo "Kinetix Phase IV onboarding and software-centre checks passed."
