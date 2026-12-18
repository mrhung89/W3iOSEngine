# RENDERING_IOS.md - Kiến trúc Rendering & Graphics Bridge trên iOS (MetalANGLE)

Tài liệu này mô tả chiến lược rendering đồ họa, cấu hình MetalANGLE, và các điểm cần lưu ý khi port Warsmash Engine lên nền tảng iOS.

## 1. Cấu hình MetalANGLE & iOS Backend (`IOSLauncher`)
- libGDX 1.14.x trên iOS hỗ trợ **MetalANGLE** để ánh xạ các lệnh OpenGL ES 2.0/3.0 sang API **Metal** của Apple, giúp đảm bảo hiệu năng đồ họa tối ưu và không bị suy giảm tốc độ trên các thiết bị iOS hiện đại.
- Trong `robovm.xml`, các framework bắt buộc bao gồm:
  - `UIKit`, `OpenGLES`, `Metal`, `MetalKit`, `AudioToolbox`, `AVFoundation`.
- Trong `IOSApplicationConfiguration`:
  - `colorBufferBits = 32`: Đảm bảo độ sâu màu (RGBA8888) chính xác cho texture và hiệu ứng đổ bóng của Warcraft III.
  - `hdpiEnabled = true`: Tận dụng tối đa màn hình Retina độ phân giải cao trên iPhone và iPad.

## 2. Điểm phụ thuộc Platform-Specific cần Stub / Bridge
1. **FFmpeg Video Cutscenes (`org.bytedeco:ffmpeg`):**
   - *Đặc điểm:* Chỉ hỗ trợ Desktop (Windows x64). Trên Android/iOS, các video cutscene sẽ gây lỗi nếu gọi trực tiếp thư viện JNI x64.
   - *Chiến lược:* Xây dựng lớp bridge/stub `IOSVideoPlayerStub` để bỏ qua hoặc sử dụng native `AVPlayer` trên iOS khi phát video.
2. **Audio Backend:**
   - Sử dụng libGDX OpenAL iOS backend (`OpenALAudio`), tương thích hoàn toàn với iOS AudioToolbox.
3. **GLSL Precision Qualifiers (`mediump`/`highp`):**
   - MetalANGLE yêu cầu shader tuân thủ chặt chẽ định nghĩa độ chính xác (`precision mediump float;`) trong các file GLSL của model viewer (MDL/MDX viewer trong `:core`). Cần rà soát khi test trên thiết bị thật.
