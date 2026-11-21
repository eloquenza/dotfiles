#!/bin/sh
# Local MPRIS metadata and controls need no Spotify Web API credentials.
command -v playerctl >/dev/null 2>&1 || exit 0
status=$(playerctl status 2>/dev/null) || exit 0
case "$status" in
    Playing) icon='' ;;
    Paused) icon='' ;;
    *) exit 0 ;;
esac
metadata=$(playerctl metadata --format '{{artist}} — {{title}}' 2>/dev/null) || exit 0
# Keep track titles on one line and prevent Polybar formatting injection.
metadata=$(printf '%s' "$metadata" | tr '\n\r' '  ' | sed 's/%/%%/g')
printf '%s %s\n' "$icon" "$metadata"
