# AUDIO_SCRIPTING_IOS.md - Kiến trúc Audio, JASS & Lua Scripting trên iOS

Tài liệu này mô tả chiến lược tích hợp hệ thống âm thanh (Audio) và máy ảo thực thi script (JASS & Lua) trên iOS thông qua libGDX iOS backend và MobiVM.

## 1. Hệ thống Âm thanh (Audio Backend) trên iOS
- **Công nghệ nền tảng:** libGDX cung cấp `OpenALAudio` cho nền tảng iOS, hoạt động trực tiếp với hệ thống âm thanh cốt lõi của Apple thông qua framework `AudioToolbox` và `AVFoundation`.
- **Định dạng Audio trong Warcraft III:**
  - SFX (hiệu ứng âm thanh) thường dùng định dạng `.wav` (PCM uncompressed) hoặc `.mp3`.
  - Nhạc nền (Music) thường dùng định dạng `.mp3`.
- **Xử lý Audio Session & Interruptions trên iOS:**
  - Khi có cuộc gọi điện đến hoặc người dùng chuyển sang ứng dụng khác (Background state), ứng dụng iOS cần ngắt/tạm dừng audio session (`AVAudioSessionCategoryAmbient` hoặc `SoloAmbient`) để tránh xung đột hệ thống. Cấu hình này được quản lý tự động bởi libGDX iOS backend, có thể tinh chỉnh thêm trong `IOSLauncher`.

## 2. Chiến lược thực thi JASS & Lua Scripting trên iOS
- **JASS Scripting (`:jassparser`):**
  - Được viết hoàn toàn bằng **Java thuần** (sử dụng ANTLR 4 runtime).
  - Hoạt động **100% nguyên bản** trên iOS thông qua MobiVM mà không cần thư viện native C nào bên ngoài.
- **Lua Scripting (`:lua` & Native C Bridge):**
  - Dự án gốc sử dụng mã nguồn C `lua-5.3.6` biên dịch qua CMake dạng `.so` (cho Android) hoặc desktop native binaries.
  - **Rủi ro trên iOS:** MobiVM không thể load file `.so` của Android.
  - **Chiến lược tối ưu (MobiVM 2.3.24):**
    1. *Phương án tối ưu (Native Static Link):* Biên dịch chéo (cross-compile) mã nguồn `lua-5.3.6` và Musl `libm` thành thư viện tĩnh (`.a`) kiến trúc Mach-O (`arm64` / `x86_64`) thông qua CMake/Xcode, sau đó khai báo trong thẻ `<libs>` của `robovm.xml`.
    2. *Phương án dự phòng an toàn (Fallback/Stub):* Nếu map Warcraft III không sử dụng Lua nâng cao mà chỉ dùng JASS thuần, cung cấp `IOSLuaBridge` stub để tránh lỗi `UnsatisfiedLinkError` khi khởi động ứng dụng.
- Không chỉnh sửa bất kỳ file nào trong `~/W3AndroidEngine`.
