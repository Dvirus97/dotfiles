#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Volume Down Small
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🔉

# Documentation:
# @raycast.description Volume down 1 level
# @raycast.author Dvirus

# echo "Hello World!"

current_volume=$(osascript -e "output volume of (get volume settings)")
new_volume=$((current_volume - 1))

if [ $new_volume -lt 0 ]; then
    new_volume=0
fi

osascript -e "set volume output volume $new_volume"

echo "🔉 Volume set to $new_volume"
