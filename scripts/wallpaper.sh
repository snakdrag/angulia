#! /usr/bin/bash

set -e

WALLPAPER="$1"
matugen image "$WALLPAPER" \
    --source-color-index 0 \
    --json hex > ~/.config/quickshell/angulia/settings/colorschemes/matugen.json