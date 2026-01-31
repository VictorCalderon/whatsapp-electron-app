# WhatsApp Electron

A lightweight WhatsApp Web wrapper built with Electron for Ubuntu/Linux.

## Features

- Native desktop application wrapping WhatsApp Web
- System tray integration with minimize-to-tray
- Desktop notifications support
- Voice and video call support (camera/microphone permissions)
- Single instance lock (prevents multiple windows)
- Spell checking enabled
- Dark theme matching WhatsApp's native look

## Prerequisites

- Node.js 18+ and npm
- For icon generation (optional): Inkscape, ImageMagick, or librsvg

```bash
# Install Node.js (if not installed)
sudo apt update
sudo apt install nodejs npm

# Install icon conversion tool (choose one)
sudo apt install inkscape
# or
sudo apt install imagemagick
# or
sudo apt install librsvg2-bin
```

## Installation

### From Source

1. Clone the repository:
```bash
git clone <repository-url>
cd whatsapp-electron-app
```

2. Install dependencies:
```bash
npm install
```

3. Generate icons (runs automatically on install, or manually):
```bash
npm run generate-icons
```

4. Run the application:
```bash
npm start
```

### Building Packages

Build `.deb` package for Debian/Ubuntu:
```bash
npm run build:deb
```

Build AppImage (universal Linux):
```bash
npm run build:appimage
```

Build both:
```bash
npm run build
```

Built packages will be in the `dist/` folder.

### Installing the .deb Package

```bash
sudo dpkg -i dist/whatsapp-electron_1.0.0_amd64.deb
# If there are dependency issues:
sudo apt-get install -f
```

## Usage

### First Launch

1. Launch WhatsApp from your applications menu or run `npm start`
2. Scan the QR code with your phone's WhatsApp app:
   - Open WhatsApp on your phone
   - Go to Settings > Linked Devices
   - Tap "Link a Device"
   - Scan the QR code on the desktop app

### System Tray

- **Click** the tray icon to show/hide the window
- **Right-click** for menu options:
  - Show WhatsApp
  - Hide WhatsApp
  - Quit

### Window Behavior

- Closing the window minimizes it to the system tray
- The app continues running in the background
- To fully quit, use the tray menu or `Ctrl+Q`

## Troubleshooting

### Tray Icon Not Showing (Ubuntu/GNOME)

Install AppIndicator support:
```bash
sudo apt install gnome-shell-extension-appindicator
```

Then log out and log back in, or restart GNOME Shell (`Alt+F2`, type `r`, press Enter).

### Notifications Not Working

Ensure notification permissions are granted in your system settings.

### Camera/Microphone Not Working

The app automatically grants media permissions. If issues persist:
1. Check your system's privacy settings
2. Ensure the devices work in other applications
3. Try restarting the application

### WhatsApp Shows "Browser Not Supported"

This shouldn't happen as the app spoofs a Chrome user agent. If it does:
1. Clear the app data: `rm -rf ~/.config/whatsapp-electron`
2. Restart the application

## Development

### Project Structure

```
whatsapp-electron-app/
├── package.json           # Dependencies and build config
├── src/
│   ├── main.js           # Electron main process
│   ├── preload.js        # Preload script for security
│   └── assets/
│       ├── icon.svg      # Source icon
│       └── icon.png      # Generated icon (after npm install)
├── scripts/
│   └── generate-icons.sh # Icon generation script
└── dist/                  # Built packages (after npm run build)
```

### Useful Commands

```bash
# Development
npm start                  # Run in development mode

# Building
npm run build             # Build all Linux packages
npm run build:deb         # Build .deb only
npm run build:appimage    # Build AppImage only

# Utilities
npm run generate-icons    # Regenerate PNG icons from SVG
```

## License

MIT

## Disclaimer

This is an unofficial wrapper around WhatsApp Web. WhatsApp is a trademark of Meta Platforms, Inc. This project is not affiliated with, endorsed by, or sponsored by Meta Platforms, Inc.
