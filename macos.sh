#!/bin/bash

echo "Applying macOS system preferences..."

# Close System Settings to prevent overriding changes
osascript -e 'tell application "System Settings" to quit'

# ==========================================
# 1. Keyboard & Typing (Crucial for coding)
# ==========================================
# Slower key repeat rate (higher = slower; Apple UI minimum is 2)
defaults write NSGlobalDomain KeyRepeat -int 2
# Longer delay until key repeat starts (higher = longer; Apple UI minimum is 15)
defaults write NSGlobalDomain InitialKeyRepeat -int 30
# Disable press-and-hold for accent characters in favor of key repeat
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# Disable smart quotes and smart dashes (prevents breaking code snippets)
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool true

# ==========================================
# 2. Trackpad & Mouse
# ==========================================
# Enable tap to click for trackpad and login screen
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# Increase tracking speed (0 = slow, 3 = fast; default is ~1.0)
# defaults write NSGlobalDomain com.apple.trackpad.scaling -float 2.0

# Enable App Expose gesture (swipe down with 3/4 fingers to see all windows of current app)
defaults write com.apple.dock showAppExposeGestureEnabled -bool true

# Keep 3-finger swipe for Spaces & Mission Control (disable 3-finger drag)
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadThreeFingerDrag -bool false
defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag -bool false

# ==========================================
# 3. Finder
# ==========================================
# Show all filename extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
# Show hidden files (dotfiles)
defaults write com.apple.finder AppleShowAllFiles -bool true
# Show path bar and status bar at the bottom of Finder
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
# Keep folders on top when sorting by name
defaults write com.apple.finder _FXSortFoldersFirst -bool true
# Disable warning when changing a file extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
# Search the current folder by default
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"
# Avoid creating .DS_Store files on network or USB volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# list view in finder
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
# show path in finder title bar
defaults write com.apple.finder _FXShowPosixPathInTitle -bool false

# Set List View to large icons (32px) and large text (16pt) across all folders
/usr/libexec/PlistBuddy -c "Set :StandardViewSettings:ListViewSettings:iconSize 32" ~/Library/Preferences/com.apple.finder.plist 2>/dev/null || /usr/libexec/PlistBuddy -c "Add :StandardViewSettings:ListViewSettings:iconSize integer 32" ~/Library/Preferences/com.apple.finder.plist
/usr/libexec/PlistBuddy -c "Set :StandardViewSettings:ListViewSettings:textSize 16" ~/Library/Preferences/com.apple.finder.plist 2>/dev/null || /usr/libexec/PlistBuddy -c "Add :StandardViewSettings:ListViewSettings:textSize integer 16" ~/Library/Preferences/com.apple.finder.plist

/usr/libexec/PlistBuddy -c "Set :StandardViewSettings:ExtendedListViewSettingsV2:iconSize 32" ~/Library/Preferences/com.apple.finder.plist 2>/dev/null || /usr/libexec/PlistBuddy -c "Add :StandardViewSettings:ExtendedListViewSettingsV2:iconSize integer 32" ~/Library/Preferences/com.apple.finder.plist
/usr/libexec/PlistBuddy -c "Set :StandardViewSettings:ExtendedListViewSettingsV2:textSize 16" ~/Library/Preferences/com.apple.finder.plist 2>/dev/null || /usr/libexec/PlistBuddy -c "Add :StandardViewSettings:ExtendedListViewSettingsV2:textSize integer 16" ~/Library/Preferences/com.apple.finder.plist


# ==========================================
# 4. Dock & Mission Control
# ==========================================
# Auto-hide the Dock
defaults write com.apple.dock autohide -bool true
# Remove auto-hide delay and speed up animation
defaults write com.apple.dock autohide-delay -float 0 
defaults write com.apple.dock autohide-time-modifier -float 0.25
# Do not show recent applications in Dock
defaults write com.apple.dock show-recents -bool false
# Minimize windows into their application icon
defaults write com.apple.dock minimize-to-application -bool true
# Don't automatically rearrange Spaces based on most recent use
defaults write com.apple.dock mru-spaces -bool false

# Dock: scroll over icon to reveal all windows of that app (mini-Exposé)
defaults write com.apple.dock scroll-to-open -bool true #; killall Dock
# To disable: uncomment the line below and comment out the line above
# defaults delete com.apple.dock scroll-to-open #; killall Dock


# ==========================================
# 5. Screenshots
# ==========================================
# Save screenshots to ~/Desktop/Screenshots (creates folder if needed)
mkdir -p "$HOME/Desktop/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Desktop/Screenshots"
# Save screenshots in PNG format
defaults write com.apple.screencapture type -string "png"
# Disable drop shadow on window screenshots
defaults write com.apple.screencapture disable-shadow -bool true

# "where to save" window will be big and not small 
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true

# Disable iCloud Drive for new documents
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false

# ask for password immediately
defaults write com.apple.screensaver askForPassword -int 1
defaults write com.apple.screensaver askForPasswordDelay -int 0

# use Tab and Space to move in dialogs
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3

# ==========================================
# 6. Restart Affected Apps
# ==========================================
for app in "Dock" "Finder" "SystemUIServer"; do
    killall "${app}" &> /dev/null || true
done

echo ""
echo "✅ macOS preferences applied! (Log out or restart for keyboard changes to take full effect)."
echo ""
echo "⚠️  Manual Step Remaining — Modifier Keys (System Settings -> Keyboard -> Keyboard Shortcuts -> Modifier Keys):"
echo "   1. Apple Internal Keyboard / Trackpad:"
echo "      • Control (^)  -> Globe (🌐)"
echo "      • Option (⌥)   -> Control (^)"
echo "      • Command (⌘)  -> Option (⌥)"
echo "      • Globe (🌐)   -> Command (⌘)"
echo ""
echo "   2. Logitech MX Keys S:"
echo "      • Control (^)  -> Command (⌘)"
echo "      • Option (⌥)   -> Control (^)"
echo "      • Command (⌘)  -> Option (⌥)"
echo ""
