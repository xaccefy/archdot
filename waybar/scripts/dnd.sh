#!/usr/bin/env bash
# Do Not Disturb for the waybar bell: mako renders nothing while it is on.
#
# mako has no dnd flag of its own, so "on" here means the mode set contains
# [mode=do-not-disturb] (invisible=1, in ~/.config/mako/config) -- mako then
# receives notifications silently, so history and `makoctl restore` still work.
# The mode set lives inside the mako process, not on disk: makoctl is the only
# state, which is why a waybar restart can never desync the bell from reality
# and why there is no state file to keep in sync here.
#
# Usage: dnd.sh [toggle|on|off|status]     (no argument = toggle)
#   status         print the custom/dnd module JSON for waybar
#   on/off/toggle  change state, then signal waybar to re-run status
set -euo pipefail

MODE=do-not-disturb
SIGNAL=8
# Glyphs as raw UTF-8 bytes, not $'\U000F009A': bash cannot encode a
# codepoint above 127 in the C locale and then prints the escape verbatim,
# which is how the module renders under a stripped environment.
BELL=$(printf '\363\260\202\232')      # nf-md-bell      U+F009A
BELL_OFF=$(printf '\363\260\202\233')  # nf-md-bell_off  U+F009B

# makoctl always lists the implicit "default" mode first, so match exactly.
is_on() { makoctl mode 2>/dev/null | grep -qx "$MODE"; }
# waybar's custom module re-runs exec on this realtime signal (config "signal").
poke_bar() { pkill -u "$UID" -RTMIN+"$SIGNAL" -x waybar 2>/dev/null || true; }

case "${1:-toggle}" in
    status)
        if is_on; then
            printf '{"text":"%s","class":"on","tooltip":"Do Not Disturb: ON — nothing is shown\\nLeft click: toggle   Right click: dismiss all"}\n' "$BELL_OFF"
        else
            printf '{"text":"%s","class":"off","tooltip":"Do Not Disturb: off\\nLeft click: toggle   Right click: dismiss all"}\n' "$BELL"
        fi
        ;;
    on)
        # Already-visible popups are not affected by the mode, so clear them:
        # "blocks all notifications" should mean from this moment, not from
        # the next one.
        makoctl mode -a "$MODE"
        makoctl dismiss -a || true
        poke_bar
        ;;
    off)
        makoctl mode -r "$MODE"
        poke_bar
        ;;
    toggle)
        if is_on; then exec "$0" off; else exec "$0" on; fi
        ;;
    *)
        printf 'usage: %s [toggle|on|off|status]\n' "$(basename "$0")" >&2
        exit 2
        ;;
esac
