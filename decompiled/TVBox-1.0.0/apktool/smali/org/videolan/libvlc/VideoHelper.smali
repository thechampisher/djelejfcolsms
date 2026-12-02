.class Lorg/videolan/libvlc/VideoHelper;
.super Ljava/lang/Object;
.source "VideoHelper.java"

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IVLCVout$OnNewVideoLayoutListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "LibVLC/VideoHelper"


# instance fields
.field private mCurrentScaleType:Lorg/videolan/libvlc/MediaPlayer$ScaleType;

.field private mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

.field private final mHandler:Landroid/os/Handler;

.field private mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

.field private mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

.field private mSubtitlesSurface:Landroid/view/SurfaceView;

.field private mVideoHeight:I

.field private mVideoSarDen:I

.field private mVideoSarNum:I

.field private mVideoSurface:Landroid/view/SurfaceView;

.field private mVideoSurfaceFrame:Landroid/widget/FrameLayout;

.field private mVideoTexture:Landroid/view/TextureView;

.field private mVideoVisibleHeight:I

.field private mVideoVisibleWidth:I

.field private mVideoWidth:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lorg/videolan/libvlc/VideoHelper;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lorg/videolan/libvlc/VideoHelper;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnLayoutChangeListener(Lorg/videolan/libvlc/VideoHelper;)Landroid/view/View$OnLayoutChangeListener;
    .locals 0

    iget-object p0, p0, Lorg/videolan/libvlc/VideoHelper;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVideoSurfaceFrame(Lorg/videolan/libvlc/VideoHelper;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method constructor <init>(Lorg/videolan/libvlc/MediaPlayer;Lorg/videolan/libvlc/util/VLCVideoLayout;Lorg/videolan/libvlc/util/DisplayManager;ZZ)V
    .locals 8
    .param p1, "player"    # Lorg/videolan/libvlc/MediaPlayer;
    .param p2, "surfaceFrame"    # Lorg/videolan/libvlc/util/VLCVideoLayout;
    .param p3, "dm"    # Lorg/videolan/libvlc/util/DisplayManager;
    .param p4, "subtitles"    # Z
    .param p5, "textureView"    # Z

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    sget-object v0, Lorg/videolan/libvlc/MediaPlayer$ScaleType;->SURFACE_BEST_FIT:Lorg/videolan/libvlc/MediaPlayer$ScaleType;

    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mCurrentScaleType:Lorg/videolan/libvlc/MediaPlayer$ScaleType;

    .line 29
    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoHeight:I

    .line 30
    iput v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoWidth:I

    .line 31
    iput v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoVisibleHeight:I

    .line 32
    iput v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoVisibleWidth:I

    .line 33
    iput v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSarNum:I

    .line 34
    iput v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSarDen:I

    .line 37
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurface:Landroid/view/SurfaceView;

    .line 38
    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    .line 39
    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoTexture:Landroid/view/TextureView;

    .line 41
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mHandler:Landroid/os/Handler;

    .line 42
    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    .line 48
    xor-int/lit8 v7, p5, 0x1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    .end local p1    # "player":Lorg/videolan/libvlc/MediaPlayer;
    .end local p2    # "surfaceFrame":Lorg/videolan/libvlc/util/VLCVideoLayout;
    .end local p3    # "dm":Lorg/videolan/libvlc/util/DisplayManager;
    .end local p4    # "subtitles":Z
    .local v3, "player":Lorg/videolan/libvlc/MediaPlayer;
    .local v4, "surfaceFrame":Lorg/videolan/libvlc/util/VLCVideoLayout;
    .local v5, "dm":Lorg/videolan/libvlc/util/DisplayManager;
    .local v6, "subtitles":Z
    invoke-direct/range {v2 .. v7}, Lorg/videolan/libvlc/VideoHelper;->init(Lorg/videolan/libvlc/MediaPlayer;Lorg/videolan/libvlc/util/VLCVideoLayout;Lorg/videolan/libvlc/util/DisplayManager;ZZ)V

    .line 49
    return-void
.end method

.method private changeMediaPlayerLayout(II)V
    .locals 9
    .param p1, "displayW"    # I
    .param p2, "displayH"    # I

    .line 131
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->isReleased()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 133
    :cond_0
    sget-object v0, Lorg/videolan/libvlc/VideoHelper$2;->$SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType:[I

    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mCurrentScaleType:Lorg/videolan/libvlc/MediaPlayer$ScaleType;

    invoke-virtual {v1}, Lorg/videolan/libvlc/MediaPlayer$ScaleType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    .line 207
    :pswitch_0
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 208
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    goto/16 :goto_4

    .line 203
    :pswitch_1
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const-string v1, "4:3"

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 204
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0, v2}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 205
    goto/16 :goto_4

    .line 199
    :pswitch_2
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const-string v1, "5:4"

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 200
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0, v2}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 201
    goto/16 :goto_4

    .line 195
    :pswitch_3
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const-string v1, "2.39:1"

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 196
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0, v2}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 197
    goto/16 :goto_4

    .line 191
    :pswitch_4
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const-string v1, "2.35:1"

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 192
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0, v2}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 193
    goto/16 :goto_4

    .line 187
    :pswitch_5
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const-string v1, "2.21:1"

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 188
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0, v2}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 189
    goto/16 :goto_4

    .line 183
    :pswitch_6
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const-string v1, "2:1"

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 184
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0, v2}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 185
    goto/16 :goto_4

    .line 179
    :pswitch_7
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const-string v1, "16:10"

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 180
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0, v2}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 181
    goto/16 :goto_4

    .line 175
    :pswitch_8
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const-string v1, "16:9"

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 176
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0, v2}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 177
    goto/16 :goto_4

    .line 140
    :pswitch_9
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getCurrentVideoTrack()Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;

    move-result-object v0

    .line 141
    .local v0, "vtrack":Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;
    if-nez v0, :cond_1

    .line 142
    return-void

    .line 143
    :cond_1
    iget v3, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->orientation:I

    const/4 v4, 0x5

    if-eq v3, v4, :cond_3

    iget v3, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->orientation:I

    const/4 v4, 0x6

    if-ne v3, v4, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v3, 0x1

    .line 145
    .local v3, "videoSwapped":Z
    :goto_1
    iget-object v4, p0, Lorg/videolan/libvlc/VideoHelper;->mCurrentScaleType:Lorg/videolan/libvlc/MediaPlayer$ScaleType;

    sget-object v5, Lorg/videolan/libvlc/MediaPlayer$ScaleType;->SURFACE_FIT_SCREEN:Lorg/videolan/libvlc/MediaPlayer$ScaleType;

    if-ne v4, v5, :cond_7

    .line 146
    iget v2, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->width:I

    .line 147
    .local v2, "videoW":I
    iget v4, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->height:I

    .line 149
    .local v4, "videoH":I
    if-eqz v3, :cond_4

    .line 150
    move v5, v2

    .line 151
    .local v5, "swap":I
    move v2, v4

    .line 152
    move v4, v5

    .line 154
    .end local v5    # "swap":I
    :cond_4
    iget v5, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->sarNum:I

    iget v6, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->sarDen:I

    if-eq v5, v6, :cond_5

    .line 155
    iget v5, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->sarNum:I

    mul-int/2addr v5, v2

    iget v6, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->sarDen:I

    div-int v2, v5, v6

    .line 157
    :cond_5
    int-to-float v5, v2

    int-to-float v6, v4

    div-float/2addr v5, v6

    .line 158
    .local v5, "ar":F
    int-to-float v6, p1

    int-to-float v7, p2

    div-float/2addr v6, v7

    .line 161
    .local v6, "dar":F
    cmpl-float v7, v6, v5

    if-ltz v7, :cond_6

    .line 162
    int-to-float v7, p1

    int-to-float v8, v2

    div-float/2addr v7, v8

    .local v7, "scale":F
    goto :goto_2

    .line 164
    .end local v7    # "scale":F
    :cond_6
    int-to-float v7, p2

    int-to-float v8, v4

    div-float/2addr v7, v8

    .line 165
    .restart local v7    # "scale":F
    :goto_2
    iget-object v8, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v8, v7}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 166
    iget-object v8, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v8, v1}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 167
    .end local v2    # "videoW":I
    .end local v4    # "videoH":I
    .end local v5    # "ar":F
    .end local v6    # "dar":F
    .end local v7    # "scale":F
    goto :goto_4

    .line 168
    :cond_7
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v1, v2}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 169
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const-string v2, ":"

    const-string v4, ""

    if-nez v3, :cond_8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    .line 170
    :cond_8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 169
    :goto_3
    invoke-virtual {v1, v2}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 172
    goto :goto_4

    .line 135
    .end local v0    # "vtrack":Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;
    .end local v3    # "videoSwapped":Z
    :pswitch_a
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 136
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0, v2}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 137
    nop

    .line 211
    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private init(Lorg/videolan/libvlc/MediaPlayer;Lorg/videolan/libvlc/util/VLCVideoLayout;Lorg/videolan/libvlc/util/DisplayManager;ZZ)V
    .locals 5
    .param p1, "player"    # Lorg/videolan/libvlc/MediaPlayer;
    .param p2, "surfaceFrame"    # Lorg/videolan/libvlc/util/VLCVideoLayout;
    .param p3, "dm"    # Lorg/videolan/libvlc/util/DisplayManager;
    .param p4, "subtitles"    # Z
    .param p5, "useSurfaceView"    # Z

    .line 52
    iput-object p1, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    .line 53
    iput-object p3, p0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    .line 54
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-virtual {v0}, Lorg/videolan/libvlc/util/DisplayManager;->isPrimary()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    .line 55
    .local v0, "isPrimary":Z
    :goto_1
    if-eqz v0, :cond_7

    .line 56
    sget v2, Lorg/videolan/R$id;->player_surface_frame:I

    invoke-virtual {p2, v2}, Lorg/videolan/libvlc/util/VLCVideoLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    iput-object v2, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    .line 57
    nop

    .line 67
    iget-object v2, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    .line 57
    if-eqz p5, :cond_5

    .line 58
    sget v3, Lorg/videolan/R$id;->surface_stub:I

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewStub;

    .line 59
    .local v2, "stub":Landroid/view/ViewStub;
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v3

    goto :goto_2

    :cond_2
    iget-object v3, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    sget v4, Lorg/videolan/R$id;->surface_video:I

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    :goto_2
    check-cast v3, Landroid/view/SurfaceView;

    iput-object v3, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurface:Landroid/view/SurfaceView;

    .line 60
    if-eqz p4, :cond_4

    .line 61
    iget-object v3, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    sget v4, Lorg/videolan/R$id;->subtitles_surface_stub:I

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Landroid/view/ViewStub;

    .line 62
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v3

    goto :goto_3

    :cond_3
    iget-object v3, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    sget v4, Lorg/videolan/R$id;->surface_subtitles:I

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    :goto_3
    check-cast v3, Landroid/view/SurfaceView;

    iput-object v3, p0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    .line 63
    iget-object v3, p0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    invoke-virtual {v3, v1}, Landroid/view/SurfaceView;->setZOrderMediaOverlay(Z)V

    .line 64
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    const/4 v3, -0x3

    invoke-interface {v1, v3}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 66
    .end local v2    # "stub":Landroid/view/ViewStub;
    :cond_4
    goto :goto_5

    .line 67
    :cond_5
    sget v1, Lorg/videolan/R$id;->texture_stub:I

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewStub;

    .line 68
    .local v1, "stub":Landroid/view/ViewStub;
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v2

    goto :goto_4

    :cond_6
    iget-object v2, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    sget v3, Lorg/videolan/R$id;->texture_video:I

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    :goto_4
    check-cast v2, Landroid/view/TextureView;

    iput-object v2, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoTexture:Landroid/view/TextureView;

    .line 69
    .end local v1    # "stub":Landroid/view/ViewStub;
    goto :goto_5

    .line 70
    :cond_7
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-virtual {v1}, Lorg/videolan/libvlc/util/DisplayManager;->getPresentation()Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 71
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-virtual {v1}, Lorg/videolan/libvlc/util/DisplayManager;->getPresentation()Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;

    move-result-object v1

    invoke-virtual {v1}, Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;->getSurfaceFrame()Landroid/widget/FrameLayout;

    move-result-object v1

    iput-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    .line 72
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-virtual {v1}, Lorg/videolan/libvlc/util/DisplayManager;->getPresentation()Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;

    move-result-object v1

    invoke-virtual {v1}, Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;->getSurfaceView()Landroid/view/SurfaceView;

    move-result-object v1

    iput-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurface:Landroid/view/SurfaceView;

    .line 73
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-virtual {v1}, Lorg/videolan/libvlc/util/DisplayManager;->getPresentation()Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;

    move-result-object v1

    invoke-virtual {v1}, Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;->getSubtitlesSurfaceView()Landroid/view/SurfaceView;

    move-result-object v1

    iput-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    .line 75
    :cond_8
    :goto_5
    return-void
