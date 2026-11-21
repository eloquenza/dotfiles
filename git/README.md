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

## Pager

Install git-delta. Delta highlights normal Git output and preserves patch shape
through its color-only filter for interactive staging. Theme selection is
automatic. Side-by-side output is optional: `git -c delta.side-by-side=true diff`.
Use `git --no-pager diff` for raw output. A GIT_PAGER environment variable
has priority over core.pager; this tool session exports GIT_PAGER=cat, so tests
invoke delta directly or unset that override only in their child process.

There is no global pull/rebase or merge-history policy. In the installed Git
2.56, an unconfigured pull defaults to fast-forward-only.
