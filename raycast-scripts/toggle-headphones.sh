#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Toggle Headphones
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🎧

# Documentation:
# @raycast.author dvirus_cohen
# @raycast.authorURL https://raycast.com/dvirus_cohen


# Ensure Homebrew PATH is loaded for Raycast
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

DEVICE_ID="f4-2b-8c-f0-d9-bb"

if [ "$(blueutil --is-connected "$DEVICE_ID")" -eq 1 ]; then
    blueutil --disconnect "$DEVICE_ID"
    echo "🎧🚫 Disconnected Headphones"
else
    blueutil --connect "$DEVICE_ID"
    echo "🎧✅ Connected Headphones"
fi
