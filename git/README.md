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

## Approved conveniences

- commit.verbose shows the staged diff in the editor without adding it to the
  commit message.
- diff.mnemonicPrefix labels comparisons with index/worktree/commit prefixes.
- submodule.fetchJobs=0 lets Git choose reasonable parallelism.
- fetch.prune removes stale remote-tracking refs, not local branches.
- merge.conflictStyle=zdiff3 includes base context while trimming matching edges.

Color auto-detection, indent heuristics, and normal untracked-file display stay
at their defaults. No forced merge commits, merge summaries, automatic rebase,
or automatic stash behavior is added. Use `git pull --rebase` explicitly when
rebasing local commits is intended; do not use it to rewrite shared history.

## Small alias set

`git unstage PATH` removes a path from the index without discarding its working
copy. `git last` shows the latest commit with a file summary; `git graph` shows
a compact decorated graph; `git show-commits-for-file PATH` searches file
history across refs and accepts paths containing spaces.

These aliases invoke Git directly, not shell functions. The old git up,
commit-count-based branch/rebase helpers, and deleted-file shell helper are
retired. Standard Git commands remain available for deliberate operations.
