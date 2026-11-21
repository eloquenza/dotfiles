# Package manager setup

`etc/pacman.conf` preserves the active pcquenza configuration: ten native
parallel downloads, the alpm download user, signature checks, and CachyOS
znver4/Chaotic-AUR repositories. There is no active XferCommand. Native
downloads replace the old aria2 configuration; see the
[pacman.conf reference](https://man.archlinux.org/man/pacman.conf.5.en#OPTIONS).
Repository selection requires compatible hardware, keyrings, and mirrorlists.
Install the separate EU policy with `bash pacman/install-eu-mirrors.sh` as root.

Package inventory formats and refresh instructions are in [PACKAGES.md](PACKAGES.md).
