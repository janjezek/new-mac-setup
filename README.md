# New Mac Setup Script

A simple bash script to optimize macOS system settings for better user experience, particularly focusing on mouse speed and dock behavior.

## What This Script Does

This script applies several macOS system optimizations:

### 🖱️ Mouse Speed Enhancement

- **Increases mouse tracking speed beyond the system maximum** (up to 10x scaling)
- The default macOS System Preferences only allows up to ~3.0 scaling
- This script sets it to 10 for much faster mouse movement

### ⚡ Dock Performance Improvements

- **Speeds up dock animation** by reducing the time modifier to 0.15
- **Eliminates dock delay** by setting autohide-delay to 0
- **Enables auto-hide** for the dock to free up screen space

## Prerequisites

- macOS system
- Terminal access
- No additional software required

## Usage

1. **Clone or download this repository**

   ```bash
   git clone <repository-url>
   cd new-mac-setup
   ```

2. **Make the script executable** (if needed)

   ```bash
   chmod +x setup.sh
   ```

3. **Run the setup script**
   ```bash
   bash setup.sh
   ```

## What Happens When You Run It

The script will:

1. Apply the mouse speed setting (requires logout/login or SystemUIServer restart)
2. Optimize dock animation speed
3. Remove dock delay
4. Enable dock auto-hide
5. Restart the dock to apply changes

## Important Notes

⚠️ **Mouse Speed Changes**: The mouse speed increase requires either:

- Logging out and back in, OR
- Running `killall SystemUIServer` (which the script does automatically)

⚠️ **System Changes**: These are system-level changes that modify macOS defaults. They will persist across reboots.

## Reverting Changes

If you want to revert to default settings:

```bash
# Reset mouse speed to default
defaults write -g com.apple.mouse.scaling 3

# Reset dock settings to default
defaults write com.apple.dock autohide-time-modifier -float 1
defaults write com.apple.dock autohide-delay -float 0.5
defaults write com.apple.dock autohide -bool false

# Apply changes
killall SystemUIServer
killall Dock
```

## Troubleshooting

- **Mouse speed not applied**: Try logging out and back in
- **Dock changes not visible**: The script automatically restarts the dock, but you may need to restart your Mac for all changes to take effect
- **Permission issues**: Make sure you're running the script in Terminal with appropriate permissions

## License

This project is open source and available under the [MIT License](LICENSE).

## Contributing

Feel free to submit issues, feature requests, or pull requests to improve this setup script!
