#!/bin/bash

WALLPAPER="$1"

if [[ ! -f "$WALLPAPER" ]]; then
	echo "Fondo no encontrado."
	exit 1
fi

echo "preload = $WALLPAPER" > ~/.config/hypr/hyprpaper.conf
echo "wallpaper = eDP-1,$WALLPAPER" >> ~/.config/hypr/hyprpaper.conf

wal -i "$WALLPAPER"

killall waybar 2>/dev/null && waybar &
hyprctl reload

echo "Fondo y esquema de colores aplicados"
