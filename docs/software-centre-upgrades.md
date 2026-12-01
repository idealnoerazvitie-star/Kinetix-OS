# Kinetix OS — software centre upgrades

Planned upgrades to the Kinetix Software Centre and bundle system. These are **design docs** — implementation may follow in a future phase.

## Cross-source unified search

Today, the Software Centre lists APT bundles and Flatpak bundles separately. The upgraded design presents a unified search:

```
[ search: obs studio              ]

  OBS Studio
  Source: Flatpak (Flathub)     Size: 240 MB    [Install]
  Source: APT (Debian)          Size: 18 MB     [Install]
```

Sorted by source / size / rating. The user picks the source explicitly.

## Custom bundles (user-defined)

Users can define their own bundles in `~/.config/kinetix/bundles/*.yaml` using the same schema as `config/app-bundles.yaml`:

```yaml
# ~/.config/kinetix/bundles/my-dev-stack.yaml
bundles:
  my-dev-stack:
    description: "Personal dev stack"
    packages: [git, neovim, tmux, ripgrep, fd-find]
    flatpak: [com.visualstudio.code]
```

Then install with:

```sh
sudo kinetix-bundle my-dev-stack
```

The bundle installer already reads every YAML file in `config/`, but extending it to read `~/.config/kinetix/bundles/` is a planned change.

## Flatpak update-all with delta downloads

A Control Centre entry that runs `flatpak update --user` for all installed Flatpaks, scheduled weekly (opt-in). Delta downloads reduce bandwidth.

## License filter

A toggle in the Software Centre: "Show only OSI-approved licenses" / "Show only GPL-compatible" / "Show all". Reads license metadata from `/usr/share/doc/<package>/copyright` (APT) and appstream `<project_license>` (Flatpak).

## Recently updated + Editor's picks

A panel in the Welcome screen that rotates:

- "Recently updated in the APT repo" (last 7 days, from `apt list --upgradable`)
- "Editor's picks" — a curated list maintained in `config/editors-picks.yaml`

## Dependency-aware size estimate

Today the README says APT size is estimated from package metadata. The upgraded estimator computes the real install size including shared dependencies:

```python
def real_install_size(packages):
    # apt-cache depends --recurse --no-recommends <packages>
    # union of all Depends, subtract already-installed
    # sum Installed-Size for the union
    ...
```

For Flatpak, sum the runtime sizes once (they're shared across apps).

## Community ratings (opt-in)

Anonymized submission (see [docs/telemetry-and-feedback.md](telemetry-and-feedback.md)) of bundle ratings. Aggregated into a public JSON the Software Centre fetches:

```json
{ "gaming": { "rating": 4.6, "votes": 142 }, ... }
```

Off by default; user opts in via the Welcome wizard.

## Bundle editor GUI

A `kinetix-bundle-editor` GUI (planned, not yet implemented) that lets users:

- Pick packages and Flatpaks from a searchable list
- Save as a custom YAML in `~/.config/kinetix/bundles/`
- Share via a generated GitHub Gist URL
- Import a bundle from a Gist URL

## What is already done

- Base bundle installer (`scripts/install-bundle.sh`) supports both APT and Flatpak
- `config/app-bundles.yaml` is the canonical bundle catalogue
- `config/app-bundles-extra.yaml` (Expansion Pack) adds 12 more bundles
- The Software Centre is described in [docs/phase-four-onboarding-software-centre.md](phase-four-onboarding-software-centre.md) and [docs/phase-six-software-metadata-accessibility.md](phase-six-software-metadata-accessibility.md)
