# Kinetix OS — Phase III: native desktop and appearance

Phase III introduces a small Rust-native system utility and Kinetix-branded desktop personalization while retaining Debian Trixie and KDE Plasma.

## Kinetix Native
- Compiled from Rust with the standard library only; no Cargo registry access or third-party crates are needed.
- \`kinetix-native report\` prints read-only OS, kernel, CPU, memory, storage, network and PCI device information.
- \`kinetix-native theme status\` shows the active KDE color scheme and accent configuration.
- \`kinetix-native theme apply dark|light\` backs up the user's kdeglobals file, updates the color scheme/accent and requests the matching Plasma Breeze color scheme.
- The binary is compiled inside the live-build chroot by \`config/hooks/live/0100-compile-kinetix-native.hook.chroot\`; the source remains in \`/usr/src/kinetix\`.

## Kinetix Appearance
- Provides Kinetix Dark and Kinetix Light presets with blue accents.
- Opens the existing wallpaper picker instead of duplicating wallpaper management.
- Adds an application launcher and Control Centre route.

## Kinetix System
- Opens a read-only system report in Konsole, or prints it to stdout in a terminal session.
- Does not install drivers, change hardware settings, or run privileged commands.

## Safety and scope
- Theme changes affect the current user's KDE configuration only; the previous kdeglobals file is backed up.
- No kernel, systemd, GRUB, SDDM authentication or KDE Plasma core code is replaced.
- The live-build hook fails the ISO build if the Rust compiler or source file is missing, so an ISO cannot silently ship without the native binary.
- Static CI checks validate source-level behavior only; real GPU, display, keyboard, Wi-Fi and Raspberry Pi hardware still require physical testing.
