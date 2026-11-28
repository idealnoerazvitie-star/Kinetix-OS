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
