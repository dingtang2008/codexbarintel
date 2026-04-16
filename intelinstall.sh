#!/bin/bash

# 1. pull
git pull

# 2. Build for Intel (x86_64) architecture
# Setting ARCHES="x86_64" forces the Intel build
# CODEXBAR_SIGNING="" skips the signing requirement
echo "Building for Intel (x86_64)..."
ARCHES="x86_64" CODEXBAR_SIGNING="" ./Scripts/package_app.sh release

# 3. Generate and fix the app icon
# According to the community feedback, manual icon injection is needed for Intel builds
echo "Generating and applying the app icon..."
./Scripts/build_icon.sh

APP_PATH="./CodexBar.app"
if [ -d "$APP_PATH" ]; then
    # Copy the generated icon to the app bundle
    cp Icon.icns "$APP_PATH/Contents/Resources/"

    # Refresh the icon cache
    touch "$APP_PATH"
    echo "Build successful! The app is located at: $APP_PATH"
else
    echo "Build failed. Please check the logs above."
fi

