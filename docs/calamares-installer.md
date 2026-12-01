# Kinetix OS — Calamares installer integration

Kinetix OS ships a Calamares configuration under `config/calamares-settings-kinetix/`. This document explains how it is wired into the live image and what it changes.

## Files

| Path | Purpose |
| --- | --- |
| `settings.conf` | Calamares pipeline sequence (show/exec/show) |
| `branding/kinetix/branding.desc` | Product name, slogan, sidebar colors, slideshow |
| `modules.conf` | Per-module overrides (welcome, partition, users, bootloader, packages, displaymanager) |

## Defaults

- Filesystem: Btrfs (with optional LUKS-on-LVM and dual-boot EFI-safe presets)
- Swap: suspend-to-disk sized
- Bootloader: GRUB, both BIOS and UEFI fallback
- Display manager: SDDM, autologin disabled post-install
- Hostname: set via the users module
- Default user groups: cdrom dip plugdev sudo users netdev lpadmin scanner
- Live-only packages (live-boot, live-boot-initramfs-tools, calamares-settings-debian) are removed after install

## OEM mode

For OEM pre-install scenarios, run: `sudo calamares -d -c /etc/calamares/oem`

OEM mode creates a temporary oem user; the end-user creates their own account on first boot.

## What Calamares does NOT do

- It does not install Nvidia drivers automatically — see kinetix-gpu-profiler.
- It does not enroll a MOK — see kinetix-secure-boot-enroll.
- It does not configure rclone/cloud backups — see kinetix-offsite-backup.

## Testing without a real install

Use the QEMU smoke test workflow (.github/workflows/qemu-smoke-test.yml) to verify the installer boots and reaches SDDM.
