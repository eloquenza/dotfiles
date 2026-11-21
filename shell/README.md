# Bash fallback

`.bashrc` captures the active pcquenza Bash configuration on 2026-11-21:
an interactive guard, colored ls/grep, a plain prompt, and optional fzf.
Link it to `~/.bashrc`. Fish remains the normal terminal shell. Powerline,
Python-version-specific paths, Conda initialization, desktop identity exports,
and locale overrides are no longer injected by this file.

`.bash_aliases` and `.bash_functions` remain optional helpers. The active
configuration does not source them; source them explicitly if wanted.
The separate live `.bash_profile` still has older browser/editor/terminal
choices and needs its own review before preservation.
