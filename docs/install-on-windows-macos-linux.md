# Launching and installing Kinetix OS on Windows, macOS and Linux

```sh

Sha256sum --check SHA256SUMS

```

In Windows PowerShell, you can calculate the hash as follows:

```powershell

Get-FileHash. \Kinetix-OS-amd64.iso -Algorithm SHA256

```

Compare the `Hash` field with the corresponding line in `SHA256SUMS`. If the file `SHA256SUMS.asc` is published nearby, check its GPG signature with the publisher's public key obtained through an independent trusted channel. The SHA256SUMS file itself detects accidental damage, but without a signature it does not prove the authenticity of the publisher. SBOM `SBOM.spdx.json` contains a list of packages installed in the image; license fields are left with `NOASSERTION` when the exact package license is not confirmed by the generator.

## Windows 10/11

1. Install Oracle VirtualBox or VMware Workstation.

2. Create a virtual machine like Linux / Debian (64-bit).

3. Allocate at least 4 GB of RAM (preferably 8 GB), 2 virtual CPUs and 30 GB of disk.

4. Connect `Kinetix-OS-amd64.iso` as a virtual optical disk.

5. Start the virtual machine and select Live download. First, check the system without installing it on a virtual disk.

6. To install inside the VM, run the Debian installer if it is included in a specific assembly. Do not select a physical Windows disk.

Alternative: write ISO to USB and boot an x86-64 compatible computer from it. This is not an installation of Kinetix as a Windows application.

## macOS

### Mac with Intel

1. Install VirtualBox (if macOS and VirtualBox support your Mac), VMware Fusion or another compatible hypervisor.

2. Create a VM Debian Linux x86-64 with 4-8 GB RAM, 2 CPUs and a 30 GB disk.

3. Connect ISO and load the Live system.

### Mac with Apple Silicon (M1/M2/M3/M4 and newer)

The main goal of Kinetix is amd64/x86-64. ARM64 remains an experimental manual assembly route and is not considered a proven way for installation. For amd64 ISO on Apple Silicon, you will need x86-64 emulation in UTM/QEMU; performance may be significantly lower. For ARM64 status, see [assembly documentation](arm64-build.md).

## Linux

1. Install VirtualBox, VMware or QEMU/KVM from the repositories of your distribution.

2. Create a Debian 64-bit VM with 4-8 GB of RAM, 2 CPUs and a 30 GB disk.

3. Connect ISO and load the Live system.

For QEMU/KVM example:

```sh

Qemu-system-x86_64

-Enable-kvm -m 4096 -smp 2 \

-Cdrom Kinetix-OS-amd64.iso\

-Boot d -drive file=kinetix-test.qcow2,format=qcow2,if=virtio

```

Before that, create a virtual disk:

```sh

Qemu-img create -f qcow2 kinetix-test.qcow2 30G

```

## Installation on a physical computer

Kinetix OS is a Linux distribution, not an application that can be installed over Windows or macOS. On a compatible x86-64 PC, you can boot from USB and install the system on a separate partition or disk if there is an installer in ISO and verified. Make a backup copy of the data. A disk selection error may delete an existing system.

- Windows: you can leave Windows and install Kinetix next to it (dual boot) on a supported PC.

- Linux: can be installed next to another Linux using a separate partition.

- Mac Intel: installation on a physical device depends on the model, drivers, loader and Apple hardware support; not guaranteed.

- Mac Apple Silicon: native installation is not supported by the current amd64 ISO.

## Important restrictions

- Current official image target: x86-64 / amd64.

- Running in VM is the most versatile way to try the system without changing the main OS.

- Web demo - only a demonstration of the interface, not an OS emulator.

- Static source code checks do not confirm the loading of ISO, Wi-Fi, Bluetooth, sound, graphic acceleration, sleep or installer on a specific device.

- Do not use ISO on the main computer until you have checked the Live mode, backup and hardware compatibility.
