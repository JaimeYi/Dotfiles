#!/bin/bash

active_window=$(hyprctl -j activewindow)

output=$(echo "$active_window" | jq -r 'if . == null or .class == null then "Desktop" else .class end')

echo "$output"

