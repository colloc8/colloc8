#!/bin/bash
set -e

# The deb is in build/compiled/deb/, not next to this script
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../../.." && pwd)"
DEB_PATH="$PROJECT_ROOT/build/compiled/deb/colloc8_1.0.0_amd64.deb"

if [ ! -f "$DEB_PATH" ]; then
    echo "Error: $DEB_PATH not found."
    exit 1
fi

echo "Installing $DEB_FILE..."
sudo dpkg -i "$DEB_PATH"
echo "Done."
