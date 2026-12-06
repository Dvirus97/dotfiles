#!/bin/bash

# Required parameters:
# @raycast.title Connect to Fire TV
# @raycast.mode silent
# @raycast.schemaVersion 1

# Optional parameters:
# @raycast.icon 🖥️
# @raycast.packageName Display Utils

# Documentation:
# @raycast.description Connect to or disconnect from a specific wireless display
# @raycast.author Dvirus

# ============================================
# CONFIG — change this to your display name
# ============================================
TARGET_DISPLAY="Dvir's Fire TV"
POPOVER_DELAY=0.8

osascript <<'EOSCRIPT'
set targetDisplay to "Dvir's Fire TV"
set popoverDelay to 0.8

-- ============================================
-- Helpers
-- ============================================

on openPopover()
	tell application "System Events" to tell process "ControlCenter"
		set smIcon to (first menu bar item of menu bar 1 whose description is "Screen Mirroring")
		click smIcon
	end tell
end openPopover

on closePopover()
	tell application "System Events" to tell process "ControlCenter"
		key code 53
	end tell
end closePopover

on scanPopover()
	tell application "System Events" to tell process "ControlCenter"
		set allElements to entire contents of window 1
		set isConnected to false
		set displayFound to false

		repeat with elem in allElements
			try
				set elemName to name of elem
				if elemName contains "Stop Mirroring" then
					set isConnected to true
				end if
				if elemName is targetDisplay then
					set displayFound to true
				end if
			end try
		end repeat

		return {isConnected, displayFound}
	end tell
end scanPopover

on clickButtonNamed(targetName)
	tell application "System Events" to tell process "ControlCenter"
		set allElements to entire contents of window 1
		repeat with elem in allElements
			try
				if (name of elem) is targetName then
					click elem
					return
				end if
			end try
		end repeat
	end tell
end clickButtonNamed

-- ============================================
-- MAIN
-- ============================================

openPopover()
delay popoverDelay

set scanResult to scanPopover()
set isConnected to item 1 of scanResult
set displayFound to item 2 of scanResult

if isConnected then
	-- Already connected -> disconnect
	clickButtonNamed("Stop Mirroring")
	delay 0.4
	closePopover()
	display notification "Disconnected from " & targetDisplay with title "Display Utils"
else if not displayFound then
	closePopover()
	display notification "Display \"" & targetDisplay & "\" not found" with title "Display Utils"
else
	-- Found the target display -> connect
	clickButtonNamed(targetDisplay)
	delay 0.4
	closePopover()
	display notification "Connecting to " & targetDisplay with title "Display Utils"
end if
EOSCRIPT
