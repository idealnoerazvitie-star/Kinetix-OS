# Kinetix OS — extra application bundles (Expansion Pack)

This document covers the twelve additional bundles introduced by the Expansion Pack. They install with the same `kinetix-bundle` command as the base bundles in `app-bundles.yaml`.

## Installing an extra bundle

```sh
sudo kinetix-bundle privacy-anon
sudo kinetix-bundle --dry-run local-ai
```

## Bundle overview

| Bundle | Purpose |
| --- | --- |
| `privacy-anon` | Tor Browser, OnionShare, MAT2 metadata stripping, secure-delete, GPG helpers |
| `vpn` | WireGuard, OpenVPN, Tailscale, NetworkManager VPN plugins |
| `iot-home` | Home Assistant (container), Mosquitto, Node-RED, Zigbee2MQTT — natural follow-on to the Raspberry Pi bundle |
| `3d-printing` | PrusaSlicer, Cura, Pronterface, MeshLab, OpenSCAD |
| `cnc-laser` | bCNC, LaserGRBL, Candle, Universal Gcode Sender, GerbView |
| `sdr` | GNU Radio, GQRX, rtl-sdr, HackRF, multimon-ng, dump1090 |
| `music-production` | Rosegarden, Hydrogen, ZynAddSubFX, Carla, JACK + PipeWire bridge |
| `local-ai` | Ollama, Transformers, Vulkan — run `kinetix-ai-installer probe` before pulling models |
| `kids-education` | GCompris, Childsplay, TuxPaint/TuxMath/TuxType, KLettres, Kalzium, Marble |
| `enterprise-mdm` | FreeIPA client, osquery/FleetDM, SSSD, realmd, oddjob |
| `fonts-i18n` | Noto fonts (CJK, Arabic, emoji), Fcitx5 + IBus IMEs, OpenDyslexic |
| `cloud-sync` | rclone presets, Cryptomator, restic, Syncthing, Déjà Dup |

## Notes

- All bundles follow the same rules as base bundles: Flathub is only added when a bundle that contains Flatpaks is installed, and the user is asked before anything is installed.
- The `local-ai` bundle requires `scripts/kinetix-ai-installer probe` before downloading models — see [docs/local-ai.md](local-ai.md).
- The `iot-home` bundle prints Home Assistant / Zigbee2MQTT container setup guidance but does not pull images automatically.
- `enterprise-mdm` is a client-side bundle; it does not provision a FreeIPA server.
- Bundles do not configure firewall rules automatically. Pair `vpn` and `iot-home` with the `kinetix-firewall-profiles` presets.

## Custom bundles

Users can define their own bundles in `~/.config/kinetix/bundles/*.yaml` using the same schema. See [docs/software-centre-upgrades.md](software-centre-upgrades.md) and `scripts/kinetix-bundle-editor`.
