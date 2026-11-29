#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
command -v node >/dev/null 2>&1 || { echo "Node.js is required to validate the browser demo." >&2; exit 1; }
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

python3 - "$ROOT/index.html" "$TMP/demo.js" <<'PY'
from html.parser import HTMLParser
from pathlib import Path
import re
import sys

source = Path(sys.argv[1]).read_text(encoding="utf-8")
script_path = Path(sys.argv[2])

class DemoParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.ids = []
        self.hrefs = []
        self.handlers = []
        self.scripts = []
        self.in_script = False
        self.script_parts = []

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if "id" in attrs:
            self.ids.append(attrs["id"])
        if tag == "a" and "href" in attrs:
            self.hrefs.append(attrs["href"])
        if "onclick" in attrs:
            self.handlers.append(attrs["onclick"])
        if tag == "script":
            self.in_script = True
            self.script_parts = []

    def handle_data(self, data):
        if self.in_script:
            self.script_parts.append(data)

    def handle_endtag(self, tag):
        if tag == "script" and self.in_script:
            self.scripts.append("".join(self.script_parts))
            self.in_script = False

parser = DemoParser()
parser.feed(source)
if not parser.scripts:
    raise SystemExit("Browser demo has no inline JavaScript.")
if len(parser.ids) != len(set(parser.ids)):
    raise SystemExit("Browser demo contains duplicate HTML IDs.")
if any("actions/workflows/build-iso.yml" in href for href in parser.hrefs):
    raise SystemExit("Browser demo still links to the removed ISO workflow.")

script = "\n".join(parser.scripts)
referenced_ids = set(re.findall(r"getElementById\(['\"]([^'\"]+)['\"]\)", script))
missing_ids = sorted(referenced_ids - set(parser.ids))
if missing_ids:
    raise SystemExit("JavaScript references missing HTML IDs: " + ", ".join(missing_ids))

declared = set(re.findall(r"function\s+([A-Za-z_$][\w$]*)\s*\(", script))
for handler in parser.handlers:
    match = re.match(r"\s*([A-Za-z_$][\w$]*)\s*\(", handler)
    if match and match.group(1) not in declared:
        raise SystemExit(f"Inline handler calls undefined function: {match.group(1)}")

if "function updateClock()" not in script or "updateClock();" not in script:
    raise SystemExit("Browser demo clock is not initialized.")
script_path.write_text(script, encoding="utf-8")
print("Browser demo HTML references and inline handlers validated.")
PY

node --check "$TMP/demo.js"
echo "Kinetix browser demo syntax checks passed."
