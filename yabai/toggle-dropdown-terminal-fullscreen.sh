#!/usr/bin/env sh

set -eu

quick_access_pattern="/Applications/kitty.app/Contents/kitty-quick-access.app/Contents/MacOS/kitty-quick-access"
state_file="/tmp/kitty-dropdown-fullscreen"

pid="$(pgrep -f "$quick_access_pattern" | head -1 || true)"

if [ -z "$pid" ]; then
    exec yabai -m window --toggle zoom-fullscreen
fi

socket="unix:/tmp/kitty-dropdown-$pid"

quick_access_json="$(/Applications/kitty.app/Contents/MacOS/kitten @ --to="$socket" ls 2>/dev/null || true)"

if [ -z "$quick_access_json" ]; then
    exec yabai -m window --toggle zoom-fullscreen
fi

quick_access_focused="$(printf '%s' "$quick_access_json" | jq -r '[.[].tabs[].windows[] | select(.is_focused == true)] | length')"

if [ "$quick_access_focused" = "0" ]; then
    exec yabai -m window --toggle zoom-fullscreen
fi

if [ -f "$state_file" ]; then
    rm -f "$state_file"
    exec /Applications/kitty.app/Contents/MacOS/kitten @ --to="$socket" resize-os-window \
        --action=os-panel \
        --incremental \
        edge=top \
        lines=34 \
        columns=500 \
        margin-top=4 \
        margin-left=4 \
        margin-right=4
fi

touch "$state_file"
exec /Applications/kitty.app/Contents/MacOS/kitten @ --to="$socket" resize-os-window \
    --action=os-panel \
    --incremental \
    edge=center \
    margin-top=4 \
    margin-bottom=4 \
    margin-left=4 \
    margin-right=4
