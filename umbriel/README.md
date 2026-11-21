# Umbriel

Link `.config/umbriel/config.toml` to `~/.config/umbriel/config.toml`, following
the repository's package layout. This configuration is based on
`hypr/.config/hypr/hyprland.lua` and the current
[Umbriel reference](https://docs.noctalia.dev/umbriel/).

Validate the file once Umbriel is installed:

```sh
umbriel -c ~/.config/umbriel/config.toml config validate
```

The configuration starts Noctalia and your usual applications directly through
Umbriel. It preserves Super shortcuts, US/German layout switching, dwindle,
window placement, media controls, terminal/editor transparency, and the fallback
Hyprland colors. Noctalia screenshot shortcuts still need your existing tools
and screen-toolkit plugin.

## Differences from Hyprland

- DP-1 is the left 4K/160 Hz display; DP-2 is the right 1440p/144 Hz display.
  Both start at scale 1.0 because Umbriel has no automatic scale setting.
  Adjust the scales to taste and update DP-2's horizontal position to
  `3840 / DP-1 scale`. Verify available modes with `umbriel outputs`.
- Workspaces belong to individual outputs. Super+1 selects `primary` on DP-2;
  Super+2 through Super+7 select the six named DP-1 workspaces. Super+8/9/0
  select extra workspaces on DP-2. Shift moves the focused window and follows it.
  Super+wheel cycles only the current output's workspaces.
- Firefox windows opened during the first 60 seconds go to `browser`.
  Hyprland's listener placed only the first Firefox window.
- Colors are static values from `hypr/.config/hypr/colors.lua`; the existing
  Noctalia Lua palette template does not update this TOML file.
- Animation durations, blur radius, shadows, gaps, and focus behavior are close
  translations. Hyprland's per-window animation suppression, forced game content
  type, ignore-opacity blur, maximize-event suppression, and SDR brightness and
  saturation controls are not copied as unsupported settings. Restored maximize
  is disabled; subsequent application maximize requests still work.
- The video bridge rule avoids initial focus and requests a transparent 1x1
  floating window. It cannot reproduce Hyprland's permanent no-focus rule or
  maximum-size constraint.
- Super+period retains the audio-output script. That script uses `xdotool`, so
  it currently identifies only Xwayland clients.
