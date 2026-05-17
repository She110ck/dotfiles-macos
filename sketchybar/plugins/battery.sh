#!/usr/bin/env bash

CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/sketchybar}"
THEME="${POI_SKETCHYBAR_THEME:-$(cat "$CONFIG_DIR/current_theme" 2>/dev/null || echo machine)}"
source "$CONFIG_DIR/themes/$THEME.sh" 2>/dev/null || source "$CONFIG_DIR/themes/machine.sh"

PERCENT="$(pmset -g batt | grep -Eo '[0-9]+%' | head -n1 | tr -d '%')"
CHARGING="$(pmset -g batt | grep -q "AC Power" && echo true || echo false)"

[ -z "$PERCENT" ] && PERCENT="--"

ICON="󰁹"
COLOR="$SUCCESS"

if [ "$PERCENT" != "--" ]; then
  if [ "$CHARGING" = "true" ]; then
    ICON="󰂄"
    COLOR="$PRIMARY"
  elif [ "$PERCENT" -le 20 ]; then
    ICON="󰁺"
    COLOR="$DANGER"
  elif [ "$PERCENT" -le 50 ]; then
    ICON="󰁼"
    COLOR="$PRIMARY"
  elif [ "$PERCENT" -le 80 ]; then
    ICON="󰂀"
  fi
fi

if [ "$PERCENT" = "--" ]; then
  LABEL="--"
else
  LABEL="$PERCENT%"
fi

sketchybar --set "$NAME" icon="$ICON" icon.color="$COLOR" label="$LABEL"
