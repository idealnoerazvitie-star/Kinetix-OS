# Kinetix OS — networking and remote access

Networking tools added by the Expansion Pack.

## Tools

| Tool | Purpose | Requires |
| --- | --- | --- |
| `kinetix-remote-desktop` | Unified wizard for KDE Connect, xrdp, Wayvnc, Sunshine | each backend installed separately |
| `kinetix-hotspot` | Wi-Fi hotspot with QR code for phone pairing | NetworkManager, qrencode |
| `kinetix-mdns-browser` | Discover AirPlay/Chromecast/Samba/SSH/printers on the LAN | avahi-utils |
| `kinetix-firewall-profiles` | UFW preset switcher (home/office/public/paranoid) | ufw — see [docs/security-hardening.md](security-hardening.md) |

## Remote desktop

```sh
kinetix-remote-desktop status
kinetix-remote-desktop enable kdeconnect
kinetix-remote-desktop enable xrdp
kinetix-remote-desktop enable wayvnc
kinetix-remote-desktop enable sunshine
kinetix-remote-desktop disable sunshine
```

- **KDE Connect** — pair with Android/iOS/Linux phones for file transfer, notification sync, remote input.
- **xrdp** — RDP server for X11 sessions; works with Windows Remote Desktop, Remmina, etc.
- **Wayvnc** — VNC server for Plasma Wayland sessions.
- **Sunshine** — game streaming host; pair with Moonlight clients on phones/tablets/TVs.

The script does not punch firewall holes automatically. Pair with `kinetix-firewall-profiles apply home` to allow LAN access to these services.

## Wi-Fi hotspot

```sh
kinetix-hotspot start MyHotspot mypassword123
kinetix-hotspot stop
kinetix-hotspot qr MyHotspot mypassword123 ~/hotspot-qr.png
kinetix-hotspot menu
```

The menu mode creates the hotspot via NetworkManager and renders a QR code (`WIFI:T:WPA;S:<ssid>;P:<pass>;;`) that phones can scan to join instantly.

## mDNS browser

```sh
kinetix-mdns-browser list all
kinetix-mdns-browser list _airplay._tcp
kinetix-mdns-browser resolve _smb._tcp
kinetix-mdns-browser menu
```

Service types scanned by default:

| Type | What it finds |
| --- | --- |
| `_airplay._tcp` | Apple AirPlay video receivers |
| `_googlecast._tcp` | Chromecast devices |
| `_smb._tcp` | Samba file shares |
| `_ssh._tcp` | SSH hosts |
| `_ipp._tcp` | Network printers |
| `_raop._tcp` | AirPlay audio receivers |
| `_http._tcp` | HTTP services |
| `_workstation._tcp` | Other workstations |

## Firewall presets

See [docs/security-hardening.md](security-hardening.md) for `kinetix-firewall-profiles` (home, office, public, paranoid, off). The `home` profile allows SSH/CUPS/Samba from the LAN — pair it with the hotspot and remote desktop tools above.

## What is not included

- A built-in VNC viewer — use KRDC or Remmina (already in the `internet` bundle).
- A WireGuard config generator UI — use `nm-connection-editor` or the `vpn` bundle.
- Tailscale admin UI — use `tailscale up` from the CLI; the `vpn` bundle installs the CLI.
