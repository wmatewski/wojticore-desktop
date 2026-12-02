# Instructions for agents

## Project

Wojticore Desktop is an Arch Linux desktop environment built with Hyprland, Quickshell and Qt 6/QML. The repository contains one native Arch package, a release API and a static Astro site. Arch Linux is the supported target; do not add Fedora or RPM packaging paths.

## Repository map

- `PKGBUILD` — package metadata, dependencies and installation paths.
- `packages/*/files/` — shipped QML modules and isolated Hyprland session assets.
- `installer/install.sh` — Arch installer. Run it as a regular user; `makepkg` invokes sudo to install.
- `backend/src/` — Fastify release API and GCS manifest reader.
- `backend/test/` — Node test-runner API tests.
- `frontend/src/` — Astro pages and styles; `frontend/public/install.sh` is the published installer copy.
- `.github/workflows/`, `cloudbuild/` — CI and backend deployment configuration.
- `docs/` — development, API, package and infrastructure documentation.

## Working rules

- Keep Arch packaging in the root `PKGBUILD`; do not add cross-distro package managers or RPM specs.
- Preserve user data and configuration. `glass-session` must keep its config under `~/.config/wojticore-glass/` and never overwrite `~/.config/hypr/`.
- Keep the session aligned with Hyprland's Lua configuration API and Arch package names.
- Keep `installer/install.sh` and `frontend/public/install.sh` identical.
- Treat release manifests and query parameters as untrusted input. Preserve schema validation, channel/architecture matching, semantic-version checks, HTTPS artifact URLs and SHA-256 validation at the API boundary.
- Keep credentials out of source, logs, fixtures and generated artifacts. Local GCS development uses Application Default Credentials; Cloud Run uses its runtime identity.
- Do not edit build output (`backend/dist/`, `frontend/dist/`, `dist/`) or dependency directories as source.

## Verification

Run checks for the surface changed:

```sh
cd backend && npm test && npm run build
cd frontend && npm run check && npm run build
```

Build the package on Arch Linux with `base-devel` installed:

```sh
makepkg -sf
```

QML runtime checks require Quickshell and a suitable Hyprland/Qt environment. Do not claim runtime validation from frontend checks or package recipe syntax. Document any unavailable Arch runtime check in the handoff.

## Handoff

Summarize changed files and behavior, list checks actually run and their results, and call out remaining runtime or deployment verification explicitly. Do not claim deployment or release publication unless it was performed and verified.
