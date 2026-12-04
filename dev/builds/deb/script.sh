#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

flutter build linux --release
bash "$(dirname "$0")/package.sh"
sudo apt remove colloc8
sudo apt install ../../../compiled/colloc8_1.0.0_amd64.deb
