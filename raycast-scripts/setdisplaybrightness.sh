#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Set Max Brightness
# @raycast.mode inline
# @raycast.icon ☀️

# Brightness up key code = 144, brightness down = 145
# 20 key-repeat presses drives brightness to max.
# Requires Accessibility permission for the app running the script (Raycast):
#   System Settings -> Privacy & Security -> Accessibility
for i in {1..20}; do
    osascript -e "tell application \"System Events\" to key code 144"
done

echo "Max brightness set"
