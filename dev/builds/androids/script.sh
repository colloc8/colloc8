#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

flutter build apk --release
bash "$(dirname "$0")/package.sh"
