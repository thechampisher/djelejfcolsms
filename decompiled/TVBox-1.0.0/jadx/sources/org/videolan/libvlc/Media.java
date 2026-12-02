package org.videolan.libvlc;

import android.content.res.AssetFileDescriptor;
import android.net.Uri;
import java.io.FileDescriptor;
import org.videolan.libvlc.interfaces.AbstractVLCEvent;
import org.videolan.libvlc.interfaces.ILibVLC;
import org.videolan.libvlc.interfaces.IMedia;
import org.videolan.libvlc.interfaces.IMediaList;
import org.videolan.libvlc.util.AndroidUtil;
import org.videolan.libvlc.util.HWDecoderUtil;
import org.videolan.libvlc.util.VLCUtil;

/* JADX INFO: loaded from: classes.dex */
public class Media extends VLCObject<IMedia.Event> implements IMedia {
    private static final int PARSE_STATUS_INIT = 0;
    private static final int PARSE_STATUS_PARSED = 2;
    private static final int PARSE_STATUS_PARSING = 1;
    private static final String TAG = "LibVLC/Media";
    private boolean mCodecOptionSet;
    private long mDuration;
    private boolean mFileCachingSet;
    private final String[] mNativeMetas;
    private IMedia.Track[] mNativeTracks;
    private boolean mNetworkCachingSet;
    private int mParseStatus;
    private int mState;
    private MediaList mSubItems;
    private int mType;
    private Uri mUri;

    private native void nativeAddOption(String str);

    private native void nativeAddSlave(int i, int i2, String str);

    private native void nativeClearSlaves();

    private native long nativeGetDuration();

    private native String nativeGetMeta(int i);

    private native String nativeGetMrl();

    private native IMedia.Slave[] nativeGetSlaves();

    private native int nativeGetState();

    private native IMedia.Stats nativeGetStats();

    private native IMedia.Track[] nativeGetTracks();

    private native int nativeGetType();

    private native void nativeNewFromFd(ILibVLC iLibVLC, FileDescriptor fileDescriptor);

    private native void nativeNewFromFdWithOffsetLength(ILibVLC iLibVLC, FileDescriptor fileDescriptor, long j, long j2);

    private native void nativeNewFromLocation(ILibVLC iLibVLC, String str);

    private native void nativeNewFromMediaList(IMediaList iMediaList, int i);

    private native void nativeNewFromPath(ILibVLC iLibVLC, String str);

    private native boolean nativeParse(int i);

    private native boolean nativeParseAsync(int i, int i2);

    private native void nativeRelease();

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

    private static IMedia.Track createAudioTrackFromNative(String codec, String originalCodec, int fourcc, int id, int profile, int level, int bitrate, String language, String description, int channels, int rate) {
        return new IMedia.AudioTrack(codec, originalCodec, fourcc, id, profile, level, bitrate, language, description, channels, rate);
    }

    private static IMedia.Track createVideoTrackFromNative(String codec, String originalCodec, int fourcc, int id, int profile, int level, int bitrate, String language, String description, int height, int width, int sarNum, int sarDen, int frameRateNum, int frameRateDen, int orientation, int projection) {
        return new IMedia.VideoTrack(codec, originalCodec, fourcc, id, profile, level, bitrate, language, description, height, width, sarNum, sarDen, frameRateNum, frameRateDen, orientation, projection);
    }

    private static IMedia.Track createSubtitleTrackFromNative(String codec, String originalCodec, int fourcc, int id, int profile, int level, int bitrate, String language, String description, String encoding) {
        return new IMedia.SubtitleTrack(codec, originalCodec, fourcc, id, profile, level, bitrate, language, description, encoding);
    }

    private static IMedia.Track createUnknownTrackFromNative(String codec, String originalCodec, int fourcc, int id, int profile, int level, int bitrate, String language, String description) {
        return new IMedia.UnknownTrack(codec, originalCodec, fourcc, id, profile, level, bitrate, language, description);
    }

    private static IMedia.Slave createSlaveFromNative(int type, int priority, String uri) {
        return new IMedia.Slave(type, priority, uri);
    }

