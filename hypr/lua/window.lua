hl.config({
    general = {
        -- macOS look: small gaps and a hairline translucent edge.
        gaps_in = 4,
        gaps_out = 8,
        border_size = 1,
        col = {
            active_border = "rgba(ffffff38)",
            inactive_border = "rgba(ffffff1a)",
        },
        -- dwm-style snap: floating windows snap to monitor edges and sibling
        -- windows within 24px while dragging.
        snap = {
            enabled = true,
            window_gap = 24,
            monitor_gap = 24,
        },
        layout = "master",
    },
})

hl.window_rule({ match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false }, no_focus = true })

hl.window_rule({ match = { fullscreen = 1 }, idle_inhibit = "fullscreen" })

hl.window_rule({
    match = { title = "^(Picture-in-Picture)$" },
    float = true,
    pin = true,
    size = { 450, 254 },
    keep_aspect_ratio = true,
    border_size = 0,
    move = { "(monitor_w-window_w-30)", "(monitor_h*0.04)" },
})

hl.window_rule({ match = { title = "^(Open File)(.*)$" }, float = true })
hl.window_rule({ match = { title = "^(Save File)(.*)$" }, float = true })
hl.window_rule({ match = { title = "^(Choose File)(.*)$" }, float = true })
hl.window_rule({ match = { title = "^(File Upload)(.*)$" }, float = true })
hl.window_rule({ match = { title = "^(Select a File)(.*)$" }, float = true })
hl.window_rule({ match = { title = "^(Select Folder)(.*)$" }, float = true })
hl.window_rule({ match = { title = "^(Open Folder)(.*)$" }, float = true })
hl.window_rule({ match = { title = "^(Confirm to replace files)(.*)$" }, float = true })
hl.window_rule({ match = { title = "^(Authentication Required)(.*)$" }, float = true })

hl.window_rule({
    match = { class = "^(xdg-desktop-portal-gtk|xdg-desktop-portal)$" },
    float = true,
    center = 1,
    size = { 780, 540 },
})

hl.window_rule({
    match = { class = "^(pavucontrol)$" },
    float = true,
    center = 1,
    size = { 675, 420 },
})

hl.window_rule({
    match = { class = "^(nm-connection-editor)$" },
    float = true,
    center = 1,
    size = { 720, 510 },
})

hl.window_rule({
    match = { class = "^(blueman-manager)$" },
    float = true,
    center = 1,
    size = { 735, 525 },
})

-- Maximized windows sit flush under the bar: no corner cut-outs, edge or shadow.
hl.window_rule({
    match = { workspace = "f[1]", float = false },
    rounding = 0,
    border_size = 0,
    no_shadow = true,
})
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })
