#!/bin/bash
set -e

DEB_FILE="colloc8_1.0.0_amd64.deb"
PACKAGE_NAME="colloc8"

echo "Removing $PACKAGE_NAME..."
sudo dpkg -r "$PACKAGE_NAME"
echo "Done."
