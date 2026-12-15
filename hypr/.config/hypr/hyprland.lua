
--------------------------------------------------------------------------------
-- VARIABLES
--------------------------------------------------------------------------------
-- Reload Noctalia's generated palette on each compositor reload.
local palette = loadfile(os.getenv("HOME") .. "/.local/state/noctalia/hypr-colors.lua")
if palette then palette() else dofile(os.getenv("HOME") .. "/.config/hypr/colors.lua") end

local w1 = { id = 1, name = "primary" }
local w2 = { id = 2, name = "browser" }
local w3 = { id = 3, name = "irl-social" }
local w4 = { id = 4, name = "gaming-social" }
local w5 = { id = 5, name = "mails" }
local w6 = { id = 6, name = "music" }
local w7 = { id = 7, name = "misc" }

-- check hyprctl monitors for concrete descriptors
local primary_monitor = "DP-2"
local secondary_monitor = "DP-1"


-- default modifier for WM hotkeys
--local ipc = "qs -c noctalia-shell ipc call"
local mod = "SUPER"

--local ipc = "qs -c noctalia-shell ipc call"
local ipc = "noctalia msg"

local function noctalia(cmd)
    return hl.dsp.exec_cmd(ipc .. " " .. cmd)
end


--------------------------------------------------------------------------------
-- ENVIRONMENT VARS - set here to avoid setting them in X11 environments
--------------------------------------------------------------------------------

hl.env("CLUTTER_BACKEND", "wayland")

hl.env("GDK_BACKEND", "wayland,x11,*")
--hl.env("GTK_THEME", "NumixSolarizedDarkOrange")

hl.env("SDL_VIDEODRIVER", "wayland")

-- Let native Wayland applications follow the monitor scale.
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DECORATION", "adwaita")

hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "32")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "32")

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- try to remove tearing issue
--hl.env("WLR_DRM_NO_ATOMIC", "1")
--hl.env("AQ_NO_ATOMIC", "1")

-- make sure firefox is using wayland
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("MOZ_DBUS_REMOTE", "1")

hl.env("PROTON_ENABLE_WAYLAND", "1")

--------------------------------------------------------------------------------
-- MONITORS
--------------------------------------------------------------------------------

hl.monitor({
    output = secondary_monitor,
    mode = "3840x2160@160",
    position = "0x0",
    scale = "auto",
    bitdepth = 10,
--    bitdepth = 8,
    vrr = 2,
    cm = "wide",
    sdrbrightness = 1.4,
    sdrsaturation = 1.5,
})

hl.monitor({
    output = primary_monitor,
    mode = "2560x1440@144",
    position = "auto-right",
    scale = "auto",
    bitdepth = 10,
    vrr = 2,
    cm = "wide",
})

-- monitor=name, resolution@hz, position, scale, transform, transformnumber, mirror, monitorname, bitdepth, bitnumber
--monitor=primary_monitor, 3840x2160@160, auto, 2, bitdepth, 10, vrr, 1
--monitor=secondary_monitor, 2560x1440@144, auto, 1, bitdepth, 10, vrr, 1

-- adding a non-specific rule to allow hot-plugging of monitors
hl.monitor({
    output = "",
    mode = "highres",
    position = "auto",
    scale = 1,
})

--------------------------------------------------------------------------------
-- WORKSPACES
--------------------------------------------------------------------------------

hl.workspace_rule({
    workspace = w1.id,
    default_name = w1.name,
    monitor = primary_monitor,
    default = true,
    persistent = true,
})

hl.workspace_rule({
    workspace = w2.id,
    default_name = w2.name,
    monitor = secondary_monitor,
    persistent = true,
})

hl.workspace_rule({
    workspace = w3.id,
    default_name = w3.name,
    monitor = secondary_monitor,
    persistent = true,
})
    bitdepth = 8,

hl.workspace_rule({
    workspace = w4.id,
    default_name = w4.name,
    monitor = secondary_monitor,
    persistent = true,
})

hl.workspace_rule({
    workspace = w5.id,
    default_name = w5.name,
    monitor = secondary_monitor,
    persistent = true,
})

hl.workspace_rule({
    workspace = w6.id,
    default_name = w6.name,
    monitor = secondary_monitor,
    persistent = true,
})

hl.workspace_rule({
    workspace = w7.id,
    default_name = w7.name,
    monitor = secondary_monitor,
    persistent = true,
})

-------------------
--- PERMISSIONS ---
-------------------

-- See https://wiki.hypr.land/Configuring/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

--hl.config({
--    ecosystem = {
--      enforce_permissions = false
--    }
--})

-- hl.permission({
    --     binary = "/usr/(bin|local/bin)/grim",
--     type = "screencopy",
--     mode = "allow"
-- })
-- hl.permission({
--     binary = "/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland",
--     type = "screencopy",
--     mode = "allow"
-- })
-- hl.permission({
--     binary = "/usr/(bin|local/bin)/hyprpm",
--     type = "plugin",
--     mode = "allow"
-- })

--------------------------------------------------------------------------------
-- CONFIGURATION
--------------------------------------------------------------------------------

hl.config({
    animations = {
        enabled = true,
    },

    binds = {
        allow_workspace_cycles = true,
    },

    cursor = {
        hide_on_key_press = false,
        inactive_timeout = 0,
        no_hardware_cursors = 2,
        no_warps = true,
    },

    debug = {
        disable_scale_checks = false,
    },

    decoration = {
        dim_inactive = false,
        rounding = 12,

        blur = {
            enabled = true,
            size = 8,
            passes = 3,
            new_optimizations = true,
            noise = 0.01,
            contrast = 0.9,
            brightness = 0.8,
            popups = true,
            xray = true,
            ignore_opacity = true,
        },

        shadow = {
            enabled = true,
            range = 10,
            render_power = 2,
            color = "rgba(0,0,0,0.25)",
        },
    },

    dwindle = {
        preserve_split = true,
    },

    general = {
        col = {
            active_border = "rgb(" .. border_active .. ")",
            inactive_border = "rgb(" .. border_inactive .. ")",
        },
        allow_tearing = true,
        layout = "dwindle",
        resize_on_border = true,
        -- Keep the border grab zone (border_size + this) inside gaps_out (12),
        -- otherwise the grab zone of windows on DP-1 reaches across x=2560 into
        -- DP-2 and a click at the left edge of a fullscreen game focuses them.
        extend_border_grab_area = 8,
        border_size = 2,
        gaps_in = 6,
        gaps_out = 12,
    },

    gestures = {},

    input = {
        -- general input settings
        follow_mouse = 2,
        repeat_rate = 50,
        float_switch_override_focus = 0,
        natural_scroll = false,

        -- keyboard settings
        kb_layout = "us,de",
        -- kb_model = pc104

        -- mouse settings
        sensitivity = 0,
        force_no_accel = 0,
    },

    layers = {
        layers_hog_keyboard_focus = true,
    },

    master = {
        new_status = "slave",
    },

    misc = {
        disable_splash_rendering = true,
        disable_hyprland_logo = true,

        enable_anr_dialog = false,
        -- pings are currently measured in 1.5 secs, so this is a 30 secs delay
        anr_missed_pings = 20,
    },

    render = {
        -- auto, on with content type game
        direct_scanout = false,
        cm_auto_hdr = 0,
    },

    xwayland = {
        enabled = true,
        force_zero_scaling = true,
    },
})

-------------------------------------------------------------------------------
-- ANIMATIONS
--------------------------------------------------------------------------------

hl.curve("wind", {
    type = "bezier",
    points = {{0.05, 0.9}, {0.1, 1.05}}
})
hl.curve("winIn", {
    type = "bezier",
    points = {{0.1, 1.1}, {0.1, 1.1}}
})
hl.curve("winOut", {
    type = "bezier",
    points = {{0.3, -0.3}, {0, 1}}
})
hl.curve("liner", {
    type = "bezier",
    points = {{1, 1}, {1, 1}}
})
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    bezier = "wind",
    style = "slide"
})
hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 6,
    bezier = "winIn",
    style = "slide"
})
hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "winOut",
    style = "slide"
})
hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 5,
    bezier = "wind",
    style = "slide"
})
-- Interpolate from the current border color when window focus changes.
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 1,
    bezier = "liner",
})
hl.animation({
    leaf = "fade",
    enabled = true,
    -- todo: check
    speed = 0.1,
    bezier = "default",
})
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 5,
    bezier = "wind",
})

