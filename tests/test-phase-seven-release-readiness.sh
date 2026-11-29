#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cat > "$TMP/status" <<'STATUS'
Package: base-files
Status: install ok installed
Version: 13.8+deb13u1
Architecture: amd64

Package: bash
Status: install ok installed
Version: 5.2.37-2
Architecture: amd64

Package: not-installed
Status: deinstall ok config-files
Version: 1.0
Architecture: amd64
STATUS
python3 "$ROOT/scripts/generate-sbom.py" "$TMP/status" "$TMP/SBOM.spdx.json"
python3 "$ROOT/scripts/generate-sbom.py" "$TMP/status" "$TMP/SBOM-second.spdx.json"
cmp -s "$TMP/SBOM.spdx.json" "$TMP/SBOM-second.spdx.json"
python3 - "$TMP/SBOM.spdx.json" <<'PY'
import json, sys
data=json.load(open(sys.argv[1], encoding="utf-8"))
assert data["spdxVersion"] == "SPDX-2.3"
assert len(data["packages"]) == 2
assert [p["name"] for p in data["packages"]] == ["base-files", "bash"]
assert all(p["licenseDeclared"] == "NOASSERTION" for p in data["packages"])
PY
printf 'test ISO payload\n' > "$TMP/Kinetix-OS-amd64.iso"
(cd "$TMP" && sha256sum Kinetix-OS-amd64.iso > SHA256SUMS)
bash "$ROOT/scripts/verify-release-artifacts.sh" "$TMP/Kinetix-OS-amd64.iso" "$TMP/SHA256SUMS" "$TMP/SBOM.spdx.json"
if bash "$ROOT/scripts/verify-release-artifacts.sh" "$TMP/Kinetix-OS-amd64.iso" "$TMP/SHA256SUMS" "$TMP/missing.json" >/dev/null 2>&1; then
  echo "Verifier accepted a missing SBOM." >&2; exit 1
fi
printf corrupted >> "$TMP/Kinetix-OS-amd64.iso"
if bash "$ROOT/scripts/verify-release-artifacts.sh" "$TMP/Kinetix-OS-amd64.iso" "$TMP/SHA256SUMS" "$TMP/SBOM.spdx.json" >/dev/null 2>&1; then
  echo "Verifier accepted an ISO with a mismatched checksum." >&2; exit 1
fi
echo "Kinetix Phase VII release-readiness tests passed."
