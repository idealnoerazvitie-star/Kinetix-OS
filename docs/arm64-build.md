# Experimental ARM64 build

Kinetix's primary supported image remains Debian amd64. This repository now contains an **experimental ARM64 build path** for testing on ARM64 Linux hosts and ARM virtual machines.

## Build

There is currently no automated ARM64 build workflow. To experiment manually, use a Debian ARM64 build host, install the tools listed in the main build guide, and run `KINETIX_EDITION=arm64 ./scripts/build-iso.sh` (the script requests sudo when needed).

Any manually produced ARM64 image is experimental, not a supported release. It has not been verified on Raspberry Pi hardware, Apple Silicon, UEFI ARM virtual machines or other ARM devices.

## Kernel selection

`scripts/build-iso.sh` selects the Debian Live architecture and matching kernel flavour from the edition. Use `KINETIX_EDITION=arm64` for this experimental target; the normal x64 build remains the default.

## Support policy

- amd64: primary target; build and validate manually before use.
- arm64: experimental build only until boot tests and device-specific testing are added.
- Apple Silicon: do not rely on an ARM64 image until it has passed UEFI and device-specific testing. The amd64 ISO requires x86 emulation and is not native.
- Raspberry Pi: no device-specific boot image, firmware, device tree, or bootloader configuration is promised by this generic ARM64 ISO.
