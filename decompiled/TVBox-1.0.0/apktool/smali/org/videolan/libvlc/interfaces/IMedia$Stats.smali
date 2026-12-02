.class public Lorg/videolan/libvlc/interfaces/IMedia$Stats;
.super Ljava/lang/Object;
.source "IMedia.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/videolan/libvlc/interfaces/IMedia;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Stats"
.end annotation


# instance fields
.field public final decodedAudio:I

.field public final decodedVideo:I

.field public final demuxBitrate:F

.field public final demuxCorrupted:I

.field public final demuxDiscontinuity:I

.field public final demuxReadBytes:I

.field public final displayedPictures:I

.field public final inputBitrate:F

.field public final lostAbuffers:I

.field public final lostPictures:I

.field public final playedAbuffers:I

.field public final readBytes:I

.field public final sendBitrate:F

.field public final sentBytes:I

.field public final sentPackets:I


# direct methods
.method public constructor <init>(IFIFIIIIIIIIIIF)V
    .locals 16
    .param p1, "readBytes"    # I
    .param p2, "inputBitrate"    # F
    .param p3, "demuxReadBytes"    # I
    .param p4, "demuxBitrate"    # F
    .param p5, "demuxCorrupted"    # I
    .param p6, "demuxDiscontinuity"    # I
    .param p7, "decodedVideo"    # I
    .param p8, "decodedAudio"    # I
    .param p9, "displayedPictures"    # I
    .param p10, "lostPictures"    # I
    .param p11, "playedAbuffers"    # I
    .param p12, "lostAbuffers"    # I
    .param p13, "sentPackets"    # I
    .param p14, "sentBytes"    # I
    .param p15, "sendBitrate"    # F

    .line 322
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 323
    move/from16 v1, p1

    iput v1, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->readBytes:I

    .line 324
    move/from16 v2, p2

    iput v2, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->inputBitrate:F

    .line 325
    move/from16 v3, p3

    iput v3, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->demuxReadBytes:I

    .line 326
    move/from16 v4, p4

    iput v4, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->demuxBitrate:F

    .line 327
    move/from16 v5, p5

    iput v5, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->demuxCorrupted:I

    .line 328
    move/from16 v6, p6

    iput v6, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->demuxDiscontinuity:I

    .line 329
    move/from16 v7, p7

    iput v7, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->decodedVideo:I

    .line 330
    move/from16 v8, p8

    iput v8, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->decodedAudio:I

    .line 331
    move/from16 v9, p9

    iput v9, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->displayedPictures:I

    .line 332
    move/from16 v10, p10

    iput v10, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->lostPictures:I

    .line 333
    move/from16 v11, p11

    iput v11, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->playedAbuffers:I

    .line 334
    move/from16 v12, p12

    iput v12, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->lostAbuffers:I

    .line 335
    move/from16 v13, p13

    iput v13, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->sentPackets:I

    .line 336
    move/from16 v14, p14

    iput v14, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->sentBytes:I

    .line 337
    move/from16 v15, p15

    iput v15, v0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->sendBitrate:F

    .line 338
    return-void
.end method
