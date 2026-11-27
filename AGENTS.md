# Instructions for agents

## Project

Wojticore Desktop is an early-stage Linux desktop environment built with Hyprland, Quickshell and Qt 6/QML. This repository also contains independent Fedora RPMs, a release API and a static Astro site. Keep changes within the requested surface; do not assume that website mockups are part of the runtime shell.

## Repository map

- `packages/*/` — independent RPM specs and their shipped files. QML components live under each package's `files/` directory.
- `installer/install.sh` — Fedora installation and configuration setup. Treat edits here as changes to a privileged user-facing script.
- `backend/src/` — Fastify API, release manifest validation, GCS release store and Doppler startup configuration.
- `backend/test/` — Node test-runner API tests.
- `frontend/src/` — Astro pages and shared styling; `frontend/public/` contains static assets and the published installer copy.
- `scripts/` — RPM build, change detection and signing helpers.
- `docs/` — development, API, release and infrastructure instructions. Update relevant docs when behavior or commands change.
- `.github/workflows/`, `cloudbuild/` — CI and deployment configuration.

## Working rules

- Read the relevant package spec, callers, scripts and docs before changing a component. RPMs are built independently; do not silently add cross-package build assumptions.
- Preserve user data and configuration. In particular, `glass-session` and the installer must not overwrite an existing ordinary Hyprland configuration. Keep installer behavior Fedora-scoped unless the request says otherwise.
- Treat release manifests and query parameters as untrusted input. Preserve schema validation, channel/architecture matching, semantic-version checks, HTTPS artifact URLs and SHA-256 validation at the API boundary.
- Keep credentials out of source, logs, fixtures and generated artifacts. Local GCS development uses Application Default Credentials; Cloud Run uses its runtime identity. Do not add service-account keys to the project.
- Keep package versions and release metadata consistent across the RPM specs, build/release scripts, API docs and site where a change touches them.
- Prefer the existing language and structure in each area: TypeScript modules in `backend/`, Astro components/pages in `frontend/`, QML in package `files/`, and shell scripts for packaging/install tasks. Avoid new dependencies for small changes.
- Do not edit build output (`backend/dist/`, `frontend/dist/`, `dist/`) or dependency directories as source. Change the authored file and regenerate output only when a task explicitly needs it.

## Verification

Run checks for the surface changed:

```sh
cd backend && npm test && npm run build
cd frontend && npm run check && npm run build
```

RPM builds require Fedora tooling (`rpm-build`; signing also needs `rpm-sign` and a locally configured key):

```sh
./scripts/build-rpms.sh
```

QML runtime checks require Quickshell and a suitable Hyprland/Qt environment; do not claim runtime validation from a TypeScript build or RPM packaging check. Document any unavailable environment or check in the handoff.

## Handoff

Summarize the changed files and behavior, list checks actually run and their results, and call out any remaining runtime, deployment or infrastructure verification explicitly. Do not claim deployment or release publication unless it was performed and verified.
