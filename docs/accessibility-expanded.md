# Kinetix OS — accessibility (expanded)

The base `accessibility` bundle installs orca, onboard, kdeaccessibility, espeak-ng, brltty, speech-dispatcher, kmag, kmousetool. The Expansion Pack adds a `kinetix-accessibility` tool that exposes additional presets.

## Tools

| Tool | Purpose |
| --- | --- |
| `kinetix-accessibility opendyslexic on/off` | Toggle OpenDyslexic as the system font |
| `kinetix-accessibility high-contrast on/off` | Switch KDE color scheme to HighContrast |
| `kinetix-accessibility colorblind <preset>` | Mark a color-blindness preset (protanopia, deuteranopia, tritanopia, off) |
| `kinetix-accessibility screen-reader-check` | Verify orca/speech-dispatcher/brltty are running |
| `kinetix-accessibility status` | Show current accessibility state |

## OpenDyslexic

OpenDyslexic is a font designed to reduce reading errors for dyslexic users. It is not in Debian main; install via `fonts-opendyslexic` (if available) or download from https://gum.co/OpenDyslexic and place in `~/.local/share/fonts/`.

## Color-blindness correction

Real color-blindness correction requires a KWin shader effect that remaps the screen output. Kinetix currently writes a preset file at `~/.config/kinetix/colorblind-preset` and documents the manual path. A community KWin effect that reads this preset is a future contribution candidate.

Recommended interim: use the [dalton lens](https://github.com/joergdietrich/dalton-lens) command-line tool with `wl-present` or run a Wayland compositor shader.

## Switch control / head tracking

Kinetix does not bundle switch-control or head-tracking tools. For users with motor disabilities:

- **Switch control**: install `mousetweaks` for dwell-clicking and on-screen keyboard dwell. For hardware switch support, use the upstream Linux input subsystem with a custom `evtest`-based daemon.
- **Head tracking**: install OpenSeeFace (Python) or use the Tobii eye-tracker Linux SDK if your hardware supports it. Both are out of scope for the base distribution.

## Live captions for video calls

Use `kinetix-live-captions` (from the local-AI Expansion Pack) with PipeWire loopback to caption any audio source, including video calls.

## High-contrast Plasma theme

The HighContrast color scheme ships with KDE. `kinetix-accessibility high-contrast on` switches to it. Some KDE applications do not fully respect the high-contrast scheme; report issues upstream.

## Screen-reader-friendly welcome

The `kinetix-accessibility screen-reader-check` verifies that orca, speech-dispatcher, and brltty are running. If orca is not running on first login, visually impaired users may need assistance. A future Kinetix Welcome improvement should auto-launch orca if the user opts in via an accessibility prompt at the SDDM login screen.

## What is not included

- A built-in eye-tracking preset (requires hardware-specific SDK).
- A switch-control daemon (requires hardware switch support).
- A KWin color-blindness shader effect (community contribution welcome).
- Auto-detection of accessibility needs at first login.
