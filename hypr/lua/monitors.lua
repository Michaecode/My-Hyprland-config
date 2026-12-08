-- Monitor layout
-- Preserves the monitor names, preferred modes, positions and transform
-- from the original Hyprland configuration.

hl.monitor({
    output = "HDMI-A-5",
    mode = "preferred",
    position = "0x-550",
    scale = 1,
    transform = 1,
})

hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

hl.monitor({
    output = "DP-1",
    mode = "1680x1050@60",
    position = "auto",
    scale = 1,
})