--------------------------------------------------------------------------------
-- PLUGINS
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
-- WINDOW MANAGEMENT KEYBINDINGS
--------------------------------------------------------------------------------

-- change focus
hl.bind(mod .. " + Up", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + Down", hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + Left", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + Right", hl.dsp.focus({ direction = "right" }))

-- move focused window
hl.bind("SHIFT + " .. mod .. " + Up", hl.dsp.window.move({direction = "up"}))
hl.bind("SHIFT + " .. mod .. " + Down", hl.dsp.window.move({direction = "down"}))
hl.bind("SHIFT + " .. mod .. " + Left", hl.dsp.window.move({direction = "left"}))
hl.bind("SHIFT + " .. mod .. " + Right", hl.dsp.window.move({direction = "right"}))

-- fullscreen the currently focused window
hl.bind(mod .. " + f", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle"}))

-- toggle tiling / floating
hl.bind("SHIFT + " ..mod .. " + Space", hl.dsp.window.float())

-- toggle keyboard language
hl.bind(mod .. " + Space", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"))

-- switch to workspace
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i}))
    hl.bind("SHIFT + " .. mod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind("SHIFT + " .. mod .. " + q", hl.dsp.window.kill())

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { mouse = true })
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }), { mouse = true })

-- force reload of hyprland renderer
hl.bind("SHIFT + " .. mod .. " + r", hl.dsp.exec_cmd("hyprctl reload"))

-- bind = $mod, grave, hyprtasking:toggle, all
-- bind = $mod SHIFT, e, easymotion, action:hyprctl dispatch focuswindow address:{}

--------------------------------------------------------------------------------
-- MEDIA KEYBINDINGS
--------------------------------------------------------------------------------

