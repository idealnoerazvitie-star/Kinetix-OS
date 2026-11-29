# Experimental ARM64 build

Kinetix's primary supported image remains Debian amd64. This repository now contains an **experimental ARM64 build path** for testing on ARM64 Linux hosts and ARM virtual machines.

## Build

There is currently no automated ARM64 build workflow. To experiment manually, use a Debian ARM64 build host, install the tools listed in the main build guide, and run `KINETIX_ARCH=arm64 sudo ./scripts/build-iso.sh`.

Any manually produced ARM64 image is experimental, not a supported release. It has not been verified on Raspberry Pi hardware, Apple Silicon, UEFI ARM virtual machines or other ARM devices.

## Kernel selection

`auto/config` selects the Debian Live architecture and matching kernel flavour from `KINETIX_ARCH`. The normal amd64 build remains the default when the variable is unset.

## Support policy

- amd64: primary target; build and validate manually before use.
- arm64: experimental build only until boot tests and device-specific testing are added.
- Apple Silicon: do not rely on an ARM64 image until it has passed UEFI and device-specific testing. The amd64 ISO requires x86 emulation and is not native.
- Raspberry Pi: no device-specific boot image, firmware, device tree, or bootloader configuration is promised by this generic ARM64 ISO.
