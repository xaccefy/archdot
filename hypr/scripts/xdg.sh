#!/usr/bin/env bash
# Fast D-Bus + systemd environment sync (no forced portal stop/start login delay).
set -eu

export GTK_THEME="Graphite-Dark-compact"
export XCURSOR_THEME="Bibata-Modern-Ice"
export XCURSOR_SIZE="16"
export ELECTRON_OZONE_PLATFORM_HINT="auto"
export OZONE_PLATFORM="auto"
export QT_SCALE_FACTOR="1"

vars=(
    WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP XDG_SESSION_TYPE
    XDG_RUNTIME_DIR DISPLAY GTK_THEME GDK_BACKEND QT_QPA_PLATFORM
    QT_QPA_PLATFORMTHEME QT_STYLE_OVERRIDE QT_SCALE_FACTOR ELECTRON_OZONE_PLATFORM_HINT
    OZONE_PLATFORM XCURSOR_THEME XCURSOR_SIZE
)
present=()
for var in "${vars[@]}"; do
    [[ -v $var ]] && present+=("$var")
done
dbus-update-activation-environment --systemd "${present[@]}"
