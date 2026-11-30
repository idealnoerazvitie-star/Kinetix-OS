#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
WORKFLOWS="$ROOT/.github/workflows"

if [[ -e "$WORKFLOWS/build-iso.yml" ]]; then
  echo "The prohibited automatic ISO build workflow must not be present." >&2
  exit 1
fi

if [[ -d "$WORKFLOWS" ]]; then
  if grep -RniE 'Build and boot-test Kinetix ISO|Build ISO and boot it in QEMU|QEMU boot smoke test|qemu-system-x86|(^|[[:space:]])lb build([[:space:]]|$)' "$WORKFLOWS"; then
    echo "An ISO build or QEMU boot-test job was found in GitHub Actions." >&2
    exit 1
  fi
fi

echo "No automatic ISO build or QEMU boot-test workflow is configured."
