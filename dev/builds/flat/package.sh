#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

mkdir -p flatpak
cat > flatpak/manifest.json <<MAN_EOF
{
  "id": "${APP_ORG}",
  "runtime": "org.freedesktop.Platform",
  "runtime-version": "23.08",
  "sdk": "org.freedesktop.Sdk",
  "name": "${APP_NAME}",
  "app-id": "${APP_ORG}",
  "finish-args": [
    "--share=ipc",
    "--socket=fallback-x11",
    "--socket=wayland",
    "--talk-name=org.freedesktop.secrets"
  ],
  "build-options": {
    "build-args": ["--prefix=/app"]
  },
  "modules": [
    {
      "name": "${APP_NAME}",
      "buildsystem": "simple",
      "build-commands": ["true"],
      "sources": [
        {
          "type": "dir",
          "path": "build"
        }
      ],
      "install-true": false
    }
  ]
}
MAN_EOF

flatpak-builder --force-clean flatpak/app flatpak/manifest.json
echo "Flatpak built: flatpak/app/"
