#!/usr/bin/env bash
set -Eeuo pipefail

if [[ $# -ne 3 ]]; then
  echo "Usage: $0 path/to/Kinetix-OS.iso path/to/SHA256SUMS path/to/SBOM.spdx.json" >&2
  exit 2
fi
ISO="$(realpath "$1")"
SUMS="$(realpath "$2")"
SBOM="$(realpath "$3")"
for file in "$ISO" "$SUMS" "$SBOM"; do
  [[ -s "$file" ]] || { echo "Required release artifact is missing or empty: $file" >&2; exit 1; }
done
ISO_NAME="$(basename -- "$ISO")"
if ! grep -Fq "  $ISO_NAME" "$SUMS"; then
  echo "Checksum manifest does not contain the requested ISO: $ISO_NAME" >&2
  exit 1
fi
(
  cd -- "$(dirname -- "$SUMS")"
  sha256sum --check "$(basename -- "$SUMS")"
)
python3 - "$SBOM" <<'PY'
import json
import sys
from pathlib import Path
data = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
required = ("spdxVersion", "dataLicense", "SPDXID", "name", "documentNamespace", "creationInfo", "packages")
missing = [key for key in required if key not in data]
if missing:
    raise SystemExit("SBOM is missing required SPDX fields: " + ", ".join(missing))
if data["spdxVersion"] != "SPDX-2.3" or data["SPDXID"] != "SPDXRef-DOCUMENT":
    raise SystemExit("SBOM does not identify itself as an SPDX 2.3 document.")
if not isinstance(data["packages"], list) or not data["packages"]:
    raise SystemExit("SBOM contains no package inventory.")
for package in data["packages"]:
    for key in ("name", "SPDXID", "versionInfo", "downloadLocation", "licenseConcluded", "licenseDeclared", "copyrightText"):
        if key not in package:
            raise SystemExit(f"SBOM package is missing {key}: {package.get('name', '<unknown>')}")
print(f"Verified SPDX 2.3 metadata for {len(data['packages'])} packages.")
PY
echo "Release artifact verification passed: ISO checksum and SPDX inventory are valid."
