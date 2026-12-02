package org.videolan.libvlc;

import org.videolan.libvlc.interfaces.AbstractVLCEvent;
import org.videolan.libvlc.interfaces.ILibVLC;

/* JADX INFO: loaded from: classes.dex */
public class MediaDiscoverer extends VLCObject<Event> {
    private static final String TAG = "LibVLC/MediaDiscoverer";
    private MediaList mMediaList;

    public interface EventListener extends AbstractVLCEvent.Listener<Event> {
    }

    private static native Description[] nativeList(ILibVLC iLibVLC, int i);

    private native void nativeNew(ILibVLC iLibVLC, String str);

    private native void nativeRelease();

    private native boolean nativeStart();

    private native void nativeStop();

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

    public static class Event extends AbstractVLCEvent {
        public static final int Ended = 1281;
        public static final int Started = 1280;

        protected Event(int type) {
            super(type);
        }
    }

    public static class Description {
        public final int category;
        public final String longName;
        public final String name;

        public static class Category {
            public static final int Devices = 0;
            public static final int Lan = 1;
            public static final int LocalDirs = 3;
            public static final int Podcasts = 2;
        }

        private Description(String name, String longName, int category) {
            this.name = name;
            this.longName = longName;
            this.category = category;
        }
    }

    private static Description createDescriptionFromNative(String name, String longName, int category) {
        return new Description(name, longName, category);
    }

    public MediaDiscoverer(ILibVLC ILibVLC, String name) {
        super(ILibVLC);
        this.mMediaList = null;
        nativeNew(ILibVLC, name);
    }

    public boolean start() {
        if (isReleased()) {
            throw new IllegalStateException("MediaDiscoverer is released");
        }
        return nativeStart();
    }

    public void stop() {
        if (isReleased()) {
            throw new IllegalStateException("MediaDiscoverer is released");
        }
        nativeStop();
    }

    public void setEventListener(EventListener listener) {
        super.setEventListener((AbstractVLCEvent.Listener) listener);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.videolan.libvlc.VLCObject
    public Event onEventNative(int eventType, long arg1, long arg2, float argf1, String args1) {
        switch (eventType) {
            case Event.Started /* 1280 */:
            case Event.Ended /* 1281 */:
                return new Event(eventType);
            default:
                return null;
        }
    }

    public MediaList getMediaList() {
        MediaList mediaList;
        synchronized (this) {
            if (this.mMediaList != null) {
                this.mMediaList.retain();
                return this.mMediaList;
            }
            MediaList mediaList2 = new MediaList(this);
            synchronized (this) {
                this.mMediaList = mediaList2;
                this.mMediaList.retain();
                mediaList = this.mMediaList;
            }
            return mediaList;
        }
    }

    @Override // org.videolan.libvlc.VLCObject
    protected void onReleaseNative() {
        if (this.mMediaList != null) {
            this.mMediaList.release();
        }
        nativeRelease();
    }

    public static Description[] list(ILibVLC ILibVLC, int category) {
        return nativeList(ILibVLC, category);
    }
}
