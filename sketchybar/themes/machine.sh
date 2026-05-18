#!/usr/bin/env bash

# The Machine
# Primary: yellow surveillance HUD

export POI_THEME="machine"

# Base palette
export BG=0xff070b0f
export BG_SOFT=0xff111821
export BG_PANEL=0xff151b22
export BG_PANEL_2=0xff1a2028
export FG=0xffd8dee9
export FG_DIM=0xff7d8790
export WHITE=0xffffffff

export ACCENT=0xffffd84a
export ACCENT_2=0xffffe873
export CYAN=0xff1e8fff
export CYAN_2=0xff4db6ff
export BLUE=0xff2e9afe
export GREEN=0xff36c26b
export RED=0xffff3b30
export MAGENTA=0xffff7cab

# Transparent / layered colors
export BAR_BG=0xdd070b0f
export BAR_BORDER=0x66ffd84a
export ITEM_BG=0x77151b22
export ITEM_BG_HOVER=0xaa1a2028
export ITEM_BORDER=0x33ffd84a
export ACTIVE_BG=0xffffd84a
export ACTIVE_FG=0xff05080b
export WARNING_BG=0x55ffd84a
export DANGER_BG=0x55ff3b30

# Semantic aliases
export PRIMARY=$ACCENT
export SECONDARY=$CYAN
export DANGER=$RED
export SUCCESS=$GREEN
export MUTED=$FG_DIM
