# Phase VII — Release artifact tooling (manual use only)

Kinetix contains local tools for producing and checking release metadata. They are utilities, not an automated release pipeline.

## Available tools

- `scripts/generate-sbom.py` creates an SPDX 2.3 inventory from a Debian `dpkg` status database.
- `scripts/verify-release-artifacts.sh` checks an ISO checksum manifest and validates the SBOM structure.
- `tests/test-phase-seven-release-readiness.sh` tests deterministic SBOM output, checksum verification and rejection of missing or corrupted files.

The SPDX generator records package names, versions and architecture purls. It deliberately uses `NOASSERTION` for per-package licence conclusions: a package catalogue entry is not sufficient proof of the exact licence of every installed binary. The SBOM is an inventory, not a legal licence opinion or vulnerability scan.

## Manual verification

After a maintainer has built an ISO and generated the checksum and SBOM files, verify them with:

```sh
bash scripts/verify-release-artifacts.sh Kinetix-OS-amd64.iso SHA256SUMS SBOM.spdx.json
```

On Linux/macOS, verify a checksum manifest with `sha256sum --check SHA256SUMS`. On Windows PowerShell, use `Get-FileHash .\\Kinetix-OS-amd64.iso -Algorithm SHA256` and compare the result with the ISO entry in `SHA256SUMS`.

A checksum manifest without a verified publisher signature detects accidental corruption but does not authenticate the publisher. The repository does not currently sign or publish releases automatically.

## Explicit scope

There is no GitHub Actions workflow that builds an ISO, runs QEMU, uploads ISO artifacts or publishes tagged releases. This is intentional. CI is limited to source, configuration, dependency-metadata and regression checks. ISO creation, boot testing, installer verification and hardware qualification remain separate manual tasks.

The supported target remains amd64. ARM64 and Raspberry Pi remain experimental until UEFI and real-device testing are completed. Static CI does not prove that an ISO boots or certify Wi-Fi, Bluetooth, audio, graphics acceleration, suspend/resume, installer partitioning or every PC model.
