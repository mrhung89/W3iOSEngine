#!/bin/bash
# Scripts/build_lua_ios.sh - Script mẫu biên dịch chéo Lua 5.3.6 thành Static Library (.a) cho iOS (arm64 / x86_64)

set -e

LUA_DIR="../W3AndroidEngine/lua/native/lua-5.3.6"
BUILD_DIR="build/ios-native"

if [ ! -d "$LUA_DIR" ]; then
    echo "Error: Lua source directory not found at $LUA_DIR"
    exit 1
fi

mkdir -p "$BUILD_DIR"
echo "Building Lua 5.3.6 static library for iOS..."

# Kiểm tra môi trường macOS & Xcode xcrun
if ! command -v xcrun &> /dev/null; then
    echo "Error: xcrun not found. This script must be run on macOS with Xcode installed."
    exit 1
fi

# Biên dịch cho iOS Device (arm64)
echo "Compiling for iOS Device (arm64)..."
SDK_IPHONEOS=$(xcrun --sdk iphoneos --show-sdk-path)
clang -isysroot "$SDK_IPHONEOS" -arch arm64 -O3 -c "$LUA_DIR"/*.c -I"$LUA_DIR"
ar rcs "$BUILD_DIR/liblua_arm64.a" *.o
rm -f *.o

# Biên dịch cho iOS Simulator (x86_64 / arm64 simulator)
echo "Compiling for iOS Simulator (x86_64)..."
SDK_SIMULATOR=$(xcrun --sdk iphonesimulator --show-sdk-path)
clang -isysroot "$SDK_SIMULATOR" -arch x86_64 -O3 -c "$LUA_DIR"/*.c -I"$LUA_DIR"
ar rcs "$BUILD_DIR/liblua_x86_64.a" *.o
rm -f *.o

# Tạo Universal Binary (Fat Library)
lipo -create -output "$BUILD_DIR/liblua.a" "$BUILD_DIR/liblua_arm64.a" "$BUILD_DIR/liblua_x86_64.a"

echo "Successfully built universal liblua.a at $BUILD_DIR/liblua.a"
