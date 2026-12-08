#!/usr/bin/env bash
# Build portable .rpm and .deb packages for ryoku-terminal into ./dist/
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG_NAME="ryoku-terminal"
VERSION="1.0.0"
RELEASE="1"

SRC_DIR="$ROOT_DIR/src"
DIST_DIR="$ROOT_DIR/dist"
BUILD_DIR="$ROOT_DIR/build"

rm -rf "$BUILD_DIR"
mkdir -p "$DIST_DIR" "$BUILD_DIR"

chmod 0755 \
  "$SRC_DIR/bin/ryoku-fastfetch" \
  "$SRC_DIR/bin/ryoku-terminal-setup" \
  "$SRC_DIR/config/ghostty/autoscale.py" \
  "$ROOT_DIR/deb/postinst" \
  "$ROOT_DIR/deb/postrm"

# -----------------------------------------------------------------------------
# 1. Build .rpm package
# -----------------------------------------------------------------------------
RPM_TOP="$BUILD_DIR/rpmbuild"
mkdir -p "$RPM_TOP"/{BUILD,BUILDROOT,RPMS,SOURCES,SPECS,SRPMS}

TAR_STAGE="$BUILD_DIR/${PKG_NAME}-${VERSION}"
mkdir -p "$TAR_STAGE"
cp -a "$SRC_DIR/." "$TAR_STAGE/"
tar -C "$BUILD_DIR" -czf "$RPM_TOP/SOURCES/${PKG_NAME}-${VERSION}.tar.gz" "${PKG_NAME}-${VERSION}"
cp "$ROOT_DIR/rpm/${PKG_NAME}.spec" "$RPM_TOP/SPECS/${PKG_NAME}.spec"

rpmbuild -bb \
  --define "_topdir $RPM_TOP" \
  --define "_tmppath ${TMPDIR:-/tmp}" \
  --define "dist %{nil}" \
  "$RPM_TOP/SPECS/${PKG_NAME}.spec"

RPM_FILE="$(find "$RPM_TOP/RPMS" -type f -name '*.rpm' | head -n1)"
cp -f "$RPM_FILE" "$DIST_DIR/"

# -----------------------------------------------------------------------------
# 2. Build .deb package
# -----------------------------------------------------------------------------
DEB_ROOT="$BUILD_DIR/deb-root"
mkdir -p \
  "$DEB_ROOT/DEBIAN" \
  "$DEB_ROOT/usr/bin" \
  "$DEB_ROOT/usr/share/ryoku-terminal/config/ghostty" \
  "$DEB_ROOT/usr/share/ryoku-terminal/config/fastfetch" \
  "$DEB_ROOT/usr/share/ryoku-terminal/config/fish" \
  "$DEB_ROOT/usr/share/fonts/ryoku-spacemono-nerd"

install -m 0755 "$SRC_DIR/bin/ryoku-fastfetch" "$DEB_ROOT/usr/bin/ryoku-fastfetch"
install -m 0755 "$SRC_DIR/bin/ryoku-terminal-setup" "$DEB_ROOT/usr/bin/ryoku-terminal-setup"

install -m 0644 "$SRC_DIR/config/ghostty/config" "$DEB_ROOT/usr/share/ryoku-terminal/config/ghostty/config"
install -m 0644 "$SRC_DIR/config/ghostty/ryoku-colors" "$DEB_ROOT/usr/share/ryoku-terminal/config/ghostty/ryoku-colors"
install -m 0644 "$SRC_DIR/config/ghostty/user.conf" "$DEB_ROOT/usr/share/ryoku-terminal/config/ghostty/user.conf"
install -m 0755 "$SRC_DIR/config/ghostty/autoscale.py" "$DEB_ROOT/usr/share/ryoku-terminal/config/ghostty/autoscale.py"

install -m 0644 "$SRC_DIR/config/fastfetch/config.jsonc" "$DEB_ROOT/usr/share/ryoku-terminal/config/fastfetch/config.jsonc"
install -m 0644 "$SRC_DIR/config/fastfetch/fastfetch-emblem.png" "$DEB_ROOT/usr/share/ryoku-terminal/config/fastfetch/fastfetch-emblem.png"

install -m 0644 "$SRC_DIR/config/fish/config.fish" "$DEB_ROOT/usr/share/ryoku-terminal/config/fish/config.fish"
install -m 0644 "$SRC_DIR/config/starship.toml" "$DEB_ROOT/usr/share/ryoku-terminal/config/starship.toml"

install -m 0644 "$SRC_DIR/fonts/"*.ttf "$DEB_ROOT/usr/share/fonts/ryoku-spacemono-nerd/"
install -m 0644 "$SRC_DIR/fonts/OFL.txt" "$DEB_ROOT/usr/share/fonts/ryoku-spacemono-nerd/OFL.txt"

INSTALLED_SIZE_KB="$(du -sk "$DEB_ROOT" | awk '{print $1}')"
cp "$ROOT_DIR/deb/control" "$DEB_ROOT/DEBIAN/control"
printf 'Installed-Size: %s\n' "$INSTALLED_SIZE_KB" >> "$DEB_ROOT/DEBIAN/control"
install -m 0755 "$ROOT_DIR/deb/postinst" "$DEB_ROOT/DEBIAN/postinst"
install -m 0755 "$ROOT_DIR/deb/postrm" "$DEB_ROOT/DEBIAN/postrm"

DEB_OUT="$DIST_DIR/${PKG_NAME}_${VERSION}-${RELEASE}_all.deb"
dpkg-deb --build --root-owner-group "$DEB_ROOT" "$DEB_OUT"

# -----------------------------------------------------------------------------
# 3. Clean staging & generate checksums
# -----------------------------------------------------------------------------
rm -rf "$BUILD_DIR"
(
  cd "$DIST_DIR"
  sha256sum ./*.rpm ./*.deb > SHA256SUMS
)

echo ""
echo "Build complete:"
ls -lh "$DIST_DIR"
