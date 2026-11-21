# Git configuration

Link `.config/git/config` and `.config/git/ignore` into `~/.config/git/`.
The config preserves the current identity, GitHub/Gist GitHub CLI credential
helpers, default branch main, and executable-bit tracking. Neovim is the editor.

The old `~/.gitconfig` must be migrated rather than left as an overriding second
global config. The former `~/.config/git/.gitconfig` and `.gitignore_global`
links were incorrectly named and are obsolete. The standard `git/ignore` file
retains only the active local Claude settings exclusion; it deliberately does
not hide SQL files, archives, or whole source-directory names globally.

GitHub CLI is required at `/usr/bin/gh`; its credentials remain in the CLI's
own credential storage, not in this repository. Check configuration origins
with `git config list --show-origin --show-scope`.

This baseline adds no pager, pull/rebase policy, merge policy, or convenience
aliases. Optional workflow additions require a separate decision. In the
installed Git 2.56, an unconfigured pull defaults to fast-forward-only.
