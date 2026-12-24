#!/bin/bash
set -e

# Load .env from project root
set -a
source "$(dirname "$0")/../.env"
set +a

PLATFORM=$1
ACTION=$2

# Cross-platform sed in-place helper (macOS vs Linux/Git Bash)
sed_inplace() {
  if [[ "$OSTYPE" == "darwin"* ]]; then
    sed -i '' "$@"
  else
    sed -i "$@"
  fi
}

# Reusable rebuild function for any platform
rebuild_platform() {
  local target=$1
  echo "Rebuilding $target platform files..."
  rm -rf "./$target"
  flutter create . --platforms="$target"
  flutter clean
  flutter pub get
  if [ "$target" != "linux" ]; then
    flutter pub run flutter_launcher_icons
  fi
}

##
# Linux
##
if [ "$PLATFORM" == "linux" ]; then
  flutter config --enable-linux-desktop
  if [ "$ACTION" == "rebuild" ]; then
    rebuild_platform "linux"
  fi
  sed_inplace "s/set(BINARY_NAME \".*\")/set(BINARY_NAME \"${APP_NAME}\")/" linux/CMakeLists.txt
  sed_inplace "s/set(APPLICATION_ID \".*\")/set(APPLICATION_ID \"${APP_ORG}\")/" linux/CMakeLists.txt
  flutter run -d linux

##
# Windows
##
elif [ "$PLATFORM" == "windows" ]; then
  flutter config --enable-windows-desktop
  if [ "$ACTION" == "rebuild" ]; then
    rebuild_platform "windows"
  fi
  sed_inplace "s/set(BINARY_NAME \".*\")/set(BINARY_NAME \"${APP_NAME}\")/" windows/CMakeLists.txt
  sed_inplace "s/VALUE \"CompanyName\", \".*\"/VALUE \"CompanyName\", \"${APP_ORG}\"/" windows/runner/Runner.rc
  sed_inplace "s/VALUE \"ProductName\", \".*\"/VALUE \"ProductName\", \"${APP_NAME}\"/" windows/runner/Runner.rc
  flutter run -d windows

##
# macOS
##
elif [ "$PLATFORM" == "macos" ]; then
  flutter config --enable-macos-desktop
  if [ "$ACTION" == "rebuild" ]; then
    rebuild_platform "macos"
  else
    flutter pub get
    flutter pub run flutter_launcher_icons
  fi
  sed_inplace "/<key>CFBundleIdentifier<\/key>/N; s|<string>.*</string>|<string>${APP_ORG}</string>|" macos/Runner/Info.plist
  flutter run -d macos

##
# iOS
##
elif [ "$PLATFORM" == "ios" ]; then
  flutter config --enable-ios
  if [ "$ACTION" == "rebuild" ]; then
    rebuild_platform "ios"
  else
    flutter pub get
    flutter pub run flutter_launcher_icons
  fi
  sed_inplace "/<key>CFBundleIdentifier<\/key>/N; s|<string>.*</string>|<string>${APP_ORG}</string>|" ios/Runner/Info.plist
  echo "Available iOS simulators:"
  flutter emulators

##
# Android
##
elif [ "$PLATFORM" == "android" ]; then
  flutter config --enable-android
  if [ "$ACTION" == "rebuild" ]; then
    rebuild_platform "android"
  else
    flutter pub get
    flutter pub run flutter_launcher_icons
  fi
  # Supports both Groovy (.gradle) and Kotlin DSL (.gradle.kts)
  if [ -f "android/app/build.gradle.kts" ]; then
    sed_inplace "s/applicationId = \".*\"/applicationId = \"${APP_ORG}\"/" android/app/build.gradle.kts
  else
    sed_inplace "s/applicationId \".*\"/applicationId \"${APP_ORG}\"/" android/app/build.gradle
  fi
  echo "Available Android emulators:"
  flutter emulators

else
  echo "Usage: $0 [linux|windows|macos|ios|android] [rebuild]"
  exit 1
fi
