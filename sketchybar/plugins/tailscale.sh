#!/usr/bin/env bash

CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/sketchybar}"
THEME="${POI_SKETCHYBAR_THEME:-$(cat "$CONFIG_DIR/current_theme" 2>/dev/null || echo machine)}"
source "$CONFIG_DIR/themes/$THEME.sh" 2>/dev/null || source "$CONFIG_DIR/themes/machine.sh"

TAILSCALE="/usr/local/bin/tailscale"

if "$TAILSCALE" status >/dev/null 2>&1; then
  sketchybar --set "$NAME" icon="󰞀" icon.color="$SECONDARY" label="up" label.color="$SECONDARY"
else
  sketchybar --set "$NAME" icon="󰞀" icon.color="$MUTED" label="down" label.color="$MUTED"
fi
