package org.videolan.libvlc;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.AssetFileDescriptor;
import android.media.AudioDeviceCallback;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.util.SparseArray;
import androidx.core.view.InputDeviceCompat;
import java.io.File;
import java.io.IOException;
import org.videolan.libvlc.AWindow;
import org.videolan.libvlc.interfaces.AbstractVLCEvent;
import org.videolan.libvlc.interfaces.ILibVLC;
import org.videolan.libvlc.interfaces.IMedia;
import org.videolan.libvlc.interfaces.IVLCVout;
import org.videolan.libvlc.util.AndroidUtil;
import org.videolan.libvlc.util.DisplayManager;
import org.videolan.libvlc.util.VLCUtil;
import org.videolan.libvlc.util.VLCVideoLayout;

/* JADX INFO: loaded from: classes.dex */
public class MediaPlayer extends VLCObject<Event> {
    public static final int SURFACE_SCALES_COUNT = ScaleType.values().length;
    private AssetFileDescriptor mAfd;
    private final AudioDeviceCallback mAudioDeviceCallback;
    private boolean mAudioDigitalOutputEnabled;
    private String mAudioOutput;
    private String mAudioOutputDevice;
    private String mAudioPlugOutputDevice;
    private final BroadcastReceiver mAudioPlugReceiver;
    private boolean mAudioPlugRegistered;
    private boolean mAudioReset;
    private boolean mCanDoPassthrough;
    Handler mHandlerMainThread;
    private boolean mListenAudioPlug;
    private IMedia mMedia;
    private boolean mPlayRequested;
    private boolean mPlaying;
    private RendererItem mRenderer;
    private Boolean mUseOrientationFromBounds;
    private VideoHelper mVideoHelper;
    private int mVoutCount;
    private final AWindow mWindow;

    public interface EventListener extends AbstractVLCEvent.Listener<Event> {
    }

    public static class Navigate {
        public static final int Activate = 0;
        public static final int Down = 2;
        public static final int Left = 3;
        public static final int Right = 4;
        public static final int Up = 1;
    }

    public static class Position {
        public static final int Bottom = 6;
        public static final int BottomLeft = 7;
        public static final int BottomRight = 8;
        public static final int Center = 0;
        public static final int Disable = -1;
        public static final int Left = 1;
        public static final int Right = 2;
        public static final int Top = 3;
        public static final int TopLeft = 4;
        public static final int TopRight = 5;
    }

    private native boolean nativeAddSlave(int i, String str, boolean z);

    private native String nativeGetAspectRatio();

    private native long nativeGetAudioDelay();

    private native int nativeGetAudioTrack();

    private native TrackDescription[] nativeGetAudioTracks();

    private native int nativeGetAudioTracksCount();

    private native Chapter[] nativeGetChapters(int i);

    private native float nativeGetScale();

    private native long nativeGetSpuDelay();

    private native int nativeGetSpuTrack();

    private native TrackDescription[] nativeGetSpuTracks();

    private native int nativeGetSpuTracksCount();

    private native int nativeGetTeletext();

    private native Title[] nativeGetTitles();

    private native int nativeGetVideoTrack();

    private native TrackDescription[] nativeGetVideoTracks();

    private native int nativeGetVideoTracksCount();

    private native void nativeNewFromLibVlc(ILibVLC iLibVLC, AWindow aWindow);

    private native void nativeNewFromMedia(IMedia iMedia, AWindow aWindow);

    private native void nativePlay();

    private native boolean nativeRecord(String str);

    private native void nativeRelease();

    private native void nativeSetAspectRatio(String str);

    private native boolean nativeSetAudioDelay(long j);

    private native boolean nativeSetAudioOutput(String str);

    private native boolean nativeSetAudioOutputDevice(String str);

    private native boolean nativeSetAudioTrack(int i);

    private native boolean nativeSetEqualizer(Equalizer equalizer);

    private native void nativeSetMedia(IMedia iMedia);

    private native int nativeSetRenderer(RendererItem rendererItem);

    private native void nativeSetScale(float f);

    private native boolean nativeSetSpuDelay(long j);

    private native boolean nativeSetSpuTrack(int i);

    private native void nativeSetTeletext(int i);

