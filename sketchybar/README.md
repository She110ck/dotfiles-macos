# Person of Interest SketchyBar config

Modes:
- machine: yellow/black The Machine HUD
- samaritan: red/black Samaritan UI

Install:

```bash
mkdir -p ~/.config/sketchybar
cp -R sketchybarrc themes plugins ~/.config/sketchybar/
chmod +x ~/.config/sketchybar/sketchybarrc ~/.config/sketchybar/plugins/*.sh ~/.config/sketchybar/themes/*.sh
sketchybar --reload
```

Switch theme by editing `THEME` in `sketchybarrc`, or launch/reload with:

```bash
POI_SKETCHYBAR_THEME=samaritan sketchybar --reload
POI_SKETCHYBAR_THEME=machine sketchybar --reload
```

Note: environment variables passed only to one shell command may not persist for a Homebrew service. For persistent switching, edit `THEME="machine"` / `THEME="samaritan"` in `sketchybarrc`.
