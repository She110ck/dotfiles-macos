#!/usr/bin/env bash

# Samaritan
# Primary: sterile red system UI

export POI_THEME="samaritan"

# Base palette
export BG=0xff0a0a0a
export BG_SOFT=0xff121212
export BG_PANEL=0xff1c1c1c
export BG_PANEL_2=0xff2a2a2a
export FG=0xfff1f1f1
export FG_DIM=0xff8f8f8f
export WHITE=0xffffffff

export ACCENT=0xffff1f2d
export ACCENT_2=0xffff6b73
export CYAN=0xff8fcfdc
export BLUE=0xff6a8fbf
export GREEN=0xff7fbf7f
export RED=0xffff1f2d
export MAGENTA=0xffc44d7a
export YELLOW=0xffd8c45f

# Transparent / layered colors
export BAR_BG=0xe60a0a0a
export BAR_BORDER=0x88ff1f2d
export ITEM_BG=0x881c1c1c
export ITEM_BG_HOVER=0xaa2a2a2a
export ITEM_BORDER=0x44ff1f2d
export ACTIVE_BG=0xffff1f2d
export ACTIVE_FG=0xffffffff
export WARNING_BG=0x55d8c45f
export DANGER_BG=0x66ff1f2d

# Semantic aliases
export PRIMARY=$ACCENT
export SECONDARY=$FG
export DANGER=$RED
export SUCCESS=$GREEN
export MUTED=$FG_DIM
