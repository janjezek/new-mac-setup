# Run the following commands in Terminal
# bash setup.sh

# Increase Mouse Speed Beyond System Preferences

defaults write -g com.apple.mouse.scaling 10

# Default max in UI ≈ 3.0

# Then log out and back in or run

killall SystemUIServer

# Speed Up Dock Animation

defaults write com.apple.dock autohide-time-modifier -float 0.15
defaults write com.apple.dock autohide-delay -float 0
killall Dock

# Auto-hide Dock Immediately

defaults write com.apple.dock autohide -bool true && killall Dock