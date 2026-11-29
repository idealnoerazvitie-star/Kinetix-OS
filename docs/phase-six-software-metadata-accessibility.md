# Phase VI — Software metadata, accessibility and peripherals

## Software bundle metadata

Kinetix Software Centre now shows each bundle's package source and licence notice. APT download estimates are resolved with `apt-get --print-uris`, using the local Debian package indexes and the selected dependency plan. This is a read-only operation: it does not download or install packages.

Flatpak app IDs are identified as Flathub sources, but their download sizes are reported separately as unknown rather than mixed into the APT estimate. Package licences vary; the interface directs users to Debian copyright files and upstream app metadata instead of claiming one licence for an entire bundle.

Run `kinetix-bundle-metadata BUNDLE` for the same report in a terminal.

## Accessibility

The Control Centre provides a direct entry to KDE accessibility settings. The existing accessibility bundle remains optional and includes Orca, the on-screen keyboard, speech-dispatcher and related assistive tools. Keyboard navigation and clear labels are checked by the Phase VI regression test.

## Printers and scanners

The Control Centre provides a printer setup entry using Debian's system-config-printer and a scanner entry using Simple Scan when installed. CUPS, IPP-over-USB and SANE network discovery packages are included. Device support still depends on the printer/scanner model, firmware and network.

## Safety and limitations

- Metadata generation is read-only and uses the locally configured Debian APT resolver.
- APT estimates can change when package indexes or repository candidates change.
- Flatpak sizes are not included in APT totals.
- No software is installed without the existing explicit confirmation flow.
- No proprietary driver or third-party repository is added automatically.
