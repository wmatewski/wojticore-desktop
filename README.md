# Wojticore Desktop — Glass Desktop

Liquid Glass inspired Arch Linux desktop environment built around Hyprland, Quickshell and Qt 6/QML. The repository contains the session, a pacman PKGBUILD, a release API and a static project website.

## Repository map

- `packages/` — QML modules for the shell, panels, launcher, UI and settings.
- `backend/` — stateless Node.js API for health, release and update queries.
- `frontend/` — Astro site deployed as Cloudflare Worker static assets.
- `PKGBUILD` — native Arch package definition.
- `installer/install.sh` — Arch installer that builds and installs the package as a regular user.
- `cloudbuild/` and `.github/workflows/` — build and publish pipelines.
- `docs/` — local development, release and manual infrastructure setup.

## Quick start

```sh
cd backend && npm ci && npm test && npm run build
cd ../frontend && npm ci && npm run build
```

Build and install the package on Arch Linux with `base-devel`, `git`, and `curl` installed:

```sh
makepkg -si
```

For a local API using Application Default Credentials, set `RELEASES_BUCKET` and authenticate with `gcloud auth application-default login`. See [development](docs/DEVELOPMENT.md) and [Google Cloud setup](docs/GOOGLE_CLOUD.md).

## Install

```sh
curl -fsSL https://desktop.wojticore.eu/install.sh | bash
```

Review the script before running it. It only supports Arch Linux, uses pacman and makepkg, and does not replace your existing Hyprland configuration.

## Status

Alpha. The release API, website and packaging sources are implemented, but no Google Cloud, Cloudflare, DNS, GitHub repository settings or production release were created by this change.
