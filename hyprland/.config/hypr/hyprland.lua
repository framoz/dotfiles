-- Hyprland config (Lua, Hyprland >= 0.57).
-- Ported from the old hyprland.conf + config/*.conf (hyprlang) setup.
-- Docs: https://wiki.hypr.land/configuring/
-- API stubs: /usr/share/hypr/stubs/hl.meta.lua
-- Check for errors without restarting: Hyprland --verify-config


------------------
---- MONITORS ----
------------------

-- 4K monitor stacked above the laptop screen, horizontally centered over it.
-- Positions are in *logical* pixels (post-scale):
--   HDMI-A-1 logical 3072x1728 at (0, 0)      (3840x2160 / 1.25)
--   eDP-1    logical 1920x1200 at (576, 1728) (centered: (3072-1920)/2)
hl.monitor({ output = "",         mode = "preferred",      position = "auto",     scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "3840x2160@120",  position = "0x0",      scale = 1.25 })
hl.monitor({ output = "eDP-1",    mode = "1920x1200@60",   position = "576x1728", scale = 1 })

-- Unscale XWayland
hl.config({ xwayland = { force_zero_scaling = true } })


---------------------
---- MY PROGRAMS ----
---------------------

local home             = os.getenv("HOME")
local terminal         = "alacritty --working-directory " .. home
local terminalFallback = "kitty -d " .. home
local fileManager      = "nautilus"
local menu             = "rofi -show drun"
local appLauncher      = "rofi -show drun"
local lockScreen       = "hyprlock"
local colorPicker      = "hyprpicker"
local browser          = "firefox"


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_THEME", "Adwaita")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Adwaita")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl setcursor Adwaita 24")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("waybar")
    hl.exec_cmd("dunst")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("wl-paste --watch cliphist store")
end)


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = 8,

        border_size = 2,

        col = {
            active_border   = { colors = { "rgba(c0caf5ee)", "rgba(7aa2f7ee)" }, angle = 45 },
            inactive_border = "rgba(1a1b26aa)",
        },

        resize_on_border = false,
        allow_tearing    = false,

        layout = "dwindle",
    },

    decoration = {
        rounding = 10,

        active_opacity   = 1.0,
        inactive_opacity = 0.88,

        shadow = {
            enabled      = true,
            range        = 12,
            render_power = 2,
            color        = "rgba(00000099)",
            offset       = "0 2",
        },

        blur = {
            enabled           = true,
            size              = 6,
            passes            = 3,
            new_optimizations = true,
            ignore_opacity    = true,
            vibrancy          = 0.2,
            vibrancy_darkness = 0.5,
        },
    },

    animations = {
        enabled = true,
    },

    -- Fractional scaling on the 4K monitor breaks the HW cursor; use SW cursors.
    cursor = {
        no_hardware_cursors = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
    },
})

hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}    } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}  } })

hl.animation({ leaf = "global",        enabled = true, speed = 5,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 4,   bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 3.5, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 3,   bezier = "easeOutQuint", style = "popin 80%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.5, bezier = "almostLinear", style = "popin 80%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.5, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.2, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 2.5, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3,   bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 2.5, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.2, bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.5, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.2, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 3,   bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 3,   bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 2.5, bezier = "almostLinear", style = "slide" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 5,   bezier = "quick" })


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "pt",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,
        sensitivity  = 0.1,

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "up", action = function()
    hl.exec_cmd(home .. "/.config/hypr/scripts/scratchpad-gesture.sh up")
end })
hl.gesture({ fingers = 3, direction = "down", action = function()
    hl.exec_cmd(home .. "/.config/hypr/scripts/scratchpad-gesture.sh down")
end })

hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"
local function key(mods, k)
    if mods == "" then return k end
    return mods .. " + " .. k
end
local M  = mainMod
local MS = mainMod .. " + SHIFT"

local exec = hl.dsp.exec_cmd

hl.bind(key(M, "Q"),  exec(terminal))
hl.bind(key(MS, "Q"), exec(terminalFallback))
hl.bind(key(M, "C"),  hl.dsp.window.close())
hl.bind(key(mainMod .. " + CTRL + SHIFT", "M"), hl.dsp.exit())
hl.bind(key(M, "E"),  exec(fileManager))
hl.bind(key(MS, "V"), hl.dsp.window.float({ action = "toggle" }))
hl.bind(key(M, "R"),  exec(menu))
hl.bind(key(M, "P"),  hl.dsp.window.pseudo())
hl.bind(key(MS, "P"), hl.dsp.window.pin())
hl.bind(key(M, "J"),  hl.dsp.layout("togglesplit"))

hl.bind(key(M, "B"),  exec(browser .. " -p framoz"))
hl.bind(key(MS, "B"), exec(browser .. " -p Stembers"))
hl.bind(key(MS, "T"), exec(browser .. " -p Tier2"))

hl.bind(key(M, "T"),  exec("alacritty -e htop"))
hl.bind(key(M, "F"),  hl.dsp.window.fullscreen())
hl.bind(key(M, "D"),  exec("vesktop"))
hl.bind(key(M, "O"),  exec("obsidian"))

-- Focus / move windows with arrows
for _, d in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(key(M, d),  hl.dsp.focus({ direction = d }))
    hl.bind(key(MS, d), hl.dsp.window.move({ direction = d }))
end

-- Screenshots
local shots = home .. "/Images/Screenshots"
hl.bind(key(M, "Print"),  exec("hyprshot -m output -o " .. shots))
hl.bind(key(MS, "Print"), exec("hyprshot -m window -o " .. shots))
hl.bind("Print",          exec("hyprshot -m region -o " .. shots))

-- Color picker (copies to clipboard)
hl.bind(key(MS, "C"), exec(colorPicker .. " -a"))

-- Workspaces 1-10
for i = 1, 10 do
    local k = tostring(i % 10)
    hl.bind(key(M, k),  hl.dsp.focus({ workspace = i }))
    hl.bind(key(MS, k), hl.dsp.window.move({ workspace = i }))
end

-- Scratchpad
hl.bind(key(M, "S"),  hl.dsp.workspace.toggle_special("magic"))
hl.bind(key(MS, "S"), hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through workspaces
hl.bind(key(M, "mouse_down"), hl.dsp.focus({ workspace = "e+1" }))
hl.bind(key(M, "mouse_up"),   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mouse
hl.bind(key(M, "mouse:272"), hl.dsp.window.drag(),   { mouse = true })
hl.bind(key(M, "mouse:273"), hl.dsp.window.resize(), { mouse = true })

-- Volume / brightness
local lr = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  exec("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), lr)
hl.bind("XF86AudioLowerVolume",  exec("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      lr)
hl.bind("XF86AudioMute",         exec("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     lr)
hl.bind("XF86AudioMicMute",      exec("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   lr)
hl.bind("XF86MonBrightnessUp",   exec("brightnessctl -e4 -n2 set 5%+"),                  lr)
hl.bind("XF86MonBrightnessDown", exec("brightnessctl -e4 -n2 set 5%-"),                  lr)

-- Media (playerctl)
local l = { locked = true }
hl.bind("XF86AudioNext",  exec("playerctl next"),       l)
hl.bind("XF86AudioPause", exec("playerctl play-pause"), l)
hl.bind("XF86AudioPlay",  exec("playerctl play-pause"), l)
hl.bind("XF86AudioPrev",  exec("playerctl previous"),   l)

-- App launcher
hl.bind(key(M, "SPACE"), exec(appLauncher))

-- Clipboard history
hl.bind(key(M, "V"), exec('cliphist list | rofi -dmenu -p "Clipboard" | cliphist decode | wl-copy'))

-- Lock screen
hl.bind(key(M, "L"), exec(lockScreen))

-- Toggle monitors on/off
hl.bind(key(M, "M"), hl.dsp.dpms({ action = "toggle" }))

-- Toggle waybar visibility (start it if not running)
hl.bind(key(M, "W"), exec("pgrep -x waybar >/dev/null && killall -SIGUSR1 waybar || waybar & disown"))


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = { class = "^$", title = "^$", xwayland = true },
    no_initial_focus = true,
})

hl.window_rule({
    name  = "picture-in-picture",
    match = { title = "^(Picture-in-Picture)$" },
    float = true,
    pin   = true,
    size  = "640 360",
    move  = "monitor_w-650 monitor_h-370",
})

-- Terminal transparency (keep transparency even when focused)
hl.window_rule({
    name    = "terminal-opacity",
    match   = { class = "^(Alacritty|kitty)$" },
    opacity = "0.88",
})

-- Waybar blur
hl.layer_rule({
    name  = "waybar-blur",
    match = { namespace = "waybar" },
    blur  = true,
    xray  = true,
})
