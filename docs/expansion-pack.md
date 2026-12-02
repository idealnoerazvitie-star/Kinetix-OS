# Kinetix OS — Expansion Pack

The Expansion Pack is a collection of additional scripts, bundles, configurations, and documentation that extend the base Kinetix OS distribution without modifying existing files. Everything in this pack is **opt-in** — nothing is enabled automatically.

## What's in the pack

### New app bundles (24 new bundles across 3 YAML files)

| File | Bundles |
| --- | --- |
| `config/app-bundles-extra.yaml` | privacy-anon, vpn, iot-home, 3d-printing, cnc-laser, sdr, music-production, local-ai, kids-education, enterprise-mdm, fonts-i18n, cloud-sync |
| `config/app-bundles-extra-2.yaml` | self-host-media, self-host-files, self-host-dns, database-tools, api-testing, game-development, robotics, re-malware |
| `config/app-bundles-extra-3.yaml` | file-sharing, phone-backup |

Install any bundle with the existing `kinetix-bundle` command: `sudo kinetix-bundle privacy-anon`

### Installer & release engineering

| Path | Purpose |
| --- | --- |
| `config/calamares-settings-kinetix/` | Branded Calamares installer config (settings, branding, per-module configs) |
| `config/workflow-templates/qemu-smoke-test.yml` | QEMU ISO boot smoke test (copy to `.github/workflows/`) |
| `config/workflow-templates/sign-release.yml` | GPG release signing workflow (copy to `.github/workflows/`) |
| `scripts/kinetix-usb-persistent` | Create a persistent-overlay USB stick |
| `scripts/kinetix-rescue-iso` | Build a Kinetix-based rescue ISO |
| `scripts/kinetix-iso-sign` | Detached GPG signature for ISO + SHA256SUMS |
| [docs/calamares-installer.md](calamares-installer.md) | Calamares integration guide |
| [docs/release-signing.md](release-signing.md) | Release signing model |
| [docs/ci-qemu-smoke-test.md](ci-qemu-smoke-test.md) | QEMU CI workflow guide |

### Security hardening

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-security-audit` | Unified read-only audit (Lynis, rkhunter, chkrootkit, debsums, AIDE, UFW/AppArmor/USBGuard status) |
| `scripts/kinetix-usbguard-preset` | USBGuard default-deny with approval on plug |
| `scripts/kinetix-firewall-profiles` | UFW preset switcher (home/office/public/paranoid) |
| `scripts/kinetix-secure-boot-enroll` | MOK generation, enrollment, DKMS signing helper |
| `scripts/kinetix-vault` | gocryptfs encrypted vault create/mount/umount |
| `config/package-lists/kinetix-security.list.chroot` | Hardening packages added to the live image |
| [docs/security-hardening.md](security-hardening.md) | Security hardening overview |
| [docs/security-audit.md](security-audit.md) | Security audit tool guide |

### Hardware & drivers

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-driver-manager` | Detect and install proprietary drivers (Nvidia, Broadcom, Realtek, Mediatek) |
| `scripts/kinetix-firmware-updater` | fwupdmgr GUI for BIOS/SSD firmware updates |
| `scripts/kinetix-boot-repair` | Reinstall GRUB to EFI, rebuild initramfs, fix EFI boot entries |
| `scripts/kinetix-disk-health` | SMART health, SSD wear, HDD bad sectors, temperature alerts |
| `scripts/kinetix-battery-health` | Cycle count, wear %, ThinkPad charge limit toggle |
| `scripts/kinetix-gpu-profiler` | Detect GPU vendor, apply Mesa/Vulkan env vars |
| `scripts/kinetix-zram-tuning` | ZRAM preset selector (low-ram, balanced, high-ram, server) |
| `scripts/kinetix-storage-bench` | fio-based storage benchmark |
| [docs/performance-tuning.md](performance-tuning.md) | Performance tools guide |

### Desktop & UX

| Tool | Purpose |
| --- | --- |
| `artwork/sddm-kinetix/` | SDDM login theme with the alpine-lake wallpaper |
| `artwork/grub-kinetix/` | GRUB boot theme with the alpine-lake background |
| `scripts/kinetix-tiling-toggle` | One-click enable/disable Polonium (KWin tiling) |
| `scripts/kinetix-krunner-plugins` | Application-menu entries for Kinetix commands (KRunner-searchable) |
| `scripts/kinetix-handheld-preset` | Steam-Deck-style optimizations for handhelds (ROG Ally, Legion Go, Steam Deck, Ayaneo) |
| `scripts/kinetix-accessibility-tour` | Interactive onboarding highlighting dock, app menu, pager, Control Centre |
| `scripts/kinetix-window-rules` | Preset-driven KWin window rules wizard |
| `scripts/kinetix-multiboot` | Multi-boot manager (os-prober GUI, GRUB default/timeout) |
| `scripts/kinetix-macro` | Macro recorder / player (ydotool/xdotool) |
| `scripts/kinetix-kiosk` | Locked-down Plasma session for digital signage / library terminals |
| [docs/desktop-polish.md](desktop-polish.md) | Desktop polish overview |

