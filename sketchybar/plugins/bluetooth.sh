#!/usr/bin/env bash

CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/sketchybar}"
THEME="${POI_SKETCHYBAR_THEME:-$(cat "$CONFIG_DIR/current_theme" 2>/dev/null || echo machine)}"
source "$CONFIG_DIR/themes/$THEME.sh" 2>/dev/null || source "$CONFIG_DIR/themes/machine.sh"

POWER="$(ioreg -r -c IOBluetoothHCIController -d 1 2>/dev/null | awk -F'= ' '/BluetoothTransportConnected/{gsub(/[[:space:]]/, "", $2); print $2; exit}')"

case "$POWER" in
  1|on|Yes|true)
    sketchybar --set "$NAME" icon="󰂯" icon.color="$SECONDARY" label.drawing=off
    ;;
  0|off|No|false)
    sketchybar --set "$NAME" icon="󰂲" icon.color="$MUTED" label.drawing=off
    ;;
  *)
    sketchybar --set "$NAME" icon="󰂯" icon.color="$MUTED" label.drawing=off
    ;;
esac
