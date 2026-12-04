#!/bin/bash
set -e

set -a
source "$(dirname "$0")/../../.env"
set +a

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

case "$1" in
    snap)     bash "$SCRIPT_DIR/snap/script.sh" ;;
    deb)      bash "$SCRIPT_DIR/deb/script.sh" ;;
    flatpak)  bash "$SCRIPT_DIR/flat/script.sh" ;;
    mac)      bash "$SCRIPT_DIR/mac/script.sh" ;;
    iphone)   bash "$SCRIPT_DIR/iphone/script.sh" ;;
    android)  bash "$SCRIPT_DIR/androids/script.sh" ;;
    *)
        echo "Usage: $0 <linux|snap|deb|flatpak|mac|iphone|android>"
        exit 1
        ;;
esac
