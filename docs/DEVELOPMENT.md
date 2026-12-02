# Development

## Backend

    cd backend
    npm ci
    npm test
    npm run build
    RELEASES_BUCKET=wojticore-desktop-releases npm run dev

The API uses Google Application Default Credentials. For local GCS reads, install Google Cloud CLI and run gcloud auth application-default login with an identity that can read the release bucket. The API requires a populated channels/<channel>/<architecture>/latest.json object.

To test Doppler startup loading, create a read-only Doppler service token scoped to the wojticore-desktop / prd config and export DOPPLER_TOKEN, DOPPLER_PROJECT, and DOPPLER_CONFIG. Do not put a Google service account key in Doppler; Cloud Run ADC and local ADC are used for GCS.

## Frontend

    cd frontend
    npm ci
    npm run check
    npm run build
    npm run preview

Astro outputs static files to frontend/dist; Wrangler serves that folder as Worker static assets. The QML preview and wallpaper are visual-only website content. The real desktop shell uses the QML sources under packages/.

## Arch package

On Arch Linux, install build tools and create/install the package:

    sudo pacman -Syu --needed base-devel git curl
    makepkg -si

The package installs the QML modules, an isolated Hyprland Lua configuration, and a login-manager session entry. `glass-session` creates `~/.config/wojticore-glass/hyprland.lua` only when it is absent, then starts Hyprland with that separate file. It leaves the standard `~/.config/hypr/` configuration in place.

The release installer accepts `--channel stable` or `--channel development` (Stable is the default). `installer/install.sh` and `frontend/public/install.sh` must remain identical. The installer retrieves the selected x86_64 release manifest, validates its HTTPS artifact URL and checksum, verifies the downloaded package, then installs it with pacman. It installs `curl` and `jq` through pacman when needed.

## Quickshell

Install the Arch Quickshell package, then test the shell with:

    quickshell -p packages/glass-shell/files/Shell.qml

For local component imports, add each packages/*/files QML directory to QML_IMPORT_PATH, or install the PKGBUILD. Super+Space opens the application launcher and Super+I opens desktop settings. The launcher lists installed XDG applications, and the dock combines available favorites with open windows. Settings for appearance and the main display are stored by Qt settings and apply to the shell panels.
