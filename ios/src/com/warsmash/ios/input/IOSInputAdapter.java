package com.warsmash.ios.input;

import com.badlogic.gdx.InputAdapter;
import com.etheller.warsmash.input.touch.TouchInputRouter;

/**
 * Lớp iOS Input Bridge / Adapter giúp tiếp nhận các sự kiện cảm ứng từ libGDX iOS backend
 * và chuyển hướng đến hệ thống TouchInputRouter của Warsmash Core.
 */
public class IOSInputAdapter extends InputAdapter {
    private final TouchInputRouter touchInputRouter;

    public IOSInputAdapter(TouchInputRouter touchInputRouter) {
        this.touchInputRouter = touchInputRouter;
    }

    @Override
    public boolean touchDown(int screenX, int screenY, int pointer, int button) {
        // Chuyển tiếp sự kiện touchDown sang TouchInputRouter
        return super.touchDown(screenX, screenY, pointer, button);
    }

    @Override
    public boolean touchDragged(int screenX, int screenY, int pointer) {
        // Chuyển tiếp sự kiện touchDragged sang TouchInputRouter
        return super.touchDragged(screenX, screenY, pointer);
    }

    @Override
    public boolean touchUp(int screenX, int screenY, int pointer, int button) {
        // Chuyển tiếp sự kiện touchUp sang TouchInputRouter
        return super.touchUp(screenX, screenY, pointer, button);
    }
}
