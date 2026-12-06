#!/bin/zsh

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Start Radio
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 📻


# chmode +x <filename> - make file executable
# osascript -e "command" - run a command with AppleScript in the terminal

# pgrep - Process grep - find processes by name
    # Process: A running program on your computer.
    # grep: A classic search tool.
    # Translation: "Search through the list of currently running programs."
# -fi - find processes by name and ignore case
    # -f (Full): By default, pgrep only checks the short name of the app (e.g., "Google Chrome"). 
        # However, Chrome Apps are often run as "Google Chrome" with a long list of invisible settings attached. 
        # The -f flag forces it to look at the full command line, which includes hidden details like --app-id=glglz. 
        # This is the secret to finding your specific web app.
    # -i (Case-Insensitive): This ensures "Glglz", "GLGLZ", and "glglz" all count as a match.
# > /dev/null - redirect output to /dev/null (silent)
    # This is useful to avoid cluttering the terminal with output.
    # > - redirect output to a file
    # /dev/null - a special file that discards all input and output (trash can 🗑️)

# [ .. ] - check if the condition is true
# -n - check if the string is not empty (non-zero length)
# -z - check if the string is empty (zero length)
# -n "$IS_RUNNING" - check if the string is not empty


APP_NAME="glglz"
# APP_NAME="MyRadioOnline - RO"
LOW_VOLUME_PERCENTAGE=15
HIGH_VOLUME_PERCENTAGE=20

IS_RUNNING=$(pgrep -fi "$APP_NAME")
# echo "IS_RUNNING: $IS_RUNNING"

# pgrep -fi "$APP_NAME" > /dev/null
if [ -n "$IS_RUNNING" ]; then
    osascript -e "tell application \"$APP_NAME\" to quit"
    sleep 0.1 # Add a short delay to ensure the volume change takes effect before opening the app
    osascript -e "set volume output volume $HIGH_VOLUME_PERCENTAGE"

    echo "Volume set to $HIGH_VOLUME_PERCENTAGE% & Closing $APP_NAME"

else
    osascript -e "set volume output volume $LOW_VOLUME_PERCENTAGE"
    sleep 0.1 # Add a short delay to ensure the volume change takes effect before opening the app
    osascript -e "tell application \"$APP_NAME\" to activate"
    
    echo "Volume set to $LOW_VOLUME_PERCENTAGE% & $APP_NAME Opened"
fi
