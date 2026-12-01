# Kinetix OS — backup and disaster recovery

Backup and recovery tools added by the Expansion Pack.

## Tools

| Tool | Purpose | Requires |
| --- | --- | --- |
| `kinetix-offsite-backup` | restic + rclone guided setup to B2/S3 with daily/weekly timer | restic, rclone |
| `kinetix-btrfs-restore` | Dolphin-integrated "Restore previous version" using snapper snapshots | btrfs-progs, snapper |
| `kinetix-app-backup` | Application-aware backup presets (Firefox, Thunderbird, KDE config, Steam saves, OBS) | tar |
| `kinetix-vault` | gocryptfs encrypted vault create/mount/umount | gocryptfs |
| `kinetix-rescue-iso` | Build a Kinetix-based rescue ISO with recovery tools | live-build, debootstrap, xorriso |

## Off-site backup

```sh
# Initialize an encrypted restic repo on a local path or rclone remote
kinetix-offsite-backup init b2:my-bucket/kinetix

# Back up ~/Documents
kinetix-offsite-backup backup b2:my-bucket/kinetix ~/Documents

# List snapshots
kinetix-offsite-backup list b2:my-bucket/kinetix

# Restore a snapshot
kinetix-offsite-backup restore b2:my-bucket/kinetix <snapshot-id> ~/restore

# Schedule daily backups (writes /etc/systemd/system/kinetix-offsite-backup.timer)
sudo kinetix-offsite-backup schedule b2:my-bucket/kinetix ~/Documents daily
```

The password is read from `/etc/kinetix/restic.password` (owner-only). The timer persists across reboots.

## Btrfs restore

```sh
# List snapshots that contain a file
kinetix-btrfs-restore list ~/Documents/report.txt

# Restore a previous version
kinetix-btrfs-restore restore 123 ~/Documents/report.txt ~/restored/report.txt
```

The `menu` mode opens a kdialog flow:
1. Pick the file to restore.
2. Pick from snapshots that contain it.
3. Pick a destination.

## Application-aware backups

```sh
kinetix-app-backup backup firefox
kinetix-app-backup backup kde-config
kinetix-app-backup restore firefox ~/kinetix-firefox-backup-20251201.tar.gz
```

Presets:
- `firefox` — `~/.mozilla`
- `thunderbird` — `~/.thunderbird` and cache
- `kde-config` — `~/.config`, kactivitymanagerd, dolphin, konsole, krunner, sddm
- `steam-saves` — Steam userdata and config
- `obs-studio` — OBS scenes and config

## Encrypted vault

See [docs/security-hardening.md](security-hardening.md) for `kinetix-vault`.

## Rescue ISO

```sh
sudo kinetix-rescue-iso build ~/kinetix-rescue
```

The rescue ISO is a minimal Kinetix image with `gparted`, `testdisk`, `cryptsetup`, `lvm2`, `mdadm`, `rclone`, `restic`, `lynis`, `rkhunter`, `chkrootkit`, `debsums`, `fsarchiver`, `partclone`. The `rescue` user has passwordless sudo enabled **on the rescue ISO only** (not on installed systems).

## What this is not

- Not a bare-metal restore solution — use Clonezilla or Rescuezilla for that.
- Not a continuous data protection (CDP) system.
- Not a network backup server — use BareOS or UrBackup for that.

The Kinetix Install Readiness tool (`kinetix-install-check`) remains the source of truth for pre-installation inventory.
