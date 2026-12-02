.class Lorg/videolan/libvlc/util/MediaBrowser$1;
.super Ljava/lang/Object;
.source "MediaBrowser.java"

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/videolan/libvlc/util/MediaBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/videolan/libvlc/util/MediaBrowser;


# direct methods
.method constructor <init>(Lorg/videolan/libvlc/util/MediaBrowser;)V
    .locals 0
    .param p1, "this$0"    # Lorg/videolan/libvlc/util/MediaBrowser;

    .line 273
    iput-object p1, p0, Lorg/videolan/libvlc/util/MediaBrowser$1;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onEvent(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;)V
    .locals 0

    .line 273
    check-cast p1, Lorg/videolan/libvlc/interfaces/IMediaList$Event;

    invoke-virtual {p0, p1}, Lorg/videolan/libvlc/util/MediaBrowser$1;->onEvent(Lorg/videolan/libvlc/interfaces/IMediaList$Event;)V

    return-void
.end method

.method public onEvent(Lorg/videolan/libvlc/interfaces/IMediaList$Event;)V
    .locals 4
    .param p1, "event"    # Lorg/videolan/libvlc/interfaces/IMediaList$Event;

    .line 276
    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser$1;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v0}, Lorg/videolan/libvlc/util/MediaBrowser;->-$$Nest$fgetmEventListener(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object v0

    if-nez v0, :cond_0

    .line 277
    return-void

    .line 278
    :cond_0
    move-object v0, p1

    .line 280
    .local v0, "mlEvent":Lorg/videolan/libvlc/interfaces/IMediaList$Event;
    iget v1, v0, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->type:I

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 288
    :pswitch_1
    iget-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser$1;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v1}, Lorg/videolan/libvlc/util/MediaBrowser;->-$$Nest$fgetmEventListener(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object v1

    invoke-interface {v1}, Lorg/videolan/libvlc/util/MediaBrowser$EventListener;->onBrowseEnd()V

    goto :goto_0

    .line 285
    :pswitch_2
    iget-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser$1;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v1}, Lorg/videolan/libvlc/util/MediaBrowser;->-$$Nest$fgetmEventListener(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object v1

    iget v2, v0, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->index:I

    iget-object v3, v0, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->media:Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-interface {v1, v2, v3}, Lorg/videolan/libvlc/util/MediaBrowser$EventListener;->onMediaRemoved(ILorg/videolan/libvlc/interfaces/IMedia;)V

    .line 286
    goto :goto_0

    .line 282
    :pswitch_3
    iget-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser$1;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v1}, Lorg/videolan/libvlc/util/MediaBrowser;->-$$Nest$fgetmEventListener(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object v1

    iget v2, v0, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->index:I

    iget-object v3, v0, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->media:Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-interface {v1, v2, v3}, Lorg/videolan/libvlc/util/MediaBrowser$EventListener;->onMediaAdded(ILorg/videolan/libvlc/interfaces/IMedia;)V

    .line 283
    nop

    .line 290
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x200
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
