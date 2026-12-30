#!/usr/bin/env bash
# The running Foot server keeps its original config. Pass the current font
# options to new windows without restarting shells in existing windows.
set -eu
args=()
while IFS= read -r line; do
    case "$line" in
        font=*|font-bold=*|font-italic=*|font-bold-italic=*) args+=(-o "$line") ;;
    esac
done < "$HOME/.config/foot/foot.ini"
footclient -N -s "$XDG_RUNTIME_DIR/foot.sock" "${args[@]}" || exec foot
