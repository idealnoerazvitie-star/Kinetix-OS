# Kinetix OS — Debian KDE desktop distribution

Kinetix OS is an early Debian Trixie-based Linux distribution for amd64 computers. It uses KDE Plasma, Papirus application icons, Breeze styling and real Linux applications.

## Desktop

- KDE Plasma desktop and SDDM login manager
- Papirus icon theme with Breeze widgets and window styling
- Dolphin, Konsole, KDE Discover, System Settings and KDE Connect
- Reference-inspired Plasma layout: top system/menu panel, bottom application dock, desktop shortcuts and virtual desktop pager
- Original blue Kinetix alpine-lake wallpaper enabled by default
- Native Change Wallpaper launcher for selecting and applying desktop images
- NetworkManager, Bluetooth, PipeWire audio, printing and firmware packages

The desktop uses upstream application icons rather than emoji tiles or generated-looking logos. The HTML page in this repository is a simple project landing page, not a simulated desktop.

## Browser demo and cross-platform use

Open the project website to try the interactive Kinetix desktop mock-up in a browser. The demo lets visitors explore the desktop layout, app menu and sample app windows; it does not run real Linux applications or access the host computer.

The real operating system is distributed as a bootable Debian Live ISO. On Windows, macOS and Linux, the recommended safe way to try it is inside VirtualBox, VMware or UTM (depending on host support). See [the cross-platform installation guide](docs/install-on-windows-macos-linux.md).

The primary release target is **amd64 / x86-64**. An experimental ARM64 ISO build workflow now exists, but its artifact is not yet boot-verified or supported for installation. Windows and Linux x86-64 hosts can run the amd64 ISO in a compatible VM. Intel Macs may run it in a supported VM. Apple Silicon users should wait for the ARM64 image to pass UEFI/QEMU validation before relying on it; see [the ARM64 build status](docs/arm64-build.md). Kinetix is not a native Windows/macOS installer and cannot replace those systems as an ordinary desktop app. Physical installation is only for compatible PCs and requires a verified installer, backups and careful disk selection.

## Kinetix Desktop Suite

Open **Kinetix Control Centre → All Kinetix tools** or run `kinetix-suite menu`.
The suite integrates KDE Discover, firmware inspection, Timeshift recovery,
personal-file backups, GameMode, KDE System Monitor, desktop appearance,
interactive APT updates, UFW firewall controls, terminal/developer tools,
network diagnostics, optional rclone cloud setup, optional local Ollama AI,
and existing Raspberry Pi utilities. Read [the complete suite guide](docs/complete-suite.md)
before using restore, firewall, cloud-sync or hardware-specific functions.
The suite uses Debian packages and native KDE tools; cloud and local-AI services
require separate user configuration.

## Kinetix Welcome and Software Centre (Phase IV)

On first graphical login, Kinetix Welcome offers optional desktop personalization, software selection, Control Centre access, a system report and security guidance. You can skip it and reopen it later from the application menu.

**Kinetix Software Centre** presents the existing software bundles, shows a package preview, and asks before installing anything. Debian packages use configured APT repositories; Flathub is used only for bundles that explicitly include Flatpak apps. Nothing is installed automatically during first login. See [the Phase IV guide](docs/phase-four-onboarding-software-centre.md).

## Installation readiness (Phase V)

Kinetix Install Readiness provides a read-only pre-installation inventory of architecture, CPU, memory, boot mode, Secure Boot status, graphics/network devices and storage. Open it from the application menu or Control Centre, or run `kinetix-install-check --report ~/kinetix-install-readiness.txt`. It does not partition disks, install software, change firmware settings or launch the installer. The existing Debian Live installer remains responsible for installation; always test the live session and back up data first. See [the Phase V guide](docs/phase-five-install-readiness.md).

## Software metadata, accessibility and peripherals (Phase VI)

Kinetix Software Centre displays package sources, licence notices and a read-only APT download estimate generated from local Debian package indexes. Flatpak sizes are identified separately and are not mixed into the APT estimate. The Control Centre includes accessibility, printer and scanner shortcuts; CUPS, Simple Scan and SANE network scanning support are included in the image. See [the Phase VI guide](docs/phase-six-software-metadata-accessibility.md).

## Release readiness (Phase VII)

The release workflow builds the amd64 ISO, performs a QEMU boot smoke test, generates an SPDX 2.3 inventory of installed Debian packages, writes a SHA-256 manifest and verifies the manifest and SBOM before the build artifact is uploaded. Tagged releases are gated on a successful build-and-boot job. If repository secrets `RELEASE_GPG_PRIVATE_KEY` and (when needed) `RELEASE_GPG_PASSPHRASE` are configured, the workflow also creates a detached GPG signature for `SHA256SUMS`. Without a signing key, the release is explicitly unsigned; checksums alone are not publisher signatures. See [the Phase VII guide](docs/phase-seven-release-readiness.md).

