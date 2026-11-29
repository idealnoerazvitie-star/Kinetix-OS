# Kinetix OS — Phase II applications

Phase II adds gaming, creative applications, device connectivity, local AI and file synchronization. Debian Trixie and KDE Plasma remain the system base.

## Kinetix Gaming
- Launches Steam or Lutris when installed; otherwise opens KDE Discover.
- Runs GameMode diagnostics and explains the Steam launch option `gamemoderun %command%`.
- Provides USB/Bluetooth diagnostics.
- Steam and Lutris are not installed automatically. Kinetix does not add third-party repositories or enable non-free components. Proton is configured inside Steam.

## Kinetix Studio
- Adds Kdenlive, Audacity, OBS Studio, Krita and FFmpeg to the Debian live package set.
- Provides launchers for Kdenlive, Audacity, OBS, Krita, GIMP, Inkscape, Blender and VLC.
- Optional programs open through KDE Discover if not installed.

## Kinetix Connect
- Uses KDE Connect for local-network pairing and file transfer.
- Pairing and file sending require explicit user action.
- File sending validates the selected file and device ID; the device must already be paired and reachable.
- Pair only on trusted networks and review permissions on both devices.

## Kinetix AI
- Integrates with a separately installed Ollama service.
- Lists models, starts the local service, downloads a user-selected model and launches local chat.
- Model downloads are explicit and may consume several gigabytes.
- Prompts are handled by the local Ollama service; model downloads require internet.
- Ollama is not installed automatically and no cloud AI provider is configured.

## Kinetix Sync
- Uses rclone with user-configured remotes.
- Supports provider setup, remote listing, copy, one-way verification and synchronization.
- Copy does not delete unrelated destination files.
- Sync always runs a dry-run and asks for a second confirmation before the real operation because destination-only files can be deleted.
- No background sync, scheduled jobs or cloud credentials are created automatically.

## Validation
Run `bash tests/test-phase-two-media.sh`, `bash tests/test-complete-suite.sh` and `bash tests/test-phase-one-apps.sh`.
CI runs source-level regression checks only. It does not build or boot the Debian Live ISO and does not certify physical hardware or Raspberry Pi compatibility.
