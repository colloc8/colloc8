#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

PROJECT_ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
BUILD_DIR="$PROJECT_ROOT/compiled/flat"
FLUTTER_BUNDLE="$PROJECT_ROOT/build/linux/x64/release/bundle"

mkdir -p "$BUILD_DIR"

cat > "$BUILD_DIR/manifest.json" <<MAN_EOF
{
  "id": "${APP_ORG}",
  "runtime": "org.freedesktop.Platform",
  "runtime-version": "23.08",
  "sdk": "org.freedesktop.Sdk",
  "app-id": "${APP_ORG}",
  "command": "${APP_NAME}",
  "finish-args": [
    "--share=ipc",
    "--socket=fallback-x11",
    "--socket=wayland",
    "--talk-name=org.freedesktop.secrets"
  ],
  "modules": [
    {
      "name": "${APP_NAME}",
      "buildsystem": "simple",
      "build-commands": [
        "mkdir -p /app/bin /app/data",
        "cp ${APP_NAME} /app/bin/",
        "chmod +x /app/bin/${APP_NAME}",
        "cp -r data/* /app/data/"
      ],
      "sources": [
        {
          "type": "dir",
          "path": "${FLUTTER_BUNDLE}"
        }
      ]
    }
  ]
}
MAN_EOF

# Build, create a repo, and install in one step
flatpak-builder --force-clean --repo="$BUILD_DIR/repo" --user --install "$BUILD_DIR/app" "$BUILD_DIR/manifest.json"
echo "Flatpak built and installed: $BUILD_DIR/app/"
