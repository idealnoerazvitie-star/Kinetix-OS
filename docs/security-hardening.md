# Kinetix OS — security hardening

This document describes the security hardening tools added by the Expansion Pack. All tools are **installed but not enabled automatically**. The user opts in via the Control Centre or `kinetix-*` scripts.

## Tools

| Tool | Purpose | Enable command |
| --- | --- | --- |
| `kinetix-security-audit` | Unified read-only audit (Lynis + rkhunter + chkrootkit + debsums + AIDE + UFW/AppArmor/USBGuard status) | `kinetix-security-audit --gui` |
| `kinetix-firewall-profiles` | UFW preset switcher (home / office / public / paranoid / off) | `kinetix-firewall-profiles menu` |
| `kinetix-usbguard-preset` | USBGuard default-deny with kdialog approval on plug | `kinetix-usbguard-preset enable` |
| `kinetix-secure-boot-enroll` | MOK generation, enrollment and DKMS signing helper | `kinetix-secure-boot-enroll status` |
| `kinetix-vault` | gocryptfs encrypted vault create/mount/umount | `kinetix-vault menu` |

## Packages added to the live image

See `config/package-lists/kinetix-security.list.chroot`. The list installs:

- **Auditing**: `lynis`, `rkhunter`, `chkrootkit`, `debsums`, `aide`
- **AppArmor**: `apparmor`, `apparmor-profiles`, `apparmor-profiles-extra`, `apparmor-utils`
- **USB control**: `usbguard`, `usbguard-applet-qt`
- **Sandbox**: `firejail`, `firejail-profiles`
- **Brute-force**: `fail2ban`
- **Secure Boot**: `mokutil`, `shim-signed`
- **Audit**: `auditd`, `audispd-plugins`
- **Vault**: `gocryptfs`

## Scheduled audits

```sh
sudo kinetix-security-audit --schedule daily
sudo kinetix-security-audit --schedule weekly
sudo kinetix-security-audit --schedule off
```

Reports are written to `/var/log/kinetix/security-audit.log`.

## Threat model

These tools reduce risk from common attack surfaces (USB drop, brute-force SSH, malicious packages, lateral movement) but they do **not** provide:

- Verified boot beyond what Secure Boot already gives you
- Persistent AppArmor policy generation for new packages (run `aa-logprof` periodically)
- Protection against physical access (use LUKS-on-install for full-disk encryption)
- Network IDS — pair with `suricata` if you need that

## What is deliberately NOT done

- SSH is never enabled automatically.
- UFW is not auto-enabled — the user must pick a profile.
- AppArmor policy is not customized per Kinetix tool (only upstream Debian profiles are loaded).
- AIDE database is not initialized — the user runs `sudo aideinit` after first boot.

See also: [docs/security-audit.md](security-audit.md), [docs/release-signing.md](release-signing.md).