    private static IMedia.Stats createStatsFromNative(int readBytes, float inputBitrate, int demuxReadBytes, float demuxBitrates, int demuxCorrupted, int demuxDiscontinuity, int decodedVideo, int decodedAudio, int displayedPictures, int lostPictures, int playedAbuffers, int lostAbuffers, int sentPackets, int sentBytes, float sendBitrate) {
        return new IMedia.Stats(readBytes, inputBitrate, demuxReadBytes, demuxBitrates, demuxCorrupted, demuxDiscontinuity, decodedVideo, decodedAudio, displayedPictures, lostPictures, playedAbuffers, lostAbuffers, sentPackets, sentBytes, sendBitrate);
    }

    public Media(ILibVLC ILibVLC, String path) {
        super(ILibVLC);
        this.mUri = null;
        this.mSubItems = null;
        this.mParseStatus = 0;
        this.mNativeMetas = new String[25];
        this.mNativeTracks = null;
        this.mDuration = -1L;
        this.mState = -1;
        this.mType = -1;
        this.mCodecOptionSet = false;
        this.mFileCachingSet = false;
        this.mNetworkCachingSet = false;
        nativeNewFromPath(ILibVLC, path);
        this.mUri = VLCUtil.UriFromMrl(nativeGetMrl());
    }

    public Media(ILibVLC ILibVLC, Uri uri) {
        super(ILibVLC);
        this.mUri = null;
        this.mSubItems = null;
        this.mParseStatus = 0;
        this.mNativeMetas = new String[25];
        this.mNativeTracks = null;
        this.mDuration = -1L;
        this.mState = -1;
        this.mType = -1;
        this.mCodecOptionSet = false;
        this.mFileCachingSet = false;
        this.mNetworkCachingSet = false;
        nativeNewFromLocation(ILibVLC, VLCUtil.encodeVLCUri(uri));
        this.mUri = uri;
    }

    public Media(ILibVLC ILibVLC, FileDescriptor fd) {
        super(ILibVLC);
        this.mUri = null;
        this.mSubItems = null;
        this.mParseStatus = 0;
        this.mNativeMetas = new String[25];
        this.mNativeTracks = null;
        this.mDuration = -1L;
        this.mState = -1;
        this.mType = -1;
        this.mCodecOptionSet = false;
        this.mFileCachingSet = false;
        this.mNetworkCachingSet = false;
        nativeNewFromFd(ILibVLC, fd);
        this.mUri = VLCUtil.UriFromMrl(nativeGetMrl());
    }

    public Media(ILibVLC ILibVLC, AssetFileDescriptor afd) {
        super(ILibVLC);
        this.mUri = null;
        this.mSubItems = null;
        this.mParseStatus = 0;
        this.mNativeMetas = new String[25];
        this.mNativeTracks = null;
        this.mDuration = -1L;
        this.mState = -1;
        this.mType = -1;
        this.mCodecOptionSet = false;
        this.mFileCachingSet = false;
        this.mNetworkCachingSet = false;
        long offset = afd.getStartOffset();
        long length = afd.getLength();
        nativeNewFromFdWithOffsetLength(ILibVLC, afd.getFileDescriptor(), offset, length);
        this.mUri = VLCUtil.UriFromMrl(nativeGetMrl());
    }

