#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
SCRIPT="$ROOT/scripts/kinetix-rice"
INSTALLED="$ROOT/config/includes.chroot/usr/local/bin/kinetix-rice"
DESKTOP="$ROOT/config/includes.chroot/usr/share/applications/kinetix-rice.desktop"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

cmp -s "$SCRIPT" "$INSTALLED"
PYTHONPYCACHEPREFIX="$TMP/pycache" python3 -m py_compile "$SCRIPT"
python3 "$SCRIPT" --help >/dev/null
bash -n "$ROOT/scripts/kinetix-control-centre"
grep -Fq 'rice "Kinetix Rice Studio"' "$ROOT/scripts/kinetix-control-centre"
grep -Fq 'rice) kinetix-rice menu' "$ROOT/scripts/kinetix-control-centre"
grep -Fq 'Exec=kinetix-rice menu' "$DESKTOP"

export HOME="$TMP/home"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CURRENT_DESKTOP=GNOME
mkdir -p "$HOME/.local/share/themes/TestTheme/gtk-3.0"
mkdir -p "$HOME/.local/share/icons/TestIcons"
mkdir -p "$HOME/.local/share/icons/TestCursor/cursors"
printf '[Icon Theme]\nName=TestIcons\n' > "$HOME/.local/share/icons/TestIcons/index.theme"
printf 'original profile\n' > "$HOME/.bashrc"

python3 "$SCRIPT" list themes | grep -Fxq TestTheme
python3 "$SCRIPT" list icons | grep -Fxq TestIcons
python3 "$SCRIPT" list cursors | grep -Fxq TestCursor
python3 "$SCRIPT" apply theme TestTheme
python3 "$SCRIPT" apply icons TestIcons
python3 "$SCRIPT" apply cursor TestCursor --size 48
python3 - "$XDG_CONFIG_HOME" <<'PY'
import configparser, pathlib, sys
path = pathlib.Path(sys.argv[1]) / "gtk-3.0/settings.ini"
cfg = configparser.ConfigParser()
cfg.read(path)
settings = cfg["Settings"]
assert settings["gtk-theme-name"] == "TestTheme"
assert settings["gtk-icon-theme-name"] == "TestIcons"
assert settings["gtk-cursor-theme-name"] == "TestCursor"
assert settings["gtk-cursor-theme-size"] == "48"
PY

python3 "$SCRIPT" backup "$TMP/rice-profile.tar.gz"
printf 'modified profile\n' > "$HOME/.bashrc"
python3 "$SCRIPT" restore "$TMP/rice-profile.tar.gz"
grep -Fxq 'original profile' "$HOME/.bashrc"

python3 - "$TMP/malicious.tar.gz" <<'PY'
import io, sys, tarfile
with tarfile.open(sys.argv[1], "w:gz") as archive:
    data = b"escape"
    member = tarfile.TarInfo("../escape")
    member.size = len(data)
    archive.addfile(member, io.BytesIO(data))
PY
if python3 "$SCRIPT" restore "$TMP/malicious.tar.gz" >/dev/null 2>&1; then
  echo "Rice Studio accepted a path-traversal archive." >&2
  exit 1
fi
[[ ! -e "$TMP/escape" ]]

if python3 "$SCRIPT" apply theme DefinitelyNotInstalled >/dev/null 2>&1; then
  echo "Rice Studio accepted a theme that is not installed." >&2
  exit 1
fi

echo "Kinetix Rice Studio tests passed."
