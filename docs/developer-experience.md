# Kinetix OS — developer experience

Developer-facing tools added by the Expansion Pack.

## Tools

| Tool | Purpose | Requires |
| --- | --- | --- |
| `kinetix-devbox` | Distrobox/Toolbx preset container creator | distrobox or toolbox |
| `kinetix-docker-rootless` | Configure rootless Docker for the current user | docker.io, uidmap, dbus-user-session |
| `kinetix-precommit-setup` | Install pre-commit hooks (shellcheck, shfmt, yamllint, ruff) for the Kinetix source tree | pre-commit (pip) |

## Devbox presets

```sh
kinetix-devbox list
kinetix-devbox create ubuntu-24.04 my-ubuntu-dev
kinetix-devbox enter my-ubuntu-dev
kinetix-devbox remove my-ubuntu-dev
```

Presets install build tools, git, vim, curl inside the container. The host's home directory is mounted via Distrobox's standard `$HOME` integration.

## Docker rootless

```sh
kinetix-docker-rootless setup
# Add to ~/.bashrc:
#   export DOCKER_HOST=unix:///run/user/$(id -u)/docker.sock
kinetix-docker-rootless status
kinetix-docker-rootless teardown
```

Rootless Docker runs `dockerd` as your user, eliminating the need for `sudo docker` and reducing attack surface. The setup script ensures subuid/subgid ranges exist.

## pre-commit

```sh
kinetix-precommit-setup install /path/to/Kinetix-OS
kinetix-precommit-setup run /path/to/Kinetix-OS
```

This installs a `.pre-commit-config.yaml` with shellcheck, shfmt, yamllint, ruff, and standard whitespace/EOF/merge-conflict checks. Hooks run on every commit.

## Not included

- JetBrains Toolbox integration — install separately via Flatpak.
- Local Kubernetes (k3s + k9s) — bundle it via a custom YAML in `~/.config/kinetix/bundles/`.
- mise/asdf language version managers — install via `apt install mise` or `git clone https://github.com/asdf-vm/asdf`.
- Devcontainer templates — see https://github.com/devcontainers/templates.