    private native void nativeSetVideoTitleDisplay(int i, int i2);

    private native boolean nativeSetVideoTrack(int i);

    private native void nativeStop();

    private native boolean nativeUpdateViewpoint(float f, float f2, float f3, float f4, boolean z);

    public native int getChapter();

    public native long getLength();

    public native int getPlayerState();

    public native float getPosition();

    public native float getRate();

    public native long getTime();

    public native int getTitle();

    public native int getVolume();

    public native boolean isPlaying();

    public native boolean isSeekable();

    public native void nativeSetPosition(float f, boolean z);

    public native long nativeSetTime(long j, boolean z);

    public native void navigate(int i);

    public native int nextChapter();

    public native void pause();

    public native int previousChapter();

    public native void setChapter(int i);

    public native void setRate(float f);

    public native void setTitle(int i);

    public native int setVolume(int i);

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
        public static final int Buffering = 259;
        public static final int ESAdded = 276;
        public static final int ESDeleted = 277;
        public static final int ESSelected = 278;
        public static final int EncounteredError = 266;
        public static final int EndReached = 265;
        public static final int LengthChanged = 273;
        public static final int MediaChanged = 256;
        public static final int Opening = 258;
        public static final int PausableChanged = 270;
        public static final int Paused = 261;
        public static final int Playing = 260;
        public static final int PositionChanged = 268;
        public static final int RecordChanged = 286;
        public static final int SeekableChanged = 269;
        public static final int Stopped = 262;
        public static final int TimeChanged = 267;
        public static final int Vout = 274;

        protected Event(int type) {
            super(type);
        }

        protected Event(int type, long arg1) {
            super(type, arg1);
        }

        protected Event(int type, long arg1, long arg2) {
            super(type, arg1, arg2);
        }

        protected Event(int type, float argf) {
            super(type, argf);
        }

        protected Event(int type, long arg1, String args1) {
            super(type, arg1, args1);
        }

        public long getTimeChanged() {
            return this.arg1;
        }

        public long getLengthChanged() {
            return this.arg1;
        }

        public float getPositionChanged() {
            return this.argf1;
        }

        public int getVoutCount() {
            return (int) this.arg1;
        }

        public int getEsChangedType() {
            return (int) this.arg1;
        }

        public int getEsChangedID() {
            return (int) this.arg2;
        }

        public boolean getPausable() {
            return this.arg1 != 0;
        }

        public boolean getSeekable() {
            return this.arg1 != 0;
        }

        public float getBuffering() {
            return this.argf1;
        }

        public boolean getRecording() {
            return this.arg1 != 0;
        }

