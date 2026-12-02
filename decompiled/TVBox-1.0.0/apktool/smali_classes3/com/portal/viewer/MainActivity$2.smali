.class Lcom/portal/viewer/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lorg/videolan/libvlc/MediaPlayer$EventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/portal/viewer/MainActivity;->initializeVlc()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/portal/viewer/MainActivity;


# direct methods
.method constructor <init>(Lcom/portal/viewer/MainActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/portal/viewer/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcom/portal/viewer/MainActivity$2;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onEvent(Lorg/videolan/libvlc/MediaPlayer$Event;)V
    .locals 1
    .param p1, "abstractVLCEvent"    # Lorg/videolan/libvlc/MediaPlayer$Event;

    .line 102
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$2;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-virtual {v0, p1}, Lcom/portal/viewer/MainActivity;->m7lambda$initializeVlc$0$comportalviewerMainActivity(Lorg/videolan/libvlc/MediaPlayer$Event;)V

    .line 103
    return-void
.end method

.method public bridge synthetic onEvent(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 99
    check-cast p1, Lorg/videolan/libvlc/MediaPlayer$Event;

    invoke-virtual {p0, p1}, Lcom/portal/viewer/MainActivity$2;->onEvent(Lorg/videolan/libvlc/MediaPlayer$Event;)V

    return-void
.end method
