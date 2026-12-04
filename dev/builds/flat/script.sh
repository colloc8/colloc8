#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

flutter build linux --release
bash "$(dirname "$0")/package.sh"
