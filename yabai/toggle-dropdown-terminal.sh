#!/usr/bin/env sh

set -eu

/Applications/kitty.app/Contents/MacOS/kitten quick-access-terminal \
    --config /Users/hh/dotfiles-macos/kitty/quick-access-terminal.conf \
    kitten run-shell --cwd "$HOME" \
    >/dev/null 2>&1 &
