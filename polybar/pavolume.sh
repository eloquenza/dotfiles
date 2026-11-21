#!/bin/sh
# Works with pipewire-pulse; pacmd and KDE OSD helpers are not required.
command -v pactl >/dev/null 2>&1 || exit 0
sink='@DEFAULT_SINK@'
volume=$(pactl get-sink-volume "$sink" 2>/dev/null | awk '
    { for (i = 1; i <= NF; i++) if ($i ~ /^[0-9]+%$/) { sub(/%$/, "", $i); print $i; exit } }')
[ -n "$volume" ] || exit 0
case "${1:-}" in
    --up)
        next=$((volume + 2)); [ "$next" -le 200 ] || next=200
        pactl set-sink-volume "$sink" "$next%" ;;
    --down)
        next=$((volume - 2)); [ "$next" -ge 0 ] || next=0
        pactl set-sink-volume "$sink" "$next%" ;;
    --togmute) pactl set-sink-mute "$sink" toggle ;;
    --mute) pactl set-sink-mute "$sink" 1 ;;
    --unmute) pactl set-sink-mute "$sink" 0 ;;
    '')
        mute=$(pactl get-sink-mute "$sink" 2>/dev/null) || exit 0
        case "$mute" in *yes) printf ' %s%%\n' "$volume";; *) printf ' %s%%\n' "$volume";; esac ;;
    *) printf 'Unknown volume action: %s\n' "$1" >&2; exit 2 ;;
esac
