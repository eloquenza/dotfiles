#!/usr/bin/env bash
# Log Hyprland focus, monitor and workspace changes together with the cursor
# position. Handy for debugging windows (e.g. fullscreen games) that lose
# focus unexpectedly.
#
# Usage: hypr-focus-logger.sh [logfile]    stop with Ctrl+C
# Default log: ${XDG_STATE_HOME:-~/.local/state}/hypr-focus-logger/focus.log

set -euo pipefail

LOG=${1:-${XDG_STATE_HOME:-$HOME/.local/state}/hypr-focus-logger/focus.log}
SOCK="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"

mkdir -p "$(dirname "$LOG")"
echo "=== $(date '+%F %T') logger started ===" >>"$LOG"
echo "logging to $LOG"

nc -U "$SOCK" | while IFS= read -r line; do
    case "$line" in
        activewindow\>\>* | focusedmon* | workspace\>\>* | workspacev2* | activespecial* | \
            fullscreen* | moveworkspace* | activelayout* | openlayer* | closelayer*)
            printf '%s | cursor=%s | %s\n' "$(date +%T.%3N)" "$(hyprctl cursorpos)" "$line" |
                tee -a "$LOG"
            ;;
    esac
done
