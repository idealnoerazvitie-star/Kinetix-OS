# Kinetix OS desktop customization

Kinetix Rice Studio brings an Arch-style desktop customization workflow to Kinetix OS while keeping the distribution Debian-based. It does not install Arch packages, run pacman, or use the AUR.

## Open Rice Studio

- Applications menu: **Kinetix Rice Studio**
- Control Centre: **Kinetix Control Centre → Kinetix Rice Studio**
- Terminal: `kinetix-rice menu`

## What you can customize

- **GTK themes:** choose from themes already installed for the current user or system.
- **KDE Plasma color schemes:** on Plasma, choose an installed `.colors` scheme and apply it with Plasma's native color-scheme tool.
- **Icons:** select installed icon packs such as Papirus or Breeze.
- **Cursors:** choose an installed cursor theme and a size from 16 to 128 pixels.
- **Fonts:** choose an installed Fontconfig family and a readable size.
- **Wallpaper and native settings:** open the desktop environment's own appearance tools.
- **Dotfile profiles:** export and restore selected GTK, KDE, Xfce, LXQt, terminal, shell and prompt configuration files.

The application works with KDE Plasma, Xfce and LXQt. Some settings are toolkit- or desktop-specific: for example, LXQt may open its native appearance panel for Qt/widget settings, while GTK settings are written directly for GTK 3 and GTK 4 applications.

## Terminal commands

```bash
kinetix-rice status
kinetix-rice list themes
kinetix-rice list schemes
kinetix-rice list icons
kinetix-rice list cursors
kinetix-rice list fonts

kinetix-rice apply theme THEME_NAME
kinetix-rice apply icons ICON_THEME_NAME
kinetix-rice apply cursor CURSOR_THEME_NAME --size 48
kinetix-rice apply font "FONT FAMILY" --size 11

kinetix-rice backup
kinetix-rice restore ~/.local/share/kinetix/backups/rice-profile-YYYYMMDD-HHMMSS.tar.gz
```

Use names exactly as shown by the corresponding `list` command. A theme, icon pack, cursor or font must already be installed; Rice Studio does not download arbitrary third-party theme archives or execute theme installer scripts.

## Profiles and safety

Backups are stored under `~/.local/share/kinetix/backups/` by default. The archive contains selected desktop and shell configuration files, not personal documents or a full-system image. Restoring a profile first creates a safety backup, rejects absolute paths, parent-directory traversal, symlinks, special files and unexpected archive locations, and only restores the configuration paths supported by Rice Studio.

Keep a separate backup of important data. Theme packs from third parties can contain scripts or other executable content; install them only from sources you trust. Prefer distribution packages where possible.

## Debian, not Arch

The feature is inspired by the customization culture and documentation of Arch Linux: choosing themes, icons, cursor sets, fonts, maintaining dotfiles and tailoring the desktop. Kinetix remains Debian-based and uses installed Debian-compatible desktop tools and packages. There is no pacman/AUR compatibility layer.
