# Kinetix OS roadmap

## Product direction

Kinetix OS is a Debian Trixie-based distribution. The primary desktop target is amd64 with KDE Plasma; ARM64 and Raspberry Pi support are developed as explicit hardware targets and are not advertised as certified until they pass model-specific boot and peripheral tests.

## Implemented

### Desktop and appearance
- KDE Plasma, SDDM, Breeze widgets and window styling.
- Papirus icon theme for recognizable application icons.
- GTK defaults aligned with Breeze and Papirus.
- Native Change Wallpaper launcher that opens a KDE file picker and applies the selected image through Plasma.
- KDE Discover, Dolphin, Konsole, System Settings and KDE Connect.

### Software installation
- kinetix-bundle --list lists optional software groups.
- kinetix-bundle --dry-run <bundle> previews installation.
- sudo kinetix-bundle <bundle> installs Debian packages and/or Flatpak applications.
- Flathub is configured only when a user explicitly installs a bundle containing Flatpak apps.
- Optional Raspberry Pi & embedded bundle adds Debian GPIO, I2C, SPI, libcamera and Video4Linux user-space tooling.

### Hardware diagnostics
- hardware-report.sh inventories system, network, audio, graphics and firmware devices.
- The report now checks device-tree identity and the presence of GPIO, I2C, SPI, camera and Video4Linux device nodes.
- Diagnostics are read-only and explicitly distinguish missing tools from unsupported hardware.

### Application and game categories
Productivity, internet, creative work, multimedia, developer tools, maker/electronics, Raspberry Pi/embedded development, science/education, security learning, gaming, accessibility and system maintenance. The gaming profile includes Steam, Lutris, RetroArch, DOSBox, ScummVM and open-source games, with Heroic, Bottles and emulators available from Flathub. Commercial games such as GTA require a valid user-owned copy and are not bundled.

## Remaining milestones

### First-boot setup
- Guided locale, keyboard, timezone and hardware setup.
- Optional desktop profile selection.
- Clear update and driver guidance.

### Raspberry Pi parity
- Add a model-aware Raspberry Pi first-boot configuration interface.
- Integrate a supported imaging/customisation workflow for hostname, user, locale, Wi-Fi and SSH.
- Evaluate Raspberry Pi-specific boot firmware, device trees, overlays, camera tuning and hardware acceleration without replacing Debian's package base.
- Add Raspberry Pi 4/5 model-specific ARM64 boot tests and camera/GPIO/I2C/SPI hardware tests.
- Decide separately whether legacy 32-bit ARM support is feasible.

### Graphical software experience
- Add a graphical Kinetix bundle selector that calls the validated installer.
- Show package source, license, size and maintainer information.
- Preserve KDE Discover as the normal APT/Flatpak software center.

### Multi-architecture and virtual machines
- Experimental ARM64 ISO build workflow on a native ARM64 runner.
- Add UEFI/QEMU ARM64 boot validation before calling the image usable on Apple Silicon VMs.
- Add device-specific Raspberry Pi images only with model-specific firmware, device trees and boot tests.
- Produce preinstalled VirtualBox/VMware/UTM disk images only after the installer and first-boot flow are validated.

### Release quality
- Test on physical Intel, AMD, NVIDIA and Raspberry Pi hardware.
- Verify installer partitioning, Wi-Fi, Bluetooth, audio, suspend/resume and GPU acceleration.
- Add signed release checksums and release notes.
- Document supported hardware and known game compatibility.

## Automated validation

GitHub Actions verify Debian package availability and dependency resolution, validate Debian Live configuration, check shell syntax and regression tests, build the hybrid ISO and attempt a BIOS-mode QEMU boot smoke test.

QEMU testing does not certify real hardware, installer partitioning, Wi-Fi, graphics acceleration, game compatibility or long-term operation. The SHA-256 checksum detects accidental corruption but is not a cryptographic publisher signature. See hardware-testing.md before installing on a physical computer.
