# Application palette integration

`apps.toml` uses Noctalia's existing palette without changing shell appearance.
Generated application files are not committed. Toolkit templates are adapted
from the installed Noctalia built-ins; color roles absent from fixed palettes
map to Selenized's explicit surface and ANSI roles.

GTK imports are appended to local user stylesheets; existing symlink targets
are preserved. Qt5ct/Qt6ct retain their widget styles and other preferences.
KDE color sections merge into kdeglobals without replacing unrelated settings.

Discord/Vesktop uses palette variables and targeted composer color selectors,
without downloaded CSS or layout changes. Betterbird uses palette-only CSS and the profile wiring adapted from
https://github.com/noctalia-dev/community-templates/tree/main/betterbird.
Only profiles identified as Betterbird are touched.

Spotify needs Spicetify and the Noctalia theme selected with color scheme
Selenized; `spicetify backup apply --no-restart` performs initial setup.
The user-local CLI release was verified against its GitHub asset digest.
Spotify updates may require running backup/apply again.

Steam needs Millennium and the Material-Theme skin from
https://github.com/kuska1/Material-Theme, with Color=Matugen and Appearance=Dark.
Millennium 3.6 stores themes in Steam/millennium/themes; legacy paths can link
there. Restart Steam after installing its theming dependency.

Neovim loads its generated native colorscheme on startup, with a fallback to
its existing theme; no new plugin is required. Existing running editors can
use `:colorscheme noctalia` to load the generated colors.

Close and reopen GTK/Qt/KDE applications, Betterbird, and Discord/Vesktop to
ensure all styles reload. Noctalia's template hooks update files on later
palette changes. App restarts are deliberately left to the user.

The installed Millennium beta is configured in both its legacy `themes.json`
and current `config.json` formats; current versions migrate and remove the legacy
file on startup. The legacy Steam skin directory links to the new theme directory.

Templates and hooks adapted from Noctalia community templates were reviewed at
revision fdb6e95e359c8f02f1fd247148b214bc130c4874. Notification-only changes are
an accent outline and a 0.98-opacity surface: the installed shell does not expose
an independent notification shadow, and global shell shadows were left alone.

## Shell tools and Firefox

Fish sources generated shell and fzf colors after the distribution config.
Colors are session-local rather than universal; fzf replaces color arguments
without accumulating copies or removing non-color options. New shells pick up
updates; existing shells can source both generated files.

Fastfetch had no user configuration; its generated config explicitly includes
the standard module list. Edit `templates/fastfetch.jsonc` to customize modules.

Firefox uses Noctalia's built-in Pywalfox-compatible native host; no Python daemon
is needed. The Pywalfox Firefox extension must be installed and enabled in each
profile to be themed. `noctalia firefox-theme install` registers the native host;
`noctalia firefox-theme update` pushes the generated palette to running hosts.
Obsidian and icon themes are not changed by these integrations.

Firefox integration is disabled by default after a readability comparison with
its dedicated browser themes. Its template is retained for optional use, but
Noctalia no longer generates/pushes Firefox colors. Disable Pywalfox in Firefox
and reselect the preferred browser theme to clear an already-applied dynamic
theme. The native host and installed extension are not removed.

## Readability refinements

Dark terminal foreground and selected text use warm ivory (#fbf3db). The shell
UI palette's on-surface role stays separate. fzf gives its current row a near-black
surface, selected rows orange with dark text, bold reversed orange match blocks,
a cyan pointer, and a magenta multi-select marker. Its usual Fish plugin layout defaults are
supplied only when neither options nor an options file was already configured.
fd color escapes are disabled only inside fzf file picking; ordinary listings
are unchanged. bat previews use the generated Noctalia syntax theme.

Fish suggestions/comments use the more readable body-neutral shade. Tide's
success, failure, staged, dirty and conflicted states are mapped explicitly;
its layout and unmentioned segment settings are preserved. Fastfetch explicitly
lists standard modules: an existing config without `modules` produces an empty
module list in the installed Fastfetch version.

## SteamRT3 compatibility blocker

On 2026-11-12, Steam beta runs from `steamrt64/steam`, while the installed
`millennium 3.6.3_beta.1-1` package contains only the older bootstrap libraries.
Millennium is absent from the running client's loaded libraries, so no skin can
apply yet. Use the older stable Steam client or a Millennium build containing
https://github.com/SteamClientHomebrew/Millennium/pull/949 (merged 2026-11-11).
Verify the Millennium menu appears after restarting before troubleshooting
Material/Matugen colors. The theme files and selections are already prepared.

## Extended application roles

Noctalia renders `templates/app-context.json` to
`~/.local/state/noctalia/app-context.json`. Its synchronous post-hook
`hooks/app-roles.py` merges the core colors with `roles/selenized.json` and renders
`templates/apps/`. This adds named application roles (including Selenized orange)
without repurposing Noctalia's shell palette. Native built-in template switches
remain disabled; `shared_application_roles` is a user template registration.

The hook writes only GTK3, Vesktop, Spotify and fzf theme outputs. Other connectors
continue using their existing templates. It checks selection contrast, validates
all substitutions before writing, and atomically replaces changed files. Spotify
is reapplied without restart; a hash receipt allows failed applies to retry.
`--context PATH --stage DIR` renders without changing live settings.

- Vesktop: explicit composer surface, ivory text/placeholder, orange caret and
  focus outline, plus readable orange/dark selections and button states.
- Thunar: app-scoped orange selected-file background and dark text, including
  unfocused selections. Thunar’s file renderers read the legacy GTK3 named
  selection tokens directly, so those tokens also use orange/dark; other GTK3
  applications using these tokens inherit that selection pair. The generic
  GTK3 accent stays unchanged.
- Spotify: orange Encore accents and selected rows with dark text, including
  nested Encore scopes; green success, yellow warning and red failure stay distinct.
- fzf: orange search matches, bright orange focused matches, dark focus surface,
  magenta multi-select markers and cyan pointer. Yellow remains a warning role.

The dark selection pair is `#ed8649` / `#181818` (6.85:1 contrast). Dark and light
rendering, actual GTK3 widget selection colors, and fzf option parsing were checked.
Running app visuals still need review: reload Vesktop/Spotify and fully quit/reopen
Thunar if their previous styles are cached. Existing Fish sessions can run
`source ~/.config/fzf/themes/noctalia.fish`.
