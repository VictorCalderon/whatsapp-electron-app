#!/bin/bash

# Uninstall WhatsApp Electron local installation

APP_DIR="$HOME/Applications"
DESKTOP_DIR="$HOME/.local/share/applications"
ICON_DIR="$HOME/.local/share/icons"

echo "Uninstalling WhatsApp..."

# Remove AppImage
if [ -f "$APP_DIR/WhatsApp.AppImage" ]; then
    rm "$APP_DIR/WhatsApp.AppImage"
    echo "Removed: $APP_DIR/WhatsApp.AppImage"
fi

# Remove desktop entry
if [ -f "$DESKTOP_DIR/whatsapp-electron.desktop" ]; then
    rm "$DESKTOP_DIR/whatsapp-electron.desktop"
    echo "Removed: $DESKTOP_DIR/whatsapp-electron.desktop"
fi

# Remove icon
if [ -f "$ICON_DIR/whatsapp-electron.png" ]; then
    rm "$ICON_DIR/whatsapp-electron.png"
    echo "Removed: $ICON_DIR/whatsapp-electron.png"
fi

# Update desktop database
if command -v update-desktop-database &> /dev/null; then
    update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
fi

echo ""
echo "Uninstall complete!"
echo ""
echo "Note: Your WhatsApp data is stored in ~/.config/whatsapp-electron/"
echo "Delete that folder if you want to remove all data."
