# Kinetix OS — gaming additions

Gaming-focused tools added by the Expansion Pack. These extend the base `gaming` bundle, which already includes Steam, Lutris, RetroArch, DOSBox, ScummVM, OpenTTD, SuperTuxKart, 0 A.D., Warzone 2100, Xonotic, GameMode and Mangohud.

## Tools

| Tool | Purpose | Requires |
| --- | --- | --- |
| `kinetix-gaming` | Multi-feature wrapper: ProtonUp, anti-cheat check, library scan, GameMode, controller pairing, save sync, Mangohud presets | optional deps per subcommand |
| `kinetix-game-library` | Scans Steam/Lutris/Heroic libraries and writes a unified JSON for a Plasma widget | jq (optional) |

## ProtonUp-Qt

```sh
kinetix-gaming protonup
```

Launches ProtonUp-Qt (or the CLI `protonup` fallback) so you can install GE-Proton / Proton-TKG builds without leaving the desktop.

## Anti-cheat compatibility

```sh
kinetix-gaming anticheat "Helldivers 2"
```

Looks up the game in `config/areweanticheatyet.json` (a vendored copy of the areweanticheatyet.com catalog). Returns the game's anti-cheat status (Supported / Running / Denied / Broken). The catalog should be refreshed periodically by re-downloading from upstream.

## Library scanner

```sh
kinetix-gaming scan-libraries
kinetix-game-library scan
kinetix-game-library list
```

Scans `~/.steam/steam/steamapps/common`, `~/.local/share/Steam/steamapps/common`, `~/.config/lutris/games`, and the Flatpak Heroic games DB. Writes `~/.cache/kinetix/game-library.json` for a Plasma widget to consume.

## GameMode auto-toggle

```sh
kinetix-gaming gamemode-on
kinetix-gaming gamemode-off
```

For automatic per-window toggling, create a KWin window rule that runs `gamemoded --request` on windows matching a game executable.

## Controller pairing wizard

```sh
kinetix-gaming pair-controller
```

Prints guidance for `dualsensectl` (DualSense), `bluetoothctl` (generic BT controllers), and checks whether `xpadneo` is loaded for Xbox controllers.

## Save cloud sync

```sh
kinetix-gaming save-sync "The Witcher 3"
```

Maps common game save locations (Witcher 3, Skyrim, Fallout 4, or generic Steam userdata) and syncs them to an rclone remote named `kinetix-saves:`. Configure the remote first with `rclone config`.

## Mangohud preset profiles

```sh
kinetix-gaming mangohud-profile list
kinetix-gaming mangohud-profile apply balanced
```

Profiles:
- `balanced` — CPU/GPU/RAM/VRAM/FPS/frame timing
- `performance` — FPS, frame timing, GPU name, GPU stats, CPU stats, RAM
- `minimal` — FPS only
- `debug` — full

Writes `~/.config/MangoHud.conf`.

## What is not included

- A built-in Plasma games widget — install from the KDE Store or build one that reads `~/.cache/kinetix/game-library.json`.
- Auto-pulling of the areweanticheatyet catalog — refresh manually.
- A game save rollback UI — use rclone's `--backup-dir` from the command line.
- Heroic/Bottles CLI installers — use the existing Flatpaks.
