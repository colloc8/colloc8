##
# Build Snap
##
if [ "$1" == "snap" ]; then
    flutter build linux --release

    # Generate snapcraft.yaml from .env
    mkdir -p snap
    cat > snap/snapcraft.yaml <<EOF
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
EOF

    snapcraft --devel --use-lxd=false
    echo "Snap built: $(ls *.snap 2>/dev/null || ls snap/*.snap 2>/dev/null)"
fi

##
# Build Flatpak
##
if [ "$1" == "flatpak" ]; then
    flutter build linux --release

    # Generate manifest.json from .env
    mkdir -p flatpak
    cat > flatpak/manifest.json <<EOF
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
EOF

    flatpak-builder --force-clean flatpak/app flatpak/manifest.json
    echo "Flatpak built: flatpak/app/"
fi
