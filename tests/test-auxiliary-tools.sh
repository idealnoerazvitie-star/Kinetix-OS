#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf -- "$TMP"' EXIT

DOMAIN="$ROOT/scripts/kinetix-domain-join"
MIGRATE="$ROOT/scripts/kinetix-migrate"
UPDATER="$ROOT/scripts/kinetix-iso-updater"

for script in "$DOMAIN" "$MIGRATE" "$UPDATER"; do
  bash -n "$script"
  [[ -x "$script" ]] || { echo "Command is not executable: $script" >&2; exit 1; }
done
cmp -s "$DOMAIN" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-domain-join"
cmp -s "$MIGRATE" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-migrate"
cmp -s "$UPDATER" "$ROOT/config/includes.chroot/usr/local/bin/kinetix-iso-updater"
for installed in \
  "$ROOT/config/includes.chroot/usr/local/bin/kinetix-domain-join" \
  "$ROOT/config/includes.chroot/usr/local/bin/kinetix-migrate" \
  "$ROOT/config/includes.chroot/usr/local/bin/kinetix-iso-updater"; do
  [[ -x "$installed" ]] || { echo "Installed command is not executable: $installed" >&2; exit 1; }
done
[[ ! -e "$ROOT/scripts/kinetix-kiosk" ]]
[[ ! -e "$ROOT/config/includes.chroot/usr/local/bin/kinetix-kiosk" ]]

bash "$DOMAIN" --help | grep -q 'join DOMAIN USER'
if bash "$DOMAIN" join -bad.example admin >/dev/null 2>&1; then
  echo "Invalid domain name was accepted." >&2
  exit 1
fi
if bash "$DOMAIN" join example.com 'bad user' >/dev/null 2>&1; then
  echo "Invalid domain user was accepted." >&2
  exit 1
fi

mkdir -p "$TMP/bin" "$TMP/home-source" "$TMP/home-target"
cat > "$TMP/bin/id" <<'SH'
#!/bin/sh
[ "${1:-}" = "-u" ] && { echo 0; exit 0; }
exec /usr/bin/id "$@"
SH
cat > "$TMP/bin/realm" <<'SH'
#!/bin/sh
printf '%s\n' "$*" >> "$KINETIX_REALM_LOG"
SH
chmod +x "$TMP/bin/id" "$TMP/bin/realm"
export KINETIX_REALM_LOG="$TMP/realm.log"
PATH="$TMP/bin:$PATH" bash "$DOMAIN" join example.com admin
grep -Fq -- '--user=admin example.com' "$KINETIX_REALM_LOG"

printf 'migration test data\n' > "$TMP/home-source/.bashrc"
printf 'profile data\n' > "$TMP/home-source/.profile"
ln -s /etc/passwd "$TMP/home-source/.gitconfig"
HOME="$TMP/home-source" USER=kinetix bash "$MIGRATE" backup "$TMP/backup.tar.gz"
[[ -s "$TMP/backup.tar.gz" ]]
tar -tzf "$TMP/backup.tar.gz" > "$TMP/archive-list.txt"
grep -Fq './dotfiles/.bashrc' "$TMP/archive-list.txt"
if grep -Fq './dotfiles/.gitconfig' "$TMP/archive-list.txt"; then
  echo "Migration backup followed a symlink." >&2
  exit 1
fi

HOME="$TMP/home-target" bash "$MIGRATE" restore "$TMP/backup.tar.gz"
grep -Fxq 'migration test data' "$TMP/home-target/.bashrc"
printf 'keep existing data\n' > "$TMP/home-target/.profile"
HOME="$TMP/home-target" bash "$MIGRATE" restore "$TMP/backup.tar.gz"
grep -Fxq 'keep existing data' "$TMP/home-target/.profile"

escape_path="/tmp/kinetix-migration-escape-$"
python3 - "$TMP/malicious.tar.gz" "$escape_path" <<'PY'
import io, sys, tarfile
with tarfile.open(sys.argv[1], "w:gz") as archive:
    data = b"malicious"
    member = tarfile.TarInfo("../../" + sys.argv[2].lstrip("/"))
    member.size = len(data)
    archive.addfile(member, io.BytesIO(data))
PY
if HOME="$TMP/home-target" bash "$MIGRATE" restore "$TMP/malicious.tar.gz" >/dev/null 2>&1; then
  echo "Migration tool accepted a path-traversal archive." >&2
  exit 1
fi
[[ ! -e "$escape_path" ]]

cat > "$TMP/bin/curl" <<'SH'
#!/bin/sh
printf '{"tag_name":"v9.9.9"}\n'
SH
chmod +x "$TMP/bin/curl"
export KINETIX_RELEASE_API="https://example.invalid/latest"
export KINETIX_VERSION_FILE="$TMP/kinetix-release"
export HOME="$TMP/updater-home"
mkdir -p "$HOME"
PATH="$TMP/bin:$PATH" bash "$UPDATER" --help | grep -q 'manual installation'
PATH="$TMP/bin:$PATH" bash "$UPDATER" check > "$TMP/updater-unknown.txt"
grep -q 'Installed Kinetix version: unknown' "$TMP/updater-unknown.txt"
grep -q 'comparison cannot be made' "$TMP/updater-unknown.txt"
printf 'v9.9.9\n' > "$KINETIX_VERSION_FILE"
PATH="$TMP/bin:$PATH" bash "$UPDATER" check > "$TMP/updater-current.txt"
grep -q 'already at the latest' "$TMP/updater-current.txt"
printf 'v1.0.0\n' > "$KINETIX_VERSION_FILE"
PATH="$TMP/bin:$PATH" bash "$UPDATER" check > "$TMP/updater-old.txt"
grep -q 'A different Kinetix release is available' "$TMP/updater-old.txt"

echo "Kinetix domain join, migration archive safety and release notifier tests passed."
