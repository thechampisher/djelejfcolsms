.class public Lorg/videolan/libvlc/stubs/StubMediaList;
.super Lorg/videolan/libvlc/stubs/StubVLCObject;
.source "StubMediaList.java"

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IMediaList;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/videolan/libvlc/stubs/StubVLCObject<",
        "Lorg/videolan/libvlc/interfaces/IMediaList$Event;",
        ">;",
        "Lorg/videolan/libvlc/interfaces/IMediaList;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Lorg/videolan/libvlc/stubs/StubVLCObject;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 16
    const/4 v0, 0x0

    return v0
.end method

.method public getMediaAt(I)Lorg/videolan/libvlc/interfaces/IMedia;
    .locals 1
    .param p1, "index"    # I

    .line 21
    const/4 v0, 0x0

    return-object v0
.end method

.method public isLocked()Z
    .locals 1

    .line 26
    const/4 v0, 0x0

    return v0
.end method

.method public setEventListener(Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;Landroid/os/Handler;)V
    .locals 0
    .param p1, "listener"    # Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 12
    return-void
.end method
