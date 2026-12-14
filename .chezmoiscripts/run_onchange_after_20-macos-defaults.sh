#!/bin/bash
# macOS system settings. Re-runs whenever this file changes.
# Some settings only take effect after logging out and back in.
set -euo pipefail

# Keyboard: fast key repeat, no press-and-hold accent menu
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# Typing: no smart quotes/dashes, auto-correct or auto-capitalisation (they mangle code)
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain WebAutomaticSpellingCorrectionEnabled -bool false

# Save and print dialogs: open expanded; save new documents to disk, not iCloud
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false

# Finder: show file extensions, path bar and status bar; search the current folder
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder _FXSortFoldersFirst -bool true
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# Don't litter network and USB drives with .DS_Store files
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Screenshots go to ~/Pictures/Screenshots
mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots"

killall Finder SystemUIServer 2>/dev/null || true

# Terminal.app: use the Nerd Font (needed for starship prompt icons) in the default profile.
# The first run may ask to allow controlling Terminal; that's expected.
if ls "$HOME/Library/Fonts"/JetBrainsMonoNerdFont-Regular.* >/dev/null 2>&1; then
  osascript >/dev/null <<'OSA' || echo "Could not set the Terminal font; set it in Terminal > Settings > Profiles > Text"
tell application "Terminal"
  set p to default settings
  set font name of p to "JetBrainsMonoNF-Regular"
  set font size of p to 12
end tell
OSA
fi