        public String getRecordPath() {
            return this.args1;
        }
    }

    public static class Title {
        public final long duration;
        private final int flags;
        public final String name;

        private static class Flags {
            public static final int INTERACTIVE = 2;
            public static final int MENU = 1;

            private Flags() {
            }
        }

        public Title(long duration, String name, int flags) {
            this.duration = duration;
            this.name = name;
            this.flags = flags;
        }

        public boolean isMenu() {
            return (this.flags & 1) != 0;
        }

        public boolean isInteractive() {
            return (this.flags & 2) != 0;
        }
    }

    private static Title createTitleFromNative(long duration, String name, int flags) {
        return new Title(duration, name, flags);
    }

    public static class Chapter {
        public final long duration;
        public final String name;
        public final long timeOffset;

        private Chapter(long timeOffset, long duration, String name) {
            this.timeOffset = timeOffset;
            this.duration = duration;
            this.name = name;
        }
    }

    private static Chapter createChapterFromNative(long timeOffset, long duration, String name) {
        return new Chapter(timeOffset, duration, name);
    }

    public static class TrackDescription {
        public final int id;
        public final String name;

        private TrackDescription(int id, String name) {
            this.id = id;
            this.name = name;
        }
    }

    private static TrackDescription createTrackDescriptionFromNative(int id, String name) {
        return new TrackDescription(id, name);
    }

    public static class Equalizer {
        private long mInstance;

        private native float nativeGetAmp(int i);

        private static native int nativeGetBandCount();

        private static native float nativeGetBandFrequency(int i);

        private native float nativeGetPreAmp();

        private static native int nativeGetPresetCount();

        private static native String nativeGetPresetName(int i);

        private native void nativeNew();

        private native void nativeNewFromPreset(int i);

        private native void nativeRelease();

        private native boolean nativeSetAmp(int i, float f);

        private native boolean nativeSetPreAmp(float f);

        private Equalizer() {
            nativeNew();
        }

        private Equalizer(int index) {
            nativeNewFromPreset(index);
        }

        protected void finalize() throws Throwable {
            try {
                nativeRelease();
            } finally {
                super.finalize();
            }
        }

        public static Equalizer create() {
            return new Equalizer();
        }

        public static Equalizer createFromPreset(int index) {
            return new Equalizer(index);
        }

        public static int getPresetCount() {
            return nativeGetPresetCount();
        }

        public static String getPresetName(int index) {
            return nativeGetPresetName(index);
        }

        public static int getBandCount() {
            return nativeGetBandCount();
        }

        public static float getBandFrequency(int index) {
            return nativeGetBandFrequency(index);
        }

        public float getPreAmp() {
            return nativeGetPreAmp();
        }

        public boolean setPreAmp(float preamp) {
            return nativeSetPreAmp(preamp);
        }

        public float getAmp(int index) {
            return nativeGetAmp(index);
        }

        public boolean setAmp(int index, float amp) {
            return nativeSetAmp(index, amp);
        }
    }

    public enum ScaleType {
        SURFACE_BEST_FIT(null),
        SURFACE_FIT_SCREEN(null),
        SURFACE_FILL(null),
        SURFACE_16_9(Float.valueOf(1.7777778f)),
        SURFACE_4_3(Float.valueOf(1.3333334f)),
        SURFACE_16_10(Float.valueOf(1.6f)),
        SURFACE_2_1(Float.valueOf(2.0f)),
        SURFACE_221_1(Float.valueOf(2.21f)),
        SURFACE_235_1(Float.valueOf(2.35f)),
        SURFACE_239_1(Float.valueOf(2.39f)),
        SURFACE_5_4(Float.valueOf(1.25f)),
        SURFACE_ORIGINAL(null);

        private final Float ratio;

        ScaleType(Float ratio) {
            this.ratio = ratio;
        }

        public Float getRatio() {
            return this.ratio;
        }

        public static ScaleType[] getMainScaleTypes() {
            return new ScaleType[]{SURFACE_BEST_FIT, SURFACE_FIT_SCREEN, SURFACE_FILL, SURFACE_16_9, SURFACE_4_3, SURFACE_ORIGINAL};
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void updateAudioOutputDevice(long encodingFlags, String defaultDevice) {
        this.mCanDoPassthrough = encodingFlags != 0;
        String newDeviceId = (this.mAudioDigitalOutputEnabled && this.mCanDoPassthrough) ? "encoded:" + encodingFlags : defaultDevice;
        if (!newDeviceId.equals(this.mAudioPlugOutputDevice)) {
            this.mAudioPlugOutputDevice = newDeviceId;
            setAudioOutputDeviceInternal(this.mAudioPlugOutputDevice, false);
        }
    }

    private boolean isEncoded(int encoding) {
        switch (encoding) {
            case 5:
            case 6:
            case 7:
            case 8:
            case 14:
                return true;
            default:
                return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long getEncodingFlags(int[] encodings) {
        if (encodings == null) {
            return 0L;
        }
        long encodingFlags = 0;
        for (int encoding : encodings) {
            if (isEncoded(encoding)) {
                encodingFlags |= (long) (1 << encoding);
            }
        }
        return encodingFlags;
    }

    private BroadcastReceiver createAudioPlugReceiver() {
        return new BroadcastReceiver() { // from class: org.videolan.libvlc.MediaPlayer.2
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                String action = intent.getAction();
                if (action != null && action.equalsIgnoreCase("android.media.action.HDMI_AUDIO_PLUG")) {
                    boolean hasHdmi = intent.getIntExtra("android.media.extra.AUDIO_PLUG_STATE", 0) == 1;
                    long encodingFlags = !hasHdmi ? 0L : MediaPlayer.this.getEncodingFlags(intent.getIntArrayExtra("android.media.extra.ENCODINGS"));
                    MediaPlayer.this.updateAudioOutputDevice(encodingFlags, "stereo");
                }
            }
        };
    }

    private void registerAudioPlugV21(boolean register) {
        if (register) {
            IntentFilter intentFilter = new IntentFilter("android.media.action.HDMI_AUDIO_PLUG");
            Intent stickyIntent = this.mILibVLC.getAppContext().registerReceiver(this.mAudioPlugReceiver, intentFilter);
            if (stickyIntent != null) {
                this.mAudioPlugReceiver.onReceive(this.mILibVLC.getAppContext(), stickyIntent);
                return;
            }
            return;
        }
        this.mILibVLC.getAppContext().unregisterReceiver(this.mAudioPlugReceiver);
    }

    private AudioDeviceCallback createAudioDeviceCallback() {
        return new AudioDeviceCallback() { // from class: org.videolan.libvlc.MediaPlayer.3
            private SparseArray<Long> mEncodedDevices = new SparseArray<>();

            private void onAudioDevicesChanged() {
                long encodingFlags = 0;
                for (int i = 0; i < this.mEncodedDevices.size(); i++) {
                    encodingFlags |= this.mEncodedDevices.valueAt(i).longValue();
                }
                String defaultDevice = encodingFlags == 0 ? "stereo" : "pcm";
                MediaPlayer.this.updateAudioOutputDevice(encodingFlags, defaultDevice);
            }

            @Override // android.media.AudioDeviceCallback
            public void onAudioDevicesAdded(AudioDeviceInfo[] addedDevices) {
                for (AudioDeviceInfo info : addedDevices) {
                    if (info.isSink()) {
                        long encodingFlags = MediaPlayer.this.getEncodingFlags(info.getEncodings());
                        if (encodingFlags != 0) {
                            this.mEncodedDevices.put(info.getId(), Long.valueOf(encodingFlags));
                        }
                    }
                }
                onAudioDevicesChanged();
            }

            @Override // android.media.AudioDeviceCallback
            public void onAudioDevicesRemoved(AudioDeviceInfo[] removedDevices) {
                for (AudioDeviceInfo info : removedDevices) {
                    if (info.isSink()) {
                        this.mEncodedDevices.remove(info.getId());
                    }
                }
                onAudioDevicesChanged();
            }
        };
    }

    private void registerAudioPlugV23(boolean register) {
        AudioManager am = (AudioManager) this.mILibVLC.getAppContext().getSystemService(AudioManager.class);
        AudioDeviceCallback audioDeviceCallback = this.mAudioDeviceCallback;
        if (register) {
            audioDeviceCallback.onAudioDevicesAdded(am.getDevices(2));
            am.registerAudioDeviceCallback(this.mAudioDeviceCallback, null);
        } else {
            am.unregisterAudioDeviceCallback(audioDeviceCallback);
        }
    }

    private void registerAudioPlug(boolean register) {
        if (register == this.mAudioPlugRegistered) {
            return;
        }
        if (this.mAudioDeviceCallback != null) {
            registerAudioPlugV23(register);
        } else if (this.mAudioPlugReceiver != null) {
            registerAudioPlugV21(register);
        }
        this.mAudioPlugRegistered = register;
    }

    public MediaPlayer(ILibVLC ILibVLC) {
        super(ILibVLC);
        this.mUseOrientationFromBounds = false;
        this.mMedia = null;
        this.mRenderer = null;
        this.mAfd = null;
        this.mPlaying = false;
        this.mPlayRequested = false;
        this.mListenAudioPlug = true;
        this.mVoutCount = 0;
        this.mAudioReset = false;
        this.mAudioOutput = "android_audiotrack";
        this.mAudioOutputDevice = null;
        this.mAudioPlugRegistered = false;
        this.mAudioDigitalOutputEnabled = false;
        this.mAudioPlugOutputDevice = "stereo";
        this.mVideoHelper = null;
        this.mWindow = new AWindow(new AWindow.SurfaceCallback() { // from class: org.videolan.libvlc.MediaPlayer.1
            @Override // org.videolan.libvlc.AWindow.SurfaceCallback
            public void onSurfacesCreated(AWindow vout) {
                boolean play = false;
                boolean enableVideo = false;
                synchronized (MediaPlayer.this) {
                    if (!MediaPlayer.this.mPlaying && MediaPlayer.this.mPlayRequested) {
                        play = true;
                    } else if (MediaPlayer.this.mVoutCount == 0) {
                        enableVideo = true;
                    }
                }
                if (play) {
                    MediaPlayer.this.play();
                } else if (enableVideo) {
                    MediaPlayer.this.setVideoTrackEnabled(true);
                }
            }

            @Override // org.videolan.libvlc.AWindow.SurfaceCallback
            public void onSurfacesDestroyed(AWindow vout) {
                boolean disableVideo = false;
                synchronized (MediaPlayer.this) {
                    if (MediaPlayer.this.mVoutCount > 0) {
                        disableVideo = true;
                    }
                }
                if (disableVideo) {
                    MediaPlayer.this.setVideoTrackEnabled(false);
                }
            }
        });
        this.mAudioPlugReceiver = (!AndroidUtil.isLolliPopOrLater || AndroidUtil.isMarshMallowOrLater) ? null : createAudioPlugReceiver();
        this.mAudioDeviceCallback = AndroidUtil.isMarshMallowOrLater ? createAudioDeviceCallback() : null;
        this.mHandlerMainThread = new Handler(Looper.getMainLooper());
        nativeNewFromLibVlc(ILibVLC, this.mWindow);
    }

    public MediaPlayer(IMedia media) {
        super(media);
        this.mUseOrientationFromBounds = false;
        this.mMedia = null;
        this.mRenderer = null;
        this.mAfd = null;
        this.mPlaying = false;
        this.mPlayRequested = false;
        this.mListenAudioPlug = true;
        this.mVoutCount = 0;
        this.mAudioReset = false;
        this.mAudioOutput = "android_audiotrack";
        this.mAudioOutputDevice = null;
        this.mAudioPlugRegistered = false;
        this.mAudioDigitalOutputEnabled = false;
        this.mAudioPlugOutputDevice = "stereo";
        this.mVideoHelper = null;
        this.mWindow = new AWindow(new AWindow.SurfaceCallback() { // from class: org.videolan.libvlc.MediaPlayer.1
            @Override // org.videolan.libvlc.AWindow.SurfaceCallback
            public void onSurfacesCreated(AWindow vout) {
                boolean play = false;
                boolean enableVideo = false;
                synchronized (MediaPlayer.this) {
                    if (!MediaPlayer.this.mPlaying && MediaPlayer.this.mPlayRequested) {
                        play = true;
                    } else if (MediaPlayer.this.mVoutCount == 0) {
                        enableVideo = true;
                    }
                }
                if (play) {
                    MediaPlayer.this.play();
                } else if (enableVideo) {
                    MediaPlayer.this.setVideoTrackEnabled(true);
                }
            }

            @Override // org.videolan.libvlc.AWindow.SurfaceCallback
            public void onSurfacesDestroyed(AWindow vout) {
                boolean disableVideo = false;
                synchronized (MediaPlayer.this) {
                    if (MediaPlayer.this.mVoutCount > 0) {
                        disableVideo = true;
                    }
                }
                if (disableVideo) {
                    MediaPlayer.this.setVideoTrackEnabled(false);
                }
            }
        });
        this.mAudioPlugReceiver = (!AndroidUtil.isLolliPopOrLater || AndroidUtil.isMarshMallowOrLater) ? null : createAudioPlugReceiver();
        this.mAudioDeviceCallback = AndroidUtil.isMarshMallowOrLater ? createAudioDeviceCallback() : null;
        this.mHandlerMainThread = new Handler(Looper.getMainLooper());
        if (media == null || media.isReleased()) {
            throw new IllegalArgumentException("Media is null or released");
        }
        this.mMedia = media;
        this.mMedia.retain();
        nativeNewFromMedia(this.mMedia, this.mWindow);
    }

    public IVLCVout getVLCVout() {
        return this.mWindow;
    }

    public void attachViews(VLCVideoLayout surfaceFrame, DisplayManager dm, boolean subtitles, boolean textureView) {
        this.mVideoHelper = new VideoHelper(this, surfaceFrame, dm, subtitles, textureView);
        this.mVideoHelper.attachViews();
    }

    public void detachViews() {
        if (this.mVideoHelper != null) {
            this.mVideoHelper.release();
            this.mVideoHelper = null;
        }
    }

    public void updateVideoSurfaces() {
        if (this.mVideoHelper != null) {
            this.mVideoHelper.updateVideoSurfaces();
        }
    }

    public void setVideoScale(ScaleType type) {
        if (this.mVideoHelper != null) {
            this.mVideoHelper.setVideoScale(type);
        }
    }

    public ScaleType getVideoScale() {
        return this.mVideoHelper != null ? this.mVideoHelper.getVideoScale() : ScaleType.SURFACE_BEST_FIT;
    }

    public void setMedia(IMedia media) {
        if (media != null) {
            if (media.isReleased()) {
                throw new IllegalArgumentException("Media is released");
            }
            media.setDefaultMediaPlayerOptions();
        }
        nativeSetMedia(media);
        synchronized (this) {
            if (this.mMedia != null) {
                this.mMedia.release();
            }
            if (media != null) {
                media.retain();
            }
            this.mMedia = media;
        }
    }

    public int setRenderer(RendererItem item) {
        if (this.mRenderer != null) {
            this.mRenderer.release();
        }
        if (item != null) {
            item.retain();
        }
        this.mRenderer = item;
        return nativeSetRenderer(item);
    }

    public synchronized boolean hasMedia() {
        return this.mMedia != null;
    }

    public synchronized IMedia getMedia() {
        if (this.mMedia != null) {
            this.mMedia.retain();
        }
        return this.mMedia;
    }

    public void play() {
        synchronized (this) {
            if (!this.mPlaying) {
                if (this.mAudioReset) {
                    if (this.mAudioOutput != null) {
                        nativeSetAudioOutput(this.mAudioOutput);
                    }
                    if (this.mAudioOutputDevice != null) {
                        nativeSetAudioOutputDevice(this.mAudioOutputDevice);
                    }
                    this.mAudioReset = false;
                }
                if (this.mListenAudioPlug) {
                    registerAudioPlug(true);
                }
                this.mPlayRequested = true;
                if (this.mWindow.areSurfacesWaiting()) {
                    return;
                }
            }
            this.mPlaying = true;
            nativePlay();
        }
    }

    public void playAsset(Context context, String assetFilename) throws IOException {
        this.mAfd = context.getAssets().openFd(assetFilename);
        play(this.mAfd);
    }

    public void play(AssetFileDescriptor afd) {
        IMedia media = new Media(this.mILibVLC, afd);
        play(media);
    }

    public void play(String path) {
        IMedia media = new Media(this.mILibVLC, path);
        play(media);
    }

    public void play(Uri uri) {
        IMedia media = new Media(this.mILibVLC, uri);
        play(media);
    }

    public void play(IMedia media) {
        setMedia(media);
        media.release();
        play();
    }

    public void stop() {
        synchronized (this) {
            this.mPlayRequested = false;
            this.mPlaying = false;
            this.mAudioReset = true;
        }
        nativeStop();
        if (this.mAfd != null) {
            try {
                this.mAfd.close();
            } catch (IOException e) {
            }
        }
    }

    public void setVideoTitleDisplay(int position, int timeout) {
        nativeSetVideoTitleDisplay(position, timeout);
    }

    public float getScale() {
        return nativeGetScale();
    }

    public void setScale(float scale) {
        nativeSetScale(scale);
    }

    public String getAspectRatio() {
        return nativeGetAspectRatio();
    }

    public void setAspectRatio(String aspect) {
        nativeSetAspectRatio(aspect);
    }

    private boolean isAudioTrack() {
        return this.mAudioOutput != null && this.mAudioOutput.equals("android_audiotrack");
    }

    public boolean updateViewpoint(float yaw, float pitch, float roll, float fov, boolean absolute) {
        return nativeUpdateViewpoint(yaw, pitch, roll, fov, absolute);
    }

    public synchronized boolean setAudioOutput(String aout) {
        boolean ret;
        this.mAudioOutput = aout;
        this.mListenAudioPlug = isAudioTrack();
        if (!this.mListenAudioPlug) {
            registerAudioPlug(false);
        }
        ret = nativeSetAudioOutput(aout);
        if (!ret) {
            this.mAudioOutput = null;
            this.mListenAudioPlug = false;
        }
        if (this.mListenAudioPlug) {
            registerAudioPlug(true);
        }
        return ret;
    }

    public synchronized boolean setAudioDigitalOutputEnabled(boolean enabled) {
        if (enabled == this.mAudioDigitalOutputEnabled) {
            return true;
        }
        if (this.mListenAudioPlug && isAudioTrack()) {
            registerAudioPlug(false);
            this.mAudioDigitalOutputEnabled = enabled;
            registerAudioPlug(true);
            return true;
        }
        return false;
    }

    public synchronized boolean forceAudioDigitalEncodings(int[] encodings) {
        if (!isAudioTrack()) {
            return false;
        }
        if (encodings.length == 0) {
            setAudioOutputDeviceInternal(null, true);
        } else {
            String newDeviceId = "encoded:" + getEncodingFlags(encodings);
            if (!newDeviceId.equals(this.mAudioPlugOutputDevice)) {
                this.mAudioPlugOutputDevice = newDeviceId;
                setAudioOutputDeviceInternal(this.mAudioPlugOutputDevice, true);
            }
        }
        return true;
    }

    private synchronized boolean setAudioOutputDeviceInternal(String id, boolean fromUser) {
        boolean ret;
        this.mAudioOutputDevice = id;
        if (fromUser) {
            this.mListenAudioPlug = this.mAudioOutputDevice == null && isAudioTrack();
            if (!this.mListenAudioPlug) {
                registerAudioPlug(false);
            }
        }
        ret = nativeSetAudioOutputDevice(id);
        if (!ret) {
            this.mAudioOutputDevice = null;
            this.mListenAudioPlug = false;
        }
        if (this.mListenAudioPlug) {
            registerAudioPlug(true);
        }
        return ret;
    }

    public void setUseOrientationFromBounds(Boolean mUseOrientationFromBounds) {
        this.mUseOrientationFromBounds = mUseOrientationFromBounds;
    }

    public Boolean useOrientationFromBounds() {
        return this.mUseOrientationFromBounds;
    }

    public boolean setAudioOutputDevice(String id) {
        return setAudioOutputDeviceInternal(id, true);
    }

    public Title[] getTitles() {
        return nativeGetTitles();
    }

    public Chapter[] getChapters(int title) {
        return nativeGetChapters(title);
    }

    public int getVideoTracksCount() {
        return nativeGetVideoTracksCount();
    }

    public TrackDescription[] getVideoTracks() {
        return nativeGetVideoTracks();
    }

    public int getVideoTrack() {
        return nativeGetVideoTrack();
    }

    public boolean setVideoTrack(int index) {
        if (index == -1 || (this.mWindow.areViewsAttached() && !this.mWindow.areSurfacesWaiting())) {
            return nativeSetVideoTrack(index);
        }
        return false;
    }

    public void setVideoTrackEnabled(boolean enabled) {
        TrackDescription[] tracks;
        if (!enabled) {
            setVideoTrack(-1);
            return;
        }
        if (!isReleased() && hasMedia() && getVideoTrack() == -1 && (tracks = getVideoTracks()) != null) {
            for (TrackDescription track : tracks) {
                if (track.id != -1) {
                    setVideoTrack(track.id);
                    return;
                }
            }
        }
    }

    public IMedia.VideoTrack getCurrentVideoTrack() {
        if (getVideoTrack() == -1) {
            return null;
        }
        int trackCount = this.mMedia.getTrackCount();
        for (int i = 0; i < trackCount; i++) {
            IMedia.Track track = this.mMedia.getTrack(i);
            if (track.type == 1) {
                return (IMedia.VideoTrack) track;
            }
        }
        return null;
    }

    public int getAudioTracksCount() {
        return nativeGetAudioTracksCount();
    }

    public TrackDescription[] getAudioTracks() {
        return nativeGetAudioTracks();
    }

    public int getAudioTrack() {
        return nativeGetAudioTrack();
    }

    public boolean setAudioTrack(int index) {
        return nativeSetAudioTrack(index);
    }

    public long getAudioDelay() {
        return nativeGetAudioDelay();
    }

    public boolean setAudioDelay(long delay) {
        return nativeSetAudioDelay(delay);
    }

    public int getSpuTracksCount() {
        return nativeGetSpuTracksCount();
    }

    public TrackDescription[] getSpuTracks() {
        return nativeGetSpuTracks();
    }

    public int getSpuTrack() {
        return nativeGetSpuTrack();
    }

    public boolean setSpuTrack(int index) {
        return nativeSetSpuTrack(index);
    }

    public long getSpuDelay() {
        return nativeGetSpuDelay();
    }

    public boolean setSpuDelay(long delay) {
        return nativeSetSpuDelay(delay);
    }

    public boolean setEqualizer(Equalizer equalizer) {
        return nativeSetEqualizer(equalizer);
    }

    public int getTeletext() {
        return nativeGetTeletext();
    }

    public void setTeletext(int page) {
        nativeSetTeletext(page);
    }

    public boolean addSlave(int type, Uri uri, boolean select) {
        return nativeAddSlave(type, VLCUtil.encodeVLCUri(uri), select);
    }

    public boolean record(String directory) {
        return nativeRecord(directory);
    }

    public boolean addSlave(int type, String path, boolean select) {
        return addSlave(type, Uri.fromFile(new File(path)), select);
    }

    public long setTime(long time, boolean fast) {
        return nativeSetTime(time, fast);
    }

    public long setTime(long time) {
        return nativeSetTime(time, false);
    }

    public void setPosition(float pos, boolean fast) {
        nativeSetPosition(pos, fast);
    }

    public void setPosition(float pos) {
        nativeSetPosition(pos, false);
    }

    public synchronized void setEventListener(EventListener listener) {
        super.setEventListener((AbstractVLCEvent.Listener) listener);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.videolan.libvlc.VLCObject
    public synchronized Event onEventNative(int eventType, long arg1, long arg2, float argf1, String args1) {
        int eventType2;
        switch (eventType) {
            case 256:
            case Event.Stopped /* 262 */:
            case Event.EndReached /* 265 */:
            case Event.EncounteredError /* 266 */:
                eventType2 = eventType;
                this.mVoutCount = 0;
                notify();
                break;
            case InputDeviceCompat.SOURCE_KEYBOARD /* 257 */:
            case 263:
            case 264:
            case 271:
            case 272:
            case 275:
            case 279:
            case 280:
            case 281:
            case 282:
            case 283:
            case 284:
            case 285:
            default:
                return null;
            case Event.Opening /* 258 */:
            case Event.Buffering /* 259 */:
                eventType2 = eventType;
                break;
            case Event.Playing /* 260 */:
            case Event.Paused /* 261 */:
                return new Event(eventType);
            case Event.TimeChanged /* 267 */:
                return new Event(eventType, arg1);
            case Event.PositionChanged /* 268 */:
                return new Event(eventType, argf1);
            case Event.SeekableChanged /* 269 */:
            case Event.PausableChanged /* 270 */:
                return new Event(eventType, arg1);
            case Event.LengthChanged /* 273 */:
                return new Event(eventType, arg1);
            case Event.Vout /* 274 */:
                this.mVoutCount = (int) arg1;
                notify();
                this.mHandlerMainThread.post(new Runnable() { // from class: org.videolan.libvlc.MediaPlayer.4
                    @Override // java.lang.Runnable
                    public void run() {
                        MediaPlayer.this.updateVideoSurfaces();
                    }
                });
                return new Event(eventType, arg1);
            case Event.ESAdded /* 276 */:
            case Event.ESDeleted /* 277 */:
            case Event.ESSelected /* 278 */:
                return new Event(eventType, arg1, arg2);
            case Event.RecordChanged /* 286 */:
                return new Event(eventType, arg1, args1);
        }
        return new Event(eventType2, argf1);
    }

    @Override // org.videolan.libvlc.VLCObject
    protected void onReleaseNative() {
        detachViews();
        this.mWindow.detachViews();
        registerAudioPlug(false);
        if (this.mMedia != null) {
            this.mMedia.release();
        }
        if (this.mRenderer != null) {
            this.mRenderer.release();
        }
        this.mVoutCount = 0;
        nativeRelease();
    }

    public boolean canDoPassthrough() {
        return this.mCanDoPassthrough;
    }
}
