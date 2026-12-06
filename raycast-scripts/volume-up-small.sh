#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Volume Up Small
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🔊

# Documentation:
# @raycast.description Volume up 1 level
# @raycast.author Dvirus

current_volume=$(osascript -e "output volume of (get volume settings)")
new_volume=$((current_volume + 1 ))

if [ $new_volume -gt 100 ]; then
    new_volume=100
fi

osascript -e "set volume output volume $new_volume"

echo "🔊 Volume set to $new_volume"
