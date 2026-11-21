# VS Code configuration

`settings.json` captures the current default profile. The independent named
pcquenza-vscode profile is preserved readably in
`profiles/pcquenza-vscode/settings.json` and in the importable
`pcquenza.code-profile`. The named profile uses Better Selenized Dark; the
default profile uses Noctalia Selenized. Neither overwrites the other.

Refresh with `python3 vscode/update-profile.py`. The export preserves extension
identifiers, disabled states, and pinned/pre-release/application scope where
present. It omits workspace associations, history, UI storage, account data,
and installation paths. Identifiers without marketplace UUIDs are retained;
install their VSIX manually if they cannot be resolved during import. Snippets
are empty and there is no keybindings override in the current named profile.
Locally generated themes come from Noctalia.

Import pcquenza.code-profile through Code's Profiles interface. Refreshing
only updates repository files; it does not switch profiles or install anything.
