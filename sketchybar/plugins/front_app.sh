#!/usr/bin/env bash

WINDOW_JSON="$(/opt/homebrew/bin/yabai -m query --windows --window 2>/dev/null)"

eval "$(printf '%s' "$WINDOW_JSON" | /usr/bin/python3 -c '
import json
import shlex
import sys

try:
    window = json.load(sys.stdin)
except Exception:
    window = {}

app = window.get("app") or "Unknown"
title = window.get("title") or app
print("APP=" + shlex.quote(app))
print("TITLE=" + shlex.quote(title))
')"

if [ "$TITLE" = "$APP" ]; then
  LABEL="$APP"
else
  LABEL="$APP: $TITLE"
fi

sketchybar --set "$NAME" \
  icon="" \
  icon.background.image="app.$APP" \
  icon.background.drawing=on \
  label="$LABEL" \
  label.drawing=on
