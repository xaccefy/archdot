local mainMod = "SUPER"

hl.bind(mainMod .. " + RETURN",
    hl.dsp.exec_cmd("~/.config/scripts/terminal.sh"), { desc = "Terminal (Foot)" })

hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("~/.config/hypr/scripts/helium.sh --new-window"),
    { desc = "Browser (Helium)" })
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("~/.config/hypr/scripts/helium.sh --incognito"),
    { desc = "Browser (Helium, Incognito)" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("thunar"), { desc = "File Explorer (Thunar)" })
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("zed"), { desc = "Zed" })
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("webcord"), { desc = "WebCord" })

hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { desc = "Kill active window" })
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized" }),
    { desc = "Maximize active window (keep bar/gaps)" })
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }),
    { desc = "Set active window to fullscreen" })
hl.bind(mainMod .. " + T", function()
    local win = hl.get_active_window()
    if not win then return end
    local was_floating = win.floating
    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
    if not was_floating then
        local mon = hl.get_active_monitor()
        local scale = (mon and mon.scale and mon.scale > 0) and mon.scale or 1
        local w = mon and math.floor((mon.width / scale) * 0.62) or 1500
        local h = mon and math.floor((mon.height / scale) * 0.68) or 920
        hl.dispatch(hl.dsp.window.resize({ x = w, y = h, exact = true }))
        hl.dispatch(hl.dsp.window.center())
    end
end, { desc = "Toggle floating (resize & center)" })
hl.bind(mainMod .. " + S", hl.dsp.layout("swapwithmaster"), { desc = "Swap window with master" })
hl.bind(mainMod .. " + V", hl.dsp.layout("orientationnext"), { desc = "Rotate master position" })
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.layout("orientationprev"), { desc = "Rotate master position back" })
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, desc = "Move window with the mouse" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, desc = "Resize window with the mouse" })

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }), { desc = "Focus window left" })
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }), { desc = "Focus window down" })
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }), { desc = "Focus window up" })
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }), { desc = "Focus window right" })

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }), { desc = "Move window left" })
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }), { desc = "Move window down" })
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }), { desc = "Move window up" })
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }), { desc = "Move window right" })

-- i3-style keyboard resize (Super + Alt + h/j/k/l)
hl.bind(mainMod .. " + ALT + H", hl.dsp.window.resize({ x = -40, y = 0 }), { repeating = true, desc = "Resize window narrower" })
hl.bind(mainMod .. " + ALT + L", hl.dsp.window.resize({ x = 40, y = 0 }), { repeating = true, desc = "Resize window wider" })
hl.bind(mainMod .. " + ALT + K", hl.dsp.window.resize({ x = 0, y = -40 }), { repeating = true, desc = "Resize window shorter" })
hl.bind(mainMod .. " + ALT + J", hl.dsp.window.resize({ x = 0, y = 40 }), { repeating = true, desc = "Resize window taller" })
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("~/.config/waybar/scripts/dnd.sh toggle"), { desc = "Toggle Do Not Disturb" })
-- SIGUSR1 toggles waybar visibility without killing it.
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("systemctl --user kill --kill-whom=main --signal=USR1 waybar.service"), { desc = "Toggle waybar" })

hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshot.sh"), { desc = "Screenshot menu" })
hl.bind("Print", hl.dsp.exec_cmd("grimblast copy area"), { desc = "Screenshot area to clipboard" })
hl.bind("CTRL + Print", hl.dsp.exec_cmd("grimblast copy output"), { desc = "Screenshot fullscreen to clipboard" })
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("~/.config/hypr/scripts/logout.sh"),
    { desc = "Start wlogout" })
hl.bind(mainMod .. " + SPACE",
    hl.dsp.exec_cmd("~/.config/hypr/scripts/launcher.sh"),
    { desc = "Open unified launcher (apps, commands, tools)" })
hl.bind(mainMod .. " + CTRL + H", hl.dsp.exec_cmd("~/.config/hypr/scripts/keybindings.sh"), { desc = "Show keybindings" })
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("~/.config/waybar/scripts/launch.sh"), { desc = "Reload waybar" })
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"), { desc = "Reload hyprland config" })
hl.bind(mainMod .. " + CTRL + C", hl.dsp.exec_cmd("~/.config/scripts/cliphist.sh"), { desc = "Open clipboard manager" })

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { desc = "Open workspace " .. i })
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }),
        { desc = "Move active window to workspace " .. i })
end
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { desc = "Open next workspace" })
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { desc = "Open previous workspace" })
hl.bind(mainMod .. " + CTRL + down", hl.dsp.focus({ workspace = "empty" }), { desc = "Open the next empty workspace" })

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -q s +10%"),
    { locked = true, repeating = true, desc = "Increase brightness by 10%" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -q s 10%-"),
    { locked = true, repeating = true, desc = "Reduce brightness by 10%" })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume --limit=1.0 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true, desc = "Increase volume by 5%" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume --limit=1.0 @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true, desc = "Reduce volume by 5%" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true, repeating = true, desc = "Toggle mute" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, desc = "Audio play pause" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl pause"), { locked = true, desc = "Audio pause" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, desc = "Audio next" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, desc = "Audio previous" })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true, repeating = true, desc = "Toggle microphone" })
hl.bind("XF86Calculator", hl.dsp.exec_cmd("qalculate-gtk"), { desc = "Open calculator" })
hl.bind("XF86ScreenSaver", hl.dsp.exec_cmd("hyprlock"), { locked = true, desc = "Open screenlock" })

hl.bind(mainMod .. " + CTRL + W", hl.dsp.exec_cmd("~/.config/hypr/scripts/random_wallpaper.sh"),
    { desc = "Cycle to next wallpaper (sequential)" })

hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"), { locked = true })
