#!/bin/bash
set -e

# Load .env from project root
set -a
source "$(dirname "$0")/../.env"
set +a

##
# Linux
##
if [ "$1" == "linux" ]; then
    if [ "$2" == "rebuild" ]; then
        flutter config --enable-linux-desktop
        rm -rf ./linux
        flutter create . --platforms=linux
        flutter clean
        flutter pub get
    fi
    sed -i "s/set(BINARY_NAME \".*\")/set(BINARY_NAME \"${APP_NAME}\")/" linux/CMakeLists.txt
    sed -i "s/set(APPLICATION_ID \".*\")/set(APPLICATION_ID \"${APP_ORG}\")/" linux/CMakeLists.txt
    flutter run -d linux
fi

##
# macOS
##
if [ "$1" == "macos" ]; then
  flutter config --enable-macos-desktop
  flutter pub get
  flutter pub run flutter_launcher_icons
  sed -i '' "/<key>CFBundleIdentifier<\/key>/N; s|<string>.*</string>|<string>${APP_ORG}</string>|" macos/Runner/Info.plist
  flutter run -d macos
fi

##
# iOS
##
if [ "$1" == "ios" ]; then
  flutter config --enable-ios
  flutter pub get
  flutter pub run flutter_launcher_icons
  sed -i '' "/<key>CFBundleIdentifier<\/key>/N; s|<string>.*</string>|<string>${APP_ORG}</string>|" ios/Runner/Info.plist
  echo "Available iOS simulators:"
  flutter emulators
fi

##
# Android
##
if [ "$1" == "android" ]; then
  flutter config --enable-android
  flutter pub get
  flutter pub run flutter_launcher_icons
  sed -i "s/applicationId \".*\"/applicationId \"${APP_ORG}\"/" android/app/build.gradle
  echo "Available Android emulators:"
  flutter emulators
fi
