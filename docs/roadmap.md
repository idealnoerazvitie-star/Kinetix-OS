# Kinetix OS roadmap

## Product direction

Kinetix OS is a Debian Trixie-based distribution. The primary desktop target is amd64 with KDE Plasma. ARM64 and Raspberry Pi support remain explicit hardware targets and are not advertised as certified until they pass model-specific boot and peripheral tests.

## Implemented

### Desktop
- KDE Plasma, SDDM, Breeze styling and Papirus icons.
- Dolphin, Konsole, KDE Discover, System Settings and KDE Connect.
- Native wallpaper picker and first-login desktop setup.

### Guided setup and Software Centre
- First-login Kinetix Welcome guide with optional desktop personalization, security guidance and Control Centre links.
- Graphical software bundle browser backed by the existing YAML catalogue, dry-run preview and explicit install confirmation.
- Headless login remains non-blocking; no software or privileged settings are applied automatically.

### Installation readiness (Phase V)
- Read-only Kinetix Install Readiness report for architecture, CPU/RAM, firmware boot mode, Secure Boot, PCI graphics/network inventory, NetworkManager and block devices.
- GUI launcher and Control Centre / suite entry point; report export uses owner-only file permissions.
- Explicit safety boundary: no partitioning, formatting, package installation, bootloader or firmware changes.

### Native Kinetix applications and appearance
- Rust-native, read-only system report for OS, kernel, CPU, memory, storage, network and PCI devices.
- Kinetix Appearance presets for dark/light KDE Breeze schemes, blue accent colors and wallpaper selection.
- User-level KDE theme changes back up the previous `kdeglobals` configuration.

### Software and hardware
- Optional software bundles, including Raspberry Pi/embedded GPIO, I2C, SPI, camera and Video4Linux tools.
- Read-only hardware report with device-tree, GPIO, I2C, SPI, camera, network, audio and graphics inventory.
- Kinetix Control Centre for updates, package repair, hostname, timezone, SSH, network, Bluetooth, audio, display, diagnostics and software bundles.
- First-login welcome prompt with opt-in setup; SSH remains disabled unless the user enables it.
- Kinetix Imager launcher integrates the upstream Raspberry Pi Imager if installed, otherwise links to the official cross-platform download.

### Release readiness (Phase VII)
- Reproducible SPDX 2.3 inventory generated from the built image's installed dpkg package database.
- SHA-256 manifest verification and release-artifact consistency checks.
- Restore a controlled release process only after manual ISO, installer and hardware validation is complete.
- Optional detached GPG signature for the checksum manifest when a maintainer-provided signing key is configured; no private key is stored in the repository.

## Remaining Raspberry Pi parity milestones

- Device-specific Raspberry Pi 4/5 ARM64 images with correct firmware, bootloader, kernel, device trees and overlays.
- Real hardware boot tests, GPIO/I2C/SPI/camera tests, Wi-Fi, Bluetooth, audio, hardware video decode and graphics acceleration.
- Camera tuning files and model-specific overlays.
- Optional serial console, one-wire, USB gadget mode and boot-order configuration where supported.
- Headless provisioning and image customisation manifest for Kinetix images.
- Decide separately whether legacy 32-bit ARM support is feasible.
- Investigate Raspberry Pi Connect alternatives without compromising security or Debian package provenance.

## Remaining desktop milestones

- Guided account creation for installed images and a safer installer/first-boot handoff.
- Physical installer qualification and model-specific hardware testing remain manual; preflight is informational only.
- Backup/restore integration review and accessibility refinement beyond the current launchers.
- Model-specific printer/scanner testing and UEFI/QEMU ARM64 validation for Apple Silicon virtual machines.

## Validation

GitHub Actions runs source-level regression tests, validates Debian package availability and dependencies, checks shell syntax and mirrored scripts, and validates live-build configuration. It deliberately does not build ISO images or run QEMU.

Static CI does not certify ISO boot, real hardware, installer partitioning, Wi-Fi, graphics acceleration, camera operation or long-term stability. See hardware-testing.md before physical installation.
