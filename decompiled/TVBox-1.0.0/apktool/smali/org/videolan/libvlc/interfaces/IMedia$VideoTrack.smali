.class public Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;
.super Lorg/videolan/libvlc/interfaces/IMedia$Track;
.source "IMedia.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/videolan/libvlc/interfaces/IMedia;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VideoTrack"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack$Projection;,
        Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack$Orientation;
    }
.end annotation


# instance fields
.field public final frameRateDen:I

.field public final frameRateNum:I

.field public final height:I

.field public final orientation:I

.field public final projection:I

.field public final sarDen:I

.field public final sarNum:I

.field public final width:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;IIIIIIII)V
    .locals 11
    .param p1, "codec"    # Ljava/lang/String;
    .param p2, "originalCodec"    # Ljava/lang/String;
    .param p3, "fourcc"    # I
    .param p4, "id"    # I
    .param p5, "profile"    # I
    .param p6, "level"    # I
    .param p7, "bitrate"    # I
    .param p8, "language"    # Ljava/lang/String;
    .param p9, "description"    # Ljava/lang/String;
    .param p10, "height"    # I
    .param p11, "width"    # I
    .param p12, "sarNum"    # I
    .param p13, "sarDen"    # I
    .param p14, "frameRateNum"    # I
    .param p15, "frameRateDen"    # I
    .param p16, "orientation"    # I
    .param p17, "projection"    # I

    .line 234
    const/4 v1, 0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lorg/videolan/libvlc/interfaces/IMedia$Track;-><init>(ILjava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;)V

    .line 235
    move/from16 v1, p10

    iput v1, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->height:I

    .line 236
    move/from16 v2, p11

    iput v2, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->width:I

    .line 237
    move/from16 v3, p12

    iput v3, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->sarNum:I

    .line 238
    move/from16 v4, p13

    iput v4, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->sarDen:I

    .line 239
    move/from16 v5, p14

    iput v5, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->frameRateNum:I

    .line 240
    move/from16 v6, p15

    iput v6, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->frameRateDen:I

    .line 241
    move/from16 v7, p16

    iput v7, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->orientation:I

    .line 242
    move/from16 v8, p17

    iput v8, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->projection:I

    .line 243
    return-void
.end method
