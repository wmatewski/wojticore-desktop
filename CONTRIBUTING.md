# Contributing

1. Open an issue for larger changes and keep changes scoped to one package or service.
2. Run backend and frontend checks for the surfaces changed; build the Arch package on Arch Linux.
3. Do not commit secrets, generated package archives, Doppler tokens, service account keys or user configuration.
4. Keep package metadata and shipped QML modules in sync with the root `PKGBUILD`.
5. Update `pkgver` and release notes before publishing an Arch package release.

See [development](docs/DEVELOPMENT.md) and [release process](docs/RELEASING.md).
