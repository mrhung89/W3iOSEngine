# ROADMAP.md - Lộ trình Port W3iOSEngine lên iOS (libGDX 1.14.2 & MobiVM)

Lộ trình 5 giai đoạn chi tiết từ khởi tạo đến build IPA trên iOS:

## Giai đoạn 1: Thiết lập Gradle, MobiVM & Đồng bộ Core / Parsers
- [x] Khởi tạo cấu trúc module `core`, `ios`, `shared`, `fdfparser`, `jassparser`, `lua`.
- [ ] Cấu hình Gradle multi-project tích hợp **MobiVM 2.3.24+** và **MetalANGLEKit** cho module `ios`.
- [ ] Thiết lập liên kết tham chiếu mã nguồn từ `~/W3AndroidEngine` vào các module core và parsers.
- [ ] Xử lý biên dịch chéo (cross-compile) mã nguồn C `lua/native` sang static library tương thích iOS Mach-O.

## Giai đoạn 2: Rendering & Camera (MetalANGLE)
- [ ] Cấu hình `IOSApplication` và `IOSConfiguration` trong module `ios`.
- [ ] Tích hợp **MetalANGLE** để ánh xạ lệnh OpenGL ES của Warsmash engine sang Metal.
- [ ] Kiểm thử hiển thị terrain, camera và shader trên iOS Simulator.

## Giai đoạn 3: Input, Touch & UI System (FDF)
- [ ] Chuyển đổi hệ thống xử lý sự kiện cảm ứng (Touch Gestures): tap chọn unit, drag selection box.
- [ ] Tương thích hóa FDF UI renderer với các tỷ lệ màn hình iPhone / iPad notch/dynamic island.

## Giai đoạn 4: Audio & Game Logic (JASS / Lua Triggers)
- [ ] Tích hợp OpenAL / libGDX Audio backend trên iOS.
- [ ] Kiểm thử máy ảo JASS & Lua execution engine, đảm bảo chạy ổn định các custom trigger map.

## Giai đoạn 5: Tối ưu hóa, Test & Build IPA (macOS / CI/CD)
- [ ] Thiết lập GitHub Actions macOS runner hoặc build script cục bộ trên macOS.
- [ ] Ký ứng dụng (Code Signing / Provisioning Profile) và đóng gói file `.ipa`.
- [ ] Chạy thử nghiệm trên thiết bị iOS thật qua TestFlight / AltStore.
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
