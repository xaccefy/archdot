hl.config({
    decoration = {
        -- macOS look: large continuous corners with a soft drop shadow.
        rounding = 11,
        rounding_power = 2.4,
        shadow = {
            enabled = true,
            range = 21,
            render_power = 3,
            offset = { 0, 6 },
            color = "rgba(00000073)",
            color_inactive = "rgba(00000040)",
        },
        blur = {
            enabled = true,
            size = 4,
            passes = 3,
            ignore_opacity = true,
            new_optimizations = true,
            brightness = 0.9,
            contrast = 1.05,
            noise = 0.015,
            vibrancy = 0.15,
        },
        dim_inactive = false,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        fullscreen_opacity = 1.0,
    },
})

-- Frosted glass behind popups. ignore_alpha keeps blur out of rounded corners.
hl.layer_rule({ match = { namespace = "^(rofi|notifications|logout_dialog)$" }, blur = true, ignore_alpha = 0.3 })
hl.layer_rule({ match = { namespace = "^waybar$" }, blur = true, blur_popups = true, ignore_alpha = 0.05 })
