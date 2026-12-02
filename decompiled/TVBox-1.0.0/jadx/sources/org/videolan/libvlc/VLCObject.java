package org.videolan.libvlc;

import android.os.Handler;
import android.os.Looper;
import org.videolan.libvlc.interfaces.AbstractVLCEvent;
import org.videolan.libvlc.interfaces.ILibVLC;
import org.videolan.libvlc.interfaces.IVLCObject;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: loaded from: classes.dex */
public abstract class VLCObject<T extends AbstractVLCEvent> implements IVLCObject<T> {
    private AbstractVLCEvent.Listener<T> mEventListener;
    private Handler mHandler;
    final ILibVLC mILibVLC;
    private long mInstance;
    private int mNativeRefCount;

    private native void nativeDetachEvents();

    public native long getInstance();

    protected abstract T onEventNative(int i, long j, long j2, float f, String str);

    protected abstract void onReleaseNative();

    protected VLCObject(ILibVLC libvlc) {
        this.mEventListener = null;
        this.mHandler = null;
        this.mNativeRefCount = 1;
        this.mInstance = 0L;
        this.mILibVLC = libvlc;
    }

    protected VLCObject(IVLCObject parent) {
        this.mEventListener = null;
        this.mHandler = null;
        this.mNativeRefCount = 1;
        this.mInstance = 0L;
        this.mILibVLC = parent.getLibVLC();
    }

    protected VLCObject() {
        this.mEventListener = null;
        this.mHandler = null;
        this.mNativeRefCount = 1;
        this.mInstance = 0L;
        this.mILibVLC = null;
    }

    @Override // org.videolan.libvlc.interfaces.IVLCObject
    public synchronized boolean isReleased() {
        return this.mNativeRefCount == 0;
    }

    @Override // org.videolan.libvlc.interfaces.IVLCObject
    public final synchronized boolean retain() {
        if (this.mNativeRefCount <= 0) {
            return false;
        }
        this.mNativeRefCount++;
        return true;
    }

    @Override // org.videolan.libvlc.interfaces.IVLCObject
    public final void release() {
        int refCount = -1;
        synchronized (this) {
            if (this.mNativeRefCount == 0) {
                return;
            }
            if (this.mNativeRefCount > 0) {
                int i = this.mNativeRefCount - 1;
                this.mNativeRefCount = i;
                refCount = i;
            }
            if (refCount == 0) {
                setEventListener(null);
            }
            if (refCount == 0) {
                nativeDetachEvents();
                synchronized (this) {
                    onReleaseNative();
                }
            }
        }
    }

    protected synchronized void finalize() {
        if (!isReleased()) {
            throw new AssertionError("VLCObject (" + getClass().getName() + ") finalized but not natively released (" + this.mNativeRefCount + " refs)");
        }
    }

    @Override // org.videolan.libvlc.interfaces.IVLCObject
    public ILibVLC getLibVLC() {
        return this.mILibVLC;
    }

    protected synchronized void setEventListener(AbstractVLCEvent.Listener<T> listener) {
        setEventListener(listener, null);
    }

    protected synchronized void setEventListener(AbstractVLCEvent.Listener<T> listener, Handler handler) {
        if (this.mHandler != null) {
            this.mHandler.removeCallbacksAndMessages(null);
        }
        this.mEventListener = listener;
        if (this.mEventListener == null) {
            this.mHandler = null;
        } else if (this.mHandler == null) {
            this.mHandler = handler != null ? handler : new Handler(Looper.getMainLooper());
        }
    }

    private synchronized void dispatchEventFromNative(int eventType, long arg1, long arg2, float argf1, String args1) throws Throwable {
        try {
            try {
                if (isReleased()) {
                    return;
                }
                AbstractVLCEvent abstractVLCEventOnEventNative = onEventNative(eventType, arg1, arg2, argf1, args1);
                if (abstractVLCEventOnEventNative != null && this.mEventListener != null && this.mHandler != null) {
                    this.mHandler.post(new C1EventRunnable(this.mEventListener, abstractVLCEventOnEventNative));
                }
                return;
            } catch (Throwable th) {
                th = th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
        throw th;
    }

    /* JADX INFO: renamed from: org.videolan.libvlc.VLCObject$1EventRunnable, reason: invalid class name */
    class C1EventRunnable implements Runnable {
        private final T event;
        private final AbstractVLCEvent.Listener<T> listener;

        private C1EventRunnable(AbstractVLCEvent.Listener<T> listener, T event) {
            this.listener = listener;
            this.event = event;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.listener.onEvent(this.event);
            this.event.release();
        }
    }
}
