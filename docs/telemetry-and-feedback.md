# Kinetix OS — telemetry and community feedback

Opt-in tools that let users help improve Kinetix OS.

## Tools

| Tool | Purpose | Default state |
| --- | --- | --- |
| `kinetix-telemetry` | Anonymous usage metrics (bundles installed, hardware class, boot success) | OFF — user must opt in |
| `kinetix-hardware-submit` | Sanitized hardware compatibility report for the community DB | manual |
| `kinetix-bug-report` | Pre-fill a GitHub issue template with system info | manual |

## Telemetry

```sh
kinetix-telemetry status
kinetix-telemetry preview        # see exactly what would be sent
kinetix-telemetry enable         # opt in
kinetix-telemetry submit-now     # send immediately
kinetix-telemetry disable
```

### What is collected

- Kinetix version, architecture, CPU vendor and core count, total RAM (rounded to GB), GPU vendor only
- List of installed Kinetix bundles (names only)
- Whether the live session booted to SDDM
- A random per-install UUID (generated once, stored in `/etc/kinetix/telemetry-uuid`)

### What is NOT collected

- Hostname, username, IP address, MAC address
- File contents, package lists beyond Kinetix bundle names
- Browser history, application usage, personal data

### Endpoint

Configurable via `KINETIX_TELEMETRY_URL`. Default is a placeholder — the project maintainer must publish a real endpoint before telemetry is useful.

## Hardware submit

```sh
kinetix-hardware-submit preview
kinetix-hardware-submit save ~/kinetix-hw-report.txt
kinetix-hardware-submit upload
```

Builds a sanitized hardware compatibility report (similar to Linux Mint's tool) including CPU, RAM, PCI devices, USB devices, DMI product name, kernel version, and a redacted boot log.

### Redactions

- MAC addresses → `XX:XX:XX:XX:XX:XX`
- Hostname → `myhost`
- Username → `myuser`
- Home directory paths → `/home/myuser`
- DMI serials and UUIDs → `redacted`

### Endpoint

Configurable via `KINETIX_HWDB_URL`. Default is a placeholder.

## Bug report

```sh
kinetix-bug-report --title "Wi-Fi disconnects on resume" --body "After suspend, Wi-Fi does not reconnect automatically."
```

Opens the browser at `https://github.com/idealnoerazvitie-star/Kinetix-OS/issues/new` with a pre-filled template containing sanitized system information (version, kernel, architecture, Plasma version, CPU, RAM, GPU, boot mode) and sections for steps to reproduce and logs.

Override the issue repo with `KINETIX_ISSUE_REPO=owner/repo`.

## Privacy commitment

- All three tools are **off by default**. The Welcome wizard asks once whether to enable telemetry; the user can decline.
- Telemetry never sends file contents or personally identifying data.
- Hardware submit requires explicit `upload` — `preview` and `save` are local-only.
- Bug report opens in the user's browser; nothing is submitted until they click "Submit new issue" on GitHub.

## What is not included

- A crash reporter (ABRT-style). Adding one would require a server-side ingestion pipeline that the project does not currently run.
- A community dashboard. Telemetry and hardware reports would be aggregated into a public dashboard if/when the endpoints go live.
