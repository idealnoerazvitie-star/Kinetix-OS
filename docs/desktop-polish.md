# Kinetix OS — desktop polish

Visual and UX additions in the Expansion Pack.

## Themes

| Path | Purpose |
| --- | --- |
| `artwork/sddm-kinetix/theme.conf` | SDDM login theme with the alpine-lake wallpaper and blue accent |
| `artwork/sddm-kinetix/metadata.desktop` | SDDM theme metadata |
| `artwork/grub-kinetix/theme.txt` | GRUB boot theme with the alpine-lake background |
| `artwork/grub-kinetix/colors.txt` | Color palette referenced by the GRUB theme |

Install the SDDM theme at `/usr/share/sddm/themes/kinetix/` and the GRUB theme at `/boot/grub/themes/kinetix/`. Enable in `sddm.conf` and `/etc/default/grub` respectively.

## Tools

| Tool | Purpose |
| --- | --- |
| `kinetix-tiling-toggle` | One-click enable/disable Polonium (KWin 6 tiling) |
| `kinetix-krunner-plugins` | Install KRunner plugins that wrap kinetix-* scripts (bundle, snapshot, update, help) |
| `kinetix-handheld-preset` | Steam-Deck-style optimizations for ROG Ally / Legion Go / Ayaneo / Steam Deck |
| `kinetix-accessibility-tour` | Interactive onboarding that highlights dock, app menu, pager, Control Centre |

## Polonium tiling

Polonium is a KWin 6 tiling script (https://store.kde.org/p/1909144). Install it first, then:

```sh
kinetix-tiling-toggle enable
kinetix-tiling-toggle disable
kinetix-tiling-toggle status
```

## KRunner plugins

```sh
kinetix-krunner-plugins install all
kinetix-krunner-plugins install bundle
kinetix-krunner-plugins remove all
```

Triggers: `kinetix bundle <name>`, `kinetix snapshot restore <name>`, `kinetix update`, `kinetix help <topic>`.

## Handheld preset

```sh
kinetix-handheld-preset detect    # prints detected model
kinetix-handheld-preset apply     # apply Steam-Deck-style settings
kinetix-handheld-preset revert    # restore previous settings
```

The preset:
- Sets power button to "lock" (not suspend)
- Disables screen dimming on battery
- Enables on-screen keyboard in tablet mode
- Sets power profile to balanced
- Backs up previous settings to `~/.config/kinetix/handheld-backup`

Detection covers ROG Ally, Legion Go, Steam Deck, Ayaneo, and a generic fallback.

## Accessibility tour

```sh
kinetix-accessibility-tour start
kinetix-accessibility-tour disable
```

The tour uses kdialog popups to highlight: application menu, dock, virtual desktop pager, Kinetix Control Centre, and the Welcome wizard. After completion it sets `~/.config/kinetix/tour-done` so it doesn't auto-launch.

## What's not included

- A Plasma Bigscreen session — install `plasma-bigscreen` separately for TV/living-room use.
- A custom KInfoCenter module — out of scope for now.
- Color-blindness correction shaders — see the `accessibility-expanded` docs for current options.
