#!/bin/bash

dir="$HOME/Projects/Code"
fuzzel=(fuzzel --dmenu --only-match --prompt "Projects: " \
    --minimal-lines --lines 10 --width 25)

options=(" Go to Projects")
choice=$({ printf "%b\n" "${options[@]}"; ls -I old "$dir" | sort; } | "${fuzzel[@]}" )

[[ -z "$choice" ]] && exit 0

case "$choice" in
    "${options[0]}") $TERMINAL yazi "$dir" ;;
    *) $TERMINAL -D "$dir/$choice" -- "$EDITOR" . ;;
esac

notify-send "$TERMINAL" "Using this"
