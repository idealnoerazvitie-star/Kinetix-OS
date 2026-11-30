#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

for hook in "$ROOT"/config/hooks/live/*.hook.chroot; do
  sh -n "$hook"
done

python3 - "$ROOT" "$TMP" <<'PY'
from pathlib import Path
import subprocess
import sys

root, tmp = map(Path, sys.argv[1:])
checks = [
    ("config/hooks/live/1100-firmware-update-timer.hook.chroot",
     "cat > /usr/local/lib/kinetix/kinetix-firmware-check <<'EOF'"),
    ("config/hooks/live/1800-live-wallpaper-watermark.hook.chroot",
     'cat > "$MARKER_DIR/kinetix-live-wallpaper-watermark" <<\'EOF\''),
]
for index, (relative, marker) in enumerate(checks):
    lines = (root / relative).read_text(encoding="utf-8").splitlines()
    try:
        start = lines.index(marker) + 1
        end = lines.index("EOF", start)
    except ValueError as exc:
        raise SystemExit(f"Cannot find embedded script in {relative}: {exc}")
    extracted = tmp / f"hook-{index}.sh"
    extracted.write_text("\n".join(lines[start:end]) + "\n", encoding="utf-8")
    subprocess.run(["bash", "-n", str(extracted)], check=True)

firmware = (tmp / "hook-0.sh").read_text(encoding="utf-8")
assert "loginctl show-session" in firmware
assert "runuser -u" in firmware
assert "su - " not in firmware
assert "no updatable devices" in firmware
watermark = (tmp / "hook-1.sh").read_text(encoding="utf-8")
assert "plasma-apply-wallpaperimage" in watermark
assert "plasma-apply-wallpaper " not in watermark
PY

grep -Fq 'GRUB_INIT_TUNE="480 440 1"' "$ROOT/config/hooks/live/1900-boot-audio-cues.hook.chroot"
[[ ! -e "$ROOT/config/hooks/live/1700-animated-boot-logo.hook.chroot" ]]
[[ ! -e "$ROOT/config/hooks/live/1200-vpn-kill-switch.hook.chroot" ]]

echo "Kinetix live hooks and embedded runtime scripts passed validation."
