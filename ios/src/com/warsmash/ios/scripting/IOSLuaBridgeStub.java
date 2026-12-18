package com.warsmash.ios.scripting;

/**
 * Lớp stub / fallback an toàn cho Lua Native Bridge trên iOS,
 * ngăn chặn lỗi UnsatisfiedLinkError khi chạy trên thiết bị iOS chưa nạp static lib Lua C.
 */
public class IOSLuaBridgeStub {
    private static boolean nativeLoaded = false;

    static {
        try {
            // Thử load native static library khi đã được biên dịch chéo qua MobiVM
            System.loadLibrary("warsmashlua");
            nativeLoaded = true;
        } catch (Throwable t) {
            nativeLoaded = false;
        }
    }

    public static boolean isNativeLoaded() {
        return nativeLoaded;
    }

    public static void initializeLuaEngine() {
        if (!nativeLoaded) {
            System.err.println("[W3iOSEngine] WARNING: Lua native library not found. Running in Java-fallback / JASS-only mode.");
        }
    }
}
