# Shared Selenized theme

Noctalia selects the palette and renders Hyprland Lua colors, WezTerm colors,
and a declarative VS Code theme. Selenized sRGB values come from
https://github.com/jan-warchol/selenized/blob/master/the-values.md.
The cyan primary and blue secondary supply the compositor border gradient.

Link `.config/noctalia/appearance.toml`, its `palettes/Selenized.json`, and its
`templates/` files into `~/.config/noctalia/`. Noctalia GUI settings override
config files; select Custom → Selenized and disable Pure Black there.

The local VS Code theme uses `vscode-extension/package.json` alongside the
generated `theme.json` under `~/.vscode/extensions/local.noctalia-selenized-1.0.0/`.
Select “Noctalia Selenized” in Code. Code OSS can link the same theme directory.

To use wallpaper colors later, choose a wallpaper palette in Noctalia;
the same templates continue to update the apps. Templates can be reapplied with
`noctalia msg templates-apply`.
