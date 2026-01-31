#!/bin/bash

# Generate PNG icons from SVG for Electron
# Requires: inkscape or imagemagick (convert)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
ASSETS_DIR="$PROJECT_DIR/src/assets"
SVG_FILE="$ASSETS_DIR/icon.svg"

# Icon sizes needed for Linux
SIZES=(16 24 32 48 64 128 256 512)

echo "Generating PNG icons from SVG..."

# Check if inkscape is available
if command -v inkscape &> /dev/null; then
    echo "Using Inkscape for conversion..."
    for size in "${SIZES[@]}"; do
        inkscape -w "$size" -h "$size" "$SVG_FILE" -o "$ASSETS_DIR/icon_${size}x${size}.png" 2>/dev/null
        echo "  Created icon_${size}x${size}.png"
    done
    # Create main icon.png (256x256)
    inkscape -w 256 -h 256 "$SVG_FILE" -o "$ASSETS_DIR/icon.png" 2>/dev/null
    echo "  Created icon.png (256x256)"

# Check if ImageMagick convert is available
elif command -v convert &> /dev/null; then
    echo "Using ImageMagick for conversion..."
    for size in "${SIZES[@]}"; do
        convert -background none -resize "${size}x${size}" "$SVG_FILE" "$ASSETS_DIR/icon_${size}x${size}.png"
        echo "  Created icon_${size}x${size}.png"
    done
    # Create main icon.png (256x256)
    convert -background none -resize "256x256" "$SVG_FILE" "$ASSETS_DIR/icon.png"
    echo "  Created icon.png (256x256)"

# Check if rsvg-convert is available
elif command -v rsvg-convert &> /dev/null; then
    echo "Using rsvg-convert for conversion..."
    for size in "${SIZES[@]}"; do
        rsvg-convert -w "$size" -h "$size" "$SVG_FILE" -o "$ASSETS_DIR/icon_${size}x${size}.png"
        echo "  Created icon_${size}x${size}.png"
    done
    # Create main icon.png (256x256)
    rsvg-convert -w 256 -h 256 "$SVG_FILE" -o "$ASSETS_DIR/icon.png"
    echo "  Created icon.png (256x256)"

else
    echo "Error: No SVG to PNG converter found!"
    echo "Please install one of the following:"
    echo "  - Inkscape: sudo apt install inkscape"
    echo "  - ImageMagick: sudo apt install imagemagick"
    echo "  - librsvg: sudo apt install librsvg2-bin"
    exit 1
fi

echo "Icon generation complete!"
