# BUILD_IOS_GUIDE.md - Hướng dẫn Build, Ký IPA & Tối ưu hóa trên iOS

Tài liệu này hướng dẫn chi tiết các bước chuyển đổi, build ứng dụng và ký gói `.ipa` cho `W3iOSEngine` trên macOS, cùng các checklist tối ưu hiệu năng.

## 1. Yêu cầu Môi trường trên macOS
- **macOS Sonoma / Sequoia** (hoặc mới nhất).
- **Xcode** (phiên bản 15+) cùng Command Line Tools (`xcode-select --install`).
- **JDK 17** và **Gradle 8+**.

## 2. Hướng dẫn Build & Chạy trên Simulator / Thiết bị thật
1. Đồng bộ hai thư mục `W3AndroidEngine` và `W3iOSEngine` nằm cùng cấp.
2. Tạo Workspace Xcode thông qua MobiVM Gradle plugin:
   ```bash
   ./gradlew ios:createIdeWorkspace
   ```
3. Chạy trực tiếp trên iOS Simulator qua Gradle:
   ```bash
   ./gradlew ios:launch
   ```
4. Hoặc mở project trong Xcode (`ios/build/robovm/...`), cấu hình **Signing & Capabilities** với Apple Developer Team ID của bạn, sau đó Build & Run lên thiết bị iPhone/iPad thật.

## 3. Checklist Tối ưu hóa Hiệu năng & Bộ nhớ trên iOS
- **Quản lý MPQ Cache:** Các file MPQ dung lượng lớn (như `war3x.mp4`, `war3.mp2`) cần được nạp qua stream buffer thay vì load toàn bộ vào RAM di động tránh bị iOS Jetsam kill do vượt ngưỡng memory limit.
- **Texture Compression (BLP):** Tận dụng bộ giải mã BLP texture sẵn có trong `:core` kết hợp định dạng nén GPU PVRTC / ETC2 nếu cần tối ưu VRAM trên thiết bị iOS.
- **Audio Memory:** Giải phóng asset âm thanh không sử dụng khi chuyển cảnh game (Screen transition) để tiết kiệm Heap memory.
