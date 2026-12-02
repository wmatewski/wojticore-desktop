pkgname=wojticore-glass
pkgver=0.2.1alpha1
pkgrel=1
pkgdesc='Wojticore Glass desktop session for Arch Linux and Hyprland'
arch=('x86_64')
url='https://github.com/wmatewski/wojticore-desktop'
license=('MIT')
depends=(
  'hyprland>=0.55'
  'quickshell>=0.2'
  'qt6-declarative'
  'swaybg'
  'kitty'
  'xdg-desktop-portal-hyprland'
  'xdg-desktop-portal-gtk'
)
optdepends=(
  'firefox: browser favorite in the dock'
  'thunar: file manager favorite in the dock'
)
source=()
sha256sums=()

package() {
  local share_dir="$pkgdir/usr/share/wojticore-glass"
  local qml_dir="$share_dir/qml"

  install -d "$pkgdir/usr/bin" \
    "$pkgdir/usr/share/wayland-sessions" \
    "$pkgdir/usr/share/licenses/$pkgname" \
    "$qml_dir/GlassUI" "$qml_dir/GlassTopbar" "$qml_dir/GlassDock" \
    "$qml_dir/GlassLauncher" "$qml_dir/GlassSettings"

  install -m755 "$startdir/packages/glass-hyprland-config/files/glass-session" "$pkgdir/usr/bin/glass-session"
  install -m644 "$startdir/packages/glass-hyprland-config/files/glass.desktop" "$pkgdir/usr/share/wayland-sessions/glass.desktop"
  install -m644 "$startdir/packages/glass-hyprland-config/files/default-hyprland.lua" "$share_dir/default-hyprland.lua"
  install -m644 "$startdir/packages/glass-hyprland-config/files/glass-wallpaper.png" "$share_dir/glass-wallpaper.png"
  install -m644 "$startdir/LICENSE" "$pkgdir/usr/share/licenses/$pkgname/LICENSE"

  install -m644 "$startdir/packages/glass-ui/files/"* "$qml_dir/GlassUI/"
  install -m644 "$startdir/packages/glass-topbar/files/"* "$qml_dir/GlassTopbar/"
  install -m644 "$startdir/packages/glass-dock/files/"* "$qml_dir/GlassDock/"
  install -m644 "$startdir/packages/glass-launcher/files/"* "$qml_dir/GlassLauncher/"
  install -m644 "$startdir/packages/glass-settings/files/"* "$qml_dir/GlassSettings/"
}
