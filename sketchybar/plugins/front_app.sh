#!/usr/bin/env bash

CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/sketchybar}"
THEME="${POI_SKETCHYBAR_THEME:-$(cat "$CONFIG_DIR/current_theme" 2>/dev/null || echo machine)}"
source "$CONFIG_DIR/themes/$THEME.sh" 2>/dev/null || source "$CONFIG_DIR/themes/machine.sh"

MAX_SLOTS=6
ANIMATION="tanh 14"
ACTIVE_WIDTH=200
ITEM_WIDTH=200
WINDOW_JSON="$(/opt/homebrew/bin/yabai -m query --windows --window 2>/dev/null)"
SPACE_WINDOWS_JSON="$(/opt/homebrew/bin/yabai -m query --windows --space 2>/dev/null)"

APPS="$(
  WINDOW_JSON="$WINDOW_JSON" SPACE_WINDOWS_JSON="$SPACE_WINDOWS_JSON" /usr/bin/python3 -c '
import json
import os

try:
    focused_window = json.loads(os.environ.get("WINDOW_JSON") or "{}")
except Exception:
    focused_window = {}

focused = focused_window.get("app") or ""
focused_id = focused_window.get("id")
focused_title = focused_window.get("title") or focused

try:
    windows = json.loads(os.environ.get("SPACE_WINDOWS_JSON") or "[]")
except Exception:
    windows = []

apps = []
window_ids = {}
window_titles = {}
for item in windows:
    app = item.get("app")
    if app and app not in apps:
        apps.append(app)
        window_ids[app] = item.get("id")
        window_titles[app] = item.get("title") or app

if focused and focused in apps:
    apps.remove(focused)
    apps.insert(0, focused)
    window_ids[focused] = focused_id or window_ids.get(focused)
    window_titles[focused] = focused_title
elif focused:
    apps.insert(0, focused)
    window_ids[focused] = focused_id
    window_titles[focused] = focused_title

for app in apps:
    print(f"{window_ids.get(app) or 0}\t{app}\t{window_titles.get(app) or app}")
'
)"

i=1
while IFS=$'\t' read -r WINDOW_ID APP TITLE; do
  [ -z "$APP" ] && continue
  [ "$i" -gt "$MAX_SLOTS" ] && break

  ITEM="front_app.$i"
  if [ "$i" -eq 1 ]; then
    ICON_COLOR="$ACTIVE_FG"
    LABEL_COLOR="$ACTIVE_FG"
    BG_COLOR="$ACTIVE_BG"
    BORDER_COLOR="$ACTIVE_BG"
    WIDTH="$ACTIVE_WIDTH"
    LABEL="$TITLE"
  else
    ICON_COLOR="$SECONDARY"
    LABEL_COLOR="$FG"
    BG_COLOR="$ITEM_BG"
    BORDER_COLOR="$ITEM_BORDER"
    WIDTH="$ITEM_WIDTH"
    LABEL="$APP"
  fi

  sketchybar --animate $ANIMATION --set "$ITEM" \
    drawing=on \
    width="$WIDTH" \
    icon="" \
    icon.color="$ICON_COLOR" \
    icon.background.image="app.$APP" \
    icon.background.drawing=on \
    label="$LABEL" \
    label.color="$LABEL_COLOR" \
    background.color="$BG_COLOR" \
    background.border_color="$BORDER_COLOR" \
    click_script="/opt/homebrew/bin/yabai -m window --focus $WINDOW_ID"

  i=$((i + 1))
done <<EOF
$APPS
EOF

while [ "$i" -le "$MAX_SLOTS" ]; do
  sketchybar --animate $ANIMATION --set "front_app.$i" \
    width=0 \
    icon.background.drawing=off \
    label=""
  i=$((i + 1))
done
