#!/usr/bin/env bash
# Select by row index so duplicate titles still focus the right window.
set -euo pipefail
clients=$(hyprctl -j clients | jq -c '
  map(select(.mapped and (.hidden | not) and (.address | test("^0x[0-9a-fA-F]+$"))))
  | sort_by(.focusHistoryID)
')
[[ $clients != '[]' ]] || exit 0
rows=$(jq -r '.[] | [.workspace.name, .class, .title] | map(gsub("[[:cntrl:]]"; " ")) | join("    ")' <<< "$clients")
index=$(rofi -dmenu -i -no-custom -format i -p Windows \
  -theme "$HOME/.config/rofi/launchers/type-1/glass-compact.rasi" <<< "$rows") || exit 0
[[ $index =~ ^[0-9]+$ ]] || exit 0
address=$(jq -er --argjson i "$index" '.[$i].address' <<< "$clients")
hyprctl eval "hl.dispatch(hl.dsp.focus({window = 'address:$address'}))" >/dev/null