-- Audio
hl.bind("XF86AudioRaiseVolume", noctalia("volume-up"), { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume", noctalia("volume-down"), { repeating = true, locked = true })
hl.bind("XF86AudioMute", noctalia("volume-mute"), { locked = true })
hl.bind(mod .. " + XF86AudioMute", noctalia("volume-osd"))
-- Media
hl.bind("XF86AudioPlay", noctalia("media toggle"), {locked = true })
hl.bind("XF86AudioNext", noctalia("media next"), {locked = true })
hl.bind("XF86AudioPrev", noctalia("media previous"), {locked = true })

-- Switching audio output device for active window
hl.bind(mod .. " + period", hl.dsp.exec_cmd("~/.local/bin/scripts/switch-audio-output.sh"), {locked = true })

--------------------------------------------------------------------------------
-- DESKTOP SHELL KEYBINDINGS
--------------------------------------------------------------------------------

-- Dashboard
hl.bind(mod .. " + ESCAPE ", noctalia("panel-toggle control-center"))
-- Lockscreen
hl.bind(mod .. " + L ", noctalia("session lock"), {locked = true})
-- App Launcher
hl.bind(mod .. " + D ", noctalia("panel-toggle launcher"))
-- Overview
--hl.bind(mod .. " + TAB ", noctalia("plugin:workspace-overview toggle"))
-- Power Menu
hl.bind("SHIFT + " .. mod .. " + ESCAPE", noctalia("panel-toggle session"))

-- Brightness / display
hl.bind("XF86MonBrightnessUp", noctalia("brightness-up"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", noctalia("brightness-down"), { repeating = true, locked = true })
hl.bind(mod .. " + XF86MonBrightnessUp", noctalia("nightlight-toggle"))

hl.bind("XF86Tools", noctalia("notification"))
hl.bind(mod .. " + XF86Tools", noctalia("notification-dnd-toggle"))
--hl.bind("XF86Launch5", noctalia("systemMonitor toggle"))
--hl.bind(mod .. " + XF86Launch5", noctalia("calendar toggle"))
--hl.bind("XF86Launch6", noctalia("darkMode toggle"))
-- hl.bind("XF86Launch7", ...)

--------------------------------------------------------------------------------
-- APPLICATION KEYBINDINGS
--------------------------------------------------------------------------------

--bind = $mod SHIFT, Return, exec,
hl.bind(mod .. " + Return", hl.dsp.exec_cmd("uwsm app -- wezterm"))

-- For taking screenshots
-- Re-add if not using noctalia shell in future:
-- hl.bind(mod .. " + Print",
--     hl.dsp.exec_cmd("/home/eloquenza/.local/bin/screenshot-annotate"))
hl.bind("Print", noctalia("screenshot-region"))
hl.bind(mod .. " + Print", noctalia("screenshot-annotate"))
hl.bind("SHIFT + " ..  mod .. " + Print", noctalia("plugin alexander/screen-toolkit:service all toggle"))

--------------------------------------------------------------------------------
-- LAYER RULES
--------------------------------------------------------------------------------

hl.layer_rule({
    name = "desktop-shell",
    match = {
        namespace = "noctalia-background-.*$"
    },

    blur = true,
    blur_popups = true,
    ignore_alpha = 0.5,
})

hl.layer_rule({
  name = "noctalia",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
  ignore_alpha = 0.5,
  blur = true,
  blur_popups = true,
})

--------------------------------------------------------------------------------
-- CONFIGURATION FOR SPECIFIC WINDOWS/APPLICATIONS
--------------------------------------------------------------------------------

-- See https://wiki.hypr.land/Configuring/Window-Rules/ for more
-- See https://wiki.hypr.land/Configuring/Workspace-Rules/ for workspace rules

--- Keep ordinary apps opaque, with transparency for terminals and editors.
hl.window_rule({
    name = "opacity-windows",
    match = { class = ".*" },
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    name = "opacity-editors-terminals",
    match = {
        class = "(?i)^(org\\.wezfurlong\\.wezterm|wezterm|code|code-oss|code-url-handler|code-oss-url-handler|vscodium|codium|kitty|Alacritty|foot|footclient|org\\.gnome\\.Terminal|gnome-terminal-server|konsole|org\\.kde\\.konsole|nvim|neovim|neovide|goneovim|emacs|Emacs|org\\.gnu\\.Emacs|kate|org\\.kde\\.kate|gedit|org\\.gnome\\.TextEditor|sublime_text|sublime-text)$",
    },
    opacity = "0.9 override 0.9 override",
})

-- Keep fullscreen windows opaque, including fullscreen terminals and editors.
hl.window_rule({
    name = "fullscreen-no-opacity",
    match = { fullscreen = true },
    opacity = "1.0 override 1.0 override",
})

-- Ignore maximize requests from apps.
hl.window_rule({
    name = "suppress-maximize-events",
    match = {
        class = "^(.*)$",
    },

    suppress_event = "maximize",
})

--- opacity rule exceptions
-- let video be fully opaque

hl.window_rule({
    name = "video-no-opacity",
    match = {
        class = "^(.*firefox.*)$",
        title = "^(.*(Netflix|YouTube|Twitch).*)$",
    },

    opacity = 1,
})
-- (p.s. content:video didn't seem to work) as rules are just parsed once
-- i.e. setting a content type for an application doesn't make a general rule for all contents of type video work

--- workspace w1 = primary
hl.window_rule({
    name = "workspace-1",
    match = {
        class = "^(.*(org.cachyos.hello).*)$",
    },

    workspace = w1.id,
})

--- workspace w3 = irl-social
hl.window_rule({
    name = "workspace-3",
    match = {
        class = "^(.*(TelegramDesktop|Discord|discord|vesktop).*)$",
    },

    workspace = w3.id,
})

--- workspace w4 = gaming-social
hl.window_rule({
    name = "workspace-4",
    match = {
        -- the Steam client only, not steam_app_<id> game windows
        class = "^steam$",
    },

    workspace = w4.id,
})

--- workspace w5 = mails
hl.window_rule({
    name = "workspace-5",
    match = {
        class = "^(.*(Mail|Thunderbird|io.ente.auth|Bitwarden|eu.betterbird.Betterbird).*)$",
    },

    workspace = w5.id,
})

--- workspace w6 = music
hl.window_rule({
    name = "workspace-6",
    match = {
        class = "^(.*(Spotify|spotify|easyeffects).*)$",
    },

    workspace = w6.id,
})

hl.window_rule({
    name = "flameshot-fixes",
    match = {
        class = "^(.*flameshot.*)$",
        title = "^(.*flameshot.*)$",
    },

    move = {0, 0},
    monitor = 0,
    pin = true,
    fullscreen = true,
    float = true,
    border_size = 0,
    no_blur = true,
    no_shadow = true,
    no_anim = true,
})

--- games
-- Tag game windows first, then apply the effects to the tags. Rules are
-- applied top to bottom, so a later rule can remove a tag again.
-- Every Steam and Proton game, including non-Steam shortcuts such as
-- Battle.net with its games, has the class steam_app_<id>.
hl.window_rule({
    name = "tag-game",
    match = { class = "^(dota2|steam_app_\\d+)$" },
    tag = "+game",
})
-- The Battle.net launcher shares the class of the games it starts.
hl.window_rule({
    name = "untag-launcher",
    match = { title = "^Battle\\.net" },
    tag = "-game",
})

-- Compositor-enforced pointer confinement. Games like Dota do not request a
-- pointer constraint and only warp the cursor back each frame, so it escapes
-- to DP-1 at the left edge.
hl.window_rule({
    name = "tag-confine",
    match = { tag = "game" },
    tag = "+confine",
})
-- Games that do not need edge panning stay unconfined, so the mouse can move
-- straight over to the browser on DP-1.
hl.window_rule({
    name = "untag-confine",
    match = { title = "^Path of Exile( 2)?$" },
    tag = "-confine",
})

-- fullscreen games on w1 with tearing allowed
hl.window_rule({
    name = "game",
    match = { tag = "game" },

    fullscreen = true,
    workspace = w1.id,
    content = "game",
    immediate = true,
    tile = true,
    no_anim = true,
    no_blur = true,
    border_size = 1,
    no_shadow = true,
})

hl.window_rule({
    name = "game-confine",
    match = { tag = "confine" },
    confine_pointer = true,
})

-- the Battle.net launcher belongs to gaming-social, not to the games
hl.window_rule({
    name = "battle-net-launcher",
    match = {
        title = "^Battle\\.net",
    },

    workspace = w4.id,
    tile = true,
    no_anim = true,
    no_blur = true,
    border_size = 1,
    no_shadow = true,
})
-- make sure xwaylandvideobridge behaves the way it should
hl.window_rule({
    name = "xwaylandvideobridge-fixes",
    match = {
        class = "^(.*xwaylandvideobridge.*)$",
    },

    no_initial_focus = true,
    no_focus = true,
    no_anim = true,
    no_blur = true,
    max_size = {1, 1},
    opacity = 0.0,
})

hl.window_rule({
    name = "ee2-overlay-no-blur",
    match = {
        class = "Exiled Exchange 2",
    },
    no_blur = true,
    no_dim = true,
})

-- Fix some dragging issues with XWayland
-- hl.window_rule({
--     name = "xwayland-dragging-issues-fixes",
--     match = {xwayland = true
--
--     no_focus = true
--     float = true
--     fullscreen = false
--     pin = false
-- })

--------------------------------------------------------------------------------
-- AUTOSTART
--------------------------------------------------------------------------------

hl.on("hyprland.start", function ()
    -- not required anymore
    -- hl.exec_cmd("dbus-update-activation-environment --systemd DISPLAY XAUTHORITY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    -- requirements
    -- hl.exec_cmd("uwsm app -- qs -c noctalia-shell")
    hl.exec_cmd("uwsm app -- noctalia --daemon")

    -- Place only the first Firefox window opened at session startup.
    -- Remove the listener so later windows use the normal workspace behavior.
    local startup_browser
    startup_browser = hl.on("window.open", function(window)
        if not window.class:match("firefox") then return end
        startup_browser:remove()
        hl.dispatch(hl.dsp.window.move({ workspace = w2.id, window = window }))
    end)
    hl.exec_cmd("uwsm app -- firefox-nightly")
    -- workspace 3: social
    hl.exec_cmd("uwsm app -- vesktop --enable-features=WaylandWindowDecorations --ozone-platform-hint=auto")
    -- workspace 4: gaming
    -- REENABLE IF STEAM IS TOO SMALL
    -- hl.exec_cmd("uwsm app -- env GDK_SCALE=2 steam -silent")
    hl.exec_cmd("uwsm app -- steam -silent")
    -- workspace 5: mail
    hl.exec_cmd("uwsm app -- betterbird")
    hl.exec_cmd("uwsm app -- bitwarden-desktop")
    hl.exec_cmd("uwsm app -- enteauth")
    -- workspace 6: music
    hl.exec_cmd("uwsm app -- spotify-launcher")
    hl.exec_cmd("uwsm app -- easyeffects --hide-window --service-mode")
end)
