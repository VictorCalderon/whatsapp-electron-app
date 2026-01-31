#!/bin/bash

# Install WhatsApp Electron locally as an AppImage
# Creates desktop entry for application menu integration

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
APP_NAME="WhatsApp"
APP_DIR="$HOME/Applications"
DESKTOP_DIR="$HOME/.local/share/applications"
ICON_DIR="$HOME/.local/share/icons"

echo "Building WhatsApp AppImage..."
cd "$PROJECT_DIR"
npm run build:appimage

# Find the built AppImage
APPIMAGE=$(find "$PROJECT_DIR/dist" -name "*.AppImage" -type f | head -n 1)

if [ -z "$APPIMAGE" ]; then
    echo "Error: AppImage not found in dist/"
    exit 1
fi

echo "Found: $APPIMAGE"

# Create Applications directory
mkdir -p "$APP_DIR"
mkdir -p "$DESKTOP_DIR"
mkdir -p "$ICON_DIR"

# Copy AppImage to Applications
DEST_APPIMAGE="$APP_DIR/WhatsApp.AppImage"
cp "$APPIMAGE" "$DEST_APPIMAGE"
chmod +x "$DEST_APPIMAGE"

echo "Installed to: $DEST_APPIMAGE"

# Copy icon
ICON_SRC="$PROJECT_DIR/src/assets/icon.png"
ICON_DEST="$ICON_DIR/whatsapp-electron.png"
if [ -f "$ICON_SRC" ]; then
    cp "$ICON_SRC" "$ICON_DEST"
    echo "Icon installed to: $ICON_DEST"
fi

# Create desktop entry
DESKTOP_FILE="$DESKTOP_DIR/whatsapp-electron.desktop"
cat > "$DESKTOP_FILE" << EOF
[Desktop Entry]
Name=WhatsApp
Comment=WhatsApp Desktop
Exec=$DEST_APPIMAGE --no-sandbox %U
Icon=$ICON_DEST
Terminal=false
Type=Application
Categories=Network;InstantMessaging;Chat;
StartupWMClass=whatsapp-electron
Keywords=whatsapp;chat;messaging;
EOF

echo "Desktop entry created: $DESKTOP_FILE"

# Update desktop database
if command -v update-desktop-database &> /dev/null; then
    update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
fi

echo ""
echo "Installation complete!"
echo "You can now find 'WhatsApp' in your applications menu."
echo ""
echo "To run manually: $DEST_APPIMAGE --no-sandbox"
echo "To uninstall, run: $(dirname "$0")/uninstall-local.sh"
