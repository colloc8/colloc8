#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

APP_BUNDLE="./build/macos/Build/Products/Release/${APP_NAME}.app"
mkdir -p ./compiled
cp -r "$APP_BUNDLE" "./compiled/"
echo "macOS bundle: ./compiled/${APP_NAME}.app"
