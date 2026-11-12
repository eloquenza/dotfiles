-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choice
------------------------------------------------------
-- OS detection
local is_windows = wezterm.target_triple:find("windows") ~= nil
local is_linux = wezterm.target_triple:find("linux") ~= nil

local tabline = wezterm.plugin.require("https://github.com/michaelbrusegard/tabline.wez")
local resurrect = wezterm.plugin.require("https://github.com/MLFlexer/resurrect.wezterm")
resurrect.state_manager.periodic_save({
    interval_seconds = 15 * 60,
    save_workspaces = true,
    save_windows = true,
    save_tabs = true,
})

-- resurrect.state_manager.set_encryption({
--     enable = true,
--     method = "age",
--     private_key = "C:\\Users\\0n5-sc2-u2\\.secrets\\wezterm-resurrect-private-key.txt",
--     public_key = "age1y0hqt9cnwtvmexyh25gtykrrw8f9g5j53dzyar5pye72tyq76esqxjwmqm",
-- })

-- wezterm.on("resurrect.error", function(err)
--     wezterm.log_error("ERROR!")
--     wezterm.gui.gui_windows()[1]:toast_notification("resurrect", err, nil, 3000)
-- end)

-- Seems best for latency / throughout, change to OpenGL, when seeing glitches
config.front_end = "WebGpu"

config.max_fps = 144
config.cursor_blink_rate = 0

config.audible_bell = "Disabled"

config.harfbuzz_features = {
  "calt=1", -- contextual alternates (Required by Fira Code)
  "clig=1", -- contextutal ligatures
  "liga=1", -- standard ligatures
}

config.window_padding =  {
  left = 6,
  right = 6,
  top = 6,
  bottom = 6
}
config.enable_tab_bar = true
config.use_fancy_tab_bar = false
config.adjust_window_size_when_changing_font_size = false

if is_linux then
    config.color_scheme = "Noctalia"
    config.font = wezterm.font("Fira Code Nerd Font", { weight = 450 })
    config.font_size = 14.0

    config.default_prog = { "fish", "-l" }
    -- disabled for now due to an issue in the wayland renderer with fractional scaling.
    config.enable_wayland = false
end

if is_windows then
    local DEFAULT_WSL_DISTRO = "archlinux"

    config.color_schemes = {
        ['Selenized Dark'] = {
            -- The default text color
            foreground = '#adbcbc',
            -- The default background color
            background = '#103c48',

            -- Overrides the cell background color when the current cell is occupied by the
            -- cursor and the cursor style is set to Block
            cursor_bg = '#cad8d9',
            -- Overrides the text color when the current cell is occupied by the cursor
            cursor_fg = 'black',
            -- Specifies the border color of the cursor when the cursor style is set to Block,
            -- or the color of the vertical or horizontal bar when the cursor style is set to
            -- Bar or Underline.
            cursor_border = '#52ad70',

            -- the foreground color of selected text
            selection_fg = 'black',
            -- the background color of selected text
            selection_bg = '#fffacd',

            -- The color of the scrollbar "thumb"; the portion that represents the current viewport
            scrollbar_thumb = '#222222',

            -- The color of the split lines between panes
            split = '#444444',

            ansi = {
                '#184956',    -- Black (Host)
                '#fa5750',    -- Red (Syntax string)
                '#75b938',    -- Green (Command)
                '#dbb32d',    -- Yellow (Command second)
                '#4695f7',    -- Blue (Path)
                '#f275be',    -- Magenta (Syntax var)
                '#41c7b9',    -- Cyan (Prompt)
                '#72898f',    -- White
            },
            brights = {
                '#2d5b69',    -- Bright Black
                '#ff665c',    -- Bright Red (Command error)
                '#84c747',    -- Bright Green (Exec)
                '#ebc13d',    -- Bright Yellow
                '#58a3ff',    -- Bright Blue (Folder)
                '#ff84cd',    -- Bright Magenta
                '#53d6c7',    -- Bright Cyan
                '#cad8d9',    -- Bright White
            },
        }
    }
    config.color_scheme = 'Selenized Dark'

    config.font = wezterm.font_with_fallback({
        "Fira Code",
        "Fira Mono",
        "FiraCode Nerd Font",
        "JetBrains Mono",
    })
    config.font_size = 11.5
    config.line_height = 1.03

    config.wsl_domains = config.wsl_domains or wezterm.default_wsl_domains()

    config.default_domain = "WSL:archlinux"
    config.default_prog = { "wsl" }
    config.default_cwd = "/home/eloquenza"

    config.launch_menu = {
        {
            label = "PowerShell (pwsh)",
            args = { "pwsh.exe", "-NoLogo" },
            domain = { DomainName = "local" },
        },
        {
            label = "Windows Powershell",
            args = { "powershell.exe", "-NoLogo" },
            domain = { DomainName = "local" },
        },
        {
            label = "CMD",
            args = { "cmd.exe" },
            domain = { DomainName = "local" },
        },
        {
            label = "WSL: " .. DEFAULT_WSL_DISTRO .. " (fish)",
            args = {
                "wsl.exe",
                "-d",
                DEFAULT_WSL_DISTRO,
                "--",
                "fish",
                "-l",
            },
        },
    }
