# System configuration audit — 2026-11-13

This is a preservation inventory, not a migration. No live configuration was
changed, no existing repository files were replaced, and nothing was deleted.
**Keep the i3 setup.** Any cleanup suggestions below are flags for later review.
The existing modifications to Hyprland, i3, `nvim/init.vim`, and the untracked
`umbriel/` directory were present before this audit and were left intact.

## What the scan established

- This installation is CachyOS, with a CachyOS kernel and Limine/Snapper boot
  integration. The main README still describes the older i3/Polybar/urxvt setup.
- Much of the recent Hyprland/Noctalia/Fish/terminal work is already linked into
  this repository: 45 files in the automatic path comparison resolved to the
  repository itself. Do not overwrite them with copies of themselves.
- Several important parts of the current desktop remain outside the repository.
  Some configuration also contradicts the repository's restore instructions.
- Pacman reports **2,406 installed packages**, **492 explicitly installed
  packages**, and **23 foreign packages** (including foreign dependencies).
- Comparing readable package backup files with pacman's recorded original MD5
  values found **25 changed files**. This identifies differences from the
  installed package, not necessarily hand edits: installers and applications
  can change these files too.

The accompanying [inventory](2026-11-13-inventory.json) records exact candidate
paths, repository comparisons, package names, extension IDs, and systemd links.
It contains metadata, not copies of configuration or credentials.

## Highest-value additions

Paths beginning with `~` refer to `/home/eloquenza` on this machine.

| Area | Live source(s) | What is worth preserving |
| --- | --- | --- |
| User services and masks | `~/.config/systemd/user/{cliphist-text,cliphist-image,hypridle}.service`, the `*.wants/` links, and the `dunst.service` / `hyprpaper.service` masks | Clipboard watchers, restart behavior, Hyprland-only idle startup, enabled services, and deliberate masks. The repo's Hyprpaper unit conflicts with the live `/dev/null` mask. Preserve the intended enable/mask operations in setup instructions. |
| PipeWire | `~/.config/pipewire/pipewire.conf.d/99-gaming-quantum.conf`, `~/.config/pipewire/pipewire-pulse.conf.d/99-gaming-buffer.conf` | 48 kHz audio, quantum 512 with 256–2048 bounds, and Pulse compatibility request/buffer tuning. These replace none of the retained historical PulseAudio files automatically. |
| EasyEffects | `~/.local/share/easyeffects/{input,output,autoload}/`, `~/.config/easyeffects/db/` | Six named presets, including microphone noise reduction, headset EQ, and dynamics; two device autoload bindings. Review device identifiers separately from reusable presets. The application also has effect preferences in its config database directory. |
| Audio jack retasking | `/etc/modprobe.d/hda-jack-retask.conf` **and** `/usr/lib/firmware/hda-jack-retask.fw` | The module option references this small, unowned firmware patch. Saving only the module option would leave a broken dependency. Hardware-specific: document the matching machine. |
| Fish plugin and prompt setup | `~/.config/fish/fish_plugins`, `~/.config/fish/functions/fish_user_key_bindings.fish`, selected preferences from `fish_variables` | `done`, `fzf.fish`, Tide v6, `fzf --fish` bindings, prompt layout, notification preferences, and user PATH. `config.fish` is already linked. Turn the intended universal variables into explicit setup/configuration; avoid copying the entire runtime variable file and its numerous prompt caches. |
| Noctalia GUI state | `~/.config/noctalia/settings.json`, `plugins.json`, selected `plugins/*/settings.json` | Actual bar layout, fonts, monitor placement, launcher, clipboard, wallpaper, screen-toolkit paths/OCR/recording preferences, calendar preferences, and six enabled plugin registrations. Existing tracked palette templates do not preserve these settings. Strip history, detected capabilities, location, API keys, and other runtime/account fields before tracking. |
| Desktop theme integration | `~/.config/gtk-{3,4}.0/{settings.ini,gtk.css}`, `~/.config/qt{5,6}ct/qt{5,6}ct.conf`, `~/.config/xsettingsd/xsettingsd.conf`, `~/.config/Kvantum/kvantum.kvconfig`, `~/.config/kdeglobals`, `~/.gtkrc-2.0` | Import wrappers and toolkit preferences: adw-gtk3-dark, Darkly, KvLibadwaita, fonts/icons/cursors. Keep the wrappers and desired settings, while continuing to generate palettes from the tracked Noctalia templates. Review `kdeglobals` for application state before copying. |
| Font rendering and dconf | `~/.config/fontconfig/fonts.conf`, selected `/org/gnome/desktop/interface/` dconf keys | RGB subpixel settings, antialiasing, hinting, DPI 108, Fira Sans 12, Bibata cursor size 32, dark preference. Export selected dconf keys or document reproducible commands; do not track the binary dconf database. |
| Screenshot helpers | `~/.local/bin/screenshot-annotate`, `screenshot-quick` | Grim/slurp/Satty capture, timestamped paths, clipboard copy, notifications. `screenshot-quick` needs review: when `freeze` succeeds, the script proceeds to read `$FILE` without passing that filename to `freeze`. Confirm the intended behavior before making it the canonical helper. |
| X11 compositor startup | `~/.local/bin/start-picom-x11`, `~/.config/autostart/picom.desktop` | An X11-only guard that prevents Picom starting under Wayland. Preserve alongside the existing i3 setup. |
| CPU affinity helpers | `~/development/personal/scripts/{cpu-find-l3-cache,run-on-3d-cache,run-on-3d-cache_wayland}.sh` | CPU/cache discovery, game affinity, and scoped performance-profile handling. This scripts directory is outside any Git repository. Document hardware assumptions and compare the two launchers before choosing how to retain them. |
| Hardware access and OpenCL | `/etc/udev/rules.d/{50-keychron,99-powercap}.rules`, `/etc/environment.d/30-opencl.conf`, `/etc/profile.d/opencl.sh` | Keychron hidraw access, RAPL energy-counter readability, and `RUSTICL_ENABLE=radeonsi`. Preserve as opt-in machine configuration. |
| Crash diagnostics | `/etc/sysctl.d/{90-crash-debug,99-crash-watchdog}.conf`, `/etc/systemd/journald.conf.d/90-crash-debug.conf` | SysRq, NMI watchdog, persistent journals, and one-second journal syncing. Preserve with a note on whether these were intended for temporary diagnosis or permanent use. |

