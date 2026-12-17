#!/usr/bin/env bash

# Get current wallpaper path from aww-daemon
WALLPAPER=$(awww query 2>/dev/null | grep -oP 'image: \K\S+')
if [[ -n "$WALLPAPER" && -f "$WALLPAPER" ]]; then
    # Copy current wallpaper to fixed location for hyprlock
    cp "$WALLPAPER" /tmp/hyprlock-wallpaper.jpg 2>/dev/null
fi

# Fetch current album art before locking
~/.config/niri/fetch_art.sh &

# Lock the screen using hyprlock
hyprlock