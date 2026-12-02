.class abstract Lorg/videolan/libvlc/VLCObject;
.super Ljava/lang/Object;
.source "VLCObject.java"

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IVLCObject;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/videolan/libvlc/interfaces/IVLCObject<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private mEventListener:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mHandler:Landroid/os/Handler;

.field final mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

.field private mInstance:J

.field private mNativeRefCount:I


# direct methods
.method protected constructor <init>()V
    .locals 3

    .line 47
    .local p0, "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mEventListener:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;

    .line 35
    iput-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mHandler:Landroid/os/Handler;

    .line 37
    const/4 v1, 0x1

    iput v1, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I

    .line 153
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lorg/videolan/libvlc/VLCObject;->mInstance:J

    .line 48
    iput-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    .line 49
    return-void
.end method

.method protected constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;)V
    .locals 2
    .param p1, "libvlc"    # Lorg/videolan/libvlc/interfaces/ILibVLC;

    .line 39
    .local p0, "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mEventListener:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;

    .line 35
    iput-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mHandler:Landroid/os/Handler;

    .line 37
    const/4 v0, 0x1

    iput v0, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I

    .line 153
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/videolan/libvlc/VLCObject;->mInstance:J

    .line 40
    iput-object p1, p0, Lorg/videolan/libvlc/VLCObject;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    .line 41
    return-void
.end method

.method protected constructor <init>(Lorg/videolan/libvlc/interfaces/IVLCObject;)V
    .locals 2
    .param p1, "parent"    # Lorg/videolan/libvlc/interfaces/IVLCObject;

    .line 43
    .local p0, "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mEventListener:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;

    .line 35
    iput-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mHandler:Landroid/os/Handler;

    .line 37
    const/4 v0, 0x1

    iput v0, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I

    .line 153
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/videolan/libvlc/VLCObject;->mInstance:J

    .line 44
    invoke-interface {p1}, Lorg/videolan/libvlc/interfaces/IVLCObject;->getLibVLC()Lorg/videolan/libvlc/interfaces/ILibVLC;

    move-result-object v0

    iput-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    .line 45
    return-void
.end method

.method private declared-synchronized dispatchEventFromNative(IJJFLjava/lang/String;)V
    .locals 6
    .param p1, "eventType"    # I
    .param p2, "arg1"    # J
    .param p4, "arg2"    # J
    .param p6, "argf1"    # F
    .param p7, "args1"    # Ljava/lang/String;

    .local p0, "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    monitor-enter p0

    .line 156
    :try_start_0
    invoke-virtual {p0}, Lorg/videolan/libvlc/VLCObject;->isReleased()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 157
    monitor-exit p0

    return-void

    .line 158
    :cond_0
    :try_start_1
    invoke-virtual/range {p0 .. p7}, Lorg/videolan/libvlc/VLCObject;->onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v1, p7

    move p7, p6

    move-wide p5, p4

    move-wide p3, p2

    move p2, p1

    move-object p1, p0

    .line 175
    .end local p1    # "eventType":I
    .end local p4    # "arg2":J
    .end local p6    # "argf1":F
    .local v0, "event":Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;, "TT;"
    .local v1, "args1":Ljava/lang/String;
    .local p2, "eventType":I
    .local p3, "arg1":J
    .local p5, "arg2":J
    .local p7, "argf1":F
    if-eqz v0, :cond_1

    :try_start_2
    iget-object v2, p1, Lorg/videolan/libvlc/VLCObject;->mEventListener:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;

    if-eqz v2, :cond_1

    iget-object v2, p1, Lorg/videolan/libvlc/VLCObject;->mHandler:Landroid/os/Handler;

    if-eqz v2, :cond_1

    .line 176
    iget-object v2, p1, Lorg/videolan/libvlc/VLCObject;->mHandler:Landroid/os/Handler;

    new-instance v3, Lorg/videolan/libvlc/VLCObject$1EventRunnable;

    iget-object v4, p1, Lorg/videolan/libvlc/VLCObject;->mEventListener:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;

    const/4 v5, 0x0

    invoke-direct {v3, p0, v4, v0, v5}, Lorg/videolan/libvlc/VLCObject$1EventRunnable;-><init>(Lorg/videolan/libvlc/VLCObject;Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;Lorg/videolan/libvlc/VLCObject-IA;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 177
    .end local p0    # "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    :cond_1
    monitor-exit p0

    return-void

    .line 155
    .end local v0    # "event":Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;, "TT;"
    .end local v1    # "args1":Ljava/lang/String;
    .end local p2    # "eventType":I
    .end local p3    # "arg1":J
    .end local p5    # "arg2":J
    .end local p7    # "argf1":F
    :catchall_0
    move-exception v0

    move-object p1, p0

    :goto_0
    move-object p2, v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p2

    :catchall_1
    move-exception v0

    goto :goto_0
.end method

.method private native nativeDetachEvents()V
.end method


# virtual methods
.method protected declared-synchronized finalize()V
    .locals 3

    .local p0, "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    monitor-enter p0

    .line 100
    :try_start_0
    invoke-virtual {p0}, Lorg/videolan/libvlc/VLCObject;->isReleased()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 102
    monitor-exit p0

    return-void

    .line 101
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "VLCObject ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") finalized but not natively released ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " refs)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 99
    .end local p0    # "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public native getInstance()J
