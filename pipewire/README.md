# PipeWire audio

Link `.config/pipewire/` into `~/.config/pipewire/`. These are the active
pcquenza user overrides captured on 2026-11-21, replacing the old standalone
PulseAudio daemon configuration.

The graph uses 48 kHz with quantum 512 and bounds 256–2048. The PulseAudio
compatibility server uses requests of 512 frames, with a minimum of 256.
Runtime `pw-metadata -n settings 0` confirmed the graph rate and quantum values.

The host uses `pipewire`, `pipewire-pulse`, and WirePlumber. Its
`pipewire.socket` and `pipewire-pulse.socket` user units are enabled. Reproduce
that socket activation with:

```sh
systemctl --user enable --now pipewire.socket pipewire-pulse.socket
```

Apply the configuration at the next audio-session restart. The `pactl` commands
used by the X11 desktop and audio helper work through `pipewire-pulse`.
