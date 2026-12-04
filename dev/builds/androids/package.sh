#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

APK="./build/app/outputs/flutter-apk/app-release.apk"
mkdir -p ./compiled
cp "$APK" "./compiled/${APP_NAME}-release.apk"
echo "APK built: ./compiled/${APP_NAME}-release.apk"
