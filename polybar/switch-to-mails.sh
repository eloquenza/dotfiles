#!/bin/sh
command -v betterbird >/dev/null 2>&1 || exit 0
betterbird >/dev/null 2>&1 &
i3-msg 'workspace "5: mails"'
