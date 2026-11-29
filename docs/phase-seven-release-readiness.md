# Phase VII — Release readiness

## What this phase adds

- A deterministic SPDX 2.3 software inventory generated from the installed-package database inside the built Debian Live filesystem.
- A release-artifact verifier that checks the ISO SHA-256 manifest and validates the SBOM structure.
- CI regression coverage for SBOM generation, deterministic output, checksum validation and missing-file rejection.
- GitHub Release assets gated on a successful ISO build and QEMU boot smoke test.
- Optional detached GPG signing of `SHA256SUMS` using maintainer-provided repository secrets.

## Build outputs

A successful CI build uploads these primary artifacts:

- `Kinetix-OS-amd64.iso` — bootable amd64 Debian Live image.
- `SHA256SUMS` — SHA-256 checksum manifest for the ISO.
- `SBOM.spdx.json` — SPDX 2.3 inventory of packages marked installed in the image's dpkg status database.
- QEMU and ISO inspection logs/screenshots used as build evidence.

The SPDX generator records package names, versions and architecture purls. It deliberately uses `NOASSERTION` for per-package licence conclusions: a package catalogue entry is not sufficient proof of the exact licence of every installed binary. The SBOM is an inventory, not a legal licence opinion or vulnerability scan.

## Reproducibility

The generator sorts package records and derives the SPDX namespace from the normalized inventory. CI sets `SOURCE_DATE_EPOCH` from the checked-out commit timestamp so repeated generation for the same package inventory and source commit is stable. The ISO itself is not yet claimed to be bit-for-bit reproducible.

## Verify downloaded files

On Linux/macOS:

```sh
sha256sum --check SHA256SUMS
```

On Windows PowerShell, run `Get-FileHash .\Kinetix-OS-amd64.iso -Algorithm SHA256` and compare the result with the ISO entry in `SHA256SUMS`.

If `SHA256SUMS.asc` is present, verify it with GPG and the publisher's independently trusted public key:

```sh
gpg --verify SHA256SUMS.asc SHA256SUMS
```

A checksum manifest without a verified signature detects accidental corruption but does not authenticate the publisher.

## Optional release signing

A maintainer may configure repository Actions secrets:

- `RELEASE_GPG_PRIVATE_KEY` — ASCII-armored private signing key.
- `RELEASE_GPG_PASSPHRASE` — passphrase if the private key is protected; leave unset for an unprotected key.

The private key is imported only into the ephemeral release runner's temporary GnuPG home. It is not committed to the repository or included in artifacts. If no key is configured, the release workflow publishes the checksum without a detached signature and emits a notice. Users must not treat an unsigned checksum as a publisher signature.

## Release gate and safety

The release job runs only for version tags matching `v*`, and only after the ISO build, tests, checksum/SBOM verification and QEMU boot smoke test succeed. This phase does not create tags, publish a release, sign with an OpenAI/user-owned key, or claim physical hardware certification.

The supported release target remains amd64. ARM64 and Raspberry Pi remain experimental until UEFI/QEMU and real-device testing are completed. A QEMU boot smoke test does not certify Wi-Fi, Bluetooth, audio, graphics acceleration, suspend/resume, installer partitioning or every PC model.
