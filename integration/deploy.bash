# Sourced by install.sh after the main dotfile links are in place.
copy_template() {
  local source="$1" destination="$2" tmp
  if (( DRY_RUN )); then log "[dry-run] Render $destination"; return; fi
  mkdir -p "$(dirname "$destination")"
  tmp=$(mktemp "$destination.XXXXXX")
  awk -v home="$HOME" '{gsub(/@HOME@/,home);print}' "$source" > "$tmp"
  chmod 644 "$tmp"
  if cmp -s "$tmp" "$destination"; then rm -f "$tmp"; return; fi
  backup_target_if_needed "$destination" "$source"
  mv -f "$tmp" "$destination"
}

deploy_desktop() {
  local assets="$DOTFILES_DIR/integration" share="$HOME/.local/share" src dst
  local dbus="$HOME/.local/share/dbus-1/services"
  for src in "$DOTFILES_DIR"/applications/*.desktop; do
    copy_template "$src" "$share/applications/${src##*/}"
  done
  copy_template "$DOTFILES_DIR/systemd/user/waybar.service" "$HOME/.config/systemd/user/waybar.service"
  # The offline copy includes the desktop and coding fonts for hosts without the Arch packages.
  for family in IBMPlexSans FiraCode FiraCodeNerdFontMono; do
    if [[ -d "$DOTFILES_DIR/fonts/$family" && ! -e "$share/fonts/$family" && ! -f "/usr/share/fonts/TTF/$family-Regular.ttf" ]]; then
      link_path "$DOTFILES_DIR/fonts/$family" "$share/fonts/$family"
    fi
  done
  # Offline archive assets are optional. Leave existing extension installs alone.
  for src in "$DOTFILES_DIR"/offline/zed/*; do
    [[ -d "$src" ]] || continue
    dst="$share/zed/extensions/installed/${src##*/}"
    if [[ ! -e "$dst" ]]; then
      run mkdir -p "$(dirname "$dst")"
      run cp -a "$src" "$dst"
    fi
  done
  if have_cmd fc-cache; then run fc-cache "$share/fonts"; fi
  if have_cmd update-desktop-database; then run update-desktop-database "$share/applications"; fi
  run mkdir -p "$HOME/Pictures/Screenshots"
  copy_template "$assets/gtkrc-2.0" "$HOME/.gtkrc-2.0"
  copy_template "$assets/index.theme" "$share/icons/default/index.theme"
  copy_template "$assets/portals.conf" "$HOME/.config/xdg-desktop-portal/portals.conf"
  # Explicitly select Mako when both packages advertise the notification name.
  if [[ -e /usr/share/dbus-1/services/org.knopwob.dunst.service ]]; then
    copy_template "$assets/org.freedesktop.Notifications.service" "$dbus/org.freedesktop.Notifications.service"
  fi
  if [[ $(readlink "$dbus/org.knopwob.dunst.service" || true) == /dev/null ]]; then
    run mkdir -p "$BACKUP_DIR"
    run mv "$dbus/org.knopwob.dunst.service" "$BACKUP_DIR/dunst-null-link"
  fi
  if [[ ! -e "$HOME/.shell_common" ]]; then
    copy_template "$assets/shell_common" "$HOME/.shell_common"
  fi
  if [[ ! -e "$HOME/.config/helium-browser-flags.conf" ]]; then
    copy_template "$assets/helium-browser-flags.conf" "$HOME/.config/helium-browser-flags.conf"
  fi
  if [[ -e "$HOME/.Xresources" ]]; then
    if (( ! DRY_RUN )); then
      local tmp
      tmp=$(mktemp "$HOME/.Xresources.XXXXXX")
      awk '!/^[[:space:]]*Xcursor[.](theme|size)[[:space:]]*:/' "$HOME/.Xresources" > "$tmp"
      cat "$assets/Xresources" >> "$tmp"
      if ! cmp -s "$tmp" "$HOME/.Xresources"; then
        backup_target_if_needed "$HOME/.Xresources" "$assets/Xresources"
        mv "$tmp" "$HOME/.Xresources"
      else rm -f "$tmp"; fi
    fi
  else
    copy_template "$assets/Xresources" "$HOME/.Xresources"
  fi
}

enable_desktop_services() {
  run systemctl --user daemon-reload || warn "Reload user units after logging in"
  if (( REPLACE_CONFLICTS )) && [[ -e /usr/lib/systemd/user/dunst.service ]]; then
    run systemctl --user mask dunst.service || warn "Check Dunst activation"
  fi
  local unit
  for unit in waybar.service mako.service foot-server.socket; do
    run systemctl --user enable "$unit" || warn "Could not enable $unit"
  done
}
