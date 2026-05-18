#!/usr/bin/env bash

CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/sketchybar}"
THEME="${POI_SKETCHYBAR_THEME:-$(cat "$CONFIG_DIR/current_theme" 2>/dev/null || echo machine)}"
source "$CONFIG_DIR/themes/$THEME.sh" 2>/dev/null || source "$CONFIG_DIR/themes/machine.sh"

LAYOUT="$(
  defaults read ~/Library/Preferences/com.apple.HIToolbox.plist AppleSelectedInputSources 2>/dev/null |
    awk -F'= ' '/KeyboardLayout Name|Input Mode/ { gsub(/[;"]/, "", $2); value=$2 } END { print value }'
)"

case "$LAYOUT" in
  Russian*|Ru*) SHORT="ru" ;;
  ABC|US|U.S.*|English*) SHORT="en" ;;
  Ukrainian*|UA*) SHORT="ua" ;;
  *) SHORT="$(printf '%s' "${LAYOUT:---}" | cut -c 1-2 | tr '[:upper:]' '[:lower:]')" ;;
esac

sketchybar --set "$NAME" \
  icon="󰌌" \
  icon.color="$SECONDARY" \
  label="$SHORT " \
  label.color="$FG"
