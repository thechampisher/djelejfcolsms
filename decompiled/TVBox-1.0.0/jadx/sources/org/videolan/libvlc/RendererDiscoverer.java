package org.videolan.libvlc;

import androidx.collection.LongSparseArray;
import java.util.ArrayList;
import java.util.List;
import org.videolan.libvlc.interfaces.AbstractVLCEvent;
import org.videolan.libvlc.interfaces.ILibVLC;

/* JADX INFO: loaded from: classes.dex */
public class RendererDiscoverer extends VLCObject<Event> {
    private static final String TAG = "LibVLC/RendererDiscoverer";
    private final LongSparseArray<RendererItem> index;
    final List<RendererItem> mRenderers;

    public interface EventListener extends AbstractVLCEvent.Listener<Event> {
    }

    private static native Description[] nativeList(ILibVLC iLibVLC);

    private native void nativeNew(ILibVLC iLibVLC, String str);

    private native RendererItem nativeNewItem(long j);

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
        public static final int ItemAdded = 1282;
        public static final int ItemDeleted = 1283;
        private final RendererItem item;

        protected Event(int type, long nativeHolder, RendererItem item) {
            super(type, nativeHolder);
            this.item = item;
            item.retain();
        }

        public RendererItem getItem() {
            return this.item;
        }

        @Override // org.videolan.libvlc.interfaces.AbstractVLCEvent
        public void release() {
            this.item.release();
            super.release();
        }
    }

    private static RendererItem createItemFromNative(String name, String type, String iconUrl, int flags, long ref) {
        return new RendererItem(name, type, iconUrl, flags, ref);
    }

    public RendererDiscoverer(ILibVLC ILibVLC, String name) {
        super(ILibVLC);
        this.mRenderers = new ArrayList();
        this.index = new LongSparseArray<>();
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
        setEventListener((EventListener) null);
        nativeStop();
        release();
    }

    public void setEventListener(EventListener listener) {
        super.setEventListener((AbstractVLCEvent.Listener) listener);
    }

    public static Description[] list(ILibVLC ILibVlc) {
        return nativeList(ILibVlc);
    }

    public static class Description {
        final String longName;
        public final String name;

        private Description(String name, String longName) {
            this.name = name;
            this.longName = longName;
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.videolan.libvlc.VLCObject
    public Event onEventNative(int eventType, long arg1, long arg2, float argf1, String args1) {
        switch (eventType) {
            case Event.ItemAdded /* 1282 */:
                return new Event(eventType, arg1, insertItemFromEvent(arg1));
            case Event.ItemDeleted /* 1283 */:
                return new Event(eventType, arg1, removeItemFromEvent(arg1));
            default:
                return null;
        }
    }

    private synchronized RendererItem insertItemFromEvent(long arg1) {
        RendererItem item;
        item = nativeNewItem(arg1);
        this.index.put(arg1, item);
        this.mRenderers.add(item);
        return item;
    }

    private synchronized RendererItem removeItemFromEvent(long arg1) {
        RendererItem item;
        item = this.index.get(arg1);
        if (item != null) {
            this.index.remove(arg1);
            this.mRenderers.remove(item);
            item.release();
        }
        return item;
    }

    @Override // org.videolan.libvlc.VLCObject
    protected void onReleaseNative() {
        for (RendererItem item : this.mRenderers) {
            item.release();
        }
        this.mRenderers.clear();
        nativeRelease();
    }

    private static Description createDescriptionFromNative(String name, String longName) {
        return new Description(name, longName);
    }
}
