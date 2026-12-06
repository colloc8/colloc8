#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../../.." && pwd)"
REPO_DIR="$PROJECT_ROOT/build/compiled/flat/repo"
APP_ID="com.colloc8.app"

echo "Adding local repo..."
flatpak remote-add --if-not-exists --user colloc8-local "$REPO_DIR"

echo "Disabling GPG summary verification..."
CONFIG="$HOME/.local/share/flatpak/repo/config"
if grep -q '\[remote "colloc8-local"\]' "$CONFIG"; then
    sed -i '/\[remote "colloc8-local"\]/,/^\[/s/^gpg-verify-summary.*/gpg-verify-summary=false/' "$CONFIG"
    # If the key doesn't exist yet, add it under the section
    if ! grep -A5 '\[remote "colloc8-local"\]' "$CONFIG" | grep -q 'gpg-verify-summary'; then
        sed -i '/\[remote "colloc8-local"\]/a gpg-verify-summary=false' "$CONFIG"
    fi
fi

echo "Installing from local repo..."
flatpak install --user -y colloc8-local "$APP_ID"

echo "Done."
