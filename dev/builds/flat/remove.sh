#!/bin/bash
set -e

echo "Removing Flatpak app..."
flatpak remove --user -y com.colloc8.app

echo "Removing local repo..."
flatpak remote-delete --user colloc8-local 2>/dev/null || true

echo "Done."
