#!/bin/bash

WALLPAPER_DIR="$HOME/Pictures/wallpapers"

RANDOM_WALL=$(find "$WALLPAPER_DIR" -type f | shuf -n 1)

awww img "$RANDOM_WALL" \
    --transition-type grow \
    --transition-duration 2 \
    --transition-fps 60 \
    --transition-pos 0.8,0.8

wal -i "$RANDOM_WALL" -a 100 -n --backend colorthief
cp "$HOME/.cache/wal/colors" "$HOME/.cache/wal/colors-foot"

for tty in /dev/pts/[0-9]*; do
    cat "$HOME/.cache/wal/sequences" > "$tty" &
done

pkill -USR2 waybar