### Decisions needed before preserving Noctalia state

The tracked README describes selecting Custom → Selenized and reapplying
templates. The live `settings.json` instead has wallpaper colors enabled,
`predefinedScheme = Solarized`, `templates.enableUserTheming = false`, and an
empty active template list. Record the intended setup after reconciling these
sources; simply adding GUI state may preserve an accidental override.

Enabled plugins are privacy-indicator, screen-toolkit, slowbongo,
vscode-provider, weekly-calendar, and workspace-overview. Preserve their sources,
versions/manifests, registrations and chosen preferences. Installed plugin code
and preview assets need not all be vendored unless locally modified or required
for an offline restore. This audit did not compare plugin code against upstream.

## Existing repository files that differ from live configuration

| Repository entry | Live difference / suggested action |
| --- | --- |
| `git/.gitconfig` | The active `~/.gitconfig` uses GitHub CLI credential helpers, `main`, and `core.fileMode`. The linked `~/.config/git/.gitconfig` has the repo's larger alias/delta setup, but its name is not the usual XDG `git/config`; Git's reported loaded origins do not include it. Preserve the intended active config and fix/document installation paths. Also preserve `~/.config/git/ignore` (ignores local Claude settings). Do not copy credential stores. |
| `vscode/settings.json` | One observed difference: the active theme is `Noctalia Selenized`, replacing `Better Selenized Light`. Preserve the selected theme and extension installation procedure. |
| `picom/.config/picom.conf` | Live configuration is at `~/.config/picom/picom.conf` and has different contents. Preserve the current X11 variant and document the intended path. Keep the older version available until reviewed. |
| `polybar/config`, `polybar/launch.sh` | Live copies contain a substantially different bar/module/font setup and a per-connected-monitor launcher. Preserve as a separate i3/X11 variant or reconcile deliberately. **Do not remove the existing i3/Polybar setup.** |
| `shell/.bashrc` | The live file is a short Arch-style shell setup with fzf initialization. Repository aliases/functions are not installed at their old home paths. Preserve alternate shell startup behavior without assuming the old Bash configuration is still active. |
| `xdg/.config/user-dirs.dirs` | The live file maps several media/public/template directories to `$HOME`, adds projects, and keeps docs/downloads. Capture desired mappings after checking intent; directory symlinks to `/data` need separate setup documentation. |
| `etc/locale.conf` | Live configuration uses English messages with German regional categories. Preserve alongside enabled `en_US`/`de_DE` entries from `/etc/locale.gen`, timezone, and console/X11 keyboard preferences. |
| `etc/mkinitcpio.conf` | Live hooks use systemd, microcode, KMS, Plymouth, sd-encrypt and a Limine/Snapper overlay drop-in. Preserve the current boot recipe as a machine-specific setup, rather than restoring the older file blindly. |
| `etc/udev/rules.d/60-ioschedulers.rules` | Live rules select BFQ for rotational disks and ADIOS for nonrotational SATA/MMC and NVMe devices. Preserve the machine's intended rules and required scheduler support. |
| `NetworkManager/etc/NetworkManager/NetworkManager.conf` | Live content differs and the repo's two DNS drop-ins are absent. Capture the current DNS/network setup deliberately; systemd-resolved has enable links. Never add NetworkManager connection secrets. |
| `ntpd/etc/ntp.conf` | Live content differs, while systemd-timesyncd has enable links. Flag NTP configuration as a historical/alternate setup pending a decision; do not assume a differing package config is a useful customization. |

`~/.bash_profile`, `~/.profile`, `~/.zshrc`, and fzf shell initialization files
are additional shell setup candidates. The profile includes older-looking
browser/editor/terminal choices; reconcile those with the current Fish session
rather than treating every line as desired state.

## Other worthwhile additions

| Area | Sources and preservation notes |
| --- | --- |
| mpv | `~/.config/mpv/mpv.conf` and `input.conf`: substantial gpu-next/Vulkan, PipeWire, HDR/tone mapping, subtitle, caching, video and screenshot preferences. Record shader sources/licenses if keeping `shaders/`; their presence alone does not mean the current config enables them. Exclude playback/watch history. |
| VS Code extensions and profiles | Installed extension IDs are included in the inventory (29 entries in the extension registry). Also review `~/.config/Code/User/profiles/*/settings.json` and `extensions.json`; the named profile differs from the top-level settings. Do not copy profile chat/model/account data. The user snippets directory is empty and there is no top-level `keybindings.json`. |
| Code launch flags | `~/.config/code-flags.conf`: Wayland, Vulkan and Skia options, with a comment explaining a disabled flag that interferes with CLI file arguments. |
| Presentation tools | `~/.config/pympress` and `~/.local/share/applications/io.github.pympress.desktop`: presenter/content layout, fullscreen, pointer behavior and desktop integration. Keep preferences and remove session geometry where unnecessary. The `~/.local/bin/pympress` entry is an installation-generated Python launcher; document installation instead of treating it as a custom script. |
| Miscellaneous tools | `~/.config/micro/bindings.json`, `btop/btop.conf`, `htop/htoprc`, `nvtop/nvtop.colors`, `cava/config`, `fuzzel/fuzzel.ini`, `flameshot/flameshot.ini`, selected Thunar/image-viewer preferences. Review whether these are used; Fuzzel contains repeated color sections. Avoid saved window state, recent files and playlists. |
| PDF helper | `~/development/personal/scripts/count-pdf-pages.sh` is a small unversioned utility worth reviewing. `tmp.sh` in that directory is only a candidate for manual inspection, not a proposed addition. |
| Browser/mail styling | Thunderbird has a small `user.js` and `chrome/{userChrome,userContent}.css`. Review these as glue for the already tracked Betterbird styling hooks. No custom `user.js`/Chrome CSS was found by the targeted Firefox profile scan. Do not snapshot whole profiles or `prefs.js`. |
| Spotify/Spicetify | `/etc/spotify-launcher.conf` enables Wayland. Live Spicetify uses `~/.config/spicetify/config-xpui.ini`, while the repository has the older `config.ini` path. Preserve theme selection/install steps and rely on tracked templates for generated Noctalia theme colors/CSS. |
| Scheduler | `/etc/scx_loader/config.toml` selects `scx_cosmos` in Gaming mode. Capture it with its package/service dependencies. |
| Login manager | `/etc/sddm.conf.d/sddm.conf`: Wayland greeter, solarized theme, Bibata cursor. Prefer a minimal file containing chosen overrides; document theme packages. |
| Boot/snapshots | `/etc/default/limine`, `/etc/limine-snapper-sync.conf`, `/etc/snapper/configs/root`, `/etc/conf.d/snapper`, `/etc/plymouth/plymouthd.conf`, relevant mkinitcpio settings. Save a parameterized recipe: replace disk/LUKS UUIDs and machine paths with explicit placeholders. Note the existing `.pacnew` for later review. |
| Package manager | `/etc/pacman.conf` contains CachyOS znver4 repos, Chaotic AUR, multilib, and download/UI choices. Preserve architecture/repository intent and required trust setup, rather than copying ranked mirrorlists or keyrings. `/etc/pacman.d/hooks/90-mkinitcpio-install.hook` and `/usr/local/bin/mkinitcpio` are supplied by `limine-mkinitcpio-hook`; record that dependency instead of vendoring them. |
| Firewall / SSH | Pacman reports changed UFW rules/settings and `sshd_config`. Review and preserve sanitized policy separately; do not copy host keys or connection data. The SSH config contains the literal `PasswordAuthentication np`, which needs validation before becoming canonical. Runtime firewall/service state was not verified. |
| Mounts / locale | Save a template or installation notes for `/etc/fstab`, Btrfs subvolumes, `/data` and home directory symlinks, locale generation, timezone, `/etc/default/{keyboard,locale}` and `/etc/X11/xorg.conf.d/00-keyboard.conf`. Avoid preserving raw storage identifiers as portable defaults. |
| Other developer settings | Review sanitized preferences in `~/.ssh/config`, `~/.condarc`, `~/.arduino15/arduino-cli.yaml`, and assistant/tool settings separately. These were identified by location/metadata, not copied. Exclude credentials, local trust/approval records, conversation history and machine-specific project access. |

