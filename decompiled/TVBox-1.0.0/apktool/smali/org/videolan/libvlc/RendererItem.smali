.class public Lorg/videolan/libvlc/RendererItem;
.super Lorg/videolan/libvlc/VLCObject;
.source "RendererItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/videolan/libvlc/RendererItem$Event;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/videolan/libvlc/VLCObject<",
        "Lorg/videolan/libvlc/RendererItem$Event;",
        ">;"
    }
.end annotation


# static fields
.field public static final LIBVLC_RENDERER_CAN_AUDIO:I = 0x1

.field public static final LIBVLC_RENDERER_CAN_VIDEO:I = 0x2


# instance fields
.field public final displayName:Ljava/lang/String;

.field final flags:I

.field final iconUrl:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field private final ref:J

.field public final type:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "iconUrl"    # Ljava/lang/String;
    .param p4, "flags"    # I
    .param p5, "ref"    # J

    .line 22
    invoke-direct {p0}, Lorg/videolan/libvlc/VLCObject;-><init>()V

    .line 23
    const/16 v0, 0x2d

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 24
    .local v1, "index":I
    iput-object p1, p0, Lorg/videolan/libvlc/RendererItem;->name:Ljava/lang/String;

    .line 25
    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    const/16 v2, 0x20

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lorg/videolan/libvlc/RendererItem;->displayName:Ljava/lang/String;

    .line 26
    iput-object p2, p0, Lorg/videolan/libvlc/RendererItem;->type:Ljava/lang/String;

    .line 27
    iput-object p3, p0, Lorg/videolan/libvlc/RendererItem;->iconUrl:Ljava/lang/String;

    .line 28
    iput p4, p0, Lorg/videolan/libvlc/RendererItem;->flags:I

    .line 29
    iput-wide p5, p0, Lorg/videolan/libvlc/RendererItem;->ref:J

    .line 30
    return-void
.end method

.method private native nativeReleaseItem()V
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4
    .param p1, "obj"    # Ljava/lang/Object;

    .line 34
    instance-of v0, p1, Lorg/videolan/libvlc/RendererItem;

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lorg/videolan/libvlc/RendererItem;->ref:J

    move-object v2, p1

    check-cast v2, Lorg/videolan/libvlc/RendererItem;

    iget-wide v2, v2, Lorg/videolan/libvlc/RendererItem;->ref:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public bridge synthetic getInstance()J
    .locals 2

    .line 7
    invoke-super {p0}, Lorg/videolan/libvlc/VLCObject;->getInstance()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getLibVLC()Lorg/videolan/libvlc/interfaces/ILibVLC;
    .locals 1

    .line 7
    invoke-super {p0}, Lorg/videolan/libvlc/VLCObject;->getLibVLC()Lorg/videolan/libvlc/interfaces/ILibVLC;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic isReleased()Z
    .locals 1

    .line 7
    invoke-super {p0}, Lorg/videolan/libvlc/VLCObject;->isReleased()Z

    move-result v0

    return v0
.end method

.method protected onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/RendererItem$Event;
    .locals 1
    .param p1, "eventType"    # I
    .param p2, "arg1"    # J
    .param p4, "arg2"    # J
    .param p6, "argf1"    # F
    .param p7, "args1"    # Ljava/lang/String;

    .line 39
    new-instance v0, Lorg/videolan/libvlc/RendererItem$Event;

    invoke-direct {v0, p1}, Lorg/videolan/libvlc/RendererItem$Event;-><init>(I)V

    return-object v0
.end method

.method protected bridge synthetic onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;
    .locals 0

    .line 7
    invoke-virtual/range {p0 .. p7}, Lorg/videolan/libvlc/RendererItem;->onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/RendererItem$Event;

    move-result-object p1

    return-object p1
.end method

.method protected onReleaseNative()V
    .locals 0

    .line 44
    invoke-direct {p0}, Lorg/videolan/libvlc/RendererItem;->nativeReleaseItem()V

    .line 45
    return-void
.end method
