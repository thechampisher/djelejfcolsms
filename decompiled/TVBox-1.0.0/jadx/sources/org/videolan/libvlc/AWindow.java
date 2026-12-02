package org.videolan.libvlc;

import android.graphics.SurfaceTexture;
import android.os.Handler;
import android.os.Looper;
import android.view.Surface;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.TextureView;
import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import org.videolan.libvlc.interfaces.IVLCVout;

/* JADX INFO: loaded from: classes.dex */
public class AWindow implements IVLCVout {
    private static final int AWINDOW_REGISTER_ERROR = 0;
    private static final int AWINDOW_REGISTER_FLAGS_HAS_VIDEO_LAYOUT_LISTENER = 2;
    private static final int AWINDOW_REGISTER_FLAGS_SUCCESS = 1;
    private static final int ID_MAX = 2;
    private static final int ID_SUBTITLES = 1;
    private static final int ID_VIDEO = 0;
    private static final int SURFACE_STATE_ATTACHED = 1;
    private static final int SURFACE_STATE_INIT = 0;
    private static final int SURFACE_STATE_READY = 2;
    private static final String TAG = "AWindow";
    private final NativeLock mNativeLock;
    private final SurfaceCallback mSurfaceCallback;
    private SurfaceTextureThread mSurfaceTextureThread;
    private final Surface[] mSurfaces;
    private final AtomicInteger mSurfacesState = new AtomicInteger(0);
    private IVLCVout.OnNewVideoLayoutListener mOnNewVideoLayoutListener = null;
    private ArrayList<IVLCVout.Callback> mIVLCVoutCallbacks = new ArrayList<>();
    private final Handler mHandler = new Handler(Looper.getMainLooper());
    private long mCallbackNativeHandle = 0;
    private int mMouseAction = -1;
    private int mMouseButton = -1;
    private int mMouseX = -1;
    private int mMouseY = -1;
    private int mWindowWidth = -1;
    private int mWindowHeight = -1;
    private final SurfaceHelper[] mSurfaceHelpers = new SurfaceHelper[2];

    public interface SurfaceCallback {
        void onSurfacesCreated(AWindow aWindow);

        void onSurfacesDestroyed(AWindow aWindow);
    }

    private static native void nativeOnMouseEvent(long j, int i, int i2, int i3, int i4);

    private static native void nativeOnWindowSize(long j, int i, int i2);

    private class SurfaceHelper {
        private final int mId;
        private Surface mSurface;
        private final SurfaceHolder mSurfaceHolder;
        private final SurfaceHolder.Callback mSurfaceHolderCallback;
        private final TextureView.SurfaceTextureListener mSurfaceTextureListener;
        private final SurfaceView mSurfaceView;
        private final TextureView mTextureView;

        private SurfaceHelper(int id, SurfaceView surfaceView) {
            this.mSurfaceHolderCallback = new SurfaceHolder.Callback() { // from class: org.videolan.libvlc.AWindow.SurfaceHelper.1
                @Override // android.view.SurfaceHolder.Callback
                public void surfaceCreated(SurfaceHolder holder) {
                    if (holder != SurfaceHelper.this.mSurfaceHolder) {
                        throw new IllegalStateException("holders are different");
                    }
                    SurfaceHelper.this.setSurface(holder.getSurface());
                }

                @Override // android.view.SurfaceHolder.Callback
                public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {
                }

                @Override // android.view.SurfaceHolder.Callback
                public void surfaceDestroyed(SurfaceHolder holder) {
                    AWindow.this.onSurfaceDestroyed();
                }
            };
            this.mSurfaceTextureListener = createSurfaceTextureListener();
            this.mId = id;
            this.mTextureView = null;
            this.mSurfaceView = surfaceView;
            this.mSurfaceHolder = this.mSurfaceView.getHolder();
        }

