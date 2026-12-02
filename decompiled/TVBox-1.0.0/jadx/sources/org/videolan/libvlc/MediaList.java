package org.videolan.libvlc;

import android.os.Handler;
import android.util.SparseArray;
import org.videolan.libvlc.interfaces.AbstractVLCEvent;
import org.videolan.libvlc.interfaces.ILibVLC;
import org.videolan.libvlc.interfaces.IMedia;
import org.videolan.libvlc.interfaces.IMediaList;

/* JADX INFO: loaded from: classes.dex */
public class MediaList extends VLCObject<IMediaList.Event> implements IMediaList {
    private static final String TAG = "LibVLC/MediaList";
    private int mCount;
    private boolean mLocked;
    private final SparseArray<IMedia> mMediaArray;

    private native int nativeGetCount();

    private native void nativeLock();

    private native void nativeNewFromLibVlc(ILibVLC iLibVLC);

    private native void nativeNewFromMedia(IMedia iMedia);

    private native void nativeNewFromMediaDiscoverer(MediaDiscoverer mediaDiscoverer);

    private native void nativeRelease();

    private native void nativeUnlock();

    @Override // org.videolan.libvlc.VLCObject
    public /* bridge */ /* synthetic */ long getInstance() {
        return super.getInstance();
    }

    @Override // org.videolan.libvlc.VLCObject, org.videolan.libvlc.interfaces.IVLCObject
    public /* bridge */ /* synthetic */ ILibVLC getLibVLC() {
        return super.getLibVLC();
    }

    @Override // org.videolan.libvlc.VLCObject, org.videolan.libvlc.interfaces.IVLCObject
    public /* bridge */ /* synthetic */ boolean isReleased() {
        return super.isReleased();
    }

    private void init() {
        lock();
        this.mCount = nativeGetCount();
        for (int i = 0; i < this.mCount; i++) {
            this.mMediaArray.put(i, new Media(this, i));
        }
        unlock();
    }

    public MediaList(ILibVLC ILibVLC) {
        super(ILibVLC);
        this.mCount = 0;
        this.mMediaArray = new SparseArray<>();
        this.mLocked = false;
        nativeNewFromLibVlc(ILibVLC);
        init();
    }

    protected MediaList(MediaDiscoverer md) {
        super(md);
        this.mCount = 0;
        this.mMediaArray = new SparseArray<>();
        this.mLocked = false;
        nativeNewFromMediaDiscoverer(md);
        init();
    }

    protected MediaList(IMedia m) {
        super(m);
        this.mCount = 0;
        this.mMediaArray = new SparseArray<>();
        this.mLocked = false;
        nativeNewFromMedia(m);
        init();
    }

    private synchronized IMedia insertMediaFromEvent(int index) {
        IMedia media;
        for (int i = this.mCount - 1; i >= index; i--) {
            this.mMediaArray.put(i + 1, this.mMediaArray.valueAt(i));
        }
        int i2 = this.mCount;
        this.mCount = i2 + 1;
        media = new Media(this, index);
        this.mMediaArray.put(index, media);
        return media;
    }

    private synchronized IMedia removeMediaFromEvent(int index) {
        IMedia media;
        this.mCount--;
        media = this.mMediaArray.get(index);
        if (media != null) {
            media.release();
        }
        for (int i = index; i < this.mCount; i++) {
            this.mMediaArray.put(i, this.mMediaArray.valueAt(i + 1));
        }
        return media;
    }

    @Override // org.videolan.libvlc.interfaces.IMediaList
    public void setEventListener(IMediaList.EventListener listener, Handler handler) {
        super.setEventListener((AbstractVLCEvent.Listener) listener, handler);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.videolan.libvlc.VLCObject
    public synchronized IMediaList.Event onEventNative(int eventType, long arg1, long arg2, float argf1, String args1) {
        IMediaList.Event event;
        if (this.mLocked) {
            throw new IllegalStateException("already locked from event callback");
        }
        this.mLocked = true;
        event = null;
        switch (eventType) {
            case 512:
                int index = (int) arg1;
                if (index != -1) {
                    IMedia media = insertMediaFromEvent(index);
                    event = new IMediaList.Event(eventType, media, true, index);
                }
                break;
            case IMediaList.Event.ItemDeleted /* 514 */:
                int index2 = (int) arg1;
                if (index2 != -1) {
                    IMedia media2 = removeMediaFromEvent(index2);
                    event = new IMediaList.Event(eventType, media2, false, index2);
                }
                break;
            case IMediaList.Event.EndReached /* 516 */:
                event = new IMediaList.Event(eventType, null, false, -1);
                break;
        }
        this.mLocked = false;
        return event;
    }

    @Override // org.videolan.libvlc.interfaces.IMediaList
    public synchronized int getCount() {
        return this.mCount;
    }

    @Override // org.videolan.libvlc.interfaces.IMediaList
    public synchronized IMedia getMediaAt(int index) {
        IMedia media;
        if (index >= 0) {
            if (index < getCount()) {
                media = this.mMediaArray.get(index);
                media.retain();
            }
        }
        throw new IndexOutOfBoundsException();
        return media;
    }

    @Override // org.videolan.libvlc.VLCObject
    public void onReleaseNative() {
        for (int i = 0; i < this.mMediaArray.size(); i++) {
            IMedia media = this.mMediaArray.get(i);
            if (media != null) {
                media.release();
            }
        }
        nativeRelease();
    }

    private synchronized void lock() {
        if (this.mLocked) {
            throw new IllegalStateException("already locked");
        }
        this.mLocked = true;
        nativeLock();
    }

    private synchronized void unlock() {
        if (!this.mLocked) {
            throw new IllegalStateException("not locked");
        }
        this.mLocked = false;
        nativeUnlock();
    }

    @Override // org.videolan.libvlc.interfaces.IMediaList
    public synchronized boolean isLocked() {
        return this.mLocked;
    }
}
