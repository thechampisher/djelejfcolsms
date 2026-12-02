.class Lorg/videolan/libvlc/util/DisplayManager$4;
.super Landroid/media/MediaRouter$SimpleCallback;
.source "DisplayManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/videolan/libvlc/util/DisplayManager;->setMediaRouterCallback()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/videolan/libvlc/util/DisplayManager;


# direct methods
.method constructor <init>(Lorg/videolan/libvlc/util/DisplayManager;)V
    .locals 0
    .param p1, "this$0"    # Lorg/videolan/libvlc/util/DisplayManager;

    .line 143
    iput-object p1, p0, Lorg/videolan/libvlc/util/DisplayManager$4;->this$0:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-direct {p0}, Landroid/media/MediaRouter$SimpleCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onRoutePresentationDisplayChanged(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V
    .locals 3
    .param p1, "router"    # Landroid/media/MediaRouter;
    .param p2, "info"    # Landroid/media/MediaRouter$RouteInfo;

    .line 147
    invoke-virtual {p2}, Landroid/media/MediaRouter$RouteInfo;->getPresentationDisplay()Landroid/view/Display;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Landroid/media/MediaRouter$RouteInfo;->getPresentationDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 148
    .local v0, "newDisplayId":I
    :goto_0
    iget-object v2, p0, Lorg/videolan/libvlc/util/DisplayManager$4;->this$0:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-static {v2}, Lorg/videolan/libvlc/util/DisplayManager;->-$$Nest$fgetmPresentationId(Lorg/videolan/libvlc/util/DisplayManager;)I

    move-result v2

    if-ne v0, v2, :cond_1

    return-void

    .line 149
    :cond_1
    iget-object v2, p0, Lorg/videolan/libvlc/util/DisplayManager$4;->this$0:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-static {v2, v0}, Lorg/videolan/libvlc/util/DisplayManager;->-$$Nest$fputmPresentationId(Lorg/videolan/libvlc/util/DisplayManager;I)V

    .line 150
    nop

    .line 151
    iget-object v2, p0, Lorg/videolan/libvlc/util/DisplayManager$4;->this$0:Lorg/videolan/libvlc/util/DisplayManager;

    .line 150
    if-ne v0, v1, :cond_2

    invoke-static {v2}, Lorg/videolan/libvlc/util/DisplayManager;->-$$Nest$mremovePresentation(Lorg/videolan/libvlc/util/DisplayManager;)V

    goto :goto_1

    .line 151
    :cond_2
    invoke-static {v2}, Lorg/videolan/libvlc/util/DisplayManager;->-$$Nest$mupdateDisplayType(Lorg/videolan/libvlc/util/DisplayManager;)V

    .line 152
    :goto_1
    return-void
.end method
