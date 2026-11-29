# Kinetix OS runtime and package-management policy

The amd64 image is built from Debian Trixie using Debian Live. The live image
keeps APT package indexes and enables Debian security and updates repositories.
APT repository signature verification is explicitly enabled. This makes the
installed package manager and KDE Discover usable immediately after network
connection, while retaining Debian's signed repository checks.

The source checks validate the package list for duplicate or malformed Debian package names. A separate dependency-resolution check uses Debian APT metadata. Neither check creates an image; a manual live-build run remains necessary to validate the complete image.

## Validation levels

- Static CI validates source files, package metadata, shell scripts and regression tests.
- A dependency-resolution job checks package availability against Debian Trixie APT metadata.
- No automated ISO build or QEMU boot test is performed.
- Physical hardware testing is still required for graphics acceleration,
  Wi-Fi, Bluetooth, audio, suspend/resume, printers, scanners and firmware.
- Installer testing must be performed against a disposable virtual disk before
  recommending installation to a physical computer.

Passing static CI is not a claim that an ISO boots or that hardware is universally compatible.
