#!/usr/bin/env bash

# SketchyBar sets SELECTED=true for the active space component.
# This script paints the active Mission Control space with the theme accent.

CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/sketchybar}"
THEME="${POI_SKETCHYBAR_THEME:-$(cat "$CONFIG_DIR/current_theme" 2>/dev/null || echo machine)}"
source "$CONFIG_DIR/themes/$THEME.sh" 2>/dev/null || source "$CONFIG_DIR/themes/machine.sh"

if [ "$SELECTED" = "true" ]; then
  sketchybar --set "$NAME" \
    icon.color="$ACTIVE_FG" \
    background.color="$ACTIVE_BG" \
    background.border_color="$ACTIVE_BG"
else
  sketchybar --set "$NAME" \
    icon.color="$FG_DIM" \
    background.color="$ITEM_BG" \
    background.border_color="$ITEM_BORDER"
fi
