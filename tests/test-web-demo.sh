#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
python3 - "$ROOT/index.html" "$ROOT/user-guide.html" <<'PY'
from html.parser import HTMLParser
from pathlib import Path
import sys

site = Path(sys.argv[1]).read_text(encoding="utf-8")
guide = Path(sys.argv[2])
if not guide.is_file():
    raise SystemExit("The public Kinetix User Guide page is missing.")

class SiteParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.ids = []
        self.hrefs = []
        self.text = []
    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if "id" in attrs:
            self.ids.append(attrs["id"])
        if tag == "a" and "href" in attrs:
            self.hrefs.append(attrs["href"])
    def handle_data(self, data):
        self.text.append(data)

parser = SiteParser()
parser.feed(site)
visible = " ".join(parser.text)
if len(parser.ids) != len(set(parser.ids)):
    raise SystemExit("Kinetix website contains duplicate HTML IDs.")
for required in ("downloads", "user-guide"):
    if required not in parser.ids:
        raise SystemExit(f"Website section is missing: {required}")
if "./user-guide.html" not in parser.hrefs:
    raise SystemExit("Website does not link to the browser-based user guide.")
if not any("github.com/idealnoerazvitie-star/Kinetix-OS/releases" in href for href in parser.hrefs):
    raise SystemExit("Website does not link to official Kinetix releases.")
for edition in ("Kinetix x32 Lite", "Kinetix x86 Standard", "Kinetix x64"):
    if edition not in visible:
        raise SystemExit(f"Website is missing edition information: {edition}")
if "60 chapters" not in visible:
    raise SystemExit("Website does not describe the 60-chapter user guide.")
if any("actions/workflows/build-iso.yml" in href for href in parser.hrefs):
    raise SystemExit("Website links to a removed ISO/QEMU workflow.")
print("Kinetix website sections, edition links and browser guide link validated.")
PY
