#!/usr/bin/env bash
# Sets the hyprlock accent colour. hyprlock reads it on the next lock.
# Usage: theme.sh {dwm|blue|teal|mauve}
set -euo pipefail

case "${1:-}" in
  dwm)   RGB="0, 85, 119" ;;
  blue)  RGB="120, 169, 255" ;;
  teal)  RGB="8, 189, 186" ;;
  mauve) RGB="198, 160, 246" ;;
  *) echo "Usage: $0 {dwm|blue|teal|mauve}" >&2; exit 1 ;;
esac

HL="$HOME/.config/hypr/hyprlock.conf"
PATTERN='^(\$accent[[:space:]]*=[[:space:]]*rgba\()[0-9]+, [0-9]+, [0-9]+'
grep -qE "$PATTERN" "$HL" || { echo "missing \$accent in $HL" >&2; exit 1; }
sed -i -E "s/$PATTERN/\1$RGB/" "$HL"
echo "Lock screen accent: $1"
