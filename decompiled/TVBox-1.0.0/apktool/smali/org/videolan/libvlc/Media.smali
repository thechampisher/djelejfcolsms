.class public Lorg/videolan/libvlc/Media;
.super Lorg/videolan/libvlc/VLCObject;
.source "Media.java"

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IMedia;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/videolan/libvlc/VLCObject<",
        "Lorg/videolan/libvlc/interfaces/IMedia$Event;",
        ">;",
        "Lorg/videolan/libvlc/interfaces/IMedia;"
    }
.end annotation


# static fields
.field private static final PARSE_STATUS_INIT:I = 0x0

.field private static final PARSE_STATUS_PARSED:I = 0x2

.field private static final PARSE_STATUS_PARSING:I = 0x1

.field private static final TAG:Ljava/lang/String; = "LibVLC/Media"


# instance fields
.field private mCodecOptionSet:Z

.field private mDuration:J

.field private mFileCachingSet:Z

.field private final mNativeMetas:[Ljava/lang/String;

.field private mNativeTracks:[Lorg/videolan/libvlc/interfaces/IMedia$Track;

.field private mNetworkCachingSet:Z

.field private mParseStatus:I

.field private mState:I

.field private mSubItems:Lorg/videolan/libvlc/MediaList;

.field private mType:I

.field private mUri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/content/res/AssetFileDescriptor;)V
    .locals 9
    .param p1, "ILibVLC"    # Lorg/videolan/libvlc/interfaces/ILibVLC;
    .param p2, "afd"    # Landroid/content/res/AssetFileDescriptor;

    .line 164
    invoke-direct {p0, p1}, Lorg/videolan/libvlc/VLCObject;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;)V

    .line 108
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    .line 109
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    .line 110
    const/4 v1, 0x0

    iput v1, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    .line 111
    const/16 v2, 0x19

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lorg/videolan/libvlc/Media;->mNativeMetas:[Ljava/lang/String;

    .line 112
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mNativeTracks:[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    .line 113
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lorg/videolan/libvlc/Media;->mDuration:J

    .line 114
    const/4 v0, -0x1

    iput v0, p0, Lorg/videolan/libvlc/Media;->mState:I

    .line 115
    iput v0, p0, Lorg/videolan/libvlc/Media;->mType:I

    .line 116
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mCodecOptionSet:Z

    .line 117
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mFileCachingSet:Z

    .line 118
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mNetworkCachingSet:Z

    .line 165
    invoke-virtual {p2}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v5

    .line 166
    .local v5, "offset":J
    invoke-virtual {p2}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v7

    .line 167
    .local v7, "length":J
    invoke-virtual {p2}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v2, p0

    move-object v3, p1

    .end local p1    # "ILibVLC":Lorg/videolan/libvlc/interfaces/ILibVLC;
    .local v3, "ILibVLC":Lorg/videolan/libvlc/interfaces/ILibVLC;
    invoke-direct/range {v2 .. v8}, Lorg/videolan/libvlc/Media;->nativeNewFromFdWithOffsetLength(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/io/FileDescriptor;JJ)V

    .line 168
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeGetMrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/videolan/libvlc/util/VLCUtil;->UriFromMrl(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, v2, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    .line 169
    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/net/Uri;)V
    .locals 4
    .param p1, "ILibVLC"    # Lorg/videolan/libvlc/interfaces/ILibVLC;
    .param p2, "uri"    # Landroid/net/Uri;

    .line 140
    invoke-direct {p0, p1}, Lorg/videolan/libvlc/VLCObject;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;)V

    .line 108
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    .line 109
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    .line 110
    const/4 v1, 0x0

    iput v1, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    .line 111
    const/16 v2, 0x19

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lorg/videolan/libvlc/Media;->mNativeMetas:[Ljava/lang/String;

    .line 112
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mNativeTracks:[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    .line 113
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lorg/videolan/libvlc/Media;->mDuration:J

    .line 114
    const/4 v0, -0x1

    iput v0, p0, Lorg/videolan/libvlc/Media;->mState:I

    .line 115
    iput v0, p0, Lorg/videolan/libvlc/Media;->mType:I

    .line 116
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mCodecOptionSet:Z

    .line 117
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mFileCachingSet:Z

    .line 118
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mNetworkCachingSet:Z

    .line 141
    invoke-static {p2}, Lorg/videolan/libvlc/util/VLCUtil;->encodeVLCUri(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/videolan/libvlc/Media;->nativeNewFromLocation(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/lang/String;)V

    .line 142
    iput-object p2, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    .line 143
    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/io/FileDescriptor;)V
    .locals 4
    .param p1, "ILibVLC"    # Lorg/videolan/libvlc/interfaces/ILibVLC;
    .param p2, "fd"    # Ljava/io/FileDescriptor;

    .line 152
    invoke-direct {p0, p1}, Lorg/videolan/libvlc/VLCObject;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;)V

    .line 108
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    .line 109
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    .line 110
    const/4 v1, 0x0

    iput v1, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    .line 111
    const/16 v2, 0x19

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lorg/videolan/libvlc/Media;->mNativeMetas:[Ljava/lang/String;

    .line 112
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mNativeTracks:[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    .line 113
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lorg/videolan/libvlc/Media;->mDuration:J

    .line 114
    const/4 v0, -0x1

    iput v0, p0, Lorg/videolan/libvlc/Media;->mState:I

    .line 115
    iput v0, p0, Lorg/videolan/libvlc/Media;->mType:I

    .line 116
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mCodecOptionSet:Z

    .line 117
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mFileCachingSet:Z

    .line 118
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mNetworkCachingSet:Z

    .line 153
    invoke-direct {p0, p1, p2}, Lorg/videolan/libvlc/Media;->nativeNewFromFd(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/io/FileDescriptor;)V

    .line 154
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeGetMrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/videolan/libvlc/util/VLCUtil;->UriFromMrl(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    .line 155
    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/lang/String;)V
    .locals 4
    .param p1, "ILibVLC"    # Lorg/videolan/libvlc/interfaces/ILibVLC;
    .param p2, "path"    # Ljava/lang/String;

    .line 128
    invoke-direct {p0, p1}, Lorg/videolan/libvlc/VLCObject;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;)V

    .line 108
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    .line 109
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    .line 110
    const/4 v1, 0x0

    iput v1, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    .line 111
    const/16 v2, 0x19

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lorg/videolan/libvlc/Media;->mNativeMetas:[Ljava/lang/String;

    .line 112
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mNativeTracks:[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    .line 113
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lorg/videolan/libvlc/Media;->mDuration:J

    .line 114
    const/4 v0, -0x1

    iput v0, p0, Lorg/videolan/libvlc/Media;->mState:I

    .line 115
    iput v0, p0, Lorg/videolan/libvlc/Media;->mType:I

    .line 116
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mCodecOptionSet:Z

    .line 117
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mFileCachingSet:Z

    .line 118
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mNetworkCachingSet:Z

    .line 129
    invoke-direct {p0, p1, p2}, Lorg/videolan/libvlc/Media;->nativeNewFromPath(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/lang/String;)V

    .line 130
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeGetMrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/videolan/libvlc/util/VLCUtil;->UriFromMrl(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    .line 131
    return-void
.end method

.method protected constructor <init>(Lorg/videolan/libvlc/interfaces/IMediaList;I)V
    .locals 4
    .param p1, "ml"    # Lorg/videolan/libvlc/interfaces/IMediaList;
    .param p2, "index"    # I

    .line 177
    invoke-direct {p0, p1}, Lorg/videolan/libvlc/VLCObject;-><init>(Lorg/videolan/libvlc/interfaces/IVLCObject;)V

    .line 108
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    .line 109
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    .line 110
    const/4 v1, 0x0

    iput v1, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    .line 111
    const/16 v2, 0x19

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lorg/videolan/libvlc/Media;->mNativeMetas:[Ljava/lang/String;

    .line 112
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mNativeTracks:[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    .line 113
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lorg/videolan/libvlc/Media;->mDuration:J

    .line 114
    const/4 v0, -0x1

    iput v0, p0, Lorg/videolan/libvlc/Media;->mState:I

    .line 115
    iput v0, p0, Lorg/videolan/libvlc/Media;->mType:I

    .line 116
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mCodecOptionSet:Z

    .line 117
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mFileCachingSet:Z

    .line 118
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mNetworkCachingSet:Z

    .line 178
    if-eqz p1, :cond_1

    invoke-interface {p1}, Lorg/videolan/libvlc/interfaces/IMediaList;->isReleased()Z

    move-result v0

    if-nez v0, :cond_1

    .line 180
    invoke-interface {p1}, Lorg/videolan/libvlc/interfaces/IMediaList;->isLocked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 182
    invoke-direct {p0, p1, p2}, Lorg/videolan/libvlc/Media;->nativeNewFromMediaList(Lorg/videolan/libvlc/interfaces/IMediaList;I)V

    .line 183
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeGetMrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/videolan/libvlc/util/VLCUtil;->UriFromMrl(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    .line 184
    return-void

    .line 181
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "MediaList should be locked"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 179
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "MediaList is null or released"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static createAudioTrackFromNative(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;II)Lorg/videolan/libvlc/interfaces/IMedia$Track;
    .locals 12
    .param p0, "codec"    # Ljava/lang/String;
    .param p1, "originalCodec"    # Ljava/lang/String;
    .param p2, "fourcc"    # I
    .param p3, "id"    # I
    .param p4, "profile"    # I
    .param p5, "level"    # I
    .param p6, "bitrate"    # I
    .param p7, "language"    # Ljava/lang/String;
    .param p8, "description"    # Ljava/lang/String;
    .param p9, "channels"    # I
    .param p10, "rate"    # I

    .line 45
    new-instance v0, Lorg/videolan/libvlc/interfaces/IMedia$AudioTrack;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lorg/videolan/libvlc/interfaces/IMedia$AudioTrack;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;II)V

    return-object v0
.end method

.method private static createSlaveFromNative(IILjava/lang/String;)Lorg/videolan/libvlc/interfaces/IMedia$Slave;
    .locals 1
    .param p0, "type"    # I
    .param p1, "priority"    # I
    .param p2, "uri"    # Ljava/lang/String;

    .line 78
    new-instance v0, Lorg/videolan/libvlc/interfaces/IMedia$Slave;

    invoke-direct {v0, p0, p1, p2}, Lorg/videolan/libvlc/interfaces/IMedia$Slave;-><init>(IILjava/lang/String;)V

    return-object v0
.end method

.method private static createStatsFromNative(IFIFIIIIIIIIIIF)Lorg/videolan/libvlc/interfaces/IMedia$Stats;
    .locals 16
    .param p0, "readBytes"    # I
    .param p1, "inputBitrate"    # F
    .param p2, "demuxReadBytes"    # I
    .param p3, "demuxBitrates"    # F
    .param p4, "demuxCorrupted"    # I
    .param p5, "demuxDiscontinuity"    # I
    .param p6, "decodedVideo"    # I
    .param p7, "decodedAudio"    # I
    .param p8, "displayedPictures"    # I
    .param p9, "lostPictures"    # I
    .param p10, "playedAbuffers"    # I
    .param p11, "lostAbuffers"    # I
    .param p12, "sentPackets"    # I
    .param p13, "sentBytes"    # I
    .param p14, "sendBitrate"    # F

    .line 97
    new-instance v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move/from16 v14, p13

    move/from16 v15, p14

    invoke-direct/range {v0 .. v15}, Lorg/videolan/libvlc/interfaces/IMedia$Stats;-><init>(IFIFIIIIIIIIIIF)V

    return-object v0
.end method

.method private static createSubtitleTrackFromNative(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/videolan/libvlc/interfaces/IMedia$Track;
    .locals 11
    .param p0, "codec"    # Ljava/lang/String;
    .param p1, "originalCodec"    # Ljava/lang/String;
    .param p2, "fourcc"    # I
    .param p3, "id"    # I
    .param p4, "profile"    # I
    .param p5, "level"    # I
    .param p6, "bitrate"    # I
    .param p7, "language"    # Ljava/lang/String;
    .param p8, "description"    # Ljava/lang/String;
    .param p9, "encoding"    # Ljava/lang/String;

    .line 64
    new-instance v0, Lorg/videolan/libvlc/interfaces/IMedia$SubtitleTrack;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lorg/videolan/libvlc/interfaces/IMedia$SubtitleTrack;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static createUnknownTrackFromNative(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;)Lorg/videolan/libvlc/interfaces/IMedia$Track;
    .locals 10
    .param p0, "codec"    # Ljava/lang/String;
    .param p1, "originalCodec"    # Ljava/lang/String;
    .param p2, "fourcc"    # I
    .param p3, "id"    # I
    .param p4, "profile"    # I
    .param p5, "level"    # I
    .param p6, "bitrate"    # I
    .param p7, "language"    # Ljava/lang/String;
    .param p8, "description"    # Ljava/lang/String;

    .line 72
    new-instance v0, Lorg/videolan/libvlc/interfaces/IMedia$UnknownTrack;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lorg/videolan/libvlc/interfaces/IMedia$UnknownTrack;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static createVideoTrackFromNative(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;IIIIIIII)Lorg/videolan/libvlc/interfaces/IMedia$Track;
    .locals 18
    .param p0, "codec"    # Ljava/lang/String;
    .param p1, "originalCodec"    # Ljava/lang/String;
    .param p2, "fourcc"    # I
    .param p3, "id"    # I
    .param p4, "profile"    # I
    .param p5, "level"    # I
    .param p6, "bitrate"    # I
    .param p7, "language"    # Ljava/lang/String;
    .param p8, "description"    # Ljava/lang/String;
    .param p9, "height"    # I
    .param p10, "width"    # I
    .param p11, "sarNum"    # I
    .param p12, "sarDen"    # I
    .param p13, "frameRateNum"    # I
    .param p14, "frameRateDen"    # I
    .param p15, "orientation"    # I
    .param p16, "projection"    # I

    .line 55
    new-instance v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move/from16 v14, p13

    move/from16 v15, p14

    move/from16 v16, p15

    move/from16 v17, p16

    invoke-direct/range {v0 .. v17}, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;IIIIIIII)V

    return-object v0
.end method

.method private static getMediaCodecModule()Ljava/lang/String;
    .locals 1

    .line 453
    sget-boolean v0, Lorg/videolan/libvlc/util/AndroidUtil;->isLolliPopOrLater:Z

    if-eqz v0, :cond_0

    const-string v0, "mediacodec_ndk"

    goto :goto_0

    :cond_0
    const-string v0, "mediacodec_jni"

    :goto_0
    return-object v0
.end method

.method private getTracks()[Lorg/videolan/libvlc/interfaces/IMedia$Track;
    .locals 2

    .line 380
    monitor-enter p0

    .line 381
    :try_start_0
    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mNativeTracks:[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    if-eqz v0, :cond_0

    .line 382
    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mNativeTracks:[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    monitor-exit p0

    return-object v0

    .line 383
    :cond_0
    invoke-virtual {p0}, Lorg/videolan/libvlc/Media;->isReleased()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 384
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 385
    :cond_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 386
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeGetTracks()[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    move-result-object v0

    .line 387
    .local v0, "tracks":[Lorg/videolan/libvlc/interfaces/IMedia$Track;
    monitor-enter p0

    .line 388
    :try_start_1
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mNativeTracks:[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    .line 389
    iget-object v1, p0, Lorg/videolan/libvlc/Media;->mNativeTracks:[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    monitor-exit p0

    return-object v1

    .line 390
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 385
    .end local v0    # "tracks":[Lorg/videolan/libvlc/interfaces/IMedia$Track;
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method private native nativeAddOption(Ljava/lang/String;)V
.end method

.method private native nativeAddSlave(IILjava/lang/String;)V
.end method

.method private native nativeClearSlaves()V
.end method

.method private native nativeGetDuration()J
.end method

.method private native nativeGetMeta(I)Ljava/lang/String;
.end method

.method private native nativeGetMrl()Ljava/lang/String;
.end method

.method private native nativeGetSlaves()[Lorg/videolan/libvlc/interfaces/IMedia$Slave;
.end method

.method private native nativeGetState()I
.end method

.method private native nativeGetStats()Lorg/videolan/libvlc/interfaces/IMedia$Stats;
.end method

.method private native nativeGetTracks()[Lorg/videolan/libvlc/interfaces/IMedia$Track;
.end method

.method private native nativeGetType()I
.end method

.method private native nativeNewFromFd(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/io/FileDescriptor;)V
.end method

.method private native nativeNewFromFdWithOffsetLength(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/io/FileDescriptor;JJ)V
.end method

.method private native nativeNewFromLocation(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/lang/String;)V
.end method

.method private native nativeNewFromMediaList(Lorg/videolan/libvlc/interfaces/IMediaList;I)V
.end method

.method private native nativeNewFromPath(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/lang/String;)V
.end method

.method private native nativeParse(I)Z
.end method

.method private native nativeParseAsync(II)Z
.end method

.method private native nativeRelease()V
.end method

.method private declared-synchronized postParse()V
    .locals 2

    monitor-enter p0

    .line 277
    :try_start_0
    iget v0, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    .line 278
    monitor-exit p0

    return-void

    .line 279
    :cond_0
    :try_start_1
    iget v0, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    .line 280
    iget v0, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    .line 281
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mNativeTracks:[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    .line 282
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/videolan/libvlc/Media;->mDuration:J

    .line 283
    const/4 v0, -0x1

    iput v0, p0, Lorg/videolan/libvlc/Media;->mState:I

    .line 284
    iput v0, p0, Lorg/videolan/libvlc/Media;->mType:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 285
    monitor-exit p0

    return-void

    .line 276
    .end local p0    # "this":Lorg/videolan/libvlc/Media;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method


# virtual methods
.method public addOption(Ljava/lang/String;)V
    .locals 2
    .param p1, "option"    # Ljava/lang/String;

    .line 531
    monitor-enter p0

    .line 532
    :try_start_0
    iget-boolean v0, p0, Lorg/videolan/libvlc/Media;->mCodecOptionSet:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const-string v0, ":codec="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 533
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mCodecOptionSet:Z

    .line 534
    :cond_0
    iget-boolean v0, p0, Lorg/videolan/libvlc/Media;->mNetworkCachingSet:Z

    if-nez v0, :cond_1

    const-string v0, ":network-caching="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 535
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mNetworkCachingSet:Z

    .line 536
    :cond_1
    iget-boolean v0, p0, Lorg/videolan/libvlc/Media;->mFileCachingSet:Z

    if-nez v0, :cond_2

    const-string v0, ":file-caching="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 537
    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mFileCachingSet:Z

    .line 538
    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 539
    invoke-direct {p0, p1}, Lorg/videolan/libvlc/Media;->nativeAddOption(Ljava/lang/String;)V

    .line 540
    return-void

    .line 538
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public addSlave(Lorg/videolan/libvlc/interfaces/IMedia$Slave;)V
    .locals 3
    .param p1, "slave"    # Lorg/videolan/libvlc/interfaces/IMedia$Slave;

    .line 553
    iget v0, p1, Lorg/videolan/libvlc/interfaces/IMedia$Slave;->type:I

    iget v1, p1, Lorg/videolan/libvlc/interfaces/IMedia$Slave;->priority:I

    iget-object v2, p1, Lorg/videolan/libvlc/interfaces/IMedia$Slave;->uri:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2}, Lorg/videolan/libvlc/Media;->nativeAddSlave(IILjava/lang/String;)V

    .line 554
    return-void
.end method

.method public clearSlaves()V
    .locals 0

    .line 560
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeClearSlaves()V

    .line 561
    return-void
.end method

.method public getDuration()J
    .locals 4

    .line 223
    monitor-enter p0

    .line 224
    :try_start_0
    iget-wide v0, p0, Lorg/videolan/libvlc/Media;->mDuration:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 225
    iget-wide v0, p0, Lorg/videolan/libvlc/Media;->mDuration:J

    monitor-exit p0

    return-wide v0

    .line 226
    :cond_0
    invoke-virtual {p0}, Lorg/videolan/libvlc/Media;->isReleased()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 227
    monitor-exit p0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 228
    :cond_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 229
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeGetDuration()J

    move-result-wide v0

    .line 230
    .local v0, "duration":J
    monitor-enter p0

    .line 231
    :try_start_1
    iput-wide v0, p0, Lorg/videolan/libvlc/Media;->mDuration:J

    .line 232
    iget-wide v2, p0, Lorg/videolan/libvlc/Media;->mDuration:J

    monitor-exit p0

    return-wide v2

    .line 233
    :catchall_0
    move-exception v2

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2

    .line 228
    .end local v0    # "duration":J
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public bridge synthetic getInstance()J
    .locals 2

    .line 37
    invoke-super {p0}, Lorg/videolan/libvlc/VLCObject;->getInstance()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getLibVLC()Lorg/videolan/libvlc/interfaces/ILibVLC;
    .locals 1

    .line 37
    invoke-super {p0}, Lorg/videolan/libvlc/VLCObject;->getLibVLC()Lorg/videolan/libvlc/interfaces/ILibVLC;

    move-result-object v0

    return-object v0
.end method

.method public getMeta(I)Ljava/lang/String;
    .locals 1
    .param p1, "id"    # I

    .line 423
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/videolan/libvlc/Media;->getMeta(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMeta(IZ)Ljava/lang/String;
    .locals 2
    .param p1, "id"    # I
    .param p2, "force"    # Z

    .line 434
    const/4 v0, 0x0

    if-ltz p1, :cond_4

    const/16 v1, 0x19

    if-lt p1, v1, :cond_0

    goto :goto_1

    .line 437
    :cond_0
    if-nez p2, :cond_3

    monitor-enter p0

    .line 438
    :try_start_0
    iget-object v1, p0, Lorg/videolan/libvlc/Media;->mNativeMetas:[Ljava/lang/String;

    aget-object v1, v1, p1

    if-eqz v1, :cond_1

    .line 439
    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mNativeMetas:[Ljava/lang/String;

    aget-object v0, v0, p1

    monitor-exit p0

    return-object v0

    .line 440
    :cond_1
    invoke-virtual {p0}, Lorg/videolan/libvlc/Media;->isReleased()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 441
    monitor-exit p0

    return-object v0

    .line 442
    :cond_2
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 444
    :cond_3
    :goto_0
    invoke-direct {p0, p1}, Lorg/videolan/libvlc/Media;->nativeGetMeta(I)Ljava/lang/String;

    move-result-object v1

    .line 445
    .local v1, "meta":Ljava/lang/String;
    monitor-enter p0

    .line 446
    :try_start_1
    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mNativeMetas:[Ljava/lang/String;

    aput-object v1, v0, p1

    .line 447
    monitor-exit p0

    return-object v1

    .line 448
    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v0

    .line 435
    .end local v1    # "meta":Ljava/lang/String;
    :cond_4
    :goto_1
    return-object v0
.end method

.method public getSlaves()[Lorg/videolan/libvlc/interfaces/IMedia$Slave;
    .locals 1

    .line 572
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeGetSlaves()[Lorg/videolan/libvlc/interfaces/IMedia$Slave;

    move-result-object v0

    return-object v0
.end method

.method public getState()I
    .locals 2

    .line 242
    monitor-enter p0

    .line 243
    :try_start_0
    iget v0, p0, Lorg/videolan/libvlc/Media;->mState:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 244
    iget v0, p0, Lorg/videolan/libvlc/Media;->mState:I

    monitor-exit p0

    return v0

    .line 245
    :cond_0
    invoke-virtual {p0}, Lorg/videolan/libvlc/Media;->isReleased()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 246
    monitor-exit p0

    const/4 v0, 0x7

    return v0

    .line 247
    :cond_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 248
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeGetState()I

    move-result v0

    .line 249
    .local v0, "state":I
    monitor-enter p0

    .line 250
    :try_start_1
    iput v0, p0, Lorg/videolan/libvlc/Media;->mState:I

    .line 251
    iget v1, p0, Lorg/videolan/libvlc/Media;->mState:I

    monitor-exit p0

    return v1

    .line 252
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 247
    .end local v0    # "state":I
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public getStats()Lorg/videolan/libvlc/interfaces/IMedia$Stats;
    .locals 1

    .line 580
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeGetStats()Lorg/videolan/libvlc/interfaces/IMedia$Stats;

    move-result-object v0

    return-object v0
.end method

.method public getTrack(I)Lorg/videolan/libvlc/interfaces/IMedia$Track;
    .locals 2
    .param p1, "idx"    # I

    .line 410
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->getTracks()[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    move-result-object v0

    .line 411
    .local v0, "tracks":[Lorg/videolan/libvlc/interfaces/IMedia$Track;
    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    array-length v1, v0

    if-lt p1, v1, :cond_0

    goto :goto_0

    .line 413
    :cond_0
    aget-object v1, v0, p1

    return-object v1

    .line 412
    :cond_1
    :goto_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getTrackCount()I
    .locals 2

    .line 397
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->getTracks()[Lorg/videolan/libvlc/interfaces/IMedia$Track;

    move-result-object v0

    .line 398
    .local v0, "tracks":[Lorg/videolan/libvlc/interfaces/IMedia$Track;
    if-eqz v0, :cond_0

    array-length v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public getType()I
    .locals 2

    .line 366
    monitor-enter p0

    .line 367
    :try_start_0
    iget v0, p0, Lorg/videolan/libvlc/Media;->mType:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 368
    iget v0, p0, Lorg/videolan/libvlc/Media;->mType:I

    monitor-exit p0

    return v0

    .line 369
    :cond_0
    invoke-virtual {p0}, Lorg/videolan/libvlc/Media;->isReleased()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 370
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 371
    :cond_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 372
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeGetType()I

    move-result v0

    .line 373
    .local v0, "type":I
    monitor-enter p0

    .line 374
    :try_start_1
    iput v0, p0, Lorg/videolan/libvlc/Media;->mType:I

    .line 375
    iget v1, p0, Lorg/videolan/libvlc/Media;->mType:I

    monitor-exit p0

    return v1

    .line 376
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 371
    .end local v0    # "type":I
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public declared-synchronized getUri()Landroid/net/Uri;
    .locals 1

    monitor-enter p0

    .line 216
    :try_start_0
    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 216
    .end local p0    # "this":Lorg/videolan/libvlc/Media;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized isParsed()Z
    .locals 1

    monitor-enter p0

    .line 357
    :try_start_0
    iget v0, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 357
    .end local p0    # "this":Lorg/videolan/libvlc/Media;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public bridge synthetic isReleased()Z
    .locals 1

    .line 37
    invoke-super {p0}, Lorg/videolan/libvlc/VLCObject;->isReleased()Z

    move-result v0

    return v0
.end method

.method protected bridge synthetic onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;
    .locals 0

    .line 37
    invoke-virtual/range {p0 .. p7}, Lorg/videolan/libvlc/Media;->onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/interfaces/IMedia$Event;

    move-result-object p1

    return-object p1
.end method

.method protected declared-synchronized onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/interfaces/IMedia$Event;
    .locals 3
    .param p1, "eventType"    # I
    .param p2, "arg1"    # J
    .param p4, "arg2"    # J
    .param p6, "argf1"    # F
    .param p7, "args1"    # Ljava/lang/String;

    monitor-enter p0

    .line 192
    packed-switch p1, :pswitch_data_0

    .end local p0    # "this":Lorg/videolan/libvlc/Media;
    :pswitch_0
    goto :goto_0

    .line 206
    .restart local p0    # "this":Lorg/videolan/libvlc/Media;
    :pswitch_1
    const/4 v0, -0x1

    :try_start_0
    iput v0, p0, Lorg/videolan/libvlc/Media;->mState:I

    goto :goto_0

    .line 203
    .end local p0    # "this":Lorg/videolan/libvlc/Media;
    :pswitch_2
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->postParse()V

    .line 204
    new-instance v0, Lorg/videolan/libvlc/interfaces/IMedia$Event;

    invoke-direct {v0, p1, p2, p3}, Lorg/videolan/libvlc/interfaces/IMedia$Event;-><init>(IJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 200
    :pswitch_3
    const-wide/16 v0, -0x1

    :try_start_1
    iput-wide v0, p0, Lorg/videolan/libvlc/Media;->mDuration:J

    .line 201
    goto :goto_0

    .line 195
    :pswitch_4
    long-to-int v0, p2

    .line 196
    .local v0, "id":I
    if-ltz v0, :cond_0

    const/16 v1, 0x19

    if-ge v0, v1, :cond_0

    .line 197
    iget-object v1, p0, Lorg/videolan/libvlc/Media;->mNativeMetas:[Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    .line 198
    :cond_0
    new-instance v1, Lorg/videolan/libvlc/interfaces/IMedia$Event;

    invoke-direct {v1, p1, p2, p3}, Lorg/videolan/libvlc/interfaces/IMedia$Event;-><init>(IJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v1

    .line 209
    .end local v0    # "id":I
    :goto_0
    :try_start_2
    new-instance v0, Lorg/videolan/libvlc/interfaces/IMedia$Event;

    invoke-direct {v0, p1}, Lorg/videolan/libvlc/interfaces/IMedia$Event;-><init>(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 191
    .end local p1    # "eventType":I
    .end local p2    # "arg1":J
    .end local p4    # "arg2":J
    .end local p6    # "argf1":F
    .end local p7    # "args1":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onReleaseNative()V
    .locals 1

    .line 585
    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    if-eqz v0, :cond_0

    .line 586
    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaList;->release()V

    .line 587
    :cond_0
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->nativeRelease()V

    .line 588
    return-void
.end method

.method public parse()Z
    .locals 1

    .line 314
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lorg/videolan/libvlc/Media;->parse(I)Z

    move-result v0

    return v0
.end method

.method public parse(I)Z
    .locals 3
    .param p1, "flags"    # I

    .line 294
    const/4 v0, 0x0

    .line 295
    .local v0, "parse":Z
    monitor-enter p0

    .line 296
    :try_start_0
    iget v1, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    and-int/lit8 v1, v1, 0x3

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 297
    iget v1, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    or-int/2addr v1, v2

    iput v1, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    .line 298
    const/4 v0, 0x1

    .line 300
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 301
    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lorg/videolan/libvlc/Media;->nativeParse(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 302
    invoke-direct {p0}, Lorg/videolan/libvlc/Media;->postParse()V

    .line 303
    return v2

    .line 305
    :cond_1
    const/4 v1, 0x0

    return v1

    .line 300
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public parseAsync()Z
    .locals 1

    .line 350
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lorg/videolan/libvlc/Media;->parseAsync(I)Z

    move-result v0

    return v0
.end method

.method public parseAsync(I)Z
    .locals 1
    .param p1, "flags"    # I

    .line 341
    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lorg/videolan/libvlc/Media;->parseAsync(II)Z

    move-result v0

    return v0
.end method

.method public parseAsync(II)Z
    .locals 3
    .param p1, "flags"    # I
    .param p2, "timeout"    # I

    .line 330
    const/4 v0, 0x0

    .line 331
    .local v0, "parse":Z
    monitor-enter p0

    .line 332
    :try_start_0
    iget v1, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    and-int/lit8 v1, v1, 0x3

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 333
    iget v1, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    or-int/2addr v1, v2

    iput v1, p0, Lorg/videolan/libvlc/Media;->mParseStatus:I

    .line 334
    const/4 v0, 0x1

    .line 336
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    if-eqz v0, :cond_1

    invoke-direct {p0, p1, p2}, Lorg/videolan/libvlc/Media;->nativeParseAsync(II)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    return v2

    .line 336
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public setDefaultMediaPlayerOptions()V
    .locals 3

    .line 509
    invoke-static {}, Lorg/videolan/libvlc/LibVLC;->majorVersion()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 511
    monitor-enter p0

    .line 512
    :try_start_0
    iget-boolean v0, p0, Lorg/videolan/libvlc/Media;->mCodecOptionSet:Z

    .line 513
    .local v0, "codecOptionSet":Z
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/videolan/libvlc/Media;->mCodecOptionSet:Z

    .line 514
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 515
    if-nez v0, :cond_0

    .line 516
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/videolan/libvlc/Media;->setHWDecoderEnabled(ZZ)V

    goto :goto_0

    .line 514
    .end local v0    # "codecOptionSet":Z
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 520
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    .line 521
    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".iso"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 522
    const-string v0, ":demux=dvdnav,any"

    invoke-virtual {p0, v0}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    .line 523
    :cond_1
    return-void
.end method

.method public setEventListener(Lorg/videolan/libvlc/interfaces/IMedia$EventListener;)V
    .locals 0
    .param p1, "listener"    # Lorg/videolan/libvlc/interfaces/IMedia$EventListener;

    .line 187
    invoke-super {p0, p1}, Lorg/videolan/libvlc/VLCObject;->setEventListener(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;)V

    .line 188
    return-void
.end method

.method public setHWDecoderEnabled(ZZ)V
    .locals 4
    .param p1, "enabled"    # Z
    .param p2, "force"    # Z

    .line 464
    invoke-static {}, Lorg/videolan/libvlc/LibVLC;->majorVersion()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_a

    .line 465
    if-eqz p1, :cond_0

    .line 466
    invoke-static {}, Lorg/videolan/libvlc/util/HWDecoderUtil;->getDecoderFromDevice()Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    move-result-object v0

    goto :goto_0

    .line 467
    :cond_0
    sget-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->NONE:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    :goto_0
    nop

    .line 470
    .local v0, "decoder":Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;
    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->UNKNOWN:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    if-ne v0, v1, :cond_1

    if-eqz p2, :cond_1

    .line 471
    sget-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    .line 473
    :cond_1
    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->NONE:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    if-eq v0, v1, :cond_9

    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->UNKNOWN:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    if-ne v0, v1, :cond_2

    goto :goto_1

    .line 487
    :cond_2
    iget-boolean v1, p0, Lorg/videolan/libvlc/Media;->mFileCachingSet:Z

    if-nez v1, :cond_3

    .line 488
    const-string v1, ":file-caching=1500"

    invoke-virtual {p0, v1}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    .line 489
    :cond_3
    iget-boolean v1, p0, Lorg/videolan/libvlc/Media;->mNetworkCachingSet:Z

    if-nez v1, :cond_4

    .line 490
    const-string v1, ":network-caching=1500"

    invoke-virtual {p0, v1}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    .line 492
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ":codec="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 493
    .local v1, "sb":Ljava/lang/StringBuilder;
    sget-object v2, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->MEDIACODEC:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    if-eq v0, v2, :cond_5

    sget-object v2, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    if-ne v0, v2, :cond_6

    .line 494
    :cond_5
    invoke-static {}, Lorg/videolan/libvlc/Media;->getMediaCodecModule()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 495
    :cond_6
    if-eqz p2, :cond_8

    sget-object v2, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->OMX:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    if-eq v0, v2, :cond_7

    sget-object v2, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    if-ne v0, v2, :cond_8

    .line 496
    :cond_7
    const-string v2, "iomx,"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 497
    :cond_8
    const-string v2, "all"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 499
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    .line 500
    .end local v0    # "decoder":Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;
    .end local v1    # "sb":Ljava/lang/StringBuilder;
    goto :goto_2

    .line 474
    .restart local v0    # "decoder":Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;
    :cond_9
    :goto_1
    const-string v1, ":codec=all"

    invoke-virtual {p0, v1}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    .line 475
    return-void

    .line 501
    .end local v0    # "decoder":Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;
    :cond_a
    if-nez p1, :cond_b

    .line 502
    const-string v0, ":no-hw-dec"

    invoke-virtual {p0, v0}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    .line 503
    :cond_b
    :goto_2
    return-void
.end method

.method public subItems()Lorg/videolan/libvlc/MediaList;
    .locals 2

    .line 261
    monitor-enter p0

    .line 262
    :try_start_0
    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    if-eqz v0, :cond_0

    .line 263
    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaList;->retain()Z

    .line 264
    iget-object v0, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    monitor-exit p0

    return-object v0

    .line 266
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 267
    new-instance v0, Lorg/videolan/libvlc/MediaList;

    invoke-direct {v0, p0}, Lorg/videolan/libvlc/MediaList;-><init>(Lorg/videolan/libvlc/interfaces/IMedia;)V

    .line 268
    .local v0, "subItems":Lorg/videolan/libvlc/MediaList;
    monitor-enter p0

    .line 269
    :try_start_1
    iput-object v0, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    .line 270
    iget-object v1, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    invoke-virtual {v1}, Lorg/videolan/libvlc/MediaList;->retain()Z

    .line 271
    iget-object v1, p0, Lorg/videolan/libvlc/Media;->mSubItems:Lorg/videolan/libvlc/MediaList;

    monitor-exit p0

    return-object v1

    .line 272
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 266
    .end local v0    # "subItems":Lorg/videolan/libvlc/MediaList;
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public bridge synthetic subItems()Lorg/videolan/libvlc/interfaces/IMediaList;
    .locals 1

    .line 37
    invoke-virtual {p0}, Lorg/videolan/libvlc/Media;->subItems()Lorg/videolan/libvlc/MediaList;

    move-result-object v0

    return-object v0
.end method
