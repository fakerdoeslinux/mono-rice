#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.local/share/kde-rice-backup-$(date +%Y%m%d-%H%M%S)"

echo "==> Creating backup directory: $BACKUP_DIR"
mkdir -p "$BACKUP_DIR"

backup_if_exists() {
  local target="$1"
  if [[ -e "$target" ]]; then
    local rel="${target#"$HOME"/}"
    mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
    cp -a "$target" "$BACKUP_DIR/$rel"
  fi
}

echo "==> Backing up existing configs..."
for f in \
  kdeglobals plasmarc kwinrc kwinrulesrc plasmashellrc \
  plasma-org.kde.plasma.desktop-appletsrc kcminputrc dolphinrc konsolerc; do
  backup_if_exists "$HOME/.config/$f"
done

for d in gtk-3.0 gtk-4.0 ghostty fastfetch fontconfig; do
  backup_if_exists "$HOME/.config/$d"
done
backup_if_exists "$HOME/.config/fish/config.fish"

echo "==> Installing KDE configs..."
mkdir -p "$HOME/.config"
for f in "$REPO_DIR/kde/"*; do
  name="$(basename "$f")"
  sed "s|__HOME__|$HOME|g" "$f" > "$HOME/.config/$name"
done

echo "==> Installing color schemes, Aurorae themes, Plasma themes, fonts, and wallpapers..."
mkdir -p \
  "$HOME/.local/share/color-schemes" \
  "$HOME/.local/share/aurorae/themes" \
  "$HOME/.local/share/plasma/desktoptheme" \
  "$HOME/.local/share/fonts/iosevka" \
  "$HOME/.local/share/wallpapers"

cp -a "$REPO_DIR/color-schemes/." "$HOME/.local/share/color-schemes/"
cp -a "$REPO_DIR/aurorae/." "$HOME/.local/share/aurorae/themes/"
cp -a "$REPO_DIR/plasma-themes/." "$HOME/.local/share/plasma/desktoptheme/"
cp -a "$REPO_DIR/fonts/iosevka/." "$HOME/.local/share/fonts/iosevka/"
cp -a "$REPO_DIR/wallpapers/." "$HOME/.local/share/wallpapers/"

if command -v fc-cache >/dev/null 2>&1; then
  echo "==> Refreshing font cache..."
  fc-cache -f "$HOME/.local/share/fonts/iosevka"
fi

echo "==> Installing GTK, Ghostty, Fastfetch, Fish, and Fontconfig..."
mkdir -p \
  "$HOME/.config/gtk-3.0" \
  "$HOME/.config/gtk-4.0" \
  "$HOME/.config/ghostty" \
  "$HOME/.config/fastfetch" \
  "$HOME/.config/fish" \
  "$HOME/.config/fontconfig"

cp -a "$REPO_DIR/gtk-3.0/." "$HOME/.config/gtk-3.0/"
cp -a "$REPO_DIR/gtk-4.0/." "$HOME/.config/gtk-4.0/"
cp -a "$REPO_DIR/ghostty/config.ghostty" "$HOME/.config/ghostty/config.ghostty"
cp -a "$REPO_DIR/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
cp -a "$REPO_DIR/fish/config.fish" "$HOME/.config/fish/config.fish"
cp -a "$REPO_DIR/fontconfig/fonts.conf" "$HOME/.config/fontconfig/fonts.conf"

echo ""
echo "Done! Your previous configs were backed up to:"
echo "  $BACKUP_DIR"
echo ""
echo "Next steps:"
echo "  1. Install optional external assets: YAMIS icons, volantes_cursors"
echo "  2. Log out and log back in to KDE Plasma (Wayland) so all changes take effect."
