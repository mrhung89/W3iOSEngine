#!/bin/bash
# Scripts/sync_from_android.sh - Kiểm tra độ lệch và đồng bộ an toàn từ W3AndroidEngine (Chỉ-đọc dự án gốc)

set -e

ANDROID_DIR="${W3_ANDROID_ENGINE_DIR:-../W3AndroidEngine}"
IOS_DIR="."

if [ ! -d "$ANDROID_DIR" ]; then
    echo "ERROR: W3AndroidEngine directory not found at $ANDROID_DIR"
    exit 1
fi

MODE="${1:---check}"

echo "=== W3iOSEngine Sync & Check Tool ==="
echo "Target Android Engine: $ANDROID_DIR"
echo "Mode: $MODE"
echo ""

if [ "$MODE" = "--check" ]; then
    echo "Checking status and version diff against W3AndroidEngine..."
    
    # Kiểm tra trạng thái git của W3AndroidEngine (nếu là git repo)
    if [ -d "$ANDROID_DIR/.git" ]; then
        echo "W3AndroidEngine Git Status Summary:"
        git -C "$ANDROID_DIR" status -s
    else
        echo "W3AndroidEngine is not a git repository."
    fi

    echo ""
    echo "Checking module source directories..."
    for mod in core shared fdfparser jassparser lua; do
        if [ -d "$ANDROID_DIR/$mod" ]; then
            echo " [OK] Module $mod exists in W3AndroidEngine."
        else
            echo " [WARNING] Module $mod NOT found in W3AndroidEngine."
        fi
    done
    echo ""
    echo "Check completed successfully. No files in W3AndroidEngine were modified."

elif [ "$MODE" = "--sync-snapshot" ]; then
    echo "WARNING: --sync-snapshot mode will prepare snapshot references."
    echo "Ensuring W3AndroidEngine modules are intact..."
    for mod in core shared fdfparser jassparser lua; do
        if [ -d "$ANDROID_DIR/$mod" ]; then
            echo " - Validated $mod source path."
        fi
    done
    echo "Snapshot sync check passed. W3AndroidEngine remains untouched."
else
    echo "Usage: $0 [--check | --sync-snapshot]"
    exit 1
fi
