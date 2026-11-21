# System configuration

## Initramfs

`mkinitcpio.conf` and `mkinitcpio.conf.d/10-limine-snapper-sync.conf` preserve
the active pcquenza initramfs configuration captured on 2026-11-21. Install
them at the corresponding `/etc/` paths.

The configuration uses automatic module detection and KMS instead of forcing
NVIDIA modules. Its systemd-based hook chain includes microcode, keyboard and
console setup, Plymouth, and encrypted-root support. The separate local
drop-in appends `sd-btrfs-overlayfs` for Limine/Snapper snapshot booting.

Required integration comes from the installed `mkinitcpio`, Plymouth,
`limine-mkinitcpio-hook`, and Limine/Snapper packages. The active
`/usr/local/bin/mkinitcpio` wrapper belongs to `limine-mkinitcpio-hook`; it is
not a local script to vendor. The obsolete NVIDIA-specific pacman hook is
removed; use the package-provided initramfs and Limine hooks.

These files preserve this machine's boot recipe. Installing them on another
machine requires matching its encryption, root filesystem, and boot packages.
No initramfs was regenerated while capturing them.