end

config.ssh_domains = {}

config.keys = {
    {
        key = "w",
        mods = "ALT",
        action = wezterm.action_callback(function(win, pane)
            resurrect.state_manager.save_state(resurrect.workspace_state.get_workspace_state())
        end),
    },
    {
        key = "W",
        mods = "ALT",
        action = resurrect.window_state.save_window_action(),
    },
    {
        key = "T",
        mods = "ALT",
        action = resurrect.tab_state.save_tab_action(),
    },
    {
        key = "s",
        mods = "ALT",
        action = wezterm.action_callback(function(win, pane)
            resurrect.state_manager.save_state(resurrect.workspace_state.get_workspace_state())
            resurrect.window_state.save_window_action()
        end),
    },
    {
        key = "r",
        mods = "ALT",
        action = wezterm.action_callback(function(win, pane)
            resurrect.fuzzy_loader.fuzzy_load(win, pane, function(id, label)
            local type = string.match(id, "^([^/]+)") -- match before '/'
            id = string.match(id, "([^/]+)$") -- match after '/'
            id = string.match(id, "(.+)%..+$") -- remove file extention
            local opts = {
                relative = true,
                restore_text = true,
                on_pane_restore = resurrect.tab_state.default_on_pane_restore,
            }
            if type == "workspace" then
                local state = resurrect.state_manager.load_state(id, "workspace")
                resurrect.workspace_state.restore_workspace(state, opts)
            elseif type == "window" then
                local state = resurrect.state_manager.load_state(id, "window")
                resurrect.window_state.restore_window(pane:window(), state, opts)
            elseif type == "tab" then
                local state = resurrect.state_manager.load_state(id, "tab")
                resurrect.tab_state.restore_tab(pane:tab(), state, opts)
            end
            end)
        end),
    },
}


tabline.setup({
    options = {
        icons_enabled = true,
        tabs_enabled = true,
        -- The tabline plugin otherwise defaults to Catppuccin.
        theme = is_linux and wezterm.color.load_scheme(wezterm.config_dir .. "/colors/Noctalia.toml") or config.color_scheme,
        theme_overrides = {},
        section_separators = {
        left = wezterm.nerdfonts.pl_left_hard_divider,
        right = wezterm.nerdfonts.pl_right_hard_divider,
        },
        component_separators = {
        left = wezterm.nerdfonts.pl_left_soft_divider,
        right = wezterm.nerdfonts.pl_right_soft_divider,
        },
        tab_separators = {
        left = wezterm.nerdfonts.pl_left_hard_divider,
        right = wezterm.nerdfonts.pl_right_hard_divider,
        },
    },
    sections = {
        tabline_a = { 'mode' },
        tabline_b = { 'workspace' },
        tabline_c = { ' ' },
        tab_active = {
        'index',
        { 'parent', padding = 0 },
        '/',
        { 'cwd', padding = { left = 0, right = 1 } },
        { 'zoomed', padding = 0 },
        },
        tab_inactive = { 'index', { 'process', padding = { left = 0, right = 1 } } },
        tabline_x = { 'ram', 'cpu' },
        tabline_y = { 'datetime', 'battery' },
        tabline_z = { 'domain' },
    },
    extensions = {},
})

------------------------------------------------------
-- and finally, return the configuration to wezterm
return config
