package com.warsmash.ios;

import org.robovm.apple.foundation.NSAutoreleasePool;
import org.robovm.apple.uikit.UIApplication;

import com.badlogic.gdx.backends.iosrobovm.IOSApplication;
import com.badlogic.gdx.backends.iosrobovm.IOSApplicationConfiguration;
import com.etheller.warsmash.WarsmashPreviewApplication; // Dùng preview app làm ví dụ tạm thời
import com.etheller.warsmash.units.DataTable;

public class IOSLauncher extends IOSApplication.Delegate {
    @Override
    protected IOSApplication createApplication() {
        IOSApplicationConfiguration config = new IOSApplicationConfiguration();
        config.useAccelerometer = false;
        config.useCompass = false;
        // Các thuộc tính đã loại bỏ vì không tồn tại trong IOSApplicationConfiguration
        return new IOSApplication(new WarsmashPreviewApplication(new DataTable()), config);
    }

    public static void main(String[] argv) {
        NSAutoreleasePool pool = new NSAutoreleasePool();
        UIApplication.main(argv, null, IOSLauncher.class);
        pool.close();
    }
}

