#!/usr/bin/env bash
set -eu
sleep 0.1
read -r w h < <(hyprctl -j monitors | jq -r '.[]|select(.focused)|[(.width/.scale|round),(.height/.scale|round)]|@tsv')
x=$((w * 690 / 2560))
y=$((h * 300 / 1440))
exec wlogout -b 2 -c 52 -r 38 -L "$x" -R "$x" -T "$y" -B "$y" -n
