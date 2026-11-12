# Kitty rewrite

Linux port of `../wezterm/wezterm.lua`, requiring kitty 0.50 or newer and Fish.
Link `kitty.conf` and `colors.conf` from this directory into `~/.config/kitty/`.
Launch `kitty` directly; Hyprland's terminal command and bindings are unchanged.

The port preserves the 14 pt FiraCode Nerd Font Retina (450 weight), ligatures,
steady block cursor, silent bell, 4.5 pt padding (six pixels at 96 DPI), roughly 144 FPS rendering,
X11 backend, and bottom Powerline tab bar, visible even with one tab. Font size
changes keep the OS window dimensions, as in WezTerm.

Active tabs show the index, parent/current directory and a zoom indicator for
the stack layout; inactive tabs show the index and foreground executable.
Kitty's built-in title templates replace tabline.wez. Its mode/workspace/domain
sections and RAM/CPU/clock/battery widgets are not reproduced.

`colors.conf` mirrors the current Noctalia Selenized palette, including all ANSI,
cursor, selection, split and tab colors. Noctalia's `kitty_shared` template writes
an optional `~/.config/kitty/noctalia.conf` override and reloads running Kitty
instances. Link `../noctalia/.config/noctalia/templates/kitty.conf` into
`~/.config/noctalia/templates/` to enable future palette updates. Generated output
stays outside Git. The fallback works before Noctalia next applies templates.

Session shortcuts use [Kitty's native sessions](https://sw.kovidgoyal.net/kitty/sessions/):

| Shortcut | Action |
| --- | --- |
| Alt+w / Alt+s | Save all windows and tabs of this Kitty instance |
| Alt+Shift+w | Save the focused OS window |
| Alt+Shift+t | Save the focused tab |
| Alt+r | Browse saved sessions and switch/restore |

Save prompts for a filename in `~/.local/share/kitty/sessions/`, then opens the
snapshot in your editor for review. Use a `.kitty-session` suffix so the browser
finds it. Sessions restore layouts, shells and working directories. They do not
restore scrollback or live process state, and this config does not enable
Resurrect's 15-minute autosaves. Alt+s saves once: the all-windows snapshot already
includes the current window. Saved sessions are loaded explicitly with Alt+r or
`kitty --session /path/to/name.kitty-session`.

The Windows/WSL branches of the WezTerm config are not applicable to Kitty's
Linux setup. Kitty uses OpenGL rather than WezTerm's WebGPU renderer.
