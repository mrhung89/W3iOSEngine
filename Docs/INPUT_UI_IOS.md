# INPUT_UI_IOS.md - Kiến trúc Input, Touch & FDF UI trên iOS

Tài liệu này mô tả thiết kế ánh xạ thao tác cảm ứng (Touch & Gesture) và xử lý giao diện FDF UI thích ứng với màn hình iOS (Safe Area / Notch / Home Indicator).

## 1. Ánh xạ Thao tác Cảm ứng (Touch Gestures) cho RTS trên iOS
Warcraft III vốn được thiết kế cho chuột và bàn phím (PC). Dự án gốc đã có sẵn các lớp hỗ trợ touch (`TouchInputRouter`, `RtsTouchAdapter`, `GestureRecognizer`). Trên iOS, các thao tác này được ánh xạ như sau:
- **Tap (Chạm nhẹ 1 ngón):** Tương đương Click chuột trái (Chọn đơn vị, chọn công trình).
- **Double Tap (Chạm đúp):** Chọn tất cả đơn vị cùng loại trên màn hình.
- **Drag & Drop (Kéo 1 ngón):** Kéo khung chọn (Selection Box) để chọn nhiều quân.
- **Two-Finger Pan (Kéo 2 ngón):** Di chuyển góc nhìn camera (Camera panning).
- **Pinch to Zoom (Thu phóng 2 ngón):** Phóng to / thu nhỏ camera góc nhìn chiến thuật.
- **Long Press / Secondary Mode (Nhấn giữ):** Tương đương Click chuột phải (Ra lệnh di chuyển, tấn công, sử dụng kỹ năng).
- **Command Card & Touch HUD:** Các nút kỹ năng, item được bố trí thành các nút ảo trên màn hình (Touch HUD) sử dụng `TouchHudGeometry` và `TouchHudLayout` có sẵn trong core.

## 2. Xử lý Safe Area & Tỷ lệ màn hình iOS (Landscape)
- **Thiết bị iOS (iPhone có Notch / Dynamic Island & iPad):** Khi xoay ngang (Landscape), màn hình có các vùng che khuất (Safe Area Insets).
- **Giải pháp:**
  - Cấu hình UI Layout trong `:core` kết hợp `Gdx.graphics.getSafeInsetLeft()`, `getSafeInsetRight()` để đẩy các nút HUD và minimap vào vùng an toàn, không bị che bởi tai thỏ hoặc thanh Home Indicator.
  - Tỷ lệ màn hình (Aspect Ratio) được duy trì linh hoạt theo chuẩn Letterbox hoặc Stretched tùy chọn trong `GameOptions`.

## 3. Khung Bridge / Touch Adapter Adapter trên iOS
- Trong module `ios/`, lớp `IOSLauncher` cấu hình `IOSApplication`. Hệ thống sẽ tự động chuyển tiếp sự kiện cảm ứng iOS qua libGDX `InputProcessor` tới `TouchInputRouter` của Warsmash core.
- Không cần sửa bất kỳ file nào trong thư mục gốc `~/W3AndroidEngine`.
