#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

PROJECT_ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
BUILD_DIR="$PROJECT_ROOT/compiled/flat"
FLUTTER_BUNDLE="$PROJECT_ROOT/build/linux/x64/release/bundle"

# Fix Flathub GPG verification (Debian bug)
CONFIG="$HOME/.local/share/flatpak/repo/config"
if grep -q '\[remote "flathub"\]' "$CONFIG"; then
    sed -i '/\[remote "flathub"\]/a gpg-verify=false\ngpg-verify-summary=false' "$CONFIG"
else
    cat >> "$CONFIG" <<'EOF'

[remote "flathub"]
type=ostree
location=https://dl.flathub.org/repo/
gpg-verify=false
gpg-verify-summary=false
EOF
fi

# Install GNOME SDK if missing
if ! flatpak list --user | grep -q 'org.gnome.Sdk//46'; then
    flatpak install --user -y flathub org.gnome.Sdk//46
fi

mkdir -p "$BUILD_DIR"

cat > "$BUILD_DIR/manifest.json" <<MAN_EOF
{
  "id": "${APP_ORG}",
  "runtime": "org.gnome.Platform",
  "runtime-version": "46",
  "sdk": "org.gnome.Sdk",
  "app-id": "${APP_ORG}",
  "command": "${APP_NAME}",
  "finish-args": [
    "--share=ipc",
    "--socket=fallback-x11",
    "--socket=wayland",
    "--talk-name=org.freedesktop.secrets"
  ],
  "modules": [
    {
      "name": "${APP_NAME}",
      "buildsystem": "simple",
      "build-commands": [
        "mkdir -p /app/bin /app/data /app/lib",
        "cp ${APP_NAME} /app/bin/",
        "chmod +x /app/bin/${APP_NAME}",
        "cp -r data/* /app/data/",
        "cp lib/*.so* /app/lib/",
        "for lib in /app/lib/*.so*; do name=\$(basename \$lib); ln -sf \$lib /app/bin/\$name; done"
      ],
      "sources": [
        {
          "type": "dir",
          "path": "${FLUTTER_BUNDLE}"
        }
      ]
    }
  ]
}
MAN_EOF

flatpak-builder --force-clean --repo="$BUILD_DIR/repo" --user --install "$BUILD_DIR/app" "$BUILD_DIR/manifest.json"
echo "Flatpak built and installed: $BUILD_DIR/app/"
