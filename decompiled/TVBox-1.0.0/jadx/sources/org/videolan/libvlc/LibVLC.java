package org.videolan.libvlc;

import android.content.Context;
import android.util.Log;
import java.util.ArrayList;
import java.util.List;
import org.videolan.libvlc.interfaces.AbstractVLCEvent;
import org.videolan.libvlc.interfaces.ILibVLC;
import org.videolan.libvlc.util.HWDecoderUtil;

/* JADX INFO: loaded from: classes.dex */
public class LibVLC extends VLCObject<ILibVLC.Event> implements ILibVLC {
    private static final String TAG = "VLC/LibVLC";
    private static boolean sLoaded = false;
    final Context mAppContext;

    public static native String changeset();

    public static native String compiler();

    public static native int majorVersion();

    private native boolean nativeBuildFontCache();

    private native void nativeNew(String[] strArr, String str);

    private native void nativeRelease();

    private native void nativeSetUserAgent(String str, String str2);

    public static native String version();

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
        protected Event(int type) {
            super(type);
        }
    }

    public LibVLC(Context context, List<String> options) {
        this.mAppContext = context.getApplicationContext();
        loadLibraries();
        options = options == null ? new ArrayList() : options;
        boolean setAout = true;
        boolean setChroma = true;
        for (String option : options) {
            setAout = option.startsWith("--aout=") ? false : setAout;
            setChroma = option.startsWith("--android-display-chroma") ? false : setChroma;
            if (!setAout && !setChroma) {
                break;
            }
        }
        if (setAout || setChroma) {
            if (setAout) {
                HWDecoderUtil.AudioOutput hwAout = HWDecoderUtil.getAudioOutputFromDevice();
                if (hwAout == HWDecoderUtil.AudioOutput.OPENSLES) {
                    options.add("--aout=opensles");
                } else {
                    options.add("--aout=android_audiotrack");
                }
            }
            if (setChroma) {
                options.add("--android-display-chroma");
                options.add("RV16");
            }
        }
        nativeNew((String[]) options.toArray(new String[options.size()]), context.getDir("vlc", 0).getAbsolutePath());
    }

    public LibVLC(Context context) {
        this(context, null);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.videolan.libvlc.VLCObject
    public ILibVLC.Event onEventNative(int eventType, long arg1, long arg2, float argf1, String args1) {
        return null;
    }

    @Override // org.videolan.libvlc.interfaces.ILibVLC
    public Context getAppContext() {
        return this.mAppContext;
    }

    @Override // org.videolan.libvlc.VLCObject
    protected void onReleaseNative() {
        nativeRelease();
    }

    public void setUserAgent(String name, String http) {
        nativeSetUserAgent(name, http);
    }

    public boolean buildFontCache() {
        return nativeBuildFontCache();
    }

    public static synchronized void loadLibraries() {
        if (sLoaded) {
            return;
        }
        sLoaded = true;
        try {
            System.loadLibrary("c++_shared");
        } catch (SecurityException e) {
            Log.e(TAG, "Encountered a security issue when loading c++_shared library");
        } catch (UnsatisfiedLinkError e2) {
            Log.e(TAG, "Can't load c++_shared library");
        }
        try {
            try {
                System.loadLibrary("vlc");
                System.loadLibrary("vlcjni");
            } catch (UnsatisfiedLinkError ule) {
                Log.e(TAG, "Can't load vlcjni library: " + ule);
                System.exit(1);
            }
        } catch (SecurityException se) {
            Log.e(TAG, "Encountered a security issue when loading vlcjni library: " + se);
            System.exit(1);
        }
    }
}
