# Phase IV — Guided setup and Software Centre

Phase IV adds a first-login guide and a graphical front end for the existing optional software bundles.

## Kinetix Welcome

- Runs from the existing first-login flow when a graphical session and KDialog are available.
- Offers appearance, optional software, Control Centre, system report and security guidance.
- Can be skipped; can be reopened from the application menu or Control Centre.
- Does not enable SSH, change firewall policy, repartition disks or perform privileged actions automatically.
- Headless logins continue without waiting for a graphical wizard.

## Kinetix Software Centre

- Reads the existing \`app-bundles.yaml\` definitions; it does not maintain a second package catalogue.
- Shows bundle descriptions and Debian/Flatpak package counts.
- Runs the existing \`kinetix-bundle --dry-run\` preview before asking for installation confirmation.
- Installs only after explicit confirmation and uses the existing APT/Flatpak installer.
- Flatpak bundles add Flathub only through the existing opt-in bundle installer.
- Package availability and licence details are not guessed; Debian and Flathub metadata remain authoritative.

## Safety and scope

- No automatic software installation on first boot.
- No unattended privileged actions.
- Existing first-login marker and shell alias setup are retained.
- The existing Debian Trixie + KDE Plasma base is unchanged.
- Physical installer and disk-partitioning changes are intentionally out of scope for this phase.

## Validation

Run `bash tests/test-phase-four-onboarding.sh` for source-level regression checks. These checks do not build or boot an ISO; test the wizard in a real graphical session before release.
