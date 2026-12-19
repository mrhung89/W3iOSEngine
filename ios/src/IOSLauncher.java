package com.warsmash.ios;

import org.robovm.apple.foundation.NSAutoreleasePool;
import org.robovm.apple.uikit.UIApplication;

import com.badlogic.gdx.backends.iosrobovm.IOSApplication;
import com.badlogic.gdx.backends.iosrobovm.IOSApplicationConfiguration;
import com.etheller.warsmash.WarsmashPreviewApplication;
import com.etheller.warsmash.units.DataTable;
import com.etheller.warsmash.util.StringBundle;

public class IOSLauncher extends IOSApplication.Delegate {
    @Override
    protected IOSApplication createApplication() {
        IOSApplicationConfiguration config = new IOSApplicationConfiguration();
        config.useAccelerometer = false;
        config.useCompass = false;
        // Khởi tạo với StringBundle.EMPTY để thỏa mãn constructor DataTable
        return new IOSApplication(new WarsmashPreviewApplication(new DataTable(StringBundle.EMPTY)), config);
    }

    public static void main(String[] argv) {
        NSAutoreleasePool pool = new NSAutoreleasePool();
        UIApplication.main(argv, null, IOSLauncher.class);
        pool.close();
    }
}

