# Wojticore Glass documentation

This guide covers the desktop session, package, release installer, API, website and deployment. The supported package target is Arch Linux and Arch based distributions.

## Guides

- [Architecture](ARCHITECTURE.md) — how the QML shell, session package, installer and release services fit together.
- [Development](DEVELOPMENT.md) — local setup and commands for the API, website, package and QML shell.
- [Release API](API.md) — endpoints, query parameters and manifest contract.
- [Releasing](RELEASING.md) — package build and release checklist.
- [Google Cloud](GOOGLE_CLOUD.md) — Cloud Run, GCS, identities and backend deployment.
- [Cloudflare](CLOUDFLARE.md) — static website deployment setup.

## Quick links

- [Installation selector](https://desktop.wojticore.eu/installation/)
- [Packages](https://desktop.wojticore.eu/packages/)
- [Releases](https://desktop.wojticore.eu/releases/)
- [Source repository](https://github.com/wmatewski/wojticore-desktop)

## Support boundaries

The native package and installer target Arch Linux and Arch based distributions. Do not add other distribution package formats. The site preview is illustrative; runtime behavior must be checked in a real Hyprland and Quickshell session. Infrastructure documentation describes configuration and verification steps, not a claim that a service or release is currently deployed.

## Safety and data

Run the installer as a regular user. It installs its download tools through pacman, retrieves the selected channel's release manifest over HTTPS, checks the artifact URL and SHA-256 value, then asks pacman to install the package. Review pacman's proposed changes before accepting.

The Glass session uses `~/.config/wojticore-glass/`. It must not replace or modify `~/.config/hypr/`. Treat release manifests and request parameters as untrusted; the API validates channel, architecture, version, HTTPS artifact URL and checksum before returning a manifest.
