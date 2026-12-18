#!/bin/bash
# Scripts/check_project.sh - Kiểm tra nhanh cấu trúc dự án và chạy Gradle build trên Linux

set -e

echo "=== W3iOSEngine Project Sanity Check ==="

# Kiểm tra thư mục W3AndroidEngine ngang cấp
W3_ANDROID_DIR="../W3AndroidEngine"
if [ ! -d "$W3_ANDROID_DIR" ]; then
    echo "WARNING: Sibling directory W3AndroidEngine not found at $W3_ANDROID_DIR"
else
    echo "OK: W3AndroidEngine sibling directory found."
fi

# Kiểm tra các file cốt lõi của W3iOSEngine
REQUIRED_FILES=(
    "build.gradle"
    "settings.gradle"
    "gradle.properties"
    "ios/robovm.xml"
    "ios/Info.plist.xml"
    "ios/src/IOSLauncher.java"
    "Docs/ARCHITECTURE.md"
    "Docs/ROADMAP.md"
    "Docs/NATIVE_ISSUES_REPORT.md"
    "Docs/RENDERING_IOS.md"
    "Docs/INPUT_UI_IOS.md"
    "Docs/AUDIO_SCRIPTING_IOS.md"
    ".clinerules"
)

for file in "${REQUIRED_FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo "ERROR: Missing required file: $file"
        exit 1
    fi
done
echo "OK: All required configuration and documentation files exist."

# Chạy Gradle build core & parsers
echo "Running Gradle build check for core modules..."
./gradlew :core:jar :shared:jar :fdfparser:jar :jassparser:jar :lua:jar

echo "=== W3iOSEngine Check Completed Successfully ==="
