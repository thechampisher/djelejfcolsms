package org.videolan.libvlc.interfaces;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public interface ILibVLC extends IVLCObject<Event> {
    Context getAppContext();

    public static class Event extends AbstractVLCEvent {
        protected Event(int type) {
            super(type);
        }
    }
}
