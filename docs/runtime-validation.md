# Kinetix OS runtime and package-management policy

The amd64 image is built from Debian Trixie using Debian Live. The live image
keeps APT package indexes and enables Debian security and updates repositories.
APT repository signature verification is explicitly enabled. This makes the
installed package manager and KDE Discover usable immediately after network
connection, while retaining Debian's signed repository checks.

The image build validates the package list for duplicate or malformed Debian
package names. The actual live-build stage remains the authoritative check
that every requested package exists for the selected Debian suite and
architecture: a missing package must fail the image build rather than be
silently omitted.

## Validation levels

- Static tests validate scripts, package-list structure, metadata and desktop
  entry wiring.
- The ISO build validates package availability and image creation.
- QEMU smoke testing validates that the image boots to a recognizable login
  console.
- Physical hardware testing is still required for graphics acceleration,
  Wi-Fi, Bluetooth, audio, suspend/resume, printers, scanners and firmware.
- Installer testing must be performed against a disposable virtual disk before
  recommending installation to a physical computer.

Passing static CI is not a claim that an ISO boots or that hardware is universally compatible.
