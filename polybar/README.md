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

## Optional weather

Without a key and explicit location, the weather script exits silently and
makes no network requests. Store OPENWEATHERMAP_KEY plus OPENWEATHERMAP_LAT
and OPENWEATHERMAP_LON in an untracked `~/.config/polybar/weather.env`, with
permissions 600. The older `~/.secrets/openweathermap_secrets` and city-ID
setting remain compatible, but coordinates use the current API interface.
No automatic geolocation service is contacted. Requests use HTTPS, timeouts,
and validated numeric temperatures; the forecast is optional if unavailable.
See the [OpenWeather API reference](https://openweathermap.org/api/current).


## Audio

The volume helper uses pactl against the current default sink, compatible with
pipewire-pulse. It keeps two-percent steps and the previous 200% upper bound;
no pacmd, fixed sink index, or KDE OSD service is required. 
