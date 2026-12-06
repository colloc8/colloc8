#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

PROJECT_ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
BUILD_DIR="$PROJECT_ROOT/compiled/snap"

mkdir -p "$BUILD_DIR/snap"

cat > "$BUILD_DIR/snap/snapcraft.yaml" <<SNAP_EOF
name: ${APP_NAME}
base: core24
version: "1.0.0"
summary: ${APP_NAME}
description: ${APP_NAME} application
grade: stable
confinement: strict
apps:
  ${APP_NAME}:
    command: usr/bin/${APP_NAME}
    plugs:
      - home
      - network
      - desktop
parts:
  app:
    plugin: dump
    source: build/
    prime:
      - bin/
      - lib/
      - data/
SNAP_EOF

cd "$BUILD_DIR"
snapcraft --devel --use-lxd=false
echo "Snap built: $(ls *.snap 2>/dev/null)"
