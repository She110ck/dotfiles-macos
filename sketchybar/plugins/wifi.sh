#!/usr/bin/env bash

CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/sketchybar}"
THEME="${POI_SKETCHYBAR_THEME:-$(cat "$CONFIG_DIR/current_theme" 2>/dev/null || echo machine)}"
source "$CONFIG_DIR/themes/$THEME.sh" 2>/dev/null || source "$CONFIG_DIR/themes/machine.sh"

SSID="${INFO:-}"

if [ -z "$SSID" ]; then
  # Ventura+ restricts SSID access without Location Services; networksetup may say
  # "not associated" even when connected. Try it first, fall back to connection-only check.
  WIFI_IFACE="$(networksetup -listallhardwareports 2>/dev/null | awk '/Wi-Fi/{getline; print $2}')"
  SSID="$(networksetup -getairportnetwork "${WIFI_IFACE:-en0}" 2>/dev/null | sed 's/^Current Wi-Fi Network: //')"
fi

if [ -z "$SSID" ] || echo "$SSID" | grep -qi "not associated\|<redacted>"; then
  # Check actual link state — SSID may be hidden due to Location Services restriction.
  LINK="$(ifconfig "${WIFI_IFACE:-en0}" 2>/dev/null | awk '/status:/{print $2}')"
  if [ "$LINK" = "active" ] && ipconfig getsummary "${WIFI_IFACE:-en0}" 2>/dev/null | grep -q "BSSID"; then
    sketchybar --set "$NAME" icon="󰖩" icon.color="$SECONDARY" label="connected"
  else
    sketchybar --set "$NAME" icon="󰖪" icon.color="$DANGER" label="offline"
  fi
else
  sketchybar --set "$NAME" icon="󰖩" icon.color="$SECONDARY" label="$SSID"
fi
