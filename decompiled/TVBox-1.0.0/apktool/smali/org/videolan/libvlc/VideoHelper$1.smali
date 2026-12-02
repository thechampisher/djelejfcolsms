.class Lorg/videolan/libvlc/VideoHelper$1;
.super Ljava/lang/Object;
.source "VideoHelper.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/videolan/libvlc/VideoHelper;->attachViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final runnable:Ljava/lang/Runnable;

.field final synthetic this$0:Lorg/videolan/libvlc/VideoHelper;


# direct methods
.method constructor <init>(Lorg/videolan/libvlc/VideoHelper;)V
    .locals 1
    .param p1, "this$0"    # Lorg/videolan/libvlc/VideoHelper;

    .line 100
    iput-object p1, p0, Lorg/videolan/libvlc/VideoHelper$1;->this$0:Lorg/videolan/libvlc/VideoHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    new-instance v0, Lorg/videolan/libvlc/VideoHelper$1$1;

    invoke-direct {v0, p0}, Lorg/videolan/libvlc/VideoHelper$1$1;-><init>(Lorg/videolan/libvlc/VideoHelper$1;)V

    iput-object v0, p0, Lorg/videolan/libvlc/VideoHelper$1;->runnable:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I
    .param p6, "oldLeft"    # I
    .param p7, "oldTop"    # I
    .param p8, "oldRight"    # I
    .param p9, "oldBottom"    # I

    .line 110
    if-ne p2, p6, :cond_0

    if-ne p3, p7, :cond_0

    if-ne p4, p8, :cond_0

    if-eq p5, p9, :cond_1

    .line 111
    :cond_0
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper$1;->this$0:Lorg/videolan/libvlc/VideoHelper;

    invoke-static {v0}, Lorg/videolan/libvlc/VideoHelper;->-$$Nest$fgetmHandler(Lorg/videolan/libvlc/VideoHelper;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper$1;->runnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 112
    iget-object v0, p0, Lorg/videolan/libvlc/VideoHelper$1;->this$0:Lorg/videolan/libvlc/VideoHelper;

    invoke-static {v0}, Lorg/videolan/libvlc/VideoHelper;->-$$Nest$fgetmHandler(Lorg/videolan/libvlc/VideoHelper;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lorg/videolan/libvlc/VideoHelper$1;->runnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 114
    :cond_1
    return-void
.end method
