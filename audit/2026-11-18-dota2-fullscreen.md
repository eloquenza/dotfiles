# Dota 2 fullscreen slowdown investigation

## Observed setup

- CachyOS kernel `7.3.4-1-cachyos`, AMD Radeon RX 6950 XT (`amdgpu`).
- Running Hyprland: `v0.57.0-127-g84b512298` (November 15 build).
  Installed package: `hyprland-git 0.57.2.r105.g4d9a472-1`; the running
  compositor has not caught up with the installed package.
- Mesa and vulkan-radeon: `26.2.6-1`; XWayland: `24.1.15-1.1`.
- DP-1: Acer XV275K P3, 3840×2160 at 160 Hz, scale 1.5, XRGB8888.
- DP-2: ASUS VG27AQ1A, 2560×1440 at 144 Hz, scale 1, XRGB8888.
- Initial live Dota window: XWayland, class `dota2`, workspace 1 on DP-2,
  windowed at 2534×1414, content type `game`, tearing hint enabled.
- Saved Dota video settings: 2560×1440, VSync off; saved game FPS cap about
  154.45 and UI cap about 149.92. These are saved values, not measured FPS.

## Relevant configuration

`hypr/.config/hypr/hyprland.lua` enables:

- `general.allow_tearing = true`.
- `render.direct_scanout = 2` (automatic for game content).
- Per-monitor `vrr = 2` (fullscreen only).
- Window rule `game-content_1`, matching Dota and WoW, sets `immediate = true`,
  `content = "game"`, and fullscreen on workspace 1.

Initially both monitors reported VRR, tearing, and direct scanout inactive while
Dota was windowed. Actual fullscreen state still needs to be captured.

The compositor log contains repeated `Cannot commit when a page-flip is awaiting`,
`Modesetting DP-2 with 2560x1440@144.01Hz`, and
`page-flip on DP-2 cancelled by modeset, clearing flip state` messages.
The log was about 200.7 MB. These messages lack timestamps in the inspected
tail, so correlation with a particular fullscreen attempt is not established.
A targeted kernel journal search found no ring timeout, GPU reset, or page-flip
timeout messages.

## Working hypothesis and upstream evidence

Fullscreen activates a problematic presentation path, with the interaction
between tearing and direct scanout the first candidate; VRR remains another
candidate. This is a hypothesis pending a controlled fullscreen comparison.

A November 10 comment in [Hyprland discussion #14896](https://github.com/hyprwm/Hyprland/discussions/14896)
reports fullscreen freezing on Hyprland 0.57.2, RX 6800 XT and two monitors.
That reporter found either direct scanout 0 with tearing on, or direct scanout 2
with tearing off, avoided freezing. This is a user report, not a confirmed
diagnosis for this machine.

[Hyprland configuration documentation](https://wiki.hypr.land/configuring/core/config-options/)
documents these rendering options.

## Temporary test applied

Only the live setting was changed, using this build's Lua IPC:

```sh
hyprctl eval 'hl.config({general = {allow_tearing = false}})'
hyprctl getoption general:allow_tearing
```

The readback confirmed `false`. Saved configuration was not changed.
`hyprctl keyword` is unsupported by this Lua build; the initial attempt returned
`unknown request` and did not change the setting.

Fullscreen game FPS and desktop responsiveness need user verification.
Avoid changing several rendering options at once before this comparison.

Restore the original live value:

```sh
hyprctl eval 'hl.config({general = {allow_tearing = true}})'
```

A configuration reload also restores the saved value. If disabling tearing
helps, choose a persistent workaround after confirming the result. If it does
not, test direct scanout separately, then monitor VRR, keeping a record of each
combination.

## Secondary observations

Steam launch options for app 570 select X11 and invoke the user's
`run-on-3d-cache.sh` wrapper. The wrapper pins CPUs `0-7,16-23`, requests a
performance power profile, and exports HDR and Mesa anti-lag variables.
These may warrant a clean-launch comparison if compositor tests fail, but were
not changed during this investigation.

The pre-existing repository modifications, including the monitor changes to
8-bit color and fullscreen-only VRR, were preserved.
