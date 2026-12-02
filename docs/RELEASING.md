# Arch Linux releases

The desktop is distributed as the `wojticore-glass` Arch package. The repository's `PKGBUILD` is the source of package metadata and dependencies.

## Build a package

On Arch Linux, refresh and update the system while installing `base-devel`, then run:

```sh
sudo pacman -Syu --needed base-devel
makepkg -sf
```

The resulting `wojticore-glass-<version>-<release>-any.pkg.tar.zst` can be installed with `sudo pacman -U ./wojticore-glass-*.pkg.tar.zst`. Bump `pkgver` in `PKGBUILD` for each release before building.

## Release checklist

1. Update `pkgver` in `PKGBUILD` and user-facing release notes.
2. Build and install the package on a supported Arch Linux system with Hyprland and Quickshell.
3. Publish the package and source tag on GitHub Releases.
4. Verify the release page and installation guide point to the current source.

The CI workflow checks shell syntax, package recipe syntax and website builds. QML runtime behavior and Arch package installation require an Arch Linux test environment.
