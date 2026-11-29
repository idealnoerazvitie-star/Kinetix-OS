#!/usr/bin/env python3
"""Create a deterministic SPDX 2.3 inventory from a Debian dpkg status file."""
import datetime as dt
import hashlib
import json
import os
import re
import sys
from pathlib import Path
from urllib.parse import quote

def parse_status(path: Path):
    text = path.read_text(encoding="utf-8", errors="replace")
    paragraphs = re.split(r"\n\s*\n", text)
    packages = []
    for paragraph in paragraphs:
        fields = {}
        current = None
        for line in paragraph.splitlines():
            if line.startswith((" ", "\t")) and current:
                fields[current] += "\n" + line[1:]
            elif ": " in line:
                key, value = line.split(": ", 1)
                fields[key] = value
                current = key
        if fields.get("Status") != "install ok installed":
            continue
        name = fields.get("Package", "").strip()
        version = fields.get("Version", "").strip()
        arch = fields.get("Architecture", "").strip()
        if not name or not version:
            continue
        packages.append({"name": name, "version": version, "architecture": arch or "unknown"})
    unique = {(p["name"], p["version"], p["architecture"]): p for p in packages}
    return sorted(unique.values(), key=lambda p: (p["name"], p["architecture"], p["version"]))

def main():
    if len(sys.argv) != 3:
        raise SystemExit("Usage: generate-sbom.py /path/to/dpkg/status output.spdx.json")
    status_path, output_path = map(Path, sys.argv[1:])
    if not status_path.is_file():
        raise SystemExit(f"dpkg status file not found: {status_path}")
    packages = parse_status(status_path)
    if not packages:
        raise SystemExit("No installed packages found in dpkg status file; refusing to write an empty SBOM.")
    canonical = json.dumps(packages, sort_keys=True, separators=(",", ":")).encode()
    namespace_hash = hashlib.sha256(canonical).hexdigest()
    epoch = int(os.environ.get("SOURCE_DATE_EPOCH", "0"))
    created = dt.datetime.fromtimestamp(epoch, dt.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    spdx_packages = []
    for index, package in enumerate(packages, start=1):
        spdx_packages.append({
            "name": package["name"],
            "SPDXID": f"SPDXRef-Package-{index}",
            "versionInfo": package["version"],
            "downloadLocation": "NOASSERTION",
            "filesAnalyzed": False,
            "licenseConcluded": "NOASSERTION",
            "licenseDeclared": "NOASSERTION",
            "copyrightText": "NOASSERTION",
            "externalRefs": [{
                "referenceCategory": "PACKAGE-MANAGER",
                "referenceType": "purl",
                "referenceLocator": f"pkg:deb/debian/{package['name']}@{quote(package['version'], safe='')}?arch={quote(package['architecture'], safe='')}"
            }]
        })
    document = {
        "spdxVersion": "SPDX-2.3",
        "dataLicense": "CC0-1.0",
        "SPDXID": "SPDXRef-DOCUMENT",
        "name": "Kinetix OS installed package inventory",
        "documentNamespace": f"https://github.com/idealnoerazvitie-star/Kinetix-OS/spdx/{namespace_hash}",
        "creationInfo": {
            "creators": ["Tool: Kinetix OS SBOM generator"],
            "created": created,
            "licenseListVersion": "3.25"
        },
        "packages": spdx_packages
    }
    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_text(json.dumps(document, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(f"Wrote SPDX 2.3 inventory: {len(spdx_packages)} installed packages -> {output_path}")

if __name__ == "__main__":
    main()
