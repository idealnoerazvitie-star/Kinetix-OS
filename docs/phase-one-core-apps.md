# Kinetix OS — Phase I core applications

This phase adds five focused entry points while retaining Debian Trixie and KDE Plasma.

## Kinetix Store
- Opens KDE Discover for graphical application discovery.
- Offers a Debian APT package search/install path.
- Package installation is an explicit user action and uses configured Debian repositories.
- Flatpak availability depends on Discover backends and user configuration.

## Kinetix Settings
- Opens KDE System Settings and common display, network, audio, input, appearance, power and account modules.
- It is a launcher/organizer for upstream KDE settings, not a replacement settings daemon.

## Kinetix Update
- Checks APT package availability or launches an interactive full-upgrade.
- Can request a Timeshift snapshot before updating, if Timeshift and a snapshot destination are configured.
- The user reviews APT's proposed changes. Updates are never automatic.

## Kinetix Hardware
- Read-only inventory via inxi, temperature sensors, fwupd device inspection and SMART device listing.
- Does not install firmware or drivers automatically.
- Some sensor and storage information may require extra permissions or hardware support.

## Kinetix Rescue
- Lists, creates and interactively restores Timeshift snapshots.
- Includes manual Live USB recovery guidance.
- Does not automatically repartition disks, repair filesystems or reinstall bootloaders; those operations depend on the machine's exact disk layout.

## Validation and limitations
Run `bash tests/test-phase-one-apps.sh` and `bash tests/test-complete-suite.sh`.
CI runs source-level regression checks only; ISO creation and graphical-session testing are separate manual validation tasks.
Passing source-level CI is not a substitute for physical PC, laptop, GPU, Wi-Fi or Raspberry Pi testing.
