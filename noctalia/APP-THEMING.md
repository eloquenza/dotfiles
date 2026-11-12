# Application palette integration

`apps.toml` uses Noctalia's existing palette without changing shell appearance.
Generated application files are not committed. Toolkit templates are adapted
from the installed Noctalia built-ins; color roles absent from fixed palettes
map to Selenized's explicit surface and ANSI roles.

GTK imports are appended to local user stylesheets; existing symlink targets
are preserved. Qt5ct/Qt6ct retain their widget styles and other preferences.
KDE color sections merge into kdeglobals without replacing unrelated settings.

Discord/Vesktop uses palette variables only, without downloaded CSS or layout
changes. Betterbird uses palette-only CSS and the profile wiring adapted from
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
UI palette's on-surface role stays separate. fzf gives its current row a stronger
surface, selected rows cyan with dark text, matches yellow, its pointer cyan,
and its multi-select marker magenta. Its usual Fish plugin layout defaults are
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