.end method


# virtual methods
.method attachViews()V
    .locals 3

    .line 88
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurface:Landroid/view/SurfaceView;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoTexture:Landroid/view/TextureView;

    if-nez v0, :cond_0

    return-void

    .line 89
    :cond_0
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getVLCVout()Lorg/videolan/libvlc/interfaces/IVLCVout;

    move-result-object v0

    .line 90
    .local v0, "vlcVout":Lorg/videolan/libvlc/interfaces/IVLCVout;
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurface:Landroid/view/SurfaceView;

    if-eqz v1, :cond_1

    .line 91
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurface:Landroid/view/SurfaceView;

    invoke-interface {v0, v1}, Lorg/videolan/libvlc/interfaces/IVLCVout;->setVideoView(Landroid/view/SurfaceView;)V

    .line 92
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    if-eqz v1, :cond_2

    .line 93
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    invoke-interface {v0, v1}, Lorg/videolan/libvlc/interfaces/IVLCVout;->setSubtitlesView(Landroid/view/SurfaceView;)V

    goto :goto_0

    .line 94
    :cond_1
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoTexture:Landroid/view/TextureView;

    if-eqz v1, :cond_4

    .line 95
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoTexture:Landroid/view/TextureView;

    invoke-interface {v0, v1}, Lorg/videolan/libvlc/interfaces/IVLCVout;->setVideoView(Landroid/view/TextureView;)V

    .line 97
    :cond_2
    :goto_0
    invoke-interface {v0, p0}, Lorg/videolan/libvlc/interfaces/IVLCVout;->attachViews(Lorg/videolan/libvlc/interfaces/IVLCVout$OnNewVideoLayoutListener;)V

    .line 99
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    if-nez v1, :cond_3

    .line 100
    new-instance v1, Lorg/videolan/libvlc/VideoHelper$1;

    invoke-direct {v1, p0}, Lorg/videolan/libvlc/VideoHelper$1;-><init>(Lorg/videolan/libvlc/VideoHelper;)V

    iput-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    .line 117
    :cond_3
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lorg/videolan/libvlc/VideoHelper;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 118
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/videolan/libvlc/MediaPlayer;->setVideoTrackEnabled(Z)V

    .line 119
    return-void

    .line 96
    :cond_4
    return-void
