.class Lorg/videolan/libvlc/util/DisplayManager$2;
.super Ljava/lang/Object;
.source "DisplayManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/videolan/libvlc/util/DisplayManager;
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

    .line 77
    iput-object p1, p0, Lorg/videolan/libvlc/util/DisplayManager$2;->this$0:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .line 80
    iget-object v0, p0, Lorg/videolan/libvlc/util/DisplayManager$2;->this$0:Lorg/videolan/libvlc/util/DisplayManager;

    invoke-static {v0}, Lorg/videolan/libvlc/util/DisplayManager;->-$$Nest$fgetmPresentation(Lorg/videolan/libvlc/util/DisplayManager;)Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 82
    iget-object v0, p0, Lorg/videolan/libvlc/util/DisplayManager$2;->this$0:Lorg/videolan/libvlc/util/DisplayManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/videolan/libvlc/util/DisplayManager;->-$$Nest$fputmPresentation(Lorg/videolan/libvlc/util/DisplayManager;Lorg/videolan/libvlc/util/DisplayManager$SecondaryDisplay;)V

    .line 83
    iget-object v0, p0, Lorg/videolan/libvlc/util/DisplayManager$2;->this$0:Lorg/videolan/libvlc/util/DisplayManager;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lorg/videolan/libvlc/util/DisplayManager;->-$$Nest$fputmPresentationId(Lorg/videolan/libvlc/util/DisplayManager;I)V

    .line 85
    :cond_0
    return-void
.end method