        private SurfaceHelper(int id, TextureView textureView) {
            this.mSurfaceHolderCallback = new SurfaceHolder.Callback() { // from class: org.videolan.libvlc.AWindow.SurfaceHelper.1
                @Override // android.view.SurfaceHolder.Callback
                public void surfaceCreated(SurfaceHolder holder) {
                    if (holder != SurfaceHelper.this.mSurfaceHolder) {
                        throw new IllegalStateException("holders are different");
                    }
                    SurfaceHelper.this.setSurface(holder.getSurface());
                }

                @Override // android.view.SurfaceHolder.Callback
                public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {
                }

                @Override // android.view.SurfaceHolder.Callback
                public void surfaceDestroyed(SurfaceHolder holder) {
                    AWindow.this.onSurfaceDestroyed();
                }
            };
            this.mSurfaceTextureListener = createSurfaceTextureListener();
            this.mId = id;
            this.mSurfaceView = null;
            this.mSurfaceHolder = null;
            this.mTextureView = textureView;
        }

        private SurfaceHelper(int id, Surface surface, SurfaceHolder surfaceHolder) {
            this.mSurfaceHolderCallback = new SurfaceHolder.Callback() { // from class: org.videolan.libvlc.AWindow.SurfaceHelper.1
                @Override // android.view.SurfaceHolder.Callback
                public void surfaceCreated(SurfaceHolder holder) {
                    if (holder != SurfaceHelper.this.mSurfaceHolder) {
                        throw new IllegalStateException("holders are different");
                    }
                    SurfaceHelper.this.setSurface(holder.getSurface());
                }

                @Override // android.view.SurfaceHolder.Callback
                public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {
                }

                @Override // android.view.SurfaceHolder.Callback
                public void surfaceDestroyed(SurfaceHolder holder) {
                    AWindow.this.onSurfaceDestroyed();
                }
            };
            this.mSurfaceTextureListener = createSurfaceTextureListener();
            this.mId = id;
            this.mSurfaceView = null;
            this.mTextureView = null;
            this.mSurfaceHolder = surfaceHolder;
            this.mSurface = surface;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setSurface(Surface surface) {
            if (surface.isValid() && AWindow.this.getNativeSurface(this.mId) == null) {
                this.mSurface = surface;
                AWindow.this.setNativeSurface(this.mId, this.mSurface);
                AWindow.this.onSurfaceCreated();
            }
        }

        private void attachSurfaceView() {
            this.mSurfaceHolder.addCallback(this.mSurfaceHolderCallback);
            setSurface(this.mSurfaceHolder.getSurface());
        }

        private void attachTextureView() {
            this.mTextureView.setSurfaceTextureListener(this.mSurfaceTextureListener);
            SurfaceTexture surfaceTexture = this.mTextureView.getSurfaceTexture();
            if (surfaceTexture != null) {
                this.mSurfaceTextureListener.onSurfaceTextureAvailable(surfaceTexture, this.mTextureView.getWidth(), this.mTextureView.getHeight());
            }
        }

        private void attachSurface() {
            if (this.mSurfaceHolder != null) {
                this.mSurfaceHolder.addCallback(this.mSurfaceHolderCallback);
            }
            setSurface(this.mSurface);
        }

        public void attach() {
            if (this.mSurfaceView != null) {
                attachSurfaceView();
            } else if (this.mTextureView != null) {
                attachTextureView();
            } else {
                if (this.mSurface != null) {
                    attachSurface();
                    return;
                }
                throw new IllegalStateException();
            }
        }

        private void releaseTextureView() {
            if (this.mTextureView != null) {
                this.mTextureView.setSurfaceTextureListener(null);
            }
        }

        public void release() {
            this.mSurface = null;
            AWindow.this.setNativeSurface(this.mId, null);
            if (this.mSurfaceHolder != null) {
                this.mSurfaceHolder.removeCallback(this.mSurfaceHolderCallback);
            }
            releaseTextureView();
        }

        public boolean isReady() {
            return this.mSurfaceView == null || this.mSurface != null;
        }

        public Surface getSurface() {
            return this.mSurface;
        }

        SurfaceHolder getSurfaceHolder() {
            return this.mSurfaceHolder;
        }

        private TextureView.SurfaceTextureListener createSurfaceTextureListener() {
            return new TextureView.SurfaceTextureListener() { // from class: org.videolan.libvlc.AWindow.SurfaceHelper.2
                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int width, int height) {
                    SurfaceHelper.this.setSurface(new Surface(surfaceTexture));
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureSizeChanged(SurfaceTexture surface, int width, int height) {
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public boolean onSurfaceTextureDestroyed(SurfaceTexture surface) {
                    AWindow.this.onSurfaceDestroyed();
                    return true;
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureUpdated(SurfaceTexture surface) {
                }
            };
        }
    }

    public AWindow(SurfaceCallback surfaceCallback) {
        this.mSurfaceTextureThread = new SurfaceTextureThread();
        this.mNativeLock = new NativeLock();
        this.mSurfaceCallback = surfaceCallback;
        this.mSurfaceHelpers[0] = null;
        this.mSurfaceHelpers[1] = null;
        this.mSurfaces = new Surface[2];
        this.mSurfaces[0] = null;
        this.mSurfaces[1] = null;
    }

    private void ensureInitState() throws IllegalStateException {
        if (this.mSurfacesState.get() != 0) {
            throw new IllegalStateException("Can't set view when already attached. Current state: " + this.mSurfacesState.get() + ", mSurfaces[ID_VIDEO]: " + this.mSurfaceHelpers[0] + " / " + this.mSurfaces[0] + ", mSurfaces[ID_SUBTITLES]: " + this.mSurfaceHelpers[1] + " / " + this.mSurfaces[1]);
        }
    }

    private void setView(int id, SurfaceView view) {
        ensureInitState();
        if (view == null) {
            throw new NullPointerException("view is null");
        }
        SurfaceHelper surfaceHelper = this.mSurfaceHelpers[id];
        if (surfaceHelper != null) {
            surfaceHelper.release();
        }
        this.mSurfaceHelpers[id] = new SurfaceHelper(id, view);
    }

    private void setView(int id, TextureView view) {
        ensureInitState();
        if (view == null) {
            throw new NullPointerException("view is null");
        }
        SurfaceHelper surfaceHelper = this.mSurfaceHelpers[id];
        if (surfaceHelper != null) {
            surfaceHelper.release();
        }
        this.mSurfaceHelpers[id] = new SurfaceHelper(id, view);
    }

    private void setSurface(int id, Surface surface, SurfaceHolder surfaceHolder) {
        ensureInitState();
        if (!surface.isValid() && surfaceHolder == null) {
            throw new IllegalStateException("surface is not attached and holder is null");
        }
        SurfaceHelper surfaceHelper = this.mSurfaceHelpers[id];
        if (surfaceHelper != null) {
            surfaceHelper.release();
        }
        this.mSurfaceHelpers[id] = new SurfaceHelper(id, surface, surfaceHolder);
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void setVideoView(SurfaceView videoSurfaceView) {
        setView(0, videoSurfaceView);
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void setVideoView(TextureView videoTextureView) {
        setView(0, videoTextureView);
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void setVideoSurface(Surface videoSurface, SurfaceHolder surfaceHolder) {
        setSurface(0, videoSurface, surfaceHolder);
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void setVideoSurface(SurfaceTexture videoSurfaceTexture) {
        setSurface(0, new Surface(videoSurfaceTexture), null);
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void setSubtitlesView(SurfaceView subtitlesSurfaceView) {
        setView(1, subtitlesSurfaceView);
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void setSubtitlesView(TextureView subtitlesTextureView) {
        setView(1, subtitlesTextureView);
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void setSubtitlesSurface(Surface subtitlesSurface, SurfaceHolder surfaceHolder) {
        setSurface(1, subtitlesSurface, surfaceHolder);
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void setSubtitlesSurface(SurfaceTexture subtitlesSurfaceTexture) {
        setSurface(1, new Surface(subtitlesSurfaceTexture), null);
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void attachViews(IVLCVout.OnNewVideoLayoutListener onNewVideoLayoutListener) {
        if (this.mSurfacesState.get() != 0 || this.mSurfaceHelpers[0] == null) {
            throw new IllegalStateException("already attached or video view not configured");
        }
        this.mSurfacesState.set(1);
        synchronized (this.mNativeLock) {
            this.mOnNewVideoLayoutListener = onNewVideoLayoutListener;
            this.mNativeLock.buffersGeometryConfigured = false;
            this.mNativeLock.buffersGeometryAbort = false;
        }
        for (int id = 0; id < 2; id++) {
            SurfaceHelper surfaceHelper = this.mSurfaceHelpers[id];
            if (surfaceHelper != null) {
                surfaceHelper.attach();
            }
        }
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void attachViews() {
        attachViews(null);
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void detachViews() {
        if (this.mSurfacesState.get() == 0) {
            return;
        }
        this.mSurfacesState.set(0);
        this.mHandler.removeCallbacksAndMessages(null);
        synchronized (this.mNativeLock) {
            this.mOnNewVideoLayoutListener = null;
            this.mNativeLock.buffersGeometryAbort = true;
            this.mNativeLock.notifyAll();
        }
        for (int id = 0; id < 2; id++) {
            SurfaceHelper surfaceHelper = this.mSurfaceHelpers[id];
            if (surfaceHelper != null) {
                surfaceHelper.release();
            }
            this.mSurfaceHelpers[id] = null;
        }
        for (IVLCVout.Callback cb : this.mIVLCVoutCallbacks) {
            cb.onSurfacesDestroyed(this);
        }
        if (this.mSurfaceCallback != null) {
            this.mSurfaceCallback.onSurfacesDestroyed(this);
        }
        this.mSurfaceTextureThread.release();
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public boolean areViewsAttached() {
        return this.mSurfacesState.get() != 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onSurfaceCreated() {
        if (this.mSurfacesState.get() != 1) {
            throw new IllegalArgumentException("invalid state");
        }
        SurfaceHelper videoHelper = this.mSurfaceHelpers[0];
        SurfaceHelper subtitlesHelper = this.mSurfaceHelpers[1];
        if (videoHelper == null) {
            throw new NullPointerException("videoHelper shouldn't be null here");
        }
        if (videoHelper.isReady()) {
            if (subtitlesHelper == null || subtitlesHelper.isReady()) {
                this.mSurfacesState.set(2);
                for (IVLCVout.Callback cb : this.mIVLCVoutCallbacks) {
                    cb.onSurfacesCreated(this);
                }
                if (this.mSurfaceCallback != null) {
                    this.mSurfaceCallback.onSurfacesCreated(this);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onSurfaceDestroyed() {
        detachViews();
    }

    boolean areSurfacesWaiting() {
        return this.mSurfacesState.get() == 1;
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x0027 A[Catch: all -> 0x003f, TRY_ENTER, TRY_LEAVE, TryCatch #2 {all -> 0x003f, blocks: (B:4:0x0003, B:6:0x000b, B:18:0x0027), top: B:33:0x0003 }] */
    @Override // org.videolan.libvlc.interfaces.IVLCVout
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void sendMouseEvent(int r9, int r10, int r11, int r12) throws java.lang.Throwable {
        /*
            r8 = this;
            org.videolan.libvlc.AWindow$NativeLock r1 = r8.mNativeLock
            monitor-enter(r1)
            long r2 = r8.mCallbackNativeHandle     // Catch: java.lang.Throwable -> L3f
            r4 = 0
            int r0 = (r2 > r4 ? 1 : (r2 == r4 ? 0 : -1))
            if (r0 == 0) goto L31
            int r0 = r8.mMouseAction     // Catch: java.lang.Throwable -> L3f
            if (r0 != r9) goto L27
            int r0 = r8.mMouseButton     // Catch: java.lang.Throwable -> L21
            if (r0 != r10) goto L27
            int r0 = r8.mMouseX     // Catch: java.lang.Throwable -> L21
            if (r0 != r11) goto L27
            int r0 = r8.mMouseY     // Catch: java.lang.Throwable -> L21
            if (r0 == r12) goto L1c
            goto L27
        L1c:
            r4 = r9
            r5 = r10
            r6 = r11
            r7 = r12
            goto L35
        L21:
            r0 = move-exception
            r4 = r9
            r5 = r10
            r6 = r11
            r7 = r12
            goto L44
        L27:
            long r2 = r8.mCallbackNativeHandle     // Catch: java.lang.Throwable -> L3f
            r4 = r9
            r5 = r10
            r6 = r11
            r7 = r12
            nativeOnMouseEvent(r2, r4, r5, r6, r7)     // Catch: java.lang.Throwable -> L46
            goto L35
        L31:
            r4 = r9
            r5 = r10
            r6 = r11
            r7 = r12
        L35:
            r8.mMouseAction = r4     // Catch: java.lang.Throwable -> L46
            r8.mMouseButton = r5     // Catch: java.lang.Throwable -> L46
            r8.mMouseX = r6     // Catch: java.lang.Throwable -> L46
            r8.mMouseY = r7     // Catch: java.lang.Throwable -> L46
            monitor-exit(r1)     // Catch: java.lang.Throwable -> L46
            return
        L3f:
            r0 = move-exception
            r4 = r9
            r5 = r10
            r6 = r11
            r7 = r12
        L44:
            monitor-exit(r1)     // Catch: java.lang.Throwable -> L46
            throw r0
        L46:
            r0 = move-exception
            goto L44
        */
        throw new UnsupportedOperationException("Method not decompiled: org.videolan.libvlc.AWindow.sendMouseEvent(int, int, int, int):void");
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void setWindowSize(int width, int height) {
        synchronized (this.mNativeLock) {
            if (this.mCallbackNativeHandle != 0 && (this.mWindowWidth != width || this.mWindowHeight != height)) {
                nativeOnWindowSize(this.mCallbackNativeHandle, width, height);
            }
            this.mWindowWidth = width;
            this.mWindowHeight = height;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setNativeSurface(int id, Surface surface) {
        synchronized (this.mNativeLock) {
            this.mSurfaces[id] = surface;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Surface getNativeSurface(int id) {
        Surface surface;
        synchronized (this.mNativeLock) {
            surface = this.mSurfaces[id];
        }
        return surface;
    }

    private static class NativeLock {
        private boolean buffersGeometryAbort;
        private boolean buffersGeometryConfigured;

        private NativeLock() {
            this.buffersGeometryConfigured = false;
            this.buffersGeometryAbort = false;
        }
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void addCallback(IVLCVout.Callback callback) {
        if (!this.mIVLCVoutCallbacks.contains(callback)) {
            this.mIVLCVoutCallbacks.add(callback);
        }
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout
    public void removeCallback(IVLCVout.Callback callback) {
        this.mIVLCVoutCallbacks.remove(callback);
    }

    private Surface getVideoSurface() {
        return getNativeSurface(0);
    }

    private Surface getSubtitlesSurface() {
        return getNativeSurface(1);
    }

    private int registerNative(long nativeHandle) {
        if (nativeHandle == 0) {
            throw new IllegalArgumentException("nativeHandle is null");
        }
        synchronized (this.mNativeLock) {
            if (this.mCallbackNativeHandle != 0) {
                return 0;
            }
            this.mCallbackNativeHandle = nativeHandle;
            if (this.mMouseAction != -1) {
                nativeOnMouseEvent(this.mCallbackNativeHandle, this.mMouseAction, this.mMouseButton, this.mMouseX, this.mMouseY);
            }
            if (this.mWindowWidth != -1 && this.mWindowHeight != -1) {
                nativeOnWindowSize(this.mCallbackNativeHandle, this.mWindowWidth, this.mWindowHeight);
            }
            int flags = 1;
            if (this.mOnNewVideoLayoutListener != null) {
                flags = 1 | 2;
            }
            return flags;
        }
    }

    private void unregisterNative() {
        synchronized (this.mNativeLock) {
            if (this.mCallbackNativeHandle == 0) {
                throw new IllegalArgumentException("unregister called when not registered");
            }
            this.mCallbackNativeHandle = 0L;
        }
    }

    private boolean setBuffersGeometry(Surface surface, int width, int height, int format) {
        return false;
    }

    private void setVideoLayout(final int width, final int height, final int visibleWidth, final int visibleHeight, final int sarNum, final int sarDen) {
        this.mHandler.post(new Runnable() { // from class: org.videolan.libvlc.AWindow.1
            @Override // java.lang.Runnable
            public void run() {
                if (AWindow.this.mOnNewVideoLayoutListener != null) {
                    AWindow.this.mOnNewVideoLayoutListener.onNewVideoLayout(AWindow.this, width, height, visibleWidth, visibleHeight, sarNum, sarDen);
                }
            }
        });
    }

    private static class SurfaceTextureThread implements Runnable, SurfaceTexture.OnFrameAvailableListener {
        private boolean mDoRelease;
        private boolean mFrameAvailable;
        private boolean mIsAttached;
        private Looper mLooper;
        private Surface mSurface;
        private SurfaceTexture mSurfaceTexture;
        private Thread mThread;

        private SurfaceTextureThread() {
            this.mSurfaceTexture = null;
            this.mSurface = null;
            this.mFrameAvailable = false;
            this.mLooper = null;
            this.mThread = null;
            this.mIsAttached = false;
            this.mDoRelease = false;
        }

        private synchronized boolean createSurface() {
            if (this.mSurfaceTexture == null) {
                this.mThread = new Thread(this);
                this.mThread.start();
                while (this.mSurfaceTexture == null) {
                    try {
                        wait();
                    } catch (InterruptedException e) {
                        return false;
                    }
                }
                this.mSurface = new Surface(this.mSurfaceTexture);
            }
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized boolean attachToGLContext(int texName) {
            if (!createSurface()) {
                return false;
            }
            this.mSurfaceTexture.attachToGLContext(texName);
            this.mFrameAvailable = false;
            this.mIsAttached = true;
            return true;
        }

        @Override // android.graphics.SurfaceTexture.OnFrameAvailableListener
        public synchronized void onFrameAvailable(SurfaceTexture surfaceTexture) {
            if (surfaceTexture == this.mSurfaceTexture) {
                if (this.mFrameAvailable) {
                    throw new IllegalStateException("An available frame was not updated");
                }
                this.mFrameAvailable = true;
                notify();
            }
        }

        @Override // java.lang.Runnable
        public void run() {
            Looper.prepare();
            synchronized (this) {
                this.mLooper = Looper.myLooper();
                this.mSurfaceTexture = new SurfaceTexture(0);
                this.mSurfaceTexture.detachFromGLContext();
                this.mSurfaceTexture.setOnFrameAvailableListener(this);
                notify();
            }
            Looper.loop();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void detachFromGLContext() {
            if (this.mDoRelease) {
                this.mLooper.quit();
                this.mLooper = null;
                try {
                    this.mThread.join();
                } catch (InterruptedException e) {
                }
                this.mThread = null;
                this.mSurface.release();
                this.mSurface = null;
                this.mSurfaceTexture.release();
                this.mSurfaceTexture = null;
                this.mDoRelease = false;
            } else {
                this.mSurfaceTexture.detachFromGLContext();
            }
            this.mIsAttached = false;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean waitAndUpdateTexImage(float[] transformMatrix) {
            synchronized (this) {
                while (!this.mFrameAvailable) {
                    try {
                        wait(500L);
                    } catch (InterruptedException e) {
                    }
                    if (!this.mFrameAvailable) {
                        return false;
                    }
                }
                this.mFrameAvailable = false;
                this.mSurfaceTexture.updateTexImage();
                this.mSurfaceTexture.getTransformMatrix(transformMatrix);
                return true;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized Surface getSurface() {
            if (!createSurface()) {
                return null;
            }
            return this.mSurface;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void release() {
            if (this.mSurfaceTexture != null) {
                if (this.mIsAttached) {
                    this.mDoRelease = true;
                } else {
                    this.mSurface.release();
                    this.mSurface = null;
                    this.mSurfaceTexture.release();
                    this.mSurfaceTexture = null;
                }
            }
        }
    }

    boolean SurfaceTexture_attachToGLContext(int texName) {
        return this.mSurfaceTextureThread.attachToGLContext(texName);
    }

    private void SurfaceTexture_detachFromGLContext() {
        this.mSurfaceTextureThread.detachFromGLContext();
    }

    private boolean SurfaceTexture_waitAndUpdateTexImage(float[] transformMatrix) {
        return this.mSurfaceTextureThread.waitAndUpdateTexImage(transformMatrix);
    }

    private Surface SurfaceTexture_getSurface() {
        return this.mSurfaceTextureThread.getSurface();
    }
}
