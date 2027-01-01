package org.neoengine.player;

import android.app.Activity;
import android.content.res.AssetManager;
import android.opengl.GLSurfaceView;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.Toast;

import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;

public final class NeoActivity extends Activity implements GLSurfaceView.Renderer {
    static {
        System.loadLibrary("c++_shared");
        System.loadLibrary("NeoEngine");
        System.loadLibrary("NeoPlayer");
    }

    private static native boolean start(AssetManager assets, String path, int width, int height);
    private static native void frame();
    private static native void touch(int type, int id, float x, float y);
    private static native void key(int code, boolean down);
    private static native void focus(boolean active);
    private static native void stop();

    private GLSurfaceView view;
    private boolean running;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        view = new GLSurfaceView(this);
        view.setEGLContextClientVersion(3);
        view.setEGLConfigChooser(8, 8, 8, 8, 24, 8);
        view.setPreserveEGLContextOnPause(true);
        view.setRenderer(this);
        view.setOnTouchListener(this::onTouch);
        setContentView(view);
    }

    @Override public void onWindowFocusChanged(boolean active) {
        super.onWindowFocusChanged(active);
        if (active) {
            getWindow().getDecorView().setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY | View.SYSTEM_UI_FLAG_FULLSCREEN |
                View.SYSTEM_UI_FLAG_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_LAYOUT_STABLE |
                View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
        }
    }

    @Override protected void onResume() {
        super.onResume();
        view.onResume();
        view.queueEvent(() -> focus(true));
    }

    @Override protected void onPause() {
        final boolean closing = isFinishing();
        view.queueEvent(() -> {
            focus(false);
            if (closing) {
                running = false;
                stop();
            }
        });
        view.onPause();
        super.onPause();
    }

    @Override public void onSurfaceCreated(GL10 gl, EGLConfig config) {
        // 보존한 컨텍스트마저 잃으면 이전 GPU 리소스를 사용할 수 없다.
        if (running) {
            running = false;
            stop();
        }
    }

    @Override public void onSurfaceChanged(GL10 gl, int width, int height) {
        if (width <= 0 || height <= 0) return;
        running = start(getAssets(), getFilesDir().getAbsolutePath(), width, height);
        if (!running) runOnUiThread(() -> {
            Toast.makeText(this, "NeoPlayer could not load the game. See logcat.", Toast.LENGTH_LONG).show();
            finish();
        });
    }

    @Override public void onDrawFrame(GL10 gl) {
        if (running) frame();
    }

    // 외장 키보드로도 엔진의 공통 키 상태를 조회할 수 있게 한다.
    private static int mapKey(int key) {
        if (key >= KeyEvent.KEYCODE_A && key <= KeyEvent.KEYCODE_Z) return 'A' + key - KeyEvent.KEYCODE_A;
        if (key >= KeyEvent.KEYCODE_0 && key <= KeyEvent.KEYCODE_9) return '0' + key - KeyEvent.KEYCODE_0;
        if (key >= KeyEvent.KEYCODE_F1 && key <= KeyEvent.KEYCODE_F12) return 112 + key - KeyEvent.KEYCODE_F1;
        switch (key) {
            case KeyEvent.KEYCODE_DEL: return 8;
            case KeyEvent.KEYCODE_TAB: return 9;
            case KeyEvent.KEYCODE_ENTER: return 13;
            case KeyEvent.KEYCODE_SHIFT_LEFT:
            case KeyEvent.KEYCODE_SHIFT_RIGHT: return 16;
            case KeyEvent.KEYCODE_CTRL_LEFT:
            case KeyEvent.KEYCODE_CTRL_RIGHT: return 17;
            case KeyEvent.KEYCODE_ESCAPE: return 27;
            case KeyEvent.KEYCODE_SPACE: return 32;
            case KeyEvent.KEYCODE_DPAD_LEFT: return 37;
            case KeyEvent.KEYCODE_DPAD_UP: return 38;
            case KeyEvent.KEYCODE_DPAD_RIGHT: return 39;
            case KeyEvent.KEYCODE_DPAD_DOWN: return 40;
            default: return 0;
        }
    }

    @Override public boolean dispatchKeyEvent(KeyEvent event) {
        int code = mapKey(event.getKeyCode());
        int action = event.getAction();
        if (code == 0 || (action != KeyEvent.ACTION_DOWN && action != KeyEvent.ACTION_UP))
            return super.dispatchKeyEvent(event);
        if (event.getRepeatCount() == 0 || action == KeyEvent.ACTION_UP)
            view.queueEvent(() -> key(code, action == KeyEvent.ACTION_DOWN));
        return true;
    }

    private boolean onTouch(View target, MotionEvent event) {
        int action = event.getActionMasked();
        boolean all = action == MotionEvent.ACTION_MOVE || action == MotionEvent.ACTION_CANCEL;
        for (int i = 0; i < event.getPointerCount(); ++i) {
            if (!all && i != event.getActionIndex()) continue;
            final int type;
            switch (action) {
                case MotionEvent.ACTION_DOWN:
                case MotionEvent.ACTION_POINTER_DOWN: type = 1; break;
                case MotionEvent.ACTION_MOVE: type = 2; break;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_POINTER_UP: type = 3; break;
                case MotionEvent.ACTION_CANCEL: type = 4; break;
                default: return false;
            }
            final int id = event.getPointerId(i);
            final float x = event.getX(i), y = event.getY(i);
            view.queueEvent(() -> touch(type, id, x, y));
        }
        return true;
    }
}
