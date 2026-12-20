-- https://github.com/Prateek-squadron/hyprconf2lua
-- Manual review may be needed for complex directives

---@module 'hl'
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")

hl.env("XCURSOR_SIZE", 24)

hl.config({
    cursor = {
        no_hardware_cursors = false,
    },
})

-- --- Autostart ---




hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1.20,
})

hl.config({
    input = {
        kb_layout = "fr",
        numlock_by_default = true,
    },
})

hl.config({
    decoration = {
        rounding = 8,
        active_opacity = 1.0,
        inactive_opacity = 0.8,
        blur = {
            enabled = true,
            size = 8,
            passes = 1,
            new_optimizations = true,
            xray = false,
        },
    },
})

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 1,
        col = {
            active_border = "rgba(ffffffff)",
        },
    },
})

hl.config({
    animations = {
        enabled = true,
    },
})
hl.curve("myBezier", {
    type = "bezier",
    points = { { 0.05, 0.9 }, { 0.1, 1.05 } },
})
hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "myBezier" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "default" })

-- --- Keybinds ---

-- Fullscreen

hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = 1 }))

-- Navigation with numeric keypad 0

hl.bind("KP_Insert", hl.dsp.window.cycle_next())

hl.bind("KP_Insert", hl.dsp.window.fullscreen({ mode = 1 }))

-- Launch app

hl.bind("SUPER + A", hl.dsp.exec_cmd("~/.config/hypr/scripts/radial-menu.sh"))

-- A menu for reboot, shutdown and configure the Wifi and Bluetooth.

-- The Bluetooth panel isn't working yet, but the Wifi panel is working perfectly. See /img/radial-menu.png.

hl.bind("SUPER + R", hl.dsp.exec_cmd("rofi -show drun -theme ~/.config/rofi/launcher.rasi -kb-cancel \"r,Escape\""))

-- A launcher for all the apps installed on the system. See /img/launcher-app.png.

hl.bind("SUPER + Q", hl.dsp.exec_cmd("kitty"))

hl.bind("SUPER + C", hl.dsp.window.close())

-- Captures d'écran (grim + slurp + wl-copy)

hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy"))

-- --- Contrôle du volume ---

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 1"), { repeating = true, locked = true })

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 1"), { repeating = true, locked = true })

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pamixer -t"), { locked = true })

-- Autostart
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaybg -i/home/milkaa/Téléchargements/wallpaper.jpeg")
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")
end)

