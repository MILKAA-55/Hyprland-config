
---@module 'hl'

hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")

hl.env("XCURSOR_SIZE", 24)

hl.config({
    cursor = {
        no_hardware_cursors = false,
    },
})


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
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
    decoration = {
        rounding = 5,
        active_opacity = 1.0,
        inactive_opacity = 0.94,
        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            new_optimizations = true,
            xray = false,
        },
    },
})

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 3,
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
hl.animation({ leaf = "fade", enabled = true, speed = 2, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "default" })

-- --- Keybinds ---

-- Fullscreen

hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = 1 }))

-- Navigation with numeric keypad 0

hl.bind("KP_Insert", hl.dsp.window.cycle_next())

hl.bind("KP_Insert", hl.dsp.window.fullscreen({ mode = 1 }))

hl.bind("SUPER + A", hl.dsp.exec_cmd("/home/milkaa/.config/rofi/menu.sh"))

-- A menu for reboot, shutdown and configure the Wifi and Bluetooth.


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

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })  -- SUPER + click Left: move
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })  -- SUPER + click Right: resize

hl.bind("SUPER + SHIFT + G", hl.dsp.window.fullscreen_state({ internal = 0, client = 2, action = "set" }))

hl.bind("SUPER + G", hl.dsp.window.fullscreen_state({ internal = 0, client = 0, action = "set" }))


-- Autostart
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    -- hl.exec_cmd("swaybg -i/home/milkaa/Téléchargements/wallpaper2.jpeg")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")
    hl.exec_cmd("exec-once = dunst")
--  hl.bind("XF86AudioMute", hl.dsp.exec_cmd("~/.config/hypr/scripts/mute.sh"), { locked = true })
end)

local wp_dir = "/home/milkaa/Téléchargements/Wallpaper"
local wp_mon = "eDP-1"
local wp_index = 0

local function cycle_wallpaper(step)
    
    local files = {}
    local p = io.popen('find "' .. wp_dir .. '" -maxdepth 1 -type f | sort')
    if not p then return end
    for file in p:lines() do
        local ext = (file:match("%.([^./]+)$") or ""):lower()
        if ext == "png" or ext == "jpg" or ext == "jpeg"
            or ext == "webp" or ext == "jxl" then
            table.insert(files, file)
        end
    end
    p:close()

    if #files == 0 then return end

    
    wp_index = (wp_index - 1 + step) % #files + 1
    hl.exec_cmd(string.format(
        'hyprctl hyprpaper wallpaper "%s, %s, cover"',
        wp_mon, files[wp_index]))
end

hl.bind("SUPER + right", function() cycle_wallpaper(1) end)
hl.bind("SUPER + left",  function() cycle_wallpaper(-1) end)

hl.bind("SUPER + B", hl.dsp.exec_cmd("~/.config/hypr/scripts/bleu/bleu.sh"))
hl.bind("Super + W", hl.dsp.exec_cmd("~/scripts/waybar-reload.sh"))