#!/bin/bash
# Builds build/Feedlet.app (macOS, Release). ./install.sh builds and installs it.
# Signed with the team set in the project (Xcode creates the development certificate and profile if needed).
set -euo pipefail
cd "$(dirname "$0")"

NAME="Feedlet"
APP="build/$NAME.app"

xcodebuild -project "$NAME.xcodeproj" -scheme "$NAME" -configuration Release \
    -destination 'platform=macOS' -derivedDataPath build/dd -allowProvisioningUpdates -quiet build

rm -rf "$APP"
cp -R "build/dd/Build/Products/Release/$NAME.app" "$APP"

echo "Built $APP"
