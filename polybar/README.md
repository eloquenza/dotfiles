# X11 fallback bar

Link this directory at `~/.config/polybar/`. The launcher explicitly loads
`config`, starts its `top` bar on connected monitors, and gives only the first
bar a tray. It runs only in X11 sessions and stops only this user's old bars.
i3's startup helper loads `.Xresources` first; fallback colors also work when
the Xresources database is empty.

Music uses local MPRIS through playerctl. No Spotify credentials, API client,
Spotipy daemon, or shared temporary socket is required. Left click toggles
playback, right click stops, and scrolling changes tracks. Saving a track to
the Spotify library remains an action in Spotify itself.

Dependencies include Polybar with i3/xkeyboard/PulseAudio support, playerctl,
Fira Sans, and a Nerd Font. Weather configuration is optional and separate.
