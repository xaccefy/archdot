#!/usr/bin/env bash
# CPU, temperature, memory and swap for the custom/stats tooltip.
# Runs for as long as waybar does and prints one JSON line every 3 seconds.
set -u

temp_file=""
for d in /sys/class/hwmon/hwmon*; do
    [[ $(<"$d/name") == coretemp ]] && temp_file="$d/temp1_input"
done

prev_total=0 prev_idle=0
while :; do
    read -r _ user nice system idle iowait irq softirq steal _ < /proc/stat
    total=$((user + nice + system + idle + iowait + irq + softirq + steal))
    idle=$((idle + iowait))
    dt=$((total - prev_total))
    cpu=$((dt > 0 ? 100 * (dt - idle + prev_idle) / dt : 0))
    prev_total=$total prev_idle=$idle

    while read -r key value _; do
        case $key in
            MemTotal:) mt=$value ;; MemAvailable:) ma=$value ;;
            SwapTotal:) st=$value ;; SwapFree:) sf=$value ;;
        esac
    done < /proc/meminfo

    temp="n/a"
    [[ -r $temp_file ]] && temp="$(($(<"$temp_file") / 1000))°C"

    # Sizes in tenths of a GiB, so no external tools are needed.
    mu=$(((mt - ma) * 10 / 1048576)) mx=$((mt * 10 / 1048576)) su=$(((st - sf) * 10 / 1048576))
    printf '{"text":"\uf2db","tooltip":"cpu   %3d%%\\ntemp  %s\\nmem   %3d%%  %d.%d / %d.%d GiB\\nswap        %d.%d GiB"}\n' \
        "$cpu" "$temp" $((100 * (mt - ma) / mt)) $((mu / 10)) $((mu % 10)) $((mx / 10)) $((mx % 10)) $((su / 10)) $((su % 10)) || exit 0
    sleep 3
done
