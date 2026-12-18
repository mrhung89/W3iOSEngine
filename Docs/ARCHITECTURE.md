# ARCHITECTURE.md - Sơ đồ ánh xạ module & Chiến lược Native cho W3iOSEngine

Tài liệu này mô tả chi tiết kiến trúc hệ thống, sơ đồ ánh xạ module từ `W3AndroidEngine` sang `W3iOSEngine`, chiến lược tái sử dụng mã nguồn và đánh giá rủi ro cross-compile các thành phần native.

## 1. Sơ đồ ánh xạ module

| W3AndroidEngine Module | W3iOSEngine Module | Mô tả & Chiến lược tái sử dụng |
|------------------------|---------------------|-------------------------------|
| `:core`                | `core/`             | **Tái sử dụng 95%:** Chứa toàn bộ game logic, MPQ asset loader, terrain rendering, game state, và unit control. |
| `:shared`              | `shared/`           | **Tái sử dụng 100%:** Các tiện ích chung cho client/server. |
| `:fdfparser`           | `fdfparser/`        | **Tái sử dụng 100%:** ANTLR 4 parser cho định dạng FDF UI của Warcraft III. |
| `:jassparser`          | `jassparser/`       | **Tái sử dụng 100%:** ANTLR 4 parser cho script JASS bản đồ. |
| `:lua`                 | `lua/`              | **Tái sử dụng Java side + Cross-compile C side:** Chứa Lua engine Java wrapper và mã nguồn C native (Lua 5.3.6 & Musl libm). |
| `:android`             | `ios/`              | **Thay thế hoàn toàn:** Module quản lý iOS lifecycle, tích hợp libGDX iOS backend với **MobiVM** và **MetalANGLE / MetalANGLEKit**. |

---

## 2. Phân tích rủi ro Cross-Compile Native Libs (JNI / Lua / FFmpeg)

Dựa trên việc quét thư mục gốc `~/W3AndroidEngine`, các thành phần native sau cần xử lý đặc biệt trên iOS:

1. **Thư viện `.so` của Android (`android/libs/armeabi-v7a`, `arm64-v8a`, `x86_64`):**
   - *Thành phần:* `libgdx.so`, `libgdx-freetype.so` được biên dịch dạng Dynamic Shared Object cho kiến trúc Linux/Android (ELF).
   - *Rủi ro:* **Không tương thích trực tiếp với iOS.** Trên iOS, MobiVM và libGDX iOS backend yêu cầu các thư viện native phải được biên dịch tĩnh (static libraries) hoặc liên kết tĩnh (`.a` / framework) dưới dạng kiến trúc Mach-O cho ARM64 / x86_64 (Simulator).
   - *Giải pháp:* Sử dụng libGDX iOS native backend (tự động phân giải qua Gradle plugin của libGDX/MobiVM).

2. **Lua 5.3.6 & Musl libm (`lua/native/`):**
   - *Thành phần:* Bao gồm mã nguồn C chuẩn của Lua (`lgc.c`, `lapi.c`, v.v.) và các hàm toán học Musl (`libm`).
   - *Rủi ro:* Mặc dù là mã nguồn C thuần (có thể biên dịch chéo), nhưng cần cấu hình lại `CMakeLists.txt` hoặc build script của Gradle để nhắm mục tiêu (target) iOS SDK (ARM64 device / x86_64 simulator) thay vì NDK Android.
   - *Giải pháp:* Xây dựng target iOS trong `lua/native/CMakeLists.txt` để biên dịch thành thư viện tĩnh liên kết với MobiVM.

3. **FFmpeg / Video Decoder:**
   - *Trạng thái:* Ở bản desktop có hỗ trợ FFmpeg (`org.bytedeco:ffmpeg`), nhưng trên mobile (Android/iOS) các video cutscene thường được bỏ qua hoặc thay thế bằng native video player (`AVPlayer` trên iOS).

