#!/bin/sh
# Optional weather: missing configuration must not break the X11 bar.
config="${XDG_CONFIG_HOME:-$HOME/.config}/polybar/weather.env"
if [ -r "$config" ]; then
    . "$config"
elif [ -r "$HOME/.secrets/openweathermap_secrets" ]; then
    . "$HOME/.secrets/openweathermap_secrets"
fi
[ -n "${OPENWEATHERMAP_KEY:-}" ] || exit 0
command -v curl >/dev/null 2>&1 || exit 0
command -v jq >/dev/null 2>&1 || exit 0
set -- --data-urlencode "appid=$OPENWEATHERMAP_KEY" --data 'units=metric'
if [ -n "${OPENWEATHERMAP_LAT:-}" ] && [ -n "${OPENWEATHERMAP_LON:-}" ]; then
    set -- "$@" --data-urlencode "lat=$OPENWEATHERMAP_LAT" --data-urlencode "lon=$OPENWEATHERMAP_LON"
elif [ -n "${OPENWEATHERMAP_CITY:-}" ]; then
    # Compatibility with the existing city-ID configuration; prefer coordinates.
    set -- "$@" --data-urlencode "id=$OPENWEATHERMAP_CITY"
else
    exit 0
fi
current=$(curl --silent --fail --connect-timeout 5 --max-time 10 --get "$@" \
    https://api.openweathermap.org/data/2.5/weather) || exit 0
temp=$(printf '%s' "$current" | jq -er '.main.temp | numbers | round') || exit 0
icon=$(printf '%s' "$current" | jq -er '.weather[0].icon') || exit 0
case "$icon" in
    01d) glyph='';; 01n) glyph='';; 02d) glyph='';; 02n) glyph='';;
    03*) glyph='';; 04*) glyph='';; 09*) glyph='';; 10*) glyph='';;
    11*) glyph='';; 13*) glyph='';; 50*) glyph='';; *) glyph='?';;
esac
trend=''
if forecast=$(curl --silent --fail --connect-timeout 5 --max-time 10 --get "$@" \
    --data 'cnt=1' https://api.openweathermap.org/data/2.5/forecast) && \
    next=$(printf '%s' "$forecast" | jq -er '.list[0].main.temp | numbers | round'); then
    if [ "$next" -gt "$temp" ]; then trend=" ↑ $next°C"
    elif [ "$next" -lt "$temp" ]; then trend=" ↓ $next°C"
    else trend=" → $next°C"
    fi
fi
printf '%s %s°C%s\n' "$glyph" "$temp" "$trend"
