#!/usr/bin/env bash
set -euo pipefail

channel=stable
while (($#)); do
  case "$1" in
    --channel)
      (($# >= 2)) || { echo 'Usage: install.sh [--channel stable|development]' >&2; exit 2; }
      channel="$2"
      shift 2
      ;;
    --channel=*) channel="${1#*=}"; shift ;;
    -h|--help) printf 'Usage: install.sh [--channel stable|development]\n'; exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done
[[ "$channel" == stable || "$channel" == development ]] || { echo 'Channel must be stable or development.' >&2; exit 2; }

if [[ "$(id -u)" -eq 0 ]]; then
  echo 'Run this installer as your regular user; pacman will request administrator access when needed.' >&2
  exit 1
fi
[[ -r /etc/os-release ]] || { echo 'Cannot identify this Linux distribution.' >&2; exit 1; }
. /etc/os-release
[[ "${ID:-}" == arch || " ${ID_LIKE:-} " == *" arch "* ]] || { echo 'Wojticore Glass currently supports Arch Linux and Arch-based distributions only.' >&2; exit 1; }
for command_name in pacman sudo sha256sum; do
  command -v "$command_name" >/dev/null || { echo "Required command not found: $command_name" >&2; exit 1; }
done

printf 'Refreshing Arch packages and installing download tools. Review pacman changes before accepting.\n'
sudo pacman -Syu --needed curl jq </dev/tty
for command_name in curl jq; do
  command -v "$command_name" >/dev/null || { echo "Required command not found: $command_name" >&2; exit 1; }
done

work_dir="$(mktemp -d "${TMPDIR:-/tmp}/wojticore-glass.XXXXXXXX")"
trap 'rm -rf "$work_dir"' EXIT
manifest="$work_dir/manifest.json"
package="$work_dir/wojticore-glass.pkg.tar.zst"
curl --fail --location --silent --show-error --retry 3 \
  "https://api.desktop.wojticore.eu/v1/releases/latest?channel=${channel}&architecture=x86_64" \
  --output "$manifest"
url="$(jq -er '.packages[0].url' "$manifest")"
sha="$(jq -er '.packages[0].sha256' "$manifest")"
[[ "$sha" =~ ^[[:xdigit:]]{64}$ ]] || { echo 'The release manifest has an invalid SHA-256 checksum.' >&2; exit 1; }
[[ "$url" == https://* ]] || { echo 'The release manifest contains a non-HTTPS package URL.' >&2; exit 1; }
curl --fail --location --silent --show-error --retry 3 "$url" --output "$package"
echo "$sha  $package" | sha256sum --check --status || { echo 'Package checksum verification failed.' >&2; exit 1; }

printf 'Installing the verified %s release. Review pacman changes before accepting.\n' "$channel"
sudo pacman -U --needed "$package" </dev/tty

printf '\nWojticore Glass is installed. Choose “Glass Desktop” in your login manager.\n'
printf 'The session uses a separate ~/.config/wojticore-glass/ configuration.\n'
