#!/bin/bash
set -e
set -a
source "$(dirname "$0")/../../../.env"
set +a

PKG_DIR="./compiled/deb/deb/${APP_NAME}"
rm -rf "$PKG_DIR"
mkdir -p "$PKG_DIR/DEBIAN"
mkdir -p "$PKG_DIR/usr/bin"
mkdir -p "$PKG_DIR/usr/share/applications"
mkdir -p "$PKG_DIR/usr/share/icons/hicolor/256x256/apps"
mkdir -p "$PKG_DIR/usr/share/${APP_NAME}"

# Copy the ENTIRE bundle into /usr/share/${APP_NAME}
cp -r "./build/linux/x64/release/bundle/"* "$PKG_DIR/usr/share/${APP_NAME}/"

# Create a wrapper script in /usr/bin that points to the real binary
cat > "$PKG_DIR/usr/bin/${APP_NAME}" <<EOF
#!/bin/bash
exec /usr/share/${APP_NAME}/${APP_NAME} "\$@"
EOF
chmod +x "$PKG_DIR/usr/bin/${APP_NAME}"

# Icon
cp "assets/icons/app_icon.png" "$PKG_DIR/usr/share/icons/hicolor/256x256/apps/${APP_NAME}.png" 2>/dev/null || true

# Desktop entry
cat > "$PKG_DIR/usr/share/applications/${APP_NAME}.desktop" <<DESK_EOF
[Desktop Entry]
Type=Application
Name=${APP_NAME}
Exec=${APP_NAME}
Icon=${APP_NAME}
Categories=Utility;
DESK_EOF

# Control file
cat > "$PKG_DIR/DEBIAN/control" <<CTRL_EOF
Package: ${APP_NAME}
Version: 1.0.0
Section: utils
Priority: optional
Architecture: amd64
Depends: libc6, libgtk-3-0, libx11-6
Maintainer: ${APP_ORG}
Description: ${APP_NAME} application
CTRL_EOF

dpkg-deb --build --root-owner-group "$PKG_DIR" "./compiled/deb/${APP_NAME}_1.0.0_amd64.deb"
echo "DEB built: ./compiled/${APP_NAME}_1.0.0_amd64.deb"
