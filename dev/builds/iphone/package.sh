#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

IPA_DIR="./build/ios/iphoneos"
mkdir -p ./compiled
cp -r "$IPA_DIR" ./compiled/ios
echo "iOS build: ./compiled/ios"
