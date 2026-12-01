# Kinetix Security Audit

`kinetix-security-audit` runs every available local security scanner in read-only mode and produces a single unified report.

## Running

```sh
# One-shot to stdout
kinetix-security-audit

# Save a report
kinetix-security-audit --report ~/kinetix-security-audit.txt

# Open in a kdialog window
kinetix-security-audit --gui

# Schedule daily reports (writes to /var/log/kinetix/security-audit.log)
sudo kinetix-security-audit --schedule daily
```

## What it runs

| Scanner | Mode | Requires |
| --- | --- | --- |
| Lynis | `lynis audit system --quiet` | sudo |
| rkhunter | `rkhunter --check --sk --report-warnings-only` | sudo |
| chkrootkit | `chkrootkit` | sudo |
| debsums | `debsums -s` (lists modified package files) | none |
| AIDE | `aide --check` (requires initialized DB) | sudo, `sudo aideinit` first |
| UFW | `ufw status verbose` | sudo |
| AppArmor | `aa-status` | sudo |
| USBGuard | `usbguard list-devices` | sudo |
| SSH logs | `journalctl -u ssh -g 'Failed password'` | sudo |

Scanners that are not installed are listed as `(not installed)` in the report. They do not block the audit.

## Scheduling

Daily/weekly reports land in `/var/log/kinetix/security-audit.log` with owner-only permissions. The systemd timer is `kinetix-security-audit.timer`.

## What this is not

- It is not a substitute for a SIEM or network IDS.
- It does not score the system or pass/fail it.
- It does not change the system.
- It does not install missing scanners automatically.

Pair this with `kinetix-firewall-profiles` and `kinetix-usbguard-preset` for a layered defense.