.end method

.method detachViews()V
    .locals 2

    .line 122
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 123
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 124
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    .line 126
    :cond_0
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setVideoTrackEnabled(Z)V

    .line 127
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getVLCVout()Lorg/videolan/libvlc/interfaces/IVLCVout;

    move-result-object v0

    invoke-interface {v0}, Lorg/videolan/libvlc/interfaces/IVLCVout;->detachViews()V

    .line 128
    return-void
.end method

.method getVideoScale()Lorg/videolan/libvlc/MediaPlayer$ScaleType;
    .locals 1

    .line 346
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mCurrentScaleType:Lorg/videolan/libvlc/MediaPlayer$ScaleType;

    return-object v0
.end method

.method public onNewVideoLayout(Lorg/videolan/libvlc/interfaces/IVLCVout;IIIIII)V
    .locals 0
    .param p1, "vlcVout"    # Lorg/videolan/libvlc/interfaces/IVLCVout;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "visibleWidth"    # I
    .param p5, "visibleHeight"    # I
    .param p6, "sarNum"    # I
    .param p7, "sarDen"    # I

    .line 331
    iput p2, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoWidth:I

    .line 332
    iput p3, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoHeight:I

    .line 333
    iput p4, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoVisibleWidth:I

    .line 334
    iput p5, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoVisibleHeight:I

    .line 335
    iput p6, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSarNum:I

    .line 336
    iput p7, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSarDen:I

    .line 337
    invoke-virtual {p0}, Lorg/videolan/libvlc/VideoHelper;->updateVideoSurfaces()V

    .line 338
    return-void
