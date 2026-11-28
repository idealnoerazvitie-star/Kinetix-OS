#!/usr/bin/env bash
set -uo pipefail

OUT="${1:-/dev/stdout}"
if [[ "$OUT" != "/dev/stdout" ]]; then
  mkdir -p "$(dirname "$OUT")"
  : > "$OUT"
  exec > >(tee "$OUT") 2>&1
fi

section() {
  printf '\n===== %s =====\n' "$1"
}
run() {
  local label="$1"; shift
  section "$label"
  if command -v "$1" >/dev/null 2>&1; then
    local status=0
    "$@" 2>&1 | sed -E 's/([[:xdigit:]]{2}:){5}[[:xdigit:]]{2}/[REDACTED-MAC]/g; s/^([[:space:]]*Serial Number:).*/\1 [REDACTED]/I' || status=$?
    if [[ "$status" -ne 0 ]]; then printf '[command exited with status %s]\n' "$status"; fi
  else
    printf '[not installed: %s]\n' "$1"
  fi
}

section "System"
date -Is
uname -srm
if [[ -r /etc/os-release ]]; then cat /etc/os-release; fi

section "Raspberry Pi / embedded hardware"
if [[ -r /proc/device-tree/model ]]; then
  printf 'Device model: '
  tr -d '\0' < /proc/device-tree/model
  printf '\n'
else
  echo "Device model: not exposed by device tree"
fi
if [[ -r /proc/device-tree/compatible ]]; then
  echo "Device-tree compatible identifiers:"
  tr '\0' '\n' < /proc/device-tree/compatible | sed 's/^/  /'
else
  echo "Device-tree compatible identifiers: unavailable"
fi
for device_class in gpiochip i2c spidev video; do
  found=0
  for device in /dev/"$device_class"*; do
    [[ -e "$device" ]] || continue
    if [[ "$found" -eq 0 ]]; then
      printf '%s devices:\n' "$device_class"
      found=1
    fi
    printf '  %s\n' "$device"
  done
  if [[ "$found" -eq 0 ]]; then
    printf '%s devices: none detected\n' "$device_class"
  fi
done
run "GPIO line inventory" gpioinfo
run "I2C bus inventory" i2cdetect -l
run "Camera devices" cam --list
run "Video4Linux devices" v4l2-ctl --list-devices

run "PCI devices and drivers" lspci -nnk
run "USB devices" lsusb
run "Radio blocks" rfkill list
run "Network devices" nmcli device status
run "Bluetooth controllers" bluetoothctl list
run "PipeWire status" wpctl status
run "PulseAudio compatibility server" pactl info
run "ALSA playback devices" aplay -l
run "OpenGL renderer" glxinfo -B
run "Vulkan summary" vulkaninfo --summary
run "Firmware devices" fwupdmgr get-devices

section "Notes"
echo "This is a read-only inventory, not a hardware certification."
echo "Missing commands mean the diagnostic utility is not installed; they do not prove hardware is unsupported."
echo "GPIO, I2C, SPI and camera access require compatible board firmware, kernel drivers, device-tree configuration and permissions."
echo "Raspberry Pi camera support varies by model and camera module; the presence of libcamera tools alone does not guarantee capture works."
