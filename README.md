# Wojticore Glass

Wojticore Glass is an open Arch Linux desktop session built with Hyprland, Quickshell and Qt 6/QML. It brings a top bar, application launcher, dock, settings panel and a separately configured login session.

**Website:** [desktop.wojticore.eu](https://desktop.wojticore.eu) · **Install:** [choose Stable or Development](https://desktop.wojticore.eu/installation/) · **Source:** [GitHub](https://github.com/wmatewski/wojticore-desktop)

## Install a release

Choose Stable (recommended) or Development on the [installation page](https://desktop.wojticore.eu/installation/). The command downloads the matching release manifest, verifies the package SHA-256 checksum, then asks pacman to install it.

```sh
curl -fsSL https://desktop.wojticore.eu/install.sh | bash -s -- --channel stable
```

Run it as your regular user on Arch Linux or an Arch based distribution. Review pacman changes before accepting. Wojticore keeps its session settings in `~/.config/wojticore-glass/` and does not overwrite `~/.config/hypr/`.

## Repository map

| Path | Purpose |
|---|---|
| `PKGBUILD` | Native Arch package metadata, dependencies and install paths |
| `packages/*/files/` | QML modules and isolated Hyprland session assets |
| `installer/install.sh` | Release installer source; mirrored at `frontend/public/install.sh` |
| `backend/` | Fastify API for release manifests and update checks |
| `frontend/` | Astro website and installation guide |
| `cloudbuild/` | Cloud Run backend build and deployment |
| `.github/workflows/` | Checks and optional frontend deployment |
| `docs/` | Project, development, API, release and infrastructure documentation |

## Development

Requirements: Node.js 26 or newer for the site and API; an Arch Linux system with `base-devel` for package builds. QML runtime checks additionally need Quickshell, Hyprland and a graphical Wayland session.

```sh
cd backend && npm ci && npm test && npm run build
cd ../frontend && npm ci && npm run check && npm run build
```

Build the native package on Arch Linux:

```sh
makepkg -sf
```

Read the [documentation index](docs/README.md) for local setup, architecture, API behavior, release steps and deployment notes. Website installation instructions are also available at `/docs/`.

## Project status

The project is in alpha. Availability of releases and deployment services depends on the configured GitHub, Google Cloud and Cloudflare environments. The repository does not claim a release or deployment unless it is published and verified.
