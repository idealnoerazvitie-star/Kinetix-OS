# Kinetix OS — performance and tuning

Performance-tuning tools added by the Expansion Pack.

## Tools

| Tool | Purpose | Requires |
| --- | --- | --- |
| `kinetix-gpu-profiler` | Detect GPU vendor, apply recommended Mesa/Vulkan env vars | lspci, vulkaninfo (optional) |
| `kinetix-zram-tuning` | ZRAM preset selector (low-ram, balanced, high-ram, server) | zram-tools |
| `kinetix-storage-bench` | fio-based storage benchmark | fio |

## GPU profiler

```sh
kinetix-gpu-profiler detect
kinetix-gpu-profiler presets
kinetix-gpu-profiler apply auto
```

Writes `~/.config/kinetix/gpu-env.sh` with vendor-appropriate Vulkan ICD and Mesa env vars. Source it from `~/.bashrc`:

```sh
[ -f ~/.config/kinetix/gpu-env.sh ] && source ~/.config/kinetix/gpu-env.sh
```

The presets do not install drivers — they only tune env vars assuming the matching driver is already installed.

## ZRAM tuning

ZRAM is configured by default at 50% / LZ4 / swappiness 100 (see [docs/performance.md](performance.md)). This tool exposes presets:

| Preset | % RAM | Algo | Swappiness | Page-cluster | Use case |
| --- | --- | --- | --- | --- | --- |
| low-ram | 75 | lz4 | 180 | 0 | Machines with under 4 GB RAM |
| balanced | 50 | lz4 | 100 | 0 | Default desktop |
| high-ram | 25 | lz4 | 60 | 3 | Desktops with 16+ GB RAM |
| server | 50 | zstd | 60 | 3 | Server workloads |

```sh
sudo kinetix-zram-tuning apply low-ram
sudo kinetix-zram-tuning status
```

Modifies `/etc/default/zramswap` and `/etc/sysctl.d/99-kinetix-zram.conf`, then restarts the `zramswap` service.

## Storage benchmark

```sh
kinetix-storage-bench ~ 1024
```

Runs four fio tests against the filesystem containing the target path:

1. Sequential read (1M block)
2. Sequential write (1M block)
3. Random read (4K block, libaio, depth 32)
4. Random write (4K block, libaio, depth 32)

Use this to compare SD card vs SSD vs NVMe performance before relying on a storage device for the OS.

## What is not included

- TLP / `power-profiles-daemon` comparison benchmark — install both, run on the same workload, compare battery life manually.
- Fan-control wizard (`thinkfan` / `nbfc-linux`) — install via `apt install thinkfan` and edit `/etc/thinkfan.conf` manually for now.
- A unified power/battery dashboard — use the existing KDE System Monitor.