## Kinetix Core Applications (Phase I)

The core application centre adds **Kinetix Store**, **Settings**, **Update**, **Hardware** and **Rescue**. Open them from Kinetix Control Centre or run `kinetix-center menu`. Store uses KDE Discover and Debian APT repositories; Settings opens KDE configuration modules; Update runs explicit APT operations; Hardware provides read-only device diagnostics; Rescue provides Timeshift snapshot controls and recovery guidance. See [the Phase I guide](docs/phase-one-core-apps.md).

## Software bundles

Optional bundles cover productivity, internet, creative work, multimedia, development, electronics/maker projects, science and education, security learning, gaming, accessibility and system maintenance.

List bundles:

```sh
kinetix-bundle --list
```

Preview a bundle:

```sh
kinetix-bundle --dry-run gaming
```

Install a bundle:

```sh
sudo kinetix-bundle gaming
```

The installer supports Debian packages and Flatpak applications. Flathub is added only when a user explicitly installs a bundle that contains Flatpak apps.

## Raspberry Pi and embedded hardware

Kinetix includes an optional Debian-based Raspberry Pi development bundle for GPIO Zero, libgpiod, I2C, SPI, camera and Video4Linux tooling:

```sh
sudo kinetix-bundle raspberry-pi
sudo kinetix-hardware-report
```

Open **Kinetix Control Centre** from the application menu for system updates, package repair, hostname/time-zone settings, SSH, network, Bluetooth, audio, display and hardware diagnostics. The first-login welcome wizard can open Control Centre for initial setup. SSH is never enabled automatically.

On supported Raspberry Pi hardware, **Kinetix Control Centre → Enable Raspberry Pi hardware interfaces** (or `kinetix-pi-config`) can configure I2C, SPI, UART, 1-Wire, camera auto-detection and onboard audio. It backs up the boot configuration before editing and requires a reboot.

**Kinetix Imager** launches the upstream Raspberry Pi Imager if installed, or opens its official download page. Raspberry Pi Imager is available for Windows, macOS and Linux and can write/verify media and preconfigure supported OS images. See the [official Imager documentation](https://www.raspberrypi.com/documentation/computers/imager.html).

**Hardware support warning:** these tools do not by themselves make the current ISO bootable on every Raspberry Pi. Board-specific firmware, bootloader, kernel, device trees, overlays, camera tuning and model-specific testing are still required. The ARM64 image remains experimental until it passes boot tests on actual Raspberry Pi models. Kinetix remains Debian Trixie-based and does not add Raspberry Pi OS package repositories.

## Games

The gaming bundle includes Steam, Lutris, RetroArch, DOSBox, ScummVM, OpenTTD, SuperTuxKart, 0 A.D., Warzone 2100, Xonotic and other open-source games. Heroic Games Launcher, Bottles and additional emulators are available through Flathub.

Desktop shortcuts for GTA III, Vice City and San Andreas launch their Steam entries when the user owns and has installed those games. Minecraft is launched through Prism Launcher after installing the Games bundle. Commercial games such as Grand Theft Auto require a legitimate copy and their own game files. The shortcuts do not bundle or bypass game licensing. Kinetix does not distribute copyrighted game data, cracked executables or pirated copies. Compatibility depends on the game, GPU drivers and Proton/Wine version.

## Build a bootable ISO

On Debian, install build tools:

```sh
sudo apt update
sudo apt install live-build debootstrap xorriso squashfs-tools
```

Then run:

```sh
sudo ./scripts/build-iso.sh
```

The build downloads packages from Debian repositories and may take a while. To test an ISO locally, install qemu-system-x86, qemu-utils, xorriso, socat, procps, python3-pil and tesseract-ocr, then run:

```sh
bash scripts/verify-iso.sh path/to/image.iso
```

GitHub Actions validates package availability, dependencies, shell scripts and Debian Live configuration, then builds the ISO and attempts a BIOS-mode QEMU boot test. Workflow artifacts are retained for 14 days.

## Hardware and release status

Kinetix is an early project, not yet a fully qualified replacement for Linux Mint or Zorin OS. The primary release target is amd64; ARM64 is experimental and Raspberry Pi hardware is not yet certified. Physical hardware, installer partitioning, Wi-Fi, Bluetooth, audio, graphics acceleration, suspend/resume and game compatibility still require manual testing. SHA-256 checksums detect accidental corruption but are not publisher signatures.

See [distro-inspired features](docs/distro-inspired-features.md), docs/app-bundles.md for bundle details, docs/roadmap.md for planned work and docs/hardware-testing.md for the physical-device test plan.
