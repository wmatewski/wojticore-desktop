# Release API

Base URL: https://api.desktop.wojticore.eu

## Health

GET /health returns 200 {"status":"ok"}. This reports process health and does not call GCS.

## Latest release

GET /v1/releases/latest?channel=stable&architecture=x86_64

Supported channels: stable and development. Supported architectures: x86_64 and aarch64. Defaults are stable and x86_64.

The public installer currently requests `x86_64`. It accepts `--channel stable` and `--channel development`; the website's channel picker generates the matching installer command. The API also supports `aarch64` clients, but the current `PKGBUILD` targets x86_64 only.

The API reads channels/<channel>/<architecture>/latest.json from RELEASES_BUCKET. It returns 404 when the object is absent, 502 when its document is invalid, and 503 if GCS cannot be reached.

## Update check

GET /v1/updates/check?current=0.1.0-alpha.1&channel=development&architecture=x86_64

Returns the latest manifest with a SemVer comparison:

    {
      "current": "0.1.0-alpha.1",
      "updateAvailable": true,
      "latest": {
        "version": "0.1.0-alpha.2",
        "channel": "development",
        "architecture": "x86_64",
        "publishedAt": "2026-11-13T12:00:00Z",
        "packages": [
          {
            "name": "glass-shell",
            "version": "0.1.0-alpha.2",
            "url": "https://github.com/wmatewski/wojticore-desktop/releases/download/v0.1.0/wojticore-glass-0.1.0alpha2-1-x86_64.pkg.tar.zst",
            "sha256": "<64 hexadecimal characters>"
          }
        ]
      }
    }

Manifest URLs must use HTTPS and package hashes must be SHA-256. An invalid current version returns 400.

## Status codes

| Status | Meaning |
|---|---|
| `200` | Valid release manifest returned; update check also reports whether a newer version exists. |
| `400` | Query parameters are invalid, including an invalid semantic version for update checks. |
| `404` | No manifest exists for the requested channel and architecture. |
| `502` | Stored release manifest failed schema or integrity validation. |
| `503` | Release storage is temporarily unavailable. |

The `/health` endpoint only reports process health; it does not verify access to Google Cloud Storage. See [Architecture](ARCHITECTURE.md) for trust boundaries and [Google Cloud setup](GOOGLE_CLOUD.md) for storage identity configuration.
