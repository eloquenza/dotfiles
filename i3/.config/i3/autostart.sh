#!/bin/sh
# Start the standalone X11 desktop once per i3 session, not on each reload.
[ "${XDG_SESSION_TYPE:-x11}" = x11 ] || exit 0

launch() {
    command -v "$1" >/dev/null 2>&1 || return 0
    "$@" &
}

# Shared Xresources colors must be loaded before Polybar starts.
if command -v xrdb >/dev/null 2>&1 && [ -f "$HOME/.Xresources" ]; then
    xrdb -merge "$HOME/.Xresources"
fi

# Preserve the dual-monitor layout only when both named Xorg outputs exist.
if command -v xrandr >/dev/null 2>&1 && xrandr --query | awk '
    $1 == "DisplayPort-0" && $2 == "connected" { left = 1 }
    $1 == "DisplayPort-1" && $2 == "connected" { right = 1 }
    END { exit !(left && right) }'; then
    xrandr --output DisplayPort-0 --mode 3840x2160 --rate 160 --pos 0x0 --primary \
        --output DisplayPort-1 --mode 2560x1440 --rate 144 --pos 3840x0 --dpi 163
fi

wallpapers="$HOME/media/pictures/wallpaper"
if [ -f "$wallpapers/solarized_bg.jpg" ] && [ -f "$wallpapers/solarized_bg_flopped.jpg" ]; then
    launch feh --no-fehbg --bg-scale "$wallpapers/solarized_bg.jpg" "$wallpapers/solarized_bg_flopped.jpg"
fi
launch dunst
if [ -f "$HOME/.config/polybar/launch.sh" ]; then
    sh "$HOME/.config/polybar/launch.sh"
fi
launch spotify-launcher
launch steam -silent
launch betterbird
launch nm-applet
launch pasystray
launch udiskie
if command -v redshift-gtk >/dev/null 2>&1; then
    launch redshift-gtk
else
    launch redshift
fi
