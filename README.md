# dotfiles

Personal CachyOS configuration with a Hyprland/Noctalia daily desktop and an
intentional i3/X11 fallback. i3 is retained for sessions that need X11.

| Area | Configuration |
| --- | --- |
| Daily desktop | `hypr/`, `noctalia/` |
| X11 fallback | `i3/`, `polybar/`, `dunst/`, `rofi/`, `redshift/`, `picom/` |
| Terminal | `wezterm/`; `kitty/` is an alternate |
| Shell | `fish/`; `shell/` preserves the plain Bash fallback |
| Editor | `nvim/.config/nvim/init.lua` with generated Noctalia colors |
| Optional multiplexer | `tmux/`, using a native status bar |
| Experimental compositor | `umbriel/` |
| System setup | `etc/`, `cpu/`, `NetworkManager/`, `systemd/`, `pacman/` |

## Installation

There is no repository-wide installer. Directory layouts are mixed: some are
home-relative packages, some contain system files, and older entries require
explicit placement. Follow each package's notes rather than applying all
packages indiscriminately.

- Link home-relative `.config/` entries into the corresponding home paths.
- Install system files under their matching `/etc/` paths after reviewing
  machine-specific boot identifiers, hardware rules, and repository choices.
- Follow the [i3 fallback guide](i3/README.md) for X11 placement and dependencies.
- Follow the [Noctalia setup](noctalia/README.md) and
  [application theming notes](noctalia/APP-THEMING.md) for generated themes.
- See [package inventories](pacman/PACKAGES.md), [service inventory](systemd/README.md),
  [CPU policy](cpu/README.md), and [boot configuration](etc/README.md).
- See [VS Code profiles](vscode/README.md), [Spotify integration](spicetify/README.md),
  and [optional tmux](tmux/README.md) for their separate setup steps.
- [Git](git/README.md) uses the standard XDG config and ignore paths;
  [Picom](picom/README.md) includes an X11-only startup wrapper.

Generated themes, credentials, package caches, and runtime session state do not
belong in configuration packages. Historical audit records remain in `audit/`;
read their dates and scope before treating observations as current.

## History

The desktop began with KDE Plasma and i3, later became a standalone i3/Polybar
setup, and now uses Hyprland/Noctalia. The i3 configuration was originally
inspired by [mohabaks' i3gaps-solarized setup](https://www.reddit.com/r/unixporn/comments/5yhe1h/i3gaps_solarized/).
The screenshot in `screenshots/example.png` documents that earlier desktop.
