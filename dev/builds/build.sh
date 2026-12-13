#!/bin/bash
set -e

set -a
source "$(dirname "$0")/../../.env"
set +a

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

case "$1" in
    linux)         bash "$SCRIPT_DIR/linux/script.sh" ;;
    mac)           bash "$SCRIPT_DIR/mac/script.sh" ;;
    iphone)        bash "$SCRIPT_DIR/iphone/script.sh" ;;
    android)       bash "$SCRIPT_DIR/androids/script.sh" ;;
    *)
        echo "Usage: $0 <linux|mac|iphone|android>"
        exit 1
        ;;
esac
