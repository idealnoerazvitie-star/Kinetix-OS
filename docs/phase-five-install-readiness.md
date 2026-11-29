# Phase V — Installation readiness and hardware preflight

Phase V adds a read-only pre-installation inventory so users can inspect the current computer before deciding whether to try or install Kinetix OS.

## Kinetix Install Readiness

Launch **Kinetix Install Readiness** from the application menu or Kinetix Control Centre. The command-line interface supports:

```sh
kinetix-install-check --check
kinetix-install-check --report ~/kinetix-install-readiness.txt
kinetix-install-check --gui
```

The report includes the running OS and architecture, CPU and memory, firmware boot mode, Secure Boot status when available, graphics/network PCI devices, NetworkManager status and a read-only storage inventory.

## Safety guarantees

- No disk partitioning, formatting, wiping, bootloader installation or package installation.
- No automatic Secure Boot, BIOS/UEFI, SSH, firewall or network changes.
- No assumption that the listed storage device is the intended installation target.
- Saved reports are created with owner-only permissions (0600).
- Missing diagnostic commands are reported as unavailable rather than treated as hardware failure.
- The tool is a preflight aid, not a hardware certification or installer.

## Installation guidance

The existing Debian Live installer remains responsible for installation. Boot the ISO and select the Debian Live installer entry from the boot menu. Test the live desktop first, make a verified backup, disconnect unrelated external drives and carefully inspect the target disk and partition plan before confirming any write operation.

Use a disposable VM disk for installer qualification. Do not test destructive partitioning on a computer containing important data.

## Hardware support policy

The primary image remains amd64. ARM64 is experimental; generic ARM64 boot does not certify Raspberry Pi 4/5. Physical Wi-Fi, Bluetooth, graphics acceleration, suspend/resume, camera, GPIO and audio support require model-specific tests.

See [hardware-testing.md](hardware-testing.md) for the physical test checklist and [arm64-build.md](arm64-build.md) for ARM64 status.
