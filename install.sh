#!/bin/bash
# Builds Feedlet.app and installs it into /Applications (or $INSTALL_DIR).
set -euo pipefail
cd "$(dirname "$0")"

NAME="Feedlet"
DEST="${INSTALL_DIR:-/Applications}"
LSREGISTER=/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister

./build.sh
mkdir -p "$DEST"
rm -rf "$DEST/$NAME.app"
cp -R "build/$NAME.app" "$DEST/"
"$LSREGISTER" -f "$DEST/$NAME.app"

echo "Installed $DEST/$NAME.app"
