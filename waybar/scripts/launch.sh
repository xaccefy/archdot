#!/usr/bin/env bash
# Delegate reload/restart to systemd so render.sh runs and no duplicate supervisor loops spawn.
exec systemctl --user reload-or-restart waybar.service
