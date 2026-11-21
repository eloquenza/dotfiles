# Package inventories

Captured 2026-11-21; refresh without syncing or installing packages with
`bash pacman/update-package-inventory.sh`.

- `installed-packages.txt`: all installed packages and versions (`-Q`).
- `aur.txt`: foreign packages and versions (`-Qm`). The name is historical:
  foreign means absent from sync databases, not proven AUR origin.
- `explicit-packages.txt`: explicitly installed native names (`-Qqen`).
- `explicit-foreign-packages.txt`: explicitly installed foreign names (`-Qqem`).

Explicit lists are restoration inputs. Full inventories are observations,
not instructions to reinstall dependencies or pin rolling-release versions.
Resolve foreign package sources deliberately before restoring them.