    protected Media(IMediaList ml, int index) {
        super(ml);
        this.mUri = null;
        this.mSubItems = null;
        this.mParseStatus = 0;
        this.mNativeMetas = new String[25];
        this.mNativeTracks = null;
        this.mDuration = -1L;
        this.mState = -1;
        this.mType = -1;
        this.mCodecOptionSet = false;
        this.mFileCachingSet = false;
        this.mNetworkCachingSet = false;
        if (ml == null || ml.isReleased()) {
            throw new IllegalArgumentException("MediaList is null or released");
        }
        if (!ml.isLocked()) {
            throw new IllegalStateException("MediaList should be locked");
        }
        nativeNewFromMediaList(ml, index);
        this.mUri = VLCUtil.UriFromMrl(nativeGetMrl());
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public void setEventListener(IMedia.EventListener listener) {
        super.setEventListener((AbstractVLCEvent.Listener) listener);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.videolan.libvlc.VLCObject
    public synchronized IMedia.Event onEventNative(int eventType, long arg1, long arg2, float argf1, String args1) {
        switch (eventType) {
            case 0:
                int id = (int) arg1;
                if (id >= 0 && id < 25) {
                    this.mNativeMetas[id] = null;
                }
                return new IMedia.Event(eventType, arg1);
            case 2:
                this.mDuration = -1L;
                break;
            case 3:
                postParse();
                return new IMedia.Event(eventType, arg1);
            case 5:
                this.mState = -1;
                break;
        }
        return new IMedia.Event(eventType);
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public synchronized Uri getUri() {
        return this.mUri;
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public long getDuration() {
        long j;
        synchronized (this) {
            if (this.mDuration != -1) {
                return this.mDuration;
            }
            if (isReleased()) {
                return 0L;
            }
            long duration = nativeGetDuration();
            synchronized (this) {
                this.mDuration = duration;
                j = this.mDuration;
            }
            return j;
        }
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public int getState() {
        int i;
        synchronized (this) {
            if (this.mState != -1) {
                return this.mState;
            }
            if (isReleased()) {
                return 7;
            }
            int state = nativeGetState();
            synchronized (this) {
                this.mState = state;
                i = this.mState;
            }
            return i;
        }
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public MediaList subItems() {
        MediaList mediaList;
        synchronized (this) {
            if (this.mSubItems != null) {
                this.mSubItems.retain();
                return this.mSubItems;
            }
            MediaList subItems = new MediaList(this);
            synchronized (this) {
                this.mSubItems = subItems;
                this.mSubItems.retain();
                mediaList = this.mSubItems;
            }
            return mediaList;
        }
    }

    private synchronized void postParse() {
        if ((this.mParseStatus & 2) != 0) {
            return;
        }
        this.mParseStatus &= -2;
        this.mParseStatus |= 2;
        this.mNativeTracks = null;
        this.mDuration = -1L;
        this.mState = -1;
        this.mType = -1;
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public boolean parse(int flags) {
        boolean parse = false;
        synchronized (this) {
            if ((this.mParseStatus & 3) == 0) {
                this.mParseStatus |= 1;
                parse = true;
            }
        }
        if (parse && nativeParse(flags)) {
            postParse();
            return true;
        }
        return false;
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public boolean parse() {
        return parse(2);
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public boolean parseAsync(int flags, int timeout) {
        boolean parse = false;
        synchronized (this) {
            if ((this.mParseStatus & 3) == 0) {
                this.mParseStatus |= 1;
                parse = true;
            }
        }
        return parse && nativeParseAsync(flags, timeout);
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public boolean parseAsync(int flags) {
        return parseAsync(flags, -1);
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public boolean parseAsync() {
        return parseAsync(2);
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public synchronized boolean isParsed() {
        return (this.mParseStatus & 2) != 0;
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public int getType() {
        int i;
        synchronized (this) {
            if (this.mType != -1) {
                return this.mType;
            }
            if (isReleased()) {
                return 0;
            }
            int type = nativeGetType();
            synchronized (this) {
                this.mType = type;
                i = this.mType;
            }
            return i;
        }
    }

    private IMedia.Track[] getTracks() {
        IMedia.Track[] trackArr;
        synchronized (this) {
            if (this.mNativeTracks != null) {
                return this.mNativeTracks;
            }
            if (isReleased()) {
                return null;
            }
            IMedia.Track[] tracks = nativeGetTracks();
            synchronized (this) {
                this.mNativeTracks = tracks;
                trackArr = this.mNativeTracks;
            }
            return trackArr;
        }
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public int getTrackCount() {
        IMedia.Track[] tracks = getTracks();
        if (tracks != null) {
            return tracks.length;
        }
        return 0;
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public IMedia.Track getTrack(int idx) {
        IMedia.Track[] tracks = getTracks();
        if (tracks == null || idx < 0 || idx >= tracks.length) {
            return null;
        }
        return tracks[idx];
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public String getMeta(int id) {
        return getMeta(id, false);
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public String getMeta(int id, boolean force) {
        if (id < 0 || id >= 25) {
            return null;
        }
        if (!force) {
            synchronized (this) {
                if (this.mNativeMetas[id] != null) {
                    return this.mNativeMetas[id];
                }
                if (isReleased()) {
                    return null;
                }
            }
        }
        String meta = nativeGetMeta(id);
        synchronized (this) {
            this.mNativeMetas[id] = meta;
        }
        return meta;
    }

    private static String getMediaCodecModule() {
        return AndroidUtil.isLolliPopOrLater ? "mediacodec_ndk" : "mediacodec_jni";
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public void setHWDecoderEnabled(boolean enabled, boolean force) {
        HWDecoderUtil.Decoder decoder;
        if (LibVLC.majorVersion() == 3) {
            if (enabled) {
                decoder = HWDecoderUtil.getDecoderFromDevice();
            } else {
                decoder = HWDecoderUtil.Decoder.NONE;
            }
            if (decoder == HWDecoderUtil.Decoder.UNKNOWN && force) {
                decoder = HWDecoderUtil.Decoder.ALL;
            }
            if (decoder == HWDecoderUtil.Decoder.NONE || decoder == HWDecoderUtil.Decoder.UNKNOWN) {
                addOption(":codec=all");
                return;
            }
            if (!this.mFileCachingSet) {
                addOption(":file-caching=1500");
            }
            if (!this.mNetworkCachingSet) {
                addOption(":network-caching=1500");
            }
            StringBuilder sb = new StringBuilder(":codec=");
            if (decoder == HWDecoderUtil.Decoder.MEDIACODEC || decoder == HWDecoderUtil.Decoder.ALL) {
                sb.append(getMediaCodecModule()).append(",");
            }
            if (force && (decoder == HWDecoderUtil.Decoder.OMX || decoder == HWDecoderUtil.Decoder.ALL)) {
                sb.append("iomx,");
            }
            sb.append("all");
            addOption(sb.toString());
            return;
        }
        if (!enabled) {
            addOption(":no-hw-dec");
        }
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public void setDefaultMediaPlayerOptions() {
        boolean codecOptionSet;
        if (LibVLC.majorVersion() == 3) {
            synchronized (this) {
                codecOptionSet = this.mCodecOptionSet;
                this.mCodecOptionSet = true;
            }
            if (!codecOptionSet) {
                setHWDecoderEnabled(true, false);
            }
        }
        if (this.mUri != null && this.mUri.getScheme() != null && !this.mUri.getScheme().equalsIgnoreCase("file") && this.mUri.getLastPathSegment() != null && this.mUri.getLastPathSegment().toLowerCase().endsWith(".iso")) {
            addOption(":demux=dvdnav,any");
        }
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public void addOption(String option) {
        synchronized (this) {
            if (!this.mCodecOptionSet && option.startsWith(":codec=")) {
                this.mCodecOptionSet = true;
            }
            if (!this.mNetworkCachingSet && option.startsWith(":network-caching=")) {
                this.mNetworkCachingSet = true;
            }
            if (!this.mFileCachingSet && option.startsWith(":file-caching=")) {
                this.mFileCachingSet = true;
            }
        }
        nativeAddOption(option);
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public void addSlave(IMedia.Slave slave) {
        nativeAddSlave(slave.type, slave.priority, slave.uri);
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public void clearSlaves() {
        nativeClearSlaves();
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public IMedia.Slave[] getSlaves() {
        return nativeGetSlaves();
    }

    @Override // org.videolan.libvlc.interfaces.IMedia
    public IMedia.Stats getStats() {
        return nativeGetStats();
    }

    @Override // org.videolan.libvlc.VLCObject
    protected void onReleaseNative() {
        if (this.mSubItems != null) {
            this.mSubItems.release();
        }
        nativeRelease();
    }
}
