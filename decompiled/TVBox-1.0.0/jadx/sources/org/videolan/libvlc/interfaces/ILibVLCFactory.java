package org.videolan.libvlc.interfaces;

import android.content.Context;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface ILibVLCFactory extends IComponentFactory {
    public static final String factoryId = ILibVLCFactory.class.getName();

    ILibVLC getFromContext(Context context);

    ILibVLC getFromOptions(Context context, List<String> list);
}
