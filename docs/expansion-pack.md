# Kinetix OS — Expansion Pack

This document is the index for everything added by the Expansion Pack. The Expansion Pack is a feature branch that adds tools, bundles, themes, and CI to Kinetix OS without removing or changing existing functionality.

## What's in the Expansion Pack

### 1. Installer & release engineering

| Path | Purpose |
| --- | --- |
| `config/calamares-settings-kinetix/settings.conf` | Calamares pipeline sequence |
| `config/calamares-settings-kinetix/branding/kinetix/branding.desc` | Kinetix branding (alpine-lake, blue accent) |
| `config/calamares-settings-kinetix/modules.conf` | Per-module overrides (Btrfs, LUKS, SDDM, GRUB) |
| `scripts/kinetix-usb-persistent` | Persistent-overlay USB creator |
| `scripts/kinetix-rescue-iso` | Kinetix-based rescue ISO builder |
| `scripts/kinetix-iso-sign` | Detached GPG signature for ISO + SHA256SUMS |
| `config/workflow-templates/qemu-smoke-test.yml` | QEMU boot smoke test (copy to `.github/workflows/`) |
| `config/workflow-templates/sign-release.yml` | Release signing workflow (copy to `.github/workflows/`) |
| [docs/calamares-installer.md](calamares-installer.md) | Calamares integration guide |
| [docs/release-signing.md](release-signing.md) | GPG signing model |
| [docs/ci-qemu-smoke-test.md](ci-qemu-smoke-test.md) | QEMU CI guide |

### 2. Security hardening

| Path | Purpose |
| --- | --- |
| `scripts/kinetix-security-audit` | Unified read-only audit (Lynis, rkhunter, chkrootkit, debsums, AIDE) |
| `scripts/kinetix-firewall-profiles` | UFW preset switcher (home/office/public/paranoid) |
| `scripts/kinetix-usbguard-preset` | USBGuard default-deny with kdialog approval |
| `scripts/kinetix-secure-boot-enroll` | MOK generation, enrollment, DKMS signing helper |
| `scripts/kinetix-vault` | gocryptfs encrypted vault create/mount/umount |
| `config/package-lists/kinetix-security.list.chroot` | Security package list for the live image |
| [docs/security-hardening.md](security-hardening.md) | Security hardening overview |
| [docs/security-audit.md](security-audit.md) | kinetix-security-audit usage |

### 3. App bundles (12 new)

| Path | Purpose |
| --- | --- |
| `config/app-bundles-extra.yaml` | 12 new bundles: privacy-anon, vpn, iot-home, 3d-printing, cnc-laser, sdr, music-production, local-ai, kids-education, enterprise-mdm, fonts-i18n, cloud-sync |
| [docs/extra-bundles.md](extra-bundles.md) | Bundle overview and custom-bundle guide |

### 4. Desktop polish

| Path | Purpose |
| --- | --- |
| `artwork/sddm-kinetix/theme.conf` | Kinetix SDDM login theme |
| `artwork/sddm-kinetix/metadata.desktop` | SDDM theme metadata |
| `artwork/grub-kinetix/theme.txt` | Kinetix GRUB boot theme |
| `artwork/grub-kinetix/colors.txt` | GRUB theme color palette |
| `scripts/kinetix-tiling-toggle` | Polonium (KWin tiling) one-click toggle |
| `scripts/kinetix-krunner-plugins` | KRunner plugins wrapping kinetix-* scripts |
| `scripts/kinetix-handheld-preset` | Steam-Deck-style optimizations for ROG Ally / Legion Go / Ayaneo |
| `scripts/kinetix-accessibility-tour` | Interactive onboarding tour |
| [docs/desktop-polish.md](desktop-polish.md) | Desktop polish overview |

### 5. Gaming additions

| Path | Purpose |
| --- | --- |
| `scripts/kinetix-gaming` | ProtonUp, anti-cheat check, library scan, GameMode, controller pairing, save sync, Mangohud presets |
| `scripts/kinetix-game-library` | Unified Steam/Lutris/Heroic library scanner |
| [docs/gaming-additions.md](gaming-additions.md) | Gaming additions overview |

### 6. Local AI

| Path | Purpose |
| --- | --- |
| `scripts/kinetix-ai-installer` | GPU/VRAM probe + Ollama model recommendations |
| `scripts/kinetix-copilot` | Local LLM helpers (explain, summarize, ask) |
| `scripts/kinetix-voice-control` | Whisper transcription → Plasma action |
| `scripts/kinetix-live-captions` | Real-time Whisper transcription overlay |
| [docs/local-ai.md](local-ai.md) | Local AI overview |

### 7. Developer experience

| Path | Purpose |
| --- | --- |
| `scripts/kinetix-devbox` | Distrobox/Toolbx preset container creator |
| `scripts/kinetix-docker-rootless` | Rootless Docker configurator |
| `scripts/kinetix-precommit-setup` | pre-commit hooks (shellcheck, shfmt, yamllint, ruff) |
| [docs/developer-experience.md](developer-experience.md) | Developer experience overview |

### 8. Backup & disaster recovery