.end method

.method release()V
    .locals 2

    .line 78
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getVLCVout()Lorg/videolan/libvlc/interfaces/IVLCVout;

    move-result-object v0

    invoke-interface {v0}, Lorg/videolan/libvlc/interfaces/IVLCVout;->areViewsAttached()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/videolan/libvlc/VideoHelper;->detachViews()V

    .line 79
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    .line 80
    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    .line 81
    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 82
    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurface:Landroid/view/SurfaceView;

    .line 83
    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    .line 84
    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper;->mVideoTexture:Landroid/view/TextureView;

    .line 85
    return-void
.end method

.method setVideoScale(Lorg/videolan/libvlc/MediaPlayer$ScaleType;)V
    .locals 0
    .param p1, "type"    # Lorg/videolan/libvlc/MediaPlayer$ScaleType;

    .line 341
    iput-object p1, p0, Lorg/videolan/libvlc/VideoHelper;->mCurrentScaleType:Lorg/videolan/libvlc/MediaPlayer$ScaleType;

    .line 342
    invoke-virtual {p0}, Lorg/videolan/libvlc/VideoHelper;->updateVideoSurfaces()V

    .line 343
    return-void
.end method

.method updateVideoSurfaces()V
    .locals 24

    .line 214
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v1, :cond_1a

    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v1}, Lorg/videolan/libvlc/MediaPlayer;->isReleased()Z

    move-result v1

    if-nez v1, :cond_1a

    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v1}, Lorg/videolan/libvlc/MediaPlayer;->getVLCVout()Lorg/videolan/libvlc/interfaces/IVLCVout;

    move-result-object v1

    invoke-interface {v1}, Lorg/videolan/libvlc/interfaces/IVLCVout;->areViewsAttached()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_9

    .line 215
    :cond_0
    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-virtual {v1}, Lorg/videolan/libvlc/util/DisplayManager;->isPrimary()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1

    :cond_2
    :goto_0
    move v1, v3

    .line 216
    .local v1, "isPrimary":Z
    :goto_1
    const/4 v4, 0x0

    if-nez v1, :cond_3

    move-object v5, v4

    goto :goto_2

    :cond_3
    iget-object v5, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lorg/videolan/libvlc/util/AndroidUtil;->resolveActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v5

    .line 222
    .local v5, "activity":Landroid/app/Activity;
    :goto_2
    if-eqz v5, :cond_4

    .line 223
    iget-object v6, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v6}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v6

    .line 224
    .local v6, "sw":I
    iget-object v7, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v7}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v7

    .local v7, "sh":I
    goto :goto_3

    .line 225
    .end local v6    # "sw":I
    .end local v7    # "sh":I
    :cond_4
    iget-object v6, v0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    if-eqz v6, :cond_19

    iget-object v6, v0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-virtual {v6}, Lorg/videolan/libvlc/util/DisplayManager;->getPresentation()Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;

    move-result-object v6

    if-eqz v6, :cond_19

    iget-object v6, v0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-virtual {v6}, Lorg/videolan/libvlc/util/DisplayManager;->getPresentation()Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;

    move-result-object v6

    invoke-virtual {v6}, Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;->getWindow()Landroid/view/Window;

    move-result-object v6

    if-eqz v6, :cond_19

    .line 226
    iget-object v6, v0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-virtual {v6}, Lorg/videolan/libvlc/util/DisplayManager;->getPresentation()Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;

    move-result-object v6

    invoke-virtual {v6}, Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    .line 227
    .restart local v6    # "sw":I
    iget-object v7, v0, Lorg/videolan/libvlc/VideoHelper;->mDisplayManager:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-virtual {v7}, Lorg/videolan/libvlc/util/DisplayManager;->getPresentation()Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;

    move-result-object v7

    invoke-virtual {v7}, Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;->getWindow()Landroid/view/Window;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v7

    .line 231
    .restart local v7    # "sh":I
    :goto_3
    mul-int v8, v6, v7

    if-nez v8, :cond_5

    .line 232
    const-string v2, "LibVLC/VideoHelper"

    const-string v3, "Invalid surface size"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    return-void

    .line 236
    :cond_5
    iget-object v8, v0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v8}, Lorg/videolan/libvlc/MediaPlayer;->getVLCVout()Lorg/videolan/libvlc/interfaces/IVLCVout;

    move-result-object v8

    invoke-interface {v8, v6, v7}, Lorg/videolan/libvlc/interfaces/IVLCVout;->setWindowSize(II)V

    .line 239
    iget-object v8, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurface:Landroid/view/SurfaceView;

    .line 240
    .local v8, "videoView":Landroid/view/View;
    if-nez v8, :cond_6

    .line 241
    iget-object v8, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoTexture:Landroid/view/TextureView;

    .line 243
    :cond_6
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 244
    .local v9, "lp":Landroid/view/ViewGroup$LayoutParams;
    iget v10, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoWidth:I

    iget v11, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoHeight:I

    mul-int/2addr v10, v11

    const/4 v11, -0x1

    if-eqz v10, :cond_16

    sget-boolean v10, Lorg/videolan/libvlc/util/AndroidUtil;->isNougatOrLater:Z

    if-eqz v10, :cond_7

    if-eqz v5, :cond_7

    invoke-virtual {v5}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v10

    if-eqz v10, :cond_7

    move/from16 v16, v1

    goto/16 :goto_8

    .line 259
    :cond_7
    iget v10, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v12, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v10, v12, :cond_8

    iget v10, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v10, v11, :cond_8

    .line 261
    iget-object v10, v0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v10, v4}, Lorg/videolan/libvlc/MediaPlayer;->setAspectRatio(Ljava/lang/String;)V

    .line 262
    iget-object v4, v0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    const/4 v10, 0x0

    invoke-virtual {v4, v10}, Lorg/videolan/libvlc/MediaPlayer;->setScale(F)V

    .line 265
    :cond_8
    int-to-double v10, v6

    .local v10, "dw":D
    int-to-double v12, v7

    .line 266
    .local v12, "dh":D
    iget-object v4, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    if-ne v4, v3, :cond_9

    move v4, v3

    goto :goto_4

    :cond_9
    move v4, v2

    .line 267
    .local v4, "consideredPortrait":Z
    :goto_4
    iget-object v14, v0, Lorg/videolan/libvlc/VideoHelper;->mMediaPlayer:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v14}, Lorg/videolan/libvlc/MediaPlayer;->useOrientationFromBounds()Ljava/lang/Boolean;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    if-eqz v14, :cond_b

    if-le v7, v6, :cond_a

    move v14, v3

    goto :goto_5

    :cond_a
    move v14, v2

    :goto_5
    move v4, v14

    .line 268
    :cond_b
    if-eqz v1, :cond_c

    if-eqz v4, :cond_c

    move v2, v3

    .line 270
    .local v2, "isPortrait":Z
    :cond_c
    if-le v6, v7, :cond_d

    if-nez v2, :cond_e

    :cond_d
    if-ge v6, v7, :cond_f

    if-nez v2, :cond_f

    .line 271
    :cond_e
    int-to-double v10, v7

    .line 272
    int-to-double v12, v6

    .line 277
    :cond_f
    iget v3, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoSarDen:I

    iget v14, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoSarNum:I

    .line 283
    iget v15, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoVisibleWidth:I

    .line 277
    if-ne v3, v14, :cond_10

    .line 279
    int-to-double v14, v15

    .line 280
    .local v14, "vw":D
    iget v3, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoVisibleWidth:I

    move/from16 v16, v1

    move/from16 v17, v2

    .end local v1    # "isPrimary":Z
    .end local v2    # "isPortrait":Z
    .local v16, "isPrimary":Z
    .local v17, "isPortrait":Z
    int-to-double v1, v3

    iget v3, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoVisibleHeight:I

    move-wide/from16 v18, v1

    int-to-double v1, v3

    div-double v1, v18, v1

    .local v1, "ar":D
    goto :goto_6

    .line 283
    .end local v14    # "vw":D
    .end local v16    # "isPrimary":Z
    .end local v17    # "isPortrait":Z
    .local v1, "isPrimary":Z
    .restart local v2    # "isPortrait":Z
    :cond_10
    move/from16 v16, v1

    move/from16 v17, v2

    .end local v1    # "isPrimary":Z
    .end local v2    # "isPortrait":Z
    .restart local v16    # "isPrimary":Z
    .restart local v17    # "isPortrait":Z
    int-to-double v1, v15

    iget v3, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoSarNum:I

    int-to-double v14, v3

    mul-double/2addr v1, v14

    iget v3, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoSarDen:I

    int-to-double v14, v3

    div-double v14, v1, v14

    .line 284
    .restart local v14    # "vw":D
    iget v1, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoVisibleHeight:I

    int-to-double v1, v1

    div-double v1, v14, v1

    .line 288
    .local v1, "ar":D
    :goto_6
    div-double v18, v10, v12

    .line 290
    .local v18, "dar":D
    sget-object v3, Lorg/videolan/libvlc/VideoHelper$2;->$SwitchMap$org$videolan$libvlc$MediaPlayer$ScaleType:[I

    move-wide/from16 v20, v1

    .end local v1    # "ar":D
    .local v20, "ar":D
    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mCurrentScaleType:Lorg/videolan/libvlc/MediaPlayer$ScaleType;

    invoke-virtual {v1}, Lorg/videolan/libvlc/MediaPlayer$ScaleType;->ordinal()I

    move-result v1

    aget v1, v3, v1

    sparse-switch v1, :sswitch_data_0

    .line 310
    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mCurrentScaleType:Lorg/videolan/libvlc/MediaPlayer$ScaleType;

    invoke-virtual {v1}, Lorg/videolan/libvlc/MediaPlayer$ScaleType;->getRatio()Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    float-to-double v1, v1

    .line 311
    .end local v20    # "ar":D
    .restart local v1    # "ar":D
    cmpg-double v3, v18, v1

    if-gez v3, :cond_13

    .line 312
    div-double v12, v10, v1

    goto :goto_7

    .line 306
    .end local v1    # "ar":D
    .restart local v20    # "ar":D
    :sswitch_0
    iget v1, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoVisibleHeight:I

    int-to-double v12, v1

    .line 307
    move-wide v10, v14

    .line 308
    move-wide/from16 v1, v20

    goto :goto_7

    .line 304
    :sswitch_1
    move-wide/from16 v1, v20

    goto :goto_7

    .line 298
    :sswitch_2
    cmpl-double v1, v18, v20

    if-ltz v1, :cond_11

    .line 299
    div-double v12, v10, v20

    move-wide/from16 v1, v20

    goto :goto_7

    .line 301
    :cond_11
    mul-double v10, v12, v20

    .line 302
    move-wide/from16 v1, v20

    goto :goto_7

    .line 292
    :sswitch_3
    cmpg-double v1, v18, v20

    if-gez v1, :cond_12

    .line 293
    div-double v12, v10, v20

    move-wide/from16 v1, v20

    goto :goto_7

    .line 295
    :cond_12
    mul-double v10, v12, v20

    .line 296
    move-wide/from16 v1, v20

    goto :goto_7

    .line 314
    .end local v20    # "ar":D
    .restart local v1    # "ar":D
    :cond_13
    mul-double v10, v12, v1

    .line 319
    :goto_7
    iget v3, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoWidth:I

    move-wide/from16 v20, v1

    .end local v1    # "ar":D
    .restart local v20    # "ar":D
    int-to-double v1, v3

    mul-double/2addr v1, v10

    iget v3, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoVisibleWidth:I

    move-wide/from16 v22, v1

    int-to-double v1, v3

    div-double v1, v22, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iput v1, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 320
    iget v1, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoHeight:I

    int-to-double v1, v1

    mul-double/2addr v1, v12

    iget v3, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoVisibleHeight:I

    move-wide/from16 v22, v1

    int-to-double v1, v3

    div-double v1, v22, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iput v1, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 321
    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    if-eqz v1, :cond_14

    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    invoke-virtual {v1, v9}, Landroid/view/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    :cond_14
    invoke-virtual {v8}, Landroid/view/View;->invalidate()V

    .line 325
    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    if-eqz v1, :cond_15

    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->invalidate()V

    .line 327
    :cond_15
    return-void

    .line 244
    .end local v4    # "consideredPortrait":Z
    .end local v10    # "dw":D
    .end local v12    # "dh":D
    .end local v14    # "vw":D
    .end local v16    # "isPrimary":Z
    .end local v17    # "isPortrait":Z
    .end local v18    # "dar":D
    .end local v20    # "ar":D
    .local v1, "isPrimary":Z
    :cond_16
    move/from16 v16, v1

    .line 246
    .end local v1    # "isPrimary":Z
    .restart local v16    # "isPrimary":Z
    :goto_8
    iput v11, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 247
    iput v11, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 248
    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    if-eqz v1, :cond_17

    .line 250
    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mSubtitlesSurface:Landroid/view/SurfaceView;

    invoke-virtual {v1, v9}, Landroid/view/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    :cond_17
    iget-object v1, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 252
    .end local v9    # "lp":Landroid/view/ViewGroup$LayoutParams;
    .local v1, "lp":Landroid/view/ViewGroup$LayoutParams;
    iput v11, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 253
    iput v11, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 254
    iget-object v2, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoSurfaceFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    iget v2, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoWidth:I

    iget v3, v0, Lorg/videolan/libvlc/VideoHelper;->mVideoHeight:I

    mul-int/2addr v2, v3

    if-nez v2, :cond_18

    invoke-direct {v0, v6, v7}, Lorg/videolan/libvlc/VideoHelper;->changeMediaPlayerLayout(II)V

    .line 256
    :cond_18
    return-void

    .line 225
    .end local v6    # "sw":I
    .end local v7    # "sh":I
    .end local v8    # "videoView":Landroid/view/View;
    .end local v16    # "isPrimary":Z
    .local v1, "isPrimary":Z
    :cond_19
    move/from16 v16, v1

    .line 228
    .end local v1    # "isPrimary":Z
    .restart local v16    # "isPrimary":Z
    return-void

    .line 214
    .end local v5    # "activity":Landroid/app/Activity;
    .end local v16    # "isPrimary":Z
    :cond_1a
    :goto_9
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_3
        0x2 -> :sswitch_2
        0x3 -> :sswitch_1
        0xc -> :sswitch_0
    .end sparse-switch
.end method
