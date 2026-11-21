#!/usr/bin/env bash
# Capture installed versions and explicit installation inputs without syncing.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT
pacman -Q > "$stage/installed-packages.txt"
pacman -Qm > "$stage/aur.txt"
pacman -Qqen > "$stage/explicit-packages.txt"
pacman -Qqem > "$stage/explicit-foreign-packages.txt"
for name in installed-packages.txt aur.txt explicit-packages.txt explicit-foreign-packages.txt; do
    LC_ALL=C sort "$stage/$name" > "$name"
done
