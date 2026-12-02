# Kinetix OS — networking and remote access

Networking tools added by the Expansion Pack.

## Tools

| Tool | Purpose | Requires |
| --- | --- | --- |
| `kinetix-hotspot-wizard` | Create a Wi-Fi hotspot with QR code for phone pairing | NetworkManager, qrencode |
| `kinetix-remote-desktop` | Unified enable/disable for KDE Connect, xrdp, WayVNC, Sunshine | per-service packages |
| `kinetix-mdns-browser` | Discover AirPlay/Chromecast/Samba/SSH/printer services on the LAN | avahi-utils |
| `kinetix-tailscale` | Quick join/leave/status for Tailscale mesh VPN | tailscale |
| `kinetix-firewall-profiles` | UFW preset switcher (home/office/public/paranoid) | ufw |

## Hotspot wizard

```sh
kinetix-hotspot-wizard start MyHotspot mypassword
kinetix-hotspot-wizard qr MyHotspot mypassword
kinetix-hotspot-wizard stop
```

The QR code uses the standard `WIFI:` URI format so phones scan it to join. PNG saved to `~/kinetix-hotspot-<ssid>.png`.

## Remote desktop

```sh
kinetix-remote-desktop status
kinetix-remote-desktop enable xrdp
kinetix-remote-desktop enable wayvnc
kinetix-remote-desktop enable sunshine
kinetix-remote-desktop disable xrdp
```

- **KDE Connect** — phone pairing, file share, remote input. Pair from the KDE Connect indicator.
- **xRDP** — RDP access on port 3389. Use any RDP client (Remmina, Microsoft Remote Desktop).
- **WayVNC** — VNC on the current Wayland display (:5900). Use a VNC client.
- **Sunshine** — game-streaming host. Pair from a Moonlight client on the same network.

## mDNS browser

```sh
kinetix-mdns-browser ssh
kinetix-mdns-browser airplay
kinetix-mdns-browser printer
kinetix-mdns-browser gui
```

Filters: `all`, `ssh`, `smb`, `airplay`, `chromecast`, `printer`.

## Tailscale

```sh
kinetix-tailscale up
kinetix-tailscale status
kinetix-tailscale exit-node list
kinetix-tailscale exit-node set my-exit-node
kinetix-tailscale down
```

## Firewall presets

See [docs/security-hardening.md](security-hardening.md) for `kinetix-firewall-profiles`.

## What is not included

- A WireGuard config generator UI — use `wg-quick` and `nm-connection-editor`.
- A Samba share wizard — use `system-config-samba` or edit `/etc/samba/smb.conf`.
- Network IDS (Suricata) — install separately if needed.
