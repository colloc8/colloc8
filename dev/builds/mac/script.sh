#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

flutter build macos --release
bash "$(dirname "$0")/package.sh"
