#!/bin/sh
# One bar per connected monitor; the tray belongs to the first bar only.
[ "${XDG_SESSION_TYPE:-x11}" = x11 ] || exit 0
command -v polybar >/dev/null 2>&1 || exit 0
config="${XDG_CONFIG_HOME:-$HOME/.config}/polybar/config"
[ -f "$config" ] || exit 0
pkill -u "$(id -u)" -x polybar 2>/dev/null || :
attempt=0
while pgrep -u "$(id -u)" -x polybar >/dev/null 2>&1; do
    attempt=$((attempt + 1))
    [ "$attempt" -lt 50 ] || exit 1
    sleep 0.1
done
monitors=$(polybar --list-monitors | cut -d: -f1)
tray=right
if [ -z "$monitors" ]; then
    TRAY_POSITION=$tray polybar --config="$config" --reload top &
else
    printf '%s\n' "$monitors" | while IFS= read -r monitor; do
        [ -n "$monitor" ] || continue
        MONITOR=$monitor TRAY_POSITION=$tray polybar --config="$config" --reload top &
        tray=none
    done
fi
