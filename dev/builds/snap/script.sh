#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "$SCRIPT_DIR/../../.." && pwd)"

ENV_FILE="$PROJECT_ROOT/.env"
BUILD_DIR="$PROJECT_ROOT/compiled/snap"
FLUTTER_BUNDLE="$PROJECT_ROOT/build/linux/x64/release/bundle"

if [[ ! -f "$ENV_FILE" ]]; then
    echo "Error: .env file not found: $ENV_FILE" >&2
    exit 1
fi

set -a
source "$ENV_FILE"
set +a

if [[ -z "${APP_NAME:-}" ]]; then
    echo "Error: APP_NAME is not set in $ENV_FILE" >&2
    exit 1
fi

if [[ ! -f "$FLUTTER_BUNDLE/$APP_NAME" ]]; then
    echo "Error: Flutter executable not found: $FLUTTER_BUNDLE/$APP_NAME" >&2
    exit 1
fi

for dir in data lib; do
    if [[ ! -d "$FLUTTER_BUNDLE/$dir" ]]; then
        echo "Error: Flutter bundle directory not found: $FLUTTER_BUNDLE/$dir" >&2
        exit 1
    fi
done

mkdir -p "$BUILD_DIR/build/lib" \
         "$BUILD_DIR/build/data"

cp "$FLUTTER_BUNDLE/$APP_NAME" "$BUILD_DIR/build/"
cp -a "$FLUTTER_BUNDLE/data/." "$BUILD_DIR/build/data/"
cp -a "$FLUTTER_BUNDLE/lib/." "$BUILD_DIR/build/lib/"

# --- Desktop menu entry ---
mkdir -p "$BUILD_DIR/snap/gui"

# Determine icon: prefer PNG, fall back to SVG
ICON_PNG="$SCRIPT_DIR/gui/${APP_NAME}.png"
ICON_SVG="$SCRIPT_DIR/gui/${APP_NAME}.svg"

if [[ -f "$ICON_PNG" ]]; then
    cp "$ICON_PNG" "$BUILD_DIR/snap/gui/${APP_NAME}.png"
    ICON_REF="\${SNAP}/meta/gui/${APP_NAME}.png"
elif [[ -f "$ICON_SVG" ]]; then
    cp "$ICON_SVG" "$BUILD_DIR/snap/gui/${APP_NAME}.svg"
    ICON_REF="\${SNAP}/meta/gui/${APP_NAME}.svg"
else
    echo "Warning: No icon found — using default"
    ICON_REF="\${SNAP}/meta/gui/icon.svg"
    cat > "$BUILD_DIR/snap/gui/icon.svg" <<'SVG_EOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 256 256">
  <rect width="256" height="256" rx="32" fill="#4a90d9"/>
  <text x="128" y="160" font-size="96" font-family="sans-serif" fill="white" text-anchor="middle">C</text>
</svg>
SVG_EOF
fi

cat > "$BUILD_DIR/snap/gui/${APP_NAME}.desktop" <<DESKTOP_EOF
[Desktop Entry]
Name=${APP_NAME}
Comment=${APP_NAME} application
Exec=${APP_NAME}
Icon=${ICON_REF}
Terminal=false
Type=Application
Categories=Utility;
DESKTOP_EOF

# Copy icon if it exists (256x256 PNG)
ICON_SRC="$SCRIPT_DIR/gui/${APP_NAME}.png"
if [[ -f "$ICON_SRC" ]]; then
    cp "$ICON_SRC" "$BUILD_DIR/snap/gui/${APP_NAME}.png"
else
    echo "Warning: No icon found at $ICON_SRC — menu item will have no icon"
fi

echo "Snap files copied to: $BUILD_DIR"

cat > "$BUILD_DIR/snap/snapcraft.yaml" <<SNAP_EOF
name: ${APP_NAME}
title: ${APP_NAME}
base: core26
version: "1.0.0"
summary: ${APP_NAME}
description: ${APP_NAME} application
license: Proprietary
contact: you@example.com
issues: https://github.com/youruser/${APP_NAME}/issues
source-code: https://github.com/youruser/${APP_NAME}
website: https://yourwebsite.com
grade: stable
confinement: classic
apps:
  ${APP_NAME}:
    command: ${APP_NAME}
    plugs:
      - home
      - network
      - desktop
parts:
  app:
    plugin: dump
    source: ../build/
    prime:
      - ${APP_NAME}
      - lib/
      - data/
SNAP_EOF

cd "$BUILD_DIR/snap"
snapcraft pack --destructive-mode --build-for amd64
echo "Snap built: $(ls *.snap 2>/dev/null)"
