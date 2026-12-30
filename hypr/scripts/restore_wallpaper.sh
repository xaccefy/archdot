#!/usr/bin/env bash
# Ensure awww-daemon is up and responding before restoring the last wallpaper.
set -eu
if ! awww query >/dev/null 2>&1; then
    if ! pgrep -u "$UID" -x awww-daemon >/dev/null; then
        awww-daemon &
    fi
    for ((i=0; i<60; i++)); do
        awww query >/dev/null 2>&1 && break
        sleep 0.1
    done
fi
exec "$HOME/.config/hypr/scripts/random_wallpaper.sh" restore
