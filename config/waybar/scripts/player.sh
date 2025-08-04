players=$(playerctl --list-all -s)

output=$(~/.config/waybar/scripts/focus-tracker.sh)

for player in $players; do
	status=$(playerctl --player="$player" status 2>/dev/null)

	if [[ "$status" == "Playing" ]]; then
		title=$(playerctl --player="$player" metadata title 2>/dev/null)
		artist=$(playerctl --player="$player" metadata artist 2>/dev/null)

		case "$player" in
			spotify) icon="" ;;
			firefox) icon="󰈹" ;;
			chromium) icon="" ;;
			vlc) icon="󰕼" ;;
			*) icon="" ;;
		esac

		output="$icon  $artist - $title"
		break
	else
		if [[ "$status" == "Paused" ]]; then
			output="Paused"
		fi
	fi
done

echo "$output"
