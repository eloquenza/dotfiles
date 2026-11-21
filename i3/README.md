# Standalone X11 fallback

This is an intentional fallback, not the current daily desktop. It no longer
requires Plasma and uses WezTerm for both terminal shortcuts and startup.
The primary shortcut uses an existing WezTerm process when available;
Super+Shift+Return starts a separate process. tmux remains available manually.

## Placement

- Link `.config/i3/` to `~/.config/i3/`, including `autostart.sh`.
- Link `../polybar/` to `~/.config/polybar/` and the root `.Xresources` file to
  `~/.Xresources`. Shared palette/font settings remain; urxvt settings are gone.
- Place `../dunst/dunstrc` at `~/.config/dunst/dunstrc` and link Rofi and Redshift
  from their home-relative `.config/` directories.
- The existing Picom configuration is stored at `../picom/.config/picom.conf`;
  install it at `~/.config/picom/picom.conf` or pass its path explicitly when
  starting Picom. Its legacy options still warrant a separate review.
- Install the shared helpers from `../scripts/.local/bin/scripts/` at their
  matching home path. The focused-window audio helper uses xdotool and
  pipewire-pulse, so it targets X11/Xwayland clients.

Required desktop tools include i3, WezTerm, Polybar, xrdb, xrandr, Dunst,
Rofi, playerctl, Flameshot, feh, pactl, and the configured fonts. See the
[Polybar notes](../polybar/README.md) for optional weather and media integration.

## Startup and session boundaries

The X11-only startup helper loads Xresources before launching Polybar. It
retains the dual-monitor layout only if both expected Xorg outputs are
connected; adjust DisplayPort-0/DisplayPort-1 and modes for other hardware.
Wallpaper paths remain under `~/media/pictures/wallpaper/` and require the two
provided Solarized images. Nothing invokes the historical TV hotplug helper.

Current application commands are spotify-launcher, steam, and betterbird.
Dunst, tray apps, Redshift, and removable-media helpers are started only if
installed. Missing optional tools do not prevent the rest of startup. Apps
start once per session instead of being duplicated on every config reload.
Firefox and the terminal retain their original workspace startup behavior.

Dunst is started directly for X11; its systemd user unit remains masked in the
daily Noctalia setup. Do not run Noctalia's notification daemon simultaneously
with Dunst in an X11 session. No masks or daily Wayland services were changed.

The historical `98-monitor-hotplug.rules` and television script remain unchanged
for reference and are not part of this restore recipe. The experimental
Hyprland vibrance shader is also retained without being enabled.

Configuration syntax and helper behavior were checked, including an isolated
native tmux server and Polybar parsing. A full Xorg login and visual review
still need to be performed on the intended fallback session.
