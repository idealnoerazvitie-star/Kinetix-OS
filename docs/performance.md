# Kinetix OS performance: compressed swap

Kinetix OS includes Debian's `zram-tools` to provide compressed swap in RAM.
This is intended to improve responsiveness when physical memory is under pressure,
especially on systems booting from SD cards or other slower storage.

## Defaults

- Compression: LZ4, chosen for low CPU overhead and speed.
- Maximum logical zram size: 50% of physical RAM. This is a limit, not memory
  reserved at boot; zram consumes physical RAM as pages are stored.
- Swap priority: 100, so zram is preferred over ordinary swap devices.
- `vm.swappiness=100`: allows the kernel to use the fast compressed swap.
- `vm.page-cluster=0`: avoids disk-oriented swap read-ahead for zram.

## Verify after boot

```sh
systemctl status zramswap --no-pager
swapon --show
zramctl
cat /proc/sys/vm/swappiness
```

If the service is unavailable or the kernel does not provide the zram module,
the system continues to use its normal memory and swap configuration. Check
`journalctl -b -u zramswap` for diagnostics.

ZRAM is most useful on low-memory systems and slow storage. It is not a guarantee
of higher benchmark scores: compression uses CPU, and workloads with
incompressible data may see little benefit. Compare real workloads before
changing the defaults on high-memory desktops.