| Path | Purpose |
| --- | --- |
| `scripts/kinetix-offsite-backup` | restic + rclone guided setup with scheduled timer |
| `scripts/kinetix-btrfs-restore` | Dolphin-integrated "Restore previous version" via snapper |
| `scripts/kinetix-app-backup` | Application-aware backup presets (Firefox, Thunderbird, KDE config, Steam, OBS) |
| [docs/backup-recovery.md](backup-recovery.md) | Backup & recovery overview |

### 9. Performance & tuning

| Path | Purpose |
| --- | --- |
| `scripts/kinetix-gpu-profiler` | GPU detect + Mesa/Vulkan env var presets |
| `scripts/kinetix-zram-tuning` | ZRAM preset selector (low-ram, balanced, high-ram, server) |
| `scripts/kinetix-storage-bench` | fio-based storage benchmark |
| [docs/performance-tuning.md](performance-tuning.md) | Performance & tuning overview |

### 10. Networking & remote access

| Path | Purpose |
| --- | --- |
| `scripts/kinetix-remote-desktop` | Unified wizard for KDE Connect, xrdp, Wayvnc, Sunshine |
| `scripts/kinetix-hotspot` | Wi-Fi hotspot with QR code for phone pairing |
| `scripts/kinetix-mdns-browser` | Discover AirPlay/Chromecast/Samba/SSH/printers on LAN |
| [docs/networking-remote-access.md](networking-remote-access.md) | Networking & remote access overview |

### 11. Telemetry & community feedback

| Path | Purpose |
| --- | --- |
| `scripts/kinetix-telemetry` | Opt-in anonymous usage metrics (OFF by default) |
| `scripts/kinetix-hardware-submit` | Sanitized hardware compatibility report |
| `scripts/kinetix-bug-report` | Pre-filled GitHub issue template |
| [docs/telemetry-and-feedback.md](telemetry-and-feedback.md) | Telemetry & feedback overview |

### 12. Localization

| Path | Purpose |
| --- | --- |
| `scripts/kinetix-locale-setup` | Guided IME (Fcitx5/IBus) and language pack installer |
| `scripts/kinetix-calendar-switcher` | Gregorian/Hijri calendar toggle + opt-in prayer-times widget |
| [docs/localization.md](localization.md) | Localization overview |

### 13. Accessibility (expanded)

| Path | Purpose |
| --- | --- |
| `scripts/kinetix-accessibility-plus` | OpenDyslexic, high-contrast, color-blindness, eye-tracking/switch-control info |
| [docs/accessibility-expanded.md](accessibility-expanded.md) | Accessibility (expanded) overview |

### 14. Software centre upgrades (design doc)

| Path | Purpose |
| --- | --- |
| [docs/software-centre-upgrades.md](software-centre-upgrades.md) | Planned software centre features (unified search, custom bundles, license filter, etc.) |

## Counts

- **Scripts added**: 26 new `kinetix-*` tools
- **App bundles added**: 12 new bundles in `config/app-bundles-extra.yaml`
- **Docs added**: 14 new `docs/*.md` files
- **Themes added**: SDDM theme (2 files) + GRUB theme (2 files)
- **Calamares config**: 3 files under `config/calamares-settings-kinetix/`
- **CI workflows**: 2 templates under `config/workflow-templates/`
- **Package lists**: 1 new file under `config/package-lists/`

## Compatibility

The Expansion Pack is **additive** — it does not modify any existing file. All new scripts follow the project's existing conventions:

- `#!/usr/bin/env bash` with `set -Eeuo pipefail`
- kdialog for GUI flows (matching `kinetix-install-check`, `kinetix-power-profile`)
- Read-only by default; explicit user confirmation before system changes
- No auto-enabled services; user opts in

## What the Expansion Pack does NOT do

- It does not build an ISO automatically. The QEMU smoke-test workflow is a template that requires a self-hosted KVM runner.
- It does not sign releases automatically. The sign-release workflow requires a self-hosted signer runner with the GPG key imported.
- It does not enable telemetry by default. `kinetix-telemetry` is opt-in.
- It does not install closed-source drivers (Nvidia, Tobii). It only configures what's already installed.
- It does not auto-pull Ollama models. The user runs `kinetix-ai-installer probe` and `pull` explicitly.
- It does not modify the existing `app-bundles.yaml` — new bundles live in `app-bundles-extra.yaml`.

## How to review this PR

1. Skim this file (`docs/expansion-pack.md`) for the overall shape.
2. Pick a category (e.g. security hardening) and read its overview doc.
3. Spot-check 2-3 scripts for style consistency with the existing `scripts/kinetix-*` files.
4. Check `config/app-bundles-extra.yaml` for bundle schema consistency with `config/app-bundles.yaml`.
5. If you want to test, clone the branch and run any script with `--help` to see its usage.

## Merging strategy

This PR is large. Suggested merge approach:

1. Merge the docs and config files first (low risk, no runtime impact).
2. Merge the scripts in a second commit (they're not wired into the live image until `config/package-lists/` or a hook references them).
3. Merge the CI workflow templates last (they require self-hosted runners to be useful).
4. Wire the new scripts into the live image via a `config/hooks/normal/` hook that copies them to `/usr/local/bin/` and makes them executable.

Alternatively, split this PR into per-category PRs (one for security, one for AI, etc.) if review bandwidth is limited.
