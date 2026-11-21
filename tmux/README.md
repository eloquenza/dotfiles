# Optional tmux

Link `.tmux.conf` to `~/.tmux.conf`. The config targets tmux 3.8 and uses
native formats for the session, windows, hostname, and clock. Powerline and
tmux-mem-cpu-load are no longer required. Install the tmux-256color terminfo
entry on machines where tmux runs.

TPM integrations are optional and guarded when TPM is absent. Install TPM at
`~/.local/share/tmux/plugins/tpm` to use the listed plugins; startup does not
download anything. This configuration is available independently of the
terminal emulator or desktop session.
