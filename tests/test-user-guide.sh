#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
ONLINE="$ROOT/user-guide.html"
LOCAL="$ROOT/config/includes.chroot/usr/share/kinetix/user-guide.html"
LAUNCHER="$ROOT/config/includes.chroot/usr/local/bin/kinetix-user-guide"
DESKTOP="$ROOT/config/includes.chroot/usr/share/applications/kinetix-user-guide.desktop"
[[ -s "$ONLINE" && -s "$LOCAL" && -s "$LAUNCHER" && -s "$DESKTOP" ]]
cmp -s "$ONLINE" "$LOCAL" || { echo "Online and bundled guide copies differ." >&2; exit 1; }
bash -n "$LAUNCHER"
python3 - "$ONLINE" "$DESKTOP" <<'PY'
from html.parser import HTMLParser
from pathlib import Path
import json, re, sys
html = Path(sys.argv[1]).read_text(encoding="utf-8")
desktop = Path(sys.argv[2]).read_text(encoding="utf-8")
match = re.search(r"const topics=(\[.*?\]);let current=", html, re.S)
if not match:
    raise SystemExit("Guide chapter data is missing.")
chapters = json.loads(match.group(1))
if len(chapters) != 60:
    raise SystemExit(f"Expected 60 guide chapters, found {len(chapters)}.")
if any(len(chapter) != 3 or not all(isinstance(part, str) and part.strip() for part in chapter) for chapter in chapters):
    raise SystemExit("A guide chapter is missing its title, explanation, or practical note.")
class Page(HTMLParser):
    def __init__(self):
        super().__init__()
        self.ids=[]
        self.links=[]
    def handle_starttag(self, tag, attrs):
        attrs=dict(attrs)
        if "id" in attrs: self.ids.append(attrs["id"])
        if tag=="a" and "href" in attrs: self.links.append(attrs["href"])
p=Page(); p.feed(html)
if len(p.ids)!=len(set(p.ids)):
    raise SystemExit("Duplicate HTML element IDs in user guide.")
for required in ("search","toc","previous","next","printBook","progress"):
    if required not in p.ids: raise SystemExit(f"Missing guide control: {required}")
if "window.print" not in html and "onclick=()=>print()" not in html:
    raise SystemExit("Print-book control is missing.")
if "Kinetix User Guide" not in desktop or "Exec=kinetix-user-guide" not in desktop:
    raise SystemExit("Desktop launcher entry is incomplete.")
print("Kinetix User Guide: 60 chapters, browser controls, offline copy and desktop entry validated.")
PY
