# Picom v13 for the X11 fallback

The source is now home-relative: link `.config/picom/picom.conf` to
`~/.config/picom/picom.conf`. It replaces both the old repository config and
the unmodified 2022 CachyOS skeleton previously copied into the home directory.

The selected behavior is GLX, VSync off, damage tracking on, fullscreen
unredirection on, ten-pixel rounded corners, and shadows. Ordinary windows,
menus, and frames use opacity 1 with no dimming or fading. A universal v13 rule
replaces stale application opacity lists, including Sublime and urxvt entries.
Client-side decorated applications retain their own shadows; desktop/panel and
fullscreen windows do not get extra shadows or rounded corners.

Dual-Kawase blur uses strength 8. With opacity 1, blur is visible only where
an application draws transparent pixels; no application is made translucent
just to demonstrate blur. Normal alpha blending is retained instead of
transparent clipping, which interacts poorly with rounded corners. Removed
options include fork-specific transition settings, refresh-rate, experimental
backend flags, and obsolete GLX switches.

## Startup

Link `.local/bin/start-picom-x11` to `~/.local/bin/start-picom-x11` and
`.config/autostart/picom.desktop` to `~/.config/autostart/picom.desktop`.
The wrapper exits outside an X11 session and supplies the explicit config path.
The user desktop entry overrides the vendor's same-named autostart entry.

An XDG autostart runner starts it automatically. For a plain i3 session without
an autostart runner, start `~/.local/bin/start-picom-x11` once after login.
Do not configure a second startup method at the same time. Changing the
repository config does not start Picom in the current Wayland session.

Validate rendering on the actual Xorg monitors, especially fullscreen bypass
and tearing with VSync disabled. Isolated software-rendered validation checks
the v13 configuration and GLX startup, not real-display performance.