### Localization (region-relevant)

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-prayer-times` | Opt-in Islamic prayer times + Qibla direction (Aladhan API) |
| `scripts/kinetix-hijri-calendar` | Toggle Hijri calendar alongside Gregorian in KDE |
| `scripts/kinetix-ime-setup` | Fcitx5 IME setup wizard (Arabic, Hindi, Chinese, Japanese, Korean, Vietnamese) |

### Backup & disaster recovery

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-offsite-backup` | restic + rclone guided setup to B2/S3 with daily/weekly timer |
| `scripts/kinetix-btrfs-restore` | Dolphin-integrated "Restore previous version" using snapper |
| `scripts/kinetix-app-backup` | Application-aware backup presets (Firefox, Thunderbird, KDE config, Steam saves, OBS) |
| [docs/backup-recovery.md](backup-recovery.md) | Backup and recovery guide |

### Local AI / intelligence

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-ai-installer` | GPU/VRAM probe + Ollama model recommendations |
| `scripts/kinetix-copilot` | Local LLM helpers (explain command, summarize file, ask) |
| `scripts/kinetix-voice-control` | Whisper transcription → Plasma action |
| `scripts/kinetix-live-captions` | Real-time Whisper transcription overlay |
| [docs/local-ai.md](local-ai.md) | Local AI guide |

### Developer experience

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-devbox` | Distrobox/Toolbx preset container creator (Ubuntu, Fedora, Debian, Arch) |
| `scripts/kinetix-docker-rootless` | Configure rootless Docker for the current user |
| `scripts/kinetix-precommit-setup` | Install pre-commit hooks (shellcheck, shfmt, yamllint, ruff) |
| [docs/developer-experience.md](developer-experience.md) | Developer experience guide |

### Networking & remote

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-hotspot-wizard` | Wi-Fi hotspot with QR code for phone pairing |
| `scripts/kinetix-remote-desktop` | Unified enable/disable for KDE Connect, xrdp, WayVNC, Sunshine |
| `scripts/kinetix-mdns-browser` | Discover AirPlay/Chromecast/Samba/SSH/printer services on the LAN |
| `scripts/kinetix-tailscale` | Tailscale mesh VPN quick join/leave/status |
| [docs/networking-remote.md](networking-remote.md) | Networking guide |

### Gaming

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-gaming` | ProtonUp, anti-cheat check, library scan, GameMode, controller pairing, save sync, Mangohud presets |
| `scripts/kinetix-game-library` | Unified Steam/Lutris/Heroic library scanner for a Plasma widget |
| [docs/gaming-additions.md](gaming-additions.md) | Gaming additions guide |

### Migration & family

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-migrate-assistant` | Guided import from Windows/macOS/Linux (bookmarks, mail, documents) |
| `scripts/kinetix-parental` | Per-user content filtering, screen-time limits, app whitelist |

### Self-hosting

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-selfhost` | Deploy personal-cloud stacks (Jellyfin, Nextcloud, AdGuard, etc.) via docker compose + Caddy |

### Phone & file sharing

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-phone-photo-backup` | Syncthing preset for phone photo auto-backup + EXIF/mtime organizer |
| `config/app-bundles-extra-3.yaml` | file-sharing bundle (LocalSend, Warpinator) |

### Telemetry & community (opt-in)

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-usage-metrics` | Opt-in anonymized usage metrics (bundles, hardware bins) |
| `scripts/kinetix-hardware-submit` | Sanitized hardware compatibility report submission |
| `scripts/kinetix-crash-reporter` | gdb backtrace capture on crash, optional upload |
| `scripts/kinetix-bug-report` | Pre-fill GitHub issue with sanitized system info |

### Accessibility (expanded)

| Tool | Purpose |
| --- | --- |
| `scripts/kinetix-accessibility` | OpenDyslexic, high-contrast, colorblind preset, screen-reader check |
| [docs/accessibility-expanded.md](accessibility-expanded.md) | Accessibility expansion guide |

## How to install the Expansion Pack

The Expansion Pack is delivered as this branch (`feature/expansion-pack`). After merge, the new scripts land in `scripts/`, the new bundles in `config/app-bundles-extra*.yaml` (automatically picked up by `kinetix-bundle`), and the docs in `docs/`.

The workflow templates under `config/workflow-templates/` are NOT automatically active. To enable them, copy the relevant file to `.github/workflows/` and set the corresponding repo variable (`KINETIX_QEMU_RUNNER`, `KINETIX_SIGNER`).

The Calamares config under `config/calamares-settings-kinetix/` is not wired into the live image automatically. A chroot hook in `config/hooks/` (to be added in a follow-up) should copy it to `/etc/calamares/` at build time.

## What the Expansion Pack does NOT do

- It does not enable any service automatically. Every tool is opt-in.
- It does not install proprietary drivers without user confirmation.
- It does not submit telemetry without explicit user opt-in.
- It does not modify the base `app-bundles.yaml` or any existing script.
- It does not build or publish ISOs — the QEMU smoke test and signing workflows require self-hosted runners configured by the maintainer.
- It does not auto-apply security policies. `kinetix-firewall-profiles`, `kinetix-usbguard-preset`, `kinetix-secure-boot-enroll` all require explicit user invocation.

## Compatibility

All scripts target KDE Plasma 6 / Debian Trixie (the existing Kinetix target). They use `kdialog` for GUI prompts and `kwriteconfig6`/`kreadconfig6` for KDE configuration. Wayland is preferred; X11 fallbacks are provided where relevant (e.g. `kinetix-macro` uses ydotool on Wayland, xdotool on X11).

## See also

- [docs/extra-bundles.md](extra-bundles.md) — extra app bundles overview
- [docs/roadmap.md](roadmap.md) — base Kinetix roadmap
