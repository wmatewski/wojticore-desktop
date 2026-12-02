# Architecture

Wojticore Glass is delivered as an Arch package and starts as a separate Wayland login session. Its website is static Astro output; a small Fastify service reads release manifests from Google Cloud Storage.

## Desktop session

The root `PKGBUILD` owns package metadata, dependencies and filesystem layout. QML modules are kept under `packages/` and installed under `/usr/share/wojticore-glass/qml/`. The `glass.desktop` entry exposes the session to compatible display managers. Its `glass-session` launcher starts Hyprland with the project's dedicated Lua configuration.

The default session config is copied to `~/.config/wojticore-glass/hyprland.lua` only when no user config exists. This isolated path prevents the session from taking over `~/.config/hypr/`. Quickshell loads the installed top bar, dock, launcher and settings modules. Optional favorite applications are discovered from the user's installed desktop applications.

## Release installation

`installer/install.sh` is the maintained installer and `frontend/public/install.sh` is the served copy; keep them byte-for-byte identical. The website provides a channel selector which emits a command passing `--channel stable` or `--channel development` to the script. The script requests the matching x86_64 manifest, checks that the artifact URL is HTTPS and the SHA-256 value is 64 hexadecimal characters, downloads to a temporary directory and verifies the artifact before `pacman -U`.

The manifest boundary is the API's responsibility too: it validates the returned schema, channel, architecture, semantic version, package URL and checksum. The installer must not treat arbitrary manifest content as a trusted shell command.

## Release API

The Fastify backend exposes `/health`, `/v1/releases/latest` and `/v1/updates/check`. It reads `channels/<channel>/<architecture>/latest.json` from the configured release bucket via Google Cloud Storage. It is stateless; local development uses Application Default Credentials and Cloud Run uses its attached runtime identity.

## Website and delivery

Astro generates static pages into `frontend/dist`. Wrangler serves these assets on the website domain. The frontend deploy workflow is gated by repository/environment configuration. Backend images are built and deployed to Cloud Run through Cloud Build. See [Cloudflare](CLOUDFLARE.md) and [Google Cloud](GOOGLE_CLOUD.md) for setup and verification.

## Trust boundaries

- Installer channel input is limited to `stable` and `development`.
- Release query parameters and stored manifests are untrusted and validated at the API boundary.
- Only HTTPS package artifacts and valid SHA-256 checksums are accepted.
- No service account JSON keys belong in the repository or Doppler; use ADC identities.
- Never overwrite user configuration under `~/.config/hypr/`.
