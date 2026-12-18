package com.warsmash.ios.audio;

import org.robovm.apple.avfoundation.AVAudioSession;
import org.robovm.apple.avfoundation.AVAudioSessionCategory;
import org.robovm.apple.foundation.NSErrorException;

/**
 * Cấu hình Audio Session trên iOS để quản lý ngắt âm thanh khi có cuộc gọi hoặc chuyển ứng dụng.
 */
public class IOSAudioSessionManager {
    public static void configureAudioSession() {
        try {
            AVAudioSession session = AVAudioSession.getSharedInstance();
            session.setCategory(AVAudioSessionCategory.Ambient);
            session.setActive(true);
        } catch (NSErrorException e) {
            e.printStackTrace();
        }
    }
}
