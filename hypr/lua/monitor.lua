hl.monitor({
    output = "eDP-1",
    mode = "1920x1080@120.02", -- native panel mode: no scaling, sharp text
    position = "0x0",
    scale = 1,
})

-- DP-1 is the real external (USB-C path): extend above laptop when plugged in
-- (no continuous mirror frame copy overhead).
hl.monitor({
    output = "DP-1",
    mode = "2560x1440@60",
    scale = 1,
    position = "0x-1440",
})

-- HDMI-A-1 is wired to the NVIDIA dGPU and forced on by video=HDMI-A-1:e.
-- Mirroring it copies every frame across GPUs (burns a full CPU core).
hl.monitor({
    output = "HDMI-A-1",
    disabled = true,
})
