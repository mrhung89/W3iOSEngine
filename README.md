# W3iOSEngine

W3iOSEngine là dự án port và phát triển source game Warcraft III (Warsmash Engine) dành cho nền tảng **iOS**, được chuyển đổi và kế thừa từ dự án gốc **W3AndroidEngine** (`~/W3AndroidEngine`).

## Cấu trúc thư mục dự án
- `core/`: Chứa game logic chính của Warsmash, MPQ loader, rendering, game states (tham chiếu từ dự án gốc).
- `ios/`: Module đặc thù cho iOS (sử dụng libGDX iOS backend & **MobiVM**), thay thế cho module Android.
- `shared/`, `fdfparser/`, `jassparser/`, `lua/`: Các module hỗ trợ phân tích FDF UI, JASS scripts, Lua engine và native bridge.
- `Assets/`: Tài nguyên cấu hình và assets khởi đầu của game (`warsmash.ini`, v.v.).
- `Docs/`: Tài liệu kỹ thuật chi tiết (`ARCHITECTURE.md`, `ROADMAP.md`).
- `Scripts/`: Các script tự động hóa build và đóng gói asset.

## Yêu cầu môi trường
- **Linux Server / Môi trường phát triển:** JDK 17+, Gradle 8+ dùng để quản lý mã nguồn, viết logic core và cấu hình build.
- **macOS / CI/CD macOS Runner:** Bắt buộc khi cần build IPA, chạy iOS Simulator hoặc deploy lên thiết bị thật thông qua Xcode và **MobiVM**.

## Hướng dẫn Build (trên macOS)
1. Clone hoặc đồng bộ mã nguồn dự án sang môi trường macOS.
2. Chạy lệnh Gradle để tạo iOS project / workspace:
   ```bash
   ./gradlew ios:createIdeWorkspace
   ```
3. Chạy ứng dụng trên iOS Simulator hoặc thiết bị qua MobiVM:
   ```bash
   ./gradlew ios:launch
   ```
