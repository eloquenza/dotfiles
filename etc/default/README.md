# Limine boot setup

`limine` preserves pcquenza's active `/etc/default/limine`, replacing the old
GRUB defaults. It enables configuration enrollment, uses `/boot` as the ESP,
and sets the kernel ordering and encrypted Btrfs root command line. The LUKS
UUID and mapped-root path are specific to pcquenza; adjust them for a different
installation rather than restoring this file unchanged.

`../limine-snapper-sync.conf` preserves the active settings from
`/etc/limine-snapper-sync.conf`: the CachyOS OS entry, eight snapshots, 85%
boot-partition usage limit, Btrfs paths and restore choices, menu formatting,
and enrollment commands. The local mkinitcpio overlay hook is preserved
alongside `../mkinitcpio.conf`.

The setup uses `limine`, `limine-entry-tool`, `limine-mkinitcpio-hook`,
`limine-snapper-sync`, and Snapper. Install these configurations at their
corresponding `/etc/` paths after preparing the machine's storage and boot
integration. Generated `/boot/limine.conf`, snapshot metadata, and enrolled
boot artifacts must be generated for that installation, not copied from Git.

The files were captured on 2026-11-21. No bootloader configuration or boot
artifact was changed on the live system.
