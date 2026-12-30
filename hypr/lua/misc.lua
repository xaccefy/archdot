hl.config({
    misc = {
        vrr = 0, -- off: prevents fullscreen video stutter on eDP-1
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        key_press_enables_dpms = true,
        mouse_move_enables_dpms = true,
        animate_manual_resizes = false,
        animate_mouse_windowdragging = false,
        enable_anr_dialog = false,
    },

    cursor = {
        no_hardware_cursors = 0, -- hardware cursor plane cuts compositing cost
        enable_hyprcursor = false,
    },

    render = {
        direct_scanout = 0, -- keeps Helium zero-copy fullscreen video from blacking out
    },

    debug = {
        vfr = true,          -- variable frame rate: 0 redraws when screen is idle
        disable_logs = true, -- stop continuous disk log writes
        damage_tracking = 2, -- full damage tracking: only redraw changed regions
    },
})
