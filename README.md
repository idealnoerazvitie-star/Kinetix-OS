# Kinetix OS — multi-edition Debian-based Linux distribution

Kinetix OS is an early Debian-based Linux distribution with three PC editions: LXQt for low-resource 32-bit PCs, Xfce for 32-bit PCs, and KDE Plasma for modern 64-bit computers.

## Download Kinetix OS

Kinetix OS is being prepared in three PC editions. Choose the image that matches your processor and hardware:

| Edition | CPU / architecture | Desktop | Best for |
| --- | --- | --- | --- |
| **Kinetix x32 Lite** | 32-bit x86 (i386) | LXQt | Very low-resource and older PCs |
| **Kinetix x86 Standard** | 32-bit x86 (i386) | Xfce | Older 32-bit PCs needing a fuller desktop |
| **Kinetix x64** | 64-bit x86 (amd64) | KDE Plasma | Modern Intel and AMD PCs and laptops |

**Architecture note:** “x32” is the name of the lightweight edition, not a separate processor architecture. Both x32 Lite and x86 Standard target 32-bit i386 processors; they differ in desktop and included software. The two legacy images use Debian 12 (Bookworm), because Debian 13 (Trixie) no longer provides a regular i386 kernel or installer. Debian 12's 32-bit baseline still excludes some very old processors, so check CPU compatibility before installing.

### How to download

1. Open the [Kinetix OS Releases page](https://github.com/idealnoerazvitie-star/Kinetix-OS/releases).
2. Open the newest release.
3. Download the ISO matching your edition: `Kinetix-OS-x32.iso`, `Kinetix-OS-x86.iso` or `Kinetix-OS-x64.iso`.
4. Download the matching `SHA256SUMS` file and verify the ISO checksum before writing it to USB.
5. Use a USB-writing utility such as [Raspberry Pi Imager](https://www.raspberrypi.com/software/) or balenaEtcher, reboot and select the USB device from your PC's boot menu.

**Release availability:** an edition is downloadable only when its ISO is attached to a GitHub Release. Until its asset appears there, that edition is not yet published; do not use a similarly named file from an unofficial source. Build profiles are available in this repository for maintainers to create the images manually.

### Which edition should I choose?

- Choose **x32 Lite** for a 32-bit Intel/AMD PC where minimizing memory and background services is the priority.
- Choose **x86 Standard** for a 32-bit Intel/AMD PC where you prefer a traditional Xfce desktop.
- Choose **x64** for almost every modern Intel/AMD computer. It is the recommended edition if your CPU supports 64-bit.
- If unsure, check your processor model and whether it supports `x86-64` / `AMD64` before downloading.

No Linux distribution can be guaranteed to work on every PC. Wi-Fi, graphics, audio, UEFI/BIOS and suspend support depend on exact hardware and still need device testing.

## Kinetix OS User Guide

Read the complete **60-chapter Kinetix OS User Guide** directly in your browser:

**[Open the Kinetix OS User Guide](https://idealnoerazvitie-star.github.io/Kinetix-OS/user-guide.html)**

The interactive handbook covers editions and hardware, safe installation, desktop environments, networking, applications, updates, security, backups, troubleshooting, development tools, and experimental ARM/Raspberry Pi status. It includes a searchable table of contents, chapter navigation, reading progress, text-size controls, and a print-friendly layout.

- Free to read, with no account or app installation.
- Opens as a normal website on desktop, tablet, and phone.
- No PDF or document download is required.
- The installed Kinetix desktop also provides an offline **Kinetix User Guide** application from the Applications menu.

## Desktop environments

- **x32 Lite:** LXQt desktop with LightDM, selected to keep the low-memory edition lightweight.
- **x86 Standard:** Xfce desktop with LightDM for a traditional 32-bit desktop.
- **x64:** KDE Plasma desktop and SDDM login manager, with Papirus icons and Breeze styling.
- The x64 edition includes Dolphin, Konsole, KDE Discover, System Settings and KDE Connect; LXQt and Xfce editions use their native file managers and panels
- The reference-inspired Plasma layout, top panel, bottom dock and virtual desktop pager are part of the x64 edition
- The Kinetix wallpaper is included and can be selected in desktop settings
- NetworkManager, Bluetooth, PipeWire audio, printing and firmware packages

The installed desktop uses upstream application icons rather than emoji tiles or generated-looking logos. The HTML page in this repository is an interactive browser mock-up; it does not run Linux applications or access the host computer.

## Kinetix Rice Studio — desktop customization

Kinetix includes **Rice Studio**, an Arch-inspired customization app for KDE Plasma, Xfce and LXQt. It lets users select installed GTK themes, KDE Plasma color schemes, icon packs, cursor themes and fonts, adjust cursor/text sizes, open native desktop appearance tools, and export or safely restore selected desktop/shell dotfile profiles.

- Open **Applications → Kinetix Rice Studio** or **Kinetix Control Centre → Kinetix Rice Studio**.
- Terminal entry point: `kinetix-rice menu`.
- Read the [desktop customization guide](docs/desktop-customization.md) for commands, profile backups and safety details.

Kinetix remains Debian-based: Rice Studio uses installed Debian-compatible tools and does not add pacman or AUR support. It only applies themes and fonts already installed on the computer; it does not run arbitrary theme installer scripts.

## Browser demo and cross-platform use

Open the project website to try the interactive Kinetix desktop mock-up in a browser. The demo lets visitors explore the desktop layout, app menu and sample app windows; it does not run real Linux applications or access the host computer.

The real operating system is designed to be delivered as a bootable Debian Live ISO; check Releases for a published image or build it manually. On Windows, macOS and Linux, the recommended safe way to try it is inside VirtualBox, VMware or UTM (depending on host support). See [the cross-platform installation guide](docs/install-on-windows-macos-linux.md).

The **x64 edition** targets amd64 / x86-64. The x32 Lite and x86 Standard editions target i386 using Debian 12. An ARM64 build path exists for manual experimentation, but ARM64 images are not verified or supported for installation. Windows and Linux x86-64 hosts can run the x64 ISO in a compatible VM. Intel Macs may run it in a supported VM. Apple Silicon users should wait for a validated ARM64 image; see [the ARM64 build status](docs/arm64-build.md). Kinetix is not a native Windows/macOS installer and cannot replace those systems as an ordinary desktop app. Physical installation requires a verified installer, backups and careful disk selection.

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

Kinetix includes local release-verification utilities that can generate an SPDX 2.3 package inventory and verify a SHA-256 manifest and SBOM. These utilities do not imply that an ISO has been built, boot-tested, signed or published. There is currently no automatic ISO build, QEMU test or tagged-release publishing workflow. See [the Phase VII guide](docs/phase-seven-release-readiness.md).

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

**Hardware support warning:** these tools do not by themselves make the current ISO bootable on every Raspberry Pi. Board-specific firmware, bootloader, kernel, device trees, overlays, camera tuning and model-specific testing are still required. The ARM64 image remains experimental until it passes boot tests on actual Raspberry Pi models. The x64 edition is Debian Trixie-based; the two 32-bit PC editions use Debian Bookworm. Kinetix does not add Raspberry Pi OS package repositories.

## Games

The gaming bundle includes Steam, Lutris, RetroArch, DOSBox, ScummVM, OpenTTD, SuperTuxKart, 0 A.D., Warzone 2100, Xonotic and other open-source games. Heroic Games Launcher, Bottles and additional emulators are available through Flathub.

Desktop shortcuts for GTA III, Vice City and San Andreas launch their Steam entries when the user owns and has installed those games. Minecraft is launched through Prism Launcher after installing the Games bundle. Commercial games such as Grand Theft Auto require a legitimate copy and their own game files. The shortcuts do not bundle or bypass game licensing. Kinetix does not distribute copyrighted game data, cracked executables or pirated copies. Compatibility depends on the game, GPU drivers and Proton/Wine version.

## Build a bootable ISO

On Debian, install build tools:

```sh
sudo apt update
sudo apt install live-build debootstrap xorriso squashfs-tools
```

Build the edition you want (the script requests sudo when needed):

```sh
KINETIX_EDITION=x32 ./scripts/build-iso.sh  # 32-bit LXQt Lite, Debian 12
KINETIX_EDITION=x86 ./scripts/build-iso.sh  # 32-bit Xfce Standard, Debian 12
KINETIX_EDITION=x64 ./scripts/build-iso.sh  # 64-bit KDE Plasma, Debian 13
```

The resulting files are written to `dist/Kinetix-OS-x32.iso`, `dist/Kinetix-OS-x86.iso` and `dist/Kinetix-OS-x64.iso`. The build downloads packages from Debian repositories and may take a while. For manual ISO inspection, install xorriso and the optional inspection tools used by `scripts/verify-iso.sh`, then run:

```sh
bash scripts/verify-iso.sh path/to/image.iso
```

GitHub Actions runs source-level regression and configuration checks only. It does not build an ISO, launch QEMU or publish installation images. The ISO build remains a manual local operation.

## Hardware and release status

Kinetix is an early project, not yet a fully qualified replacement for Linux Mint or Zorin OS. The x64 edition targets amd64; x32 and x86 are legacy i386 editions based on Debian 12. ARM64 is experimental and Raspberry Pi hardware is not yet certified. Physical hardware, installer partitioning, Wi-Fi, Bluetooth, audio, graphics acceleration, suspend/resume and game compatibility still require manual testing. SHA-256 checksums detect accidental corruption but are not publisher signatures.

See [distro-inspired features](docs/distro-inspired-features.md), docs/app-bundles.md for bundle details, docs/roadmap.md for planned work and docs/hardware-testing.md for the physical-device test plan.
