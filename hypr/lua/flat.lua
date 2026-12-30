-- Flat mode: no gaps, square corners, no shadow. Borders stay as in window.lua.
-- Super + Shift + G toggles it. The state file keeps the choice across logins.
local state = os.getenv("HOME") .. "/.cache/hypr-flat-mode"

local file = io.open(state, "r")
if file then
    file:close()
    hl.config({
        general = {
            gaps_in = 0,
            gaps_out = 0,
        },
        decoration = {
            rounding = 0,
            shadow = { enabled = false },
        },
    })
end

hl.bind("SUPER + SHIFT + G",
    hl.dsp.exec_cmd("f=~/.cache/hypr-flat-mode; if [ -e $f ]; then rm $f; else touch $f; fi; hyprctl reload"),
    { desc = "Toggle flat mode (no gaps, square corners)" })
