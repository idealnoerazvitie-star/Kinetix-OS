# Kinetix OS software bundles

Kinetix is based on Debian Trixie and uses KDE Plasma. Optional software is grouped into bundles so users install only what they need.

## Install a bundle

```sh
kinetix-bundle --list
kinetix-bundle --dry-run raspberry-pi
sudo kinetix-bundle productivity
sudo kinetix-bundle creative
sudo kinetix-bundle gaming
sudo kinetix-bundle raspberry-pi
```

## Raspberry Pi and embedded boards

The optional `raspberry-pi` bundle provides Debian-packaged user-space GPIO, I2C, SPI, camera and Video4Linux development tools. It does not install Raspberry Pi OS repositories or replace Debian's package base.

Run `sudo kinetix-hardware-report` for a read-only report of board identity, device-tree compatibility, GPIO/I2C/SPI device nodes, camera and video devices, networking, audio, graphics and firmware. Missing utilities are reported as missing, not interpreted as proof that hardware is unsupported.

**Important:** board-specific boot firmware, kernel support, device trees, overlays, camera tuning files and permissions must match the exact model and peripherals. Kinetix ARM64 remains experimental until each board has passed boot and peripheral tests. This bundle alone does not certify Raspberry Pi 4 or 5 support.

## Kinetix Control Centre

Open **Kinetix Control Centre** from the application menu. It provides:
- Debian system updates and package repair.
- Hostname and time-zone configuration.
- SSH server enable/disable with an authentication prompt.
- Network, Bluetooth, audio and display settings.
- Hardware diagnostics, optional software bundles and Raspberry Pi Imager access.

Administrative operations use a narrowly scoped root helper through PolicyKit. SSH is opt-in and is not enabled by default.

## First-boot wizard

On the first desktop login, Kinetix offers to open Control Centre. Users can configure hostname, time zone, network and SSH then, or dismiss the prompt and open Control Centre later. The wizard does not silently enable remote access or overwrite existing user preferences.

## Kinetix Imager

The Kinetix Imager launcher opens the upstream Raspberry Pi Imager when it is installed. Otherwise, it opens the official download page. Raspberry Pi Imager is a separate upstream application available for Windows, macOS and Linux; it can write and verify boot media and preconfigure hostname, locale, credentials, Wi-Fi and SSH for compatible images. Kinetix does not reimplement disk flashing or bypass the Imager's destructive-write confirmation.

Official download and documentation: https://www.raspberrypi.com/software/ and https://www.raspberrypi.com/documentation/computers/imager.html

## Software categories

Productivity, internet, creative work, multimedia, developer tools, maker/electronics, Raspberry Pi/embedded development, science/education, security learning, gaming, accessibility and system maintenance.

## PC games and commercial titles

The gaming bundle installs launchers, emulators and open-source games. Commercial games such as GTA require a valid user-owned copy and are not bundled. Compatibility depends on game version, GPU driver and Proton/Wine version.

## Source, licence and download metadata

Kinetix Software Centre shows whether a bundle uses Debian Trixie APT, Flathub, or both. The APT download estimate is produced with `apt-get --print-uris` using the local package indexes and resolver-selected dependencies; it does not download or install packages. Flatpak downloads are counted separately and are not included in the APT total. Licences vary by package: inspect `/usr/share/doc/<package>/copyright` and upstream app metadata rather than assuming a single licence for a bundle.

Run `kinetix-bundle-metadata productivity` to view the same information in a terminal.

## Accessibility and printers/scanners

Kinetix Control Centre links to KDE accessibility settings, printer administration and Simple Scan. The image includes CUPS, system-config-printer, Simple Scan, SANE utilities, SANE AirScan and IPP-over-USB support. Actual device compatibility depends on the model and network.

## Limitations

Bundles are optional. Package availability is checked against Debian Trixie in CI; Flatpak IDs are resolved at install time. Automated tests cannot guarantee every app, game or hardware peripheral works on every machine.