.end method

.method public getLibVLC()Lorg/videolan/libvlc/interfaces/ILibVLC;
    .locals 1

    .line 106
    .local p0, "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    iget-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    return-object v0
.end method

.method public declared-synchronized isReleased()Z
    .locals 1

    .local p0, "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    monitor-enter p0

    .line 55
    :try_start_0
    iget v0, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 55
    .end local p0    # "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method protected abstract onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IJJF",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation
.end method

.method protected abstract onReleaseNative()V
.end method

.method public final release()V
    .locals 2

    .line 78
    .local p0, "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    const/4 v0, -0x1

    .line 79
    .local v0, "refCount":I
    monitor-enter p0

    .line 80
    :try_start_0
    iget v1, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I

    if-nez v1, :cond_0

    .line 81
    monitor-exit p0

    return-void

    .line 82
    :cond_0
    iget v1, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I

    if-lez v1, :cond_1

    .line 83
    iget v1, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I

    move v0, v1

    .line 86
    :cond_1
    if-nez v0, :cond_2

    .line 87
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lorg/videolan/libvlc/VLCObject;->setEventListener(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;)V

    .line 88
    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 89
    if-nez v0, :cond_3

    .line 91
    invoke-direct {p0}, Lorg/videolan/libvlc/VLCObject;->nativeDetachEvents()V

    .line 92
    monitor-enter p0

    .line 93
    :try_start_1
    invoke-virtual {p0}, Lorg/videolan/libvlc/VLCObject;->onReleaseNative()V

    .line 94
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 96
    :cond_3
    :goto_0
    return-void

    .line 88
    :catchall_1
    move-exception v1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public final declared-synchronized retain()Z
    .locals 2

    .local p0, "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    monitor-enter p0

    .line 63
    :try_start_0
    iget v0, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I

    if-lez v0, :cond_0

    .line 64
    iget v0, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/videolan/libvlc/VLCObject;->mNativeRefCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    monitor-exit p0

    return v1

    .line 67
    .end local p0    # "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    :cond_0
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 62
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method protected declared-synchronized setEventListener(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<",
            "TT;>;)V"
        }
    .end annotation

    .local p0, "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    .local p1, "listener":Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;, "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<TT;>;"
    monitor-enter p0

    .line 116
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1, v0}, Lorg/videolan/libvlc/VLCObject;->setEventListener(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;Landroid/os/Handler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    monitor-exit p0

    return-void

    .line 115
    .end local p0    # "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    .end local p1    # "listener":Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;, "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<TT;>;"
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected declared-synchronized setEventListener(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;Landroid/os/Handler;)V
    .locals 2
    .param p2, "handler"    # Landroid/os/Handler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<",
            "TT;>;",
            "Landroid/os/Handler;",
            ")V"
        }
    .end annotation

    .local p0, "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    .local p1, "listener":Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;, "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<TT;>;"
    monitor-enter p0

    .line 125
    :try_start_0
    iget-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 127
    .end local p0    # "this":Lorg/videolan/libvlc/VLCObject;, "Lorg/videolan/libvlc/VLCObject<TT;>;"
    :cond_0
    iput-object p1, p0, Lorg/videolan/libvlc/VLCObject;->mEventListener:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;

    .line 128
    iget-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mEventListener:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;

    if-nez v0, :cond_1

    .line 129
    iput-object v1, p0, Lorg/videolan/libvlc/VLCObject;->mHandler:Landroid/os/Handler;

    goto :goto_1

    .line 130
    :cond_1
    iget-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mHandler:Landroid/os/Handler;

    if-nez v0, :cond_3

    .line 131
    if-eqz p2, :cond_2

    move-object v0, p2

    goto :goto_0

    :cond_2
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    :goto_0
    iput-object v0, p0, Lorg/videolan/libvlc/VLCObject;->mHandler:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 132
    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    .line 124
    .end local p1    # "listener":Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;, "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<TT;>;"
    .end local p2    # "handler":Landroid/os/Handler;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