The local Weather Icons font may be needed for the retained Polybar setup.
Document its installation/source rather than blindly adding font binaries.

## Package and service snapshots

The old package files have 695 installed-package lines and 80 AUR lines; they
are not a current installation recipe. The inventory records explicit native
packages separately from explicit foreign packages and all foreign packages.
Foreign does not prove AUR provenance: it means absent from the configured sync
databases. Versions alone are poor restore instructions on a rolling release.

Systemd link metadata captures the system and user enablement/mask choices.
Notable system selections include NetworkManager, resolved, timesyncd, SDDM,
Bluetooth, Avahi, CUPS, UFW, ananicy-cpp, bpftune, dmemcg-booster, scx_loader,
OOMD, Docker socket activation, Snapper/Limine, mirror ranking and fstrim.
User links include arch-update, hyprpolkitagent, hypridle and the two cliphist
watchers; Dunst and Hyprpaper are masked.

These links establish configured enablement, **not that services are running**.
There is also a system-scope link to the user `gnome-keyring-daemon.service`;
flag that unusual placement for validation before reproducing it.

## Flagged for possible cleanup only — retain for now

- Keep **all i3, Polybar and related X11 material**, including alternate variants.
  Refresh README documentation to distinguish supported setups and installation
  paths instead of deleting the older desktop.
- Old GRUB, NVIDIA, Unbound/resolvconf, aria2 pacman downloader, NTP and
  PulseAudio configurations may be historical or alternate-machine material.
  Their old installation paths are absent here in many cases. Label/archive
  decisions can wait; absence on this host is not grounds for deletion.
- `~/.config/matugen/config.toml` references missing Ax-Shell paths;
  `~/.config/matugen/config.toml.bak` duplicates it. Flag these and old
  Ambxst/Caelestia generated palettes as leftovers; do not promote them blindly.
- `~/.config/hyprwhspr/config.json` contains only a schema reference, and the
  ripgrep-all configuration has an empty custom adapter list. These add little
  beyond documenting package installation.
- `~/.config/wezterm/diagnostic.lua` and `TERMINAL-REVIEW.md` may be useful
  troubleshooting artifacts; keep them separate from the normal terminal config.
- `/usr/local/bin/ambxst` and `remove-nvidia` are unowned local scripts, but
  appear related to older desktop/hardware workflows. Review before preserving
  them as supported setup utilities.
- Generated Noctalia colors/themes, plugin downloads, fzf source checkout,
  Neovim plugin checkouts, temporary Fish variable files, logs, undo files,
  caches and session state should not be swept into the repository.

## Scope and limits

Inspected tracked-file/live-path relationships, conventional home configuration
locations, local scripts/desktop launchers, `/etc`, `/usr/local`, pacman's local
package/backup metadata, systemd links, selected dconf desktop keys and selected
browser/mail styling paths. The file comparisons use current working-tree
contents, including your pre-existing edits. The path mapping is conventional,
not proof of which configuration an application loads; the Picom and Git path
issues were checked separately.

System/user bus access was unavailable in the sandbox, so no running-service or
live desktop assertions are made. Reading dconf returned interface preferences
but also a runtime-directory warning; other desktop settings may remain to be
exported from a normal user session. Thirty-seven package backup files were
unreadable, including protected sudoers, printing and libvirt configuration,
and credential/account databases. No elevated scan was performed.

This was not a byte-by-byte audit of all package-owned files, firmware,
application databases, mounted data volumes, other users, or projects. Protected
directories may contain additional policy worth reviewing later. Credential
stores, SSH/GPG private keys, browser/account databases, histories and secret
directories were not copied into these artifacts. A listed file is a review
candidate, not a claim that all of its contents are safe to publish.

Suggested preservation order: services/masks and audio; Fish/Noctalia/desktop
glue; local scripts and hardware rules; current application settings; then a
parameterized system-install recipe and updated README. Keep each group a
separate reviewable change and retain all i3 material.
