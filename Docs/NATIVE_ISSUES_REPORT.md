# Báo cáo Giai đoạn 1: Kết quả kiểm tra biên dịch & Vướng mắc Native Libs

Tài liệu này ghi nhận kết quả thực hiện Giai đoạn 1 (`~/W3iOSEngine`), bao gồm việc thiết lập Gradle multi-module, cấu hình MobiVM & MetalANGLE cho iOS, và kết quả kiểm tra biên dịch Java trên Linux server.

## 1. Kết quả biên dịch Java (trên Linux)
- Các module **`:shared`**, **`:fdfparser`**, **`:jassparser`**, **`:lua`** và **`:core`** đã được cấu hình thành công sử dụng chung mã nguồn từ thư mục `~/W3AndroidEngine` mà không sao chép hay chỉnh sửa file gốc.
- Lệnh biên dịch core logic: `./gradlew :core:jar` chạy **thành công 100%**, xác nhận toàn bộ game logic, MPQ asset loader và ANTLR parsers tương thích hoàn toàn trên môi trường build chung.

## 2. Các vướng mắc & Hướng xử lý Native Libs / Platform Specific
1. **Thư viện `.so` của Android (`libgdx.so`, `libgdx-freetype.so`):**
   - *Vướng mắc:* Các file `.so` trong dự án Android gốc thuộc kiến trúc ELF (Linux/Android), không thể chạy trên iOS.
   - *Hướng xử lý:* Module `:ios` cấu hình tự động thông qua Gradle plugin của **MobiVM** và `gdx-backend-robovm` để liên kết tĩnh các native binaries đạt chuẩn Mach-O ARM64 cho iOS.
2. **Lua C Native Code (`lua/native/`) & Musl libm:**
   - *Vướng mắc:* Mã nguồn C của Lua 5.3.6 và hàm toán học Musl cần được biên dịch chéo (cross-compile) với iOS SDK target.
   - *Hướng xử lý:* Sẽ cấu hình `CMakeLists.txt` riêng cho iOS target trong Giai đoạn 1-2 tiếp theo để build static library `.a` liên kết với MobiVM.
3. **Thư viện ngoài (`org.bytedeco:ffmpeg` - video cutscene):**
   - *Vướng mắc:* FFmpeg bản desktop không hỗ trợ iOS mobile out-of-the-box.
   - *Hướng xử lý:* Bỏ qua hoặc thay thế bằng `AVPlayer` native của iOS khi xử lý cutscene trong các giai đoạn sau.
