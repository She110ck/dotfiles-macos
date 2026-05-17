#!/usr/bin/env bash

VOL="${INFO:-$(osascript -e 'output volume of (get volume settings)' 2>/dev/null)}"
[ -z "$VOL" ] && VOL="0"

if [ "$VOL" -eq 0 ]; then
  ICON="󰖁"
elif [ "$VOL" -lt 35 ]; then
  ICON="󰕿"
elif [ "$VOL" -lt 70 ]; then
  ICON="󰖀"
else
  ICON="󰕾"
fi

sketchybar --set "$NAME" icon="$ICON" label="$VOL%"
