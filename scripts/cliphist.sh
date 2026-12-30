#!/usr/bin/env bash
set -euo pipefail
item=$(cliphist list | rofi -dmenu -no-custom -i -replace -theme "$HOME/.config/rofi/launchers/type-1/style-11.rasi") || exit 0
[[ -n $item ]] || exit 0
printf '%s\n' "$item" | cliphist decode | wl-copy
