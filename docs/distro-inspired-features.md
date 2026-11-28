# Features inspired by other Linux distributions

Kinetix remains Debian Trixie + KDE Plasma. It borrows useful workflows without
mixing Debian with RPM/DNF, pacman/AUR or third-party package repositories.

## Power profiles
Open Kinetix Control Centre → Power profiles, or run `kinetix-suite power`.
Profiles are supplied by power-profiles-daemon and depend on device firmware.

## Configuration history
Kinetix installs etckeeper to record supported changes under /etc. Run
`kinetix-suite history` to inspect status, history and diffs. This is not a
full-system rollback or backup.

## Snapshots and backups
Timeshift is available for explicitly configured system snapshots. Kinetix's
backup tool separately copies personal files to a user-selected directory.
Neither is a substitute for an off-device backup.

## Window tiling and package management
KWin's built-in window placement remains the supported tiling workflow.
APT and KDE Discover remain the supported package-management interfaces.
Kinetix stays based on Debian Trixie and KDE Plasma. The project borrows useful
workflows without mixing Debian with RPM or Arch package managers.

## Power profiles (Pop!_OS / laptop-focused distributions)

Open **Kinetix Control Centre → Power profiles** or run:

```sh
kinetix-power-profile status
kinetix-power-profile power-saver
kinetix-power-profile balanced
kinetix-power-profile performance
```

The available profiles are reported by `power-profiles-daemon` and depend on
firmware and hardware. A desktop or virtual machine may expose only Balanced.
Performance mode is not guaranteed to be available and may increase heat,
fan noise and battery use.

## System configuration history (NixOS-inspired reproducibility / etckeeper)

Kinetix installs `etckeeper`, which tracks supported changes under `/etc`
in a local Git repository and integrates with package-manager operations.
This makes it easier to inspect what changed after installing or updating
packages. Open **Kinetix Control Centre → System configuration history** or run:

```sh
kinetix-config-history status
kinetix-config-history history
kinetix-config-history diff
```

This is not an immutable OS, atomic update system, or complete backup. It does
not roll back kernels, applications, user files or all system state. Keep
separate backups and do not manually add secrets to the repository.

## Backups (Linux Mint / MX Linux)

Timeshift is already included in the base image and can be opened from the
application menu. Configure a destination disk and schedule explicitly; Kinetix
does not create snapshots automatically or claim that every filesystem is
supported. Timeshift snapshots are not a substitute for an off-device backup.

## Window tiling (Pop!_OS workflow)

KDE KWin already provides manual tiling and keyboard-driven window placement.
Use **System Settings → Window Management → KWin Scripts / Tile Editor** where
available in the installed Plasma version. Kinetix does not install a third-party
tiling daemon that could conflict with Plasma's window manager.

## Package and update model (Debian)

APT and KDE Discover remain the supported package-management interfaces.
Kinetix does not add pacman, DNF, RPM repositories, or Arch AUR helpers to Debian.
