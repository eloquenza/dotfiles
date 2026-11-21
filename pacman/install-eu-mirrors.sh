#!/usr/bin/env bash
# Install the EU-only policy for Arch, CachyOS, and Chaotic-AUR mirrors.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
if (( EUID != 0 )); then
    echo 'Run this installer with sudo.' >&2
    exit 1
fi
for executable in reflector rate-mirrors python install systemctl; do
    command -v "$executable" >/dev/null
done
install -Dm755 --backup=numbered usr/local/sbin/update-eu-repo-mirrors /usr/local/sbin/update-eu-repo-mirrors
for config in \
    etc/xdg/reflector/reflector.conf \
    etc/conf.d/cachyos-rate-mirrors.env \
    etc/systemd/system/cachyos-rate-mirrors.service.d/eu-only.conf \
    etc/pacman.d/hooks/mirrorupgrade.hook \
    etc/pacman.d/hooks/cachyos-rate-mirrors.hook \
    etc/pacman.d/hooks/eu-repo-mirrorupgrade.hook; do
    install -Dm644 --backup=numbered "$config" "/$config"
done
systemctl daemon-reload
systemctl restart reflector.service cachyos-rate-mirrors.service
systemctl enable --now reflector.timer cachyos-rate-mirrors.timer
systemctl --no-pager status reflector.timer cachyos-rate-mirrors.timer
