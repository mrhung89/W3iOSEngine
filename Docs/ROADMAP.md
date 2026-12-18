# ROADMAP.md - Lộ trình Port W3iOSEngine lên iOS (libGDX 1.14.2 & MobiVM)

Lộ trình 5 giai đoạn chi tiết từ khởi tạo đến build IPA trên iOS:

## Giai đoạn 1: Thiết lập Gradle, MobiVM & Đồng bộ Core / Parsers
- [x] Khởi tạo cấu trúc module `core`, `ios`, `shared`, `fdfparser`, `jassparser`, `lua`.
- [x] Cấu hình Gradle multi-project tích hợp **MobiVM 2.3.24+** và **MetalANGLEKit** cho module `ios`.
- [x] Thiết lập liên kết tham chiếu mã nguồn từ `~/W3AndroidEngine` vào các module core và parsers.
- [x] Xử lý phân tích vướng mắc cross-compile native libs (`NATIVE_ISSUES_REPORT.md`).

## Giai đoạn 2: Rendering & Camera (MetalANGLE)
- [x] Cấu hình `IOSApplication` và `IOSConfiguration` trong module `ios`.
- [x] Tích hợp **MetalANGLE** thông qua `robovm.xml` (frameworks Metal, MetalKit, OpenGLES).
- [x] Xây dựng tài liệu kiến trúc Rendering Bridge (`RENDERING_IOS.md`).

## Giai đoạn 3: Input, Touch & UI System (FDF)
- [x] Thiết kế ánh xạ thao tác cảm ứng RTS Touch Gestures (`INPUT_UI_IOS.md`).
- [x] Xây dựng khung `IOSInputAdapter` tiếp nhận touch sự kiện từ libGDX backend.
- [x] Xử lý Safe Area (Notch / Dynamic Island) trên iPhone và iPad.

## Giai đoạn 4: Audio & Game Logic (JASS / Lua Triggers)
- [x] Xây dựng tài liệu kiến trúc Audio & Scripting (`AUDIO_SCRIPTING_IOS.md`).
- [x] Tích hợp `IOSAudioSessionManager` quản lý AVAudioSession trên iOS.
- [x] Xây dựng `IOSLuaBridgeStub` dự phòng an toàn tránh lỗi `UnsatisfiedLinkError`.

## Giai đoạn 5: Tối ưu hóa, Test & Build IPA (macOS / CI/CD)
- [x] Thiết lập GitHub Actions workflow (`.github/workflows/ios-build.yml`).
- [x] Tạo script hỗ trợ `Scripts/build_lua_ios.sh` và `Scripts/check_project.sh`.
- [x] Hoàn thiện tài liệu hướng dẫn Build & Ký IPA (`BUILD_IOS_GUIDE.md`).

# ROADMAP.md - Lộ trình Port W3iOSEngine lên iOS

Lộ trình chi tiết từng giai đoạn phát triển dự án port Warcraft III lên iOS từ mã nguồn `W3AndroidEngine`:

## Giai đoạn 1: Core, Asset & MPQ Loading (Khởi tạo & Đồng bộ mã nguồn)
- [x] Tạo cấu trúc thư mục multi-module chuẩn cho iOS (`core`, `ios`, `shared`, `fdfparser`, `jassparser`, `lua`).
- [ ] Đồng bộ/tham chiếu mã nguồn từ `W3AndroidEngine` vào các module tương ứng.
- [ ] Cấu hình Gradle build scripts cho iOS (`build.gradle`, `settings.gradle`).
- [ ] Kiểm tra khả năng biên dịch core logic và các parser ANTLR.

## Giai đoạn 2: Rendering & Camera
- [ ] Thiết lập libGDX iOS Backend (`IOSApplication` & `IOSLauncher`).
- [ ] Cấu hình OpenGL ES / Metal context trên iOS.
- [ ] Kiểm thử việc render khung hình cơ bản và hiển thị asset bản đồ Warcraft III.

## Giai đoạn 3: Input, Touch & UI System
- [ ] Chuyển đổi hệ thống điều khiển chuột/bàn phím sang cảm ứng đa điểm (Touch Gestures):
  - Tap: Chọn unit/building.
  - Double Tap / Drag: Chọn vùng (selection box).
  - UI Touch mapping: Các nút lệnh kỹ năng, item.
- [ ] Tương thích hóa giao diện FDF UI với các tỉ lệ màn hình iPhone & iPad.

## Giai đoạn 4: Audio & Game Logic (JASS/Lua)
- [ ] Tích hợp hệ thống âm thanh (OpenAL / libGDX Sound/Music) trên iOS.
- [ ] Kiểm tra máy chủ thực thi JASS & Lua triggers, đảm bảo map custom hoạt động chính xác.

## Giai đoạn 5: Tối ưu hóa, Test & Build IPA
- [ ] Thiết lập CI/CD (GitHub Actions với macOS runner) hoặc build script cục bộ.
- [ ] Ký ứng dụng (Code Signing) và test trên thiết bị iOS thực tế (iPhone/iPad) hoặc iOS Simulator.
