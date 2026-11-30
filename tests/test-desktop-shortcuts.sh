#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
DESKTOP="$ROOT/config/includes.chroot/etc/skel/Desktop"
PACKAGES="$ROOT/config/package-lists/kinetix.list.chroot"
python3 - "$DESKTOP" "$PACKAGES" <<'PY'
import configparser, pathlib, re, sys
desktop_dir = pathlib.Path(sys.argv[1])
packages = {
    line.strip() for line in pathlib.Path(sys.argv[2]).read_text().splitlines()
    if line.strip() and not line.lstrip().startswith("#")
}
provided = {"libreoffice": "libreoffice-writer", "obs": "obs-studio"}
custom = {"kinetix-wallpaper", "kinetix-bundle-centre"}
errors = []
files = sorted(desktop_dir.glob("*.desktop"))
if not files:
    errors.append("No desktop launchers found")
for path in files:
    parser = configparser.ConfigParser(interpolation=None, strict=False)
    try:
        parser.read(path, encoding="utf-8")
        entry = parser["Desktop Entry"]
    except Exception as exc:
        errors.append(f"{path.name}: invalid desktop entry: {exc}")
        continue
    if entry.get("Type") != "Application":
        errors.append(f"{path.name}: expected Type=Application")
    command = entry.get("Exec", "").strip()
    if not command:
        errors.append(f"{path.name}: missing Exec")
        continue
    executable = command.split()[0]
    package = provided.get(executable, executable)
    if executable not in custom and package not in packages:
        errors.append(f"{path.name}: Exec '{executable}' is not provided by the base package list")
if "kinetix-software-centre.desktop" not in {p.name for p in files}:
    errors.append("Kinetix Software Centre shortcut is missing")
layout_launcher = pathlib.Path(sys.argv[1]).parents[1] / "usr/local/bin/kinetix-apply-desktop-layout"
if not layout_launcher.is_file() or not (layout_launcher.stat().st_mode & 0o111):
    errors.append("Kinetix desktop-layout autostart command is missing or not executable")
if errors:
    print("\n".join(errors), file=sys.stderr)
    raise SystemExit(1)
print(f"Validated {len(files)} desktop shortcuts against the installed base package list.")
PY
