# Kinetix OS Complete Desktop Suite

This feature set keeps Kinetix on Debian Trixie + KDE Plasma and uses native
Debian/KDE tools. It does not add RPM/DNF, pacman/AUR, or third-party system
repositories.

## Launching tools

Open **Kinetix Control Centre** or run `kinetix-suite menu`.

- **Software Store:** opens KDE Discover. APT and Flatpak remain the supported
  package sources; users approve every installation.
- **Driver Center:** opens the read-only hardware report and firmware update
  inspection. Firmware updates remain a separate, explicit action.
- **Recovery:** integrates Timeshift snapshots. Configure a destination disk
  and schedule before relying on it. Restoring a snapshot can replace system
  files and may make the system unbootable.
- **Backup:** copies the current user's home files to a destination directory
  selected by the user. Keep an additional off-device copy. This is not a full
  system image.
- **Gaming Mode:** launches Steam, tests GameMode and documents the per-game
  `gamemoderun %command%` launch option. Game compatibility is hardware and
  title dependent.
- **System Monitor:** opens KDE System Monitor or a terminal fallback.
- **Appearance:** opens KDE's native look-and-feel settings.
- **Update Manager:** opens an explicit APT update/upgrade terminal; it never
  installs updates silently.
- **Security Center:** reports UFW status and offers opt-in enable/disable.
  Enabling the firewall can interrupt incoming services such as SSH.
- **Terminal / Developer:** opens Konsole and reports available Git, Python,
  Rust and Cargo tools.
- **Welcome:** provides a repeatable first-run checklist.
- **Cloud:** optional rclone setup. Kinetix does not configure a provider or
  start a transfer automatically. Copy is available after explicit path entry;
  sync first runs a dry-run and requires a second confirmation because it can
  delete files at the destination.
- **Local AI:** optional Ollama integration if the user separately installs
  it and downloads a model. No cloud AI API, key or model download is bundled.
- **Network:** NetworkManager connections, device status, routes, DNS and Wi-Fi
  discovery.
- **Raspberry Pi:** reuses the existing board diagnostics, boot-interface
  configuration and Imager launcher. This does not certify any board model.

## Hardware and safety notes

Power profiles depend on firmware and device support. Driver Center reports
what the firmware service can see; it does not promise proprietary GPU driver
availability. Timeshift and etckeeper have different roles: Timeshift snapshots
system files, while etckeeper records selected changes under `/etc`. Neither
replaces a tested off-device backup.

The cloud and AI entries are optional integrations, not hosted services.
Raspberry Pi support remains experimental until actual board-specific boot and
peripheral testing is completed.

## Package set

The image adds Debian packages for etckeeper, apt-listchanges, power profiles,
GameMode, KDE System Monitor, UFW, rclone, sensor/drive diagnostics and a Rust
and Python development baseline. These are standard Debian packages.
