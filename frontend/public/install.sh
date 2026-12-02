#!/usr/bin/env bash
set -euo pipefail

if [[ "$(id -u)" -eq 0 ]]; then
  echo 'Run this installer as your regular user; makepkg will request sudo when needed.' >&2
  exit 1
fi
[[ -r /etc/os-release ]] || { echo 'Cannot identify this Linux distribution.' >&2; exit 1; }
. /etc/os-release
[[ "${ID:-}" == arch || " ${ID_LIKE:-} " == *" arch "* ]] || { echo 'Wojticore Glass currently supports Arch Linux and Arch-based distributions only.' >&2; exit 1; }
for command_name in curl tar pacman sudo; do
  command -v "$command_name" >/dev/null || { echo "Required command not found: $command_name" >&2; exit 1; }
done

work_dir="$(mktemp -d "${TMPDIR:-/tmp}/wojticore-glass.XXXXXXXX")"
trap 'rm -rf "$work_dir"' EXIT
archive="$work_dir/source.tar.gz"
curl --fail --location --silent --show-error --retry 3 \
  'https://github.com/wmatewski/wojticore-desktop/archive/refs/heads/main.tar.gz' \
  --output "$archive"
tar -xzf "$archive" --strip-components=1 -C "$work_dir"
cd "$work_dir"
[[ -f PKGBUILD && -f packages/glass-shell/files/Shell.qml ]] || { echo 'The downloaded source archive is incomplete.' >&2; exit 1; }

printf 'Refreshing Arch packages and installing build tools. Review pacman changes before accepting.\n'
sudo pacman -Syu --needed base-devel
command -v makepkg >/dev/null || { echo 'makepkg was not installed with base-devel.' >&2; exit 1; }
makepkg --syncdeps --install --noconfirm

printf '\nWojticore Glass is installed. Choose “Glass Desktop” in your login manager.\n'
printf 'The session uses a separate ~/.config/wojticore-glass/ configuration.\n'
