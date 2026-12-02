.class Lorg/videolan/libvlc/MediaPlayer$1;
.super Ljava/lang/Object;
.source "MediaPlayer.java"

# interfaces
.implements Lorg/videolan/libvlc/AWindow$SurfaceCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/videolan/libvlc/MediaPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/videolan/libvlc/MediaPlayer;


# direct methods
.method constructor <init>(Lorg/videolan/libvlc/MediaPlayer;)V
    .locals 0
    .param p1, "this$0"    # Lorg/videolan/libvlc/MediaPlayer;

    .line 452
    iput-object p1, p0, Lorg/videolan/libvlc/MediaPlayer$1;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfacesCreated(Lorg/videolan/libvlc/AWindow;)V
    .locals 4
    .param p1, "vout"    # Lorg/videolan/libvlc/AWindow;

    .line 455
    const/4 v0, 0x0

    .line 456
    .local v0, "play":Z
    const/4 v1, 0x0

    .line 457
    .local v1, "enableVideo":Z
    iget-object v2, p0, Lorg/videolan/libvlc/MediaPlayer$1;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    monitor-enter v2

    .line 458
    :try_start_0
    iget-object v3, p0, Lorg/videolan/libvlc/MediaPlayer$1;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    invoke-static {v3}, Lorg/videolan/libvlc/MediaPlayer;->-$$Nest$fgetmPlaying(Lorg/videolan/libvlc/MediaPlayer;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lorg/videolan/libvlc/MediaPlayer$1;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    invoke-static {v3}, Lorg/videolan/libvlc/MediaPlayer;->-$$Nest$fgetmPlayRequested(Lorg/videolan/libvlc/MediaPlayer;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 459
    const/4 v0, 0x1

    goto :goto_0

    .line 460
    :cond_0
    iget-object v3, p0, Lorg/videolan/libvlc/MediaPlayer$1;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    invoke-static {v3}, Lorg/videolan/libvlc/MediaPlayer;->-$$Nest$fgetmVoutCount(Lorg/videolan/libvlc/MediaPlayer;)I

    move-result v3

    if-nez v3, :cond_1

    .line 461
    const/4 v1, 0x1

    .line 462
    :cond_1
    :goto_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 463
    if-eqz v0, :cond_2

    .line 464
    iget-object v2, p0, Lorg/videolan/libvlc/MediaPlayer$1;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v2}, Lorg/videolan/libvlc/MediaPlayer;->play()V

    goto :goto_1

    .line 465
    :cond_2
    if-eqz v1, :cond_3

    .line 466
    iget-object v2, p0, Lorg/videolan/libvlc/MediaPlayer$1;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/videolan/libvlc/MediaPlayer;->setVideoTrackEnabled(Z)V

    .line 467
    :cond_3
    :goto_1
    return-void

    .line 462
    :catchall_0
    move-exception v3

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3
.end method

.method public onSurfacesDestroyed(Lorg/videolan/libvlc/AWindow;)V
    .locals 3
    .param p1, "vout"    # Lorg/videolan/libvlc/AWindow;

    .line 471
    const/4 v0, 0x0

    .line 472
    .local v0, "disableVideo":Z
    iget-object v1, p0, Lorg/videolan/libvlc/MediaPlayer$1;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    monitor-enter v1

    .line 473
    :try_start_0
    iget-object v2, p0, Lorg/videolan/libvlc/MediaPlayer$1;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    invoke-static {v2}, Lorg/videolan/libvlc/MediaPlayer;->-$$Nest$fgetmVoutCount(Lorg/videolan/libvlc/MediaPlayer;)I

    move-result v2

    if-lez v2, :cond_0

    .line 474
    const/4 v0, 0x1

    .line 475
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 476
    if-eqz v0, :cond_1

    .line 477
    iget-object v1, p0, Lorg/videolan/libvlc/MediaPlayer$1;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/videolan/libvlc/MediaPlayer;->setVideoTrackEnabled(Z)V

    .line 478
    :cond_1
    return-void

    .line 475
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2
.end method
