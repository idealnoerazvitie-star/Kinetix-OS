# Kinetix OS — accessibility (expanded)

Extended assistive presets beyond the base `accessibility` bundle (which already includes orca, onboard, brltty, kmag, kmousetool, espeak-ng, speech-dispatcher).

## Tools

| Tool | Purpose | Requires |
| --- | --- | --- |
| `kinetix-accessibility-plus` | OpenDyslexic toggle, high-contrast theme, color-blindness guidance, eye-tracking/switch-control info | curl/wget, unzip (for dyslexic font) |
| `kinetix-live-captions` | Real-time Whisper transcription overlay | whisper, PipeWire — see [docs/local-ai.md](local-ai.md) |
| `kinetix-accessibility-tour` | Interactive onboarding tour of the Kinetix desktop | kdialog — see [docs/desktop-polish.md](desktop-polish.md) |

## OpenDyslexic font

```sh
kinetix-accessibility-plus dyslexic-font on
kinetix-accessibility-plus dyslexic-font off
```

Downloads OpenDyslexic from the upstream GitHub release, installs it under `~/.local/share/fonts/opendyslexic/`, refreshes the font cache, and sets it as the default KDE sans font. Restoring to Noto Sans reverses the change.

## High-contrast theme

```sh
kinetix-accessibility-plus high-contrast on
kinetix-accessibility-plus high-contrast off
```

Switches the Plasma look-and-feel to Breeze Dark and sets the color scheme to HighContrast. Off restores Breeze.

## Color-blindness

KWin does not ship a built-in color-blindness shader. The `colorblind` subcommand prints guidance for the three most common types (deuteranopia, protanopia, tritanopia), pointing to:

- `daltonlens` (Python package) — `pip install --user daltonlens`
- KWin community shader plugins

## Eye tracking

```sh
kinetix-accessibility-plus eye-tracking-info
```

Prints guidance for three open-source eye-tracking paths:

1. **OpenSeeFace** (webcam-based, fully open source) — `pip install --user openseeface`
2. **Tobii eye trackers** — closed-source SDK from https://developer.tobii.com
3. **Linux Eye Tracking project** — https://github.com/alexanderbartartha/linux-eye-tracking

Kinetix does not bundle closed-source eye-tracking drivers.

## Switch control / head tracking

```sh
kinetix-accessibility-plus switch-control-info
```

Covers:

1. **Switch control** via `mousetrap` (head tracking via webcam) or KDE Mouse Keys
2. **Head tracking** via `facetracknoir` or `linuxtrack`
3. **On-screen keyboard with switch scanning** via `onboard` (already in the base accessibility bundle)

## Live captions for video calls

See [docs/local-ai.md](local-ai.md). `kinetix-live-captions` captures 5-second audio chunks and transcribes them locally via Whisper. Useful for deaf/hard-of-hearing users on video calls.

## What is not included

- A built-in KWin color-blindness shader — community contribution needed.
- ABRT-style screen reader auto-launch — `orca` is in the base bundle but auto-launch on login must be configured manually in KDE System Settings → Accessibility → Screen Reader.
- A unified accessibility onboarding wizard — the Kinetix Welcome wizard links to this doc; a future phase could add a guided tour.
