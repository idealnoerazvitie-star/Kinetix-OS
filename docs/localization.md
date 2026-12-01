# Kinetix OS — localization

Localization and internationalization tools added by the Expansion Pack.

## Tools

| Tool | Purpose | Requires |
| --- | --- | --- |
| `kinetix-locale-setup` | Guided IME (Fcitx5 / IBus) and language pack installer | apt |
| `kinetix-calendar-switcher` | Toggle Gregorian / Hijri calendar; install opt-in prayer-times widget | Plasma 6 |

## Language packs

```sh
kinetix-locale-setup list
kinetix-locale-setup install ar
kinetix-locale-setup set-ime fcitx5
kinetix-locale-setup menu
```

Supported languages: Arabic, Chinese, Japanese, Korean, Hindi, Russian, Persian, Hebrew, Urdu, Thai, Vietnamese.

For each language the script installs the matching Noto font family, the appropriate IME (Fcitx5 for CJK/Arabic/Persian/Urdu, IBus for Hindi/Hebrew/Thai/Vietnamese), and `locales-all`.

The menu mode walks the user through: pick language → install packs → pick IME → set IME → log out and back in.

## Calendar

```sh
kinetix-calendar-switcher status
kinetix-calendar-switcher set gregorian
kinetix-calendar-switcher set hijri
kinetix-calendar-switcher set both
```

Toggles the KDE Plasma digital clock's alternate calendar system. Useful for users in regions that use the Hijri calendar (e.g. Saudi Arabia, UAE, Iran).

## Prayer-times widget (opt-in)

```sh
kinetix-calendar-switcher install-prayer-widget
kinetix-calendar-switcher remove-prayer-widget
```

A small Plasma applet that computes daily prayer times from the user's latitude/longitude. **Off by default** — this is a community contribution for users who want it. Configure your location in the widget settings after adding it to the desktop.

## RTL / BiDi

The `kinetix-locale-setup install ar` (and `fa`, `he`, `ur`) presets configure the locale with proper RTL text direction. KDE Plasma handles RTL layout automatically once the locale is set.

## What is not included

- A locale-aware spell-check dictionary installer. Use `apt install hunspell-<lang>` directly.
- A keyboard layout switcher — use KDE System Settings → Input Devices → Keyboard → Layouts.
- A translation contribution workflow — see `CONTRIBUTING-i18n.md` (future work).
