.class Lcom/portal/viewer/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/portal/viewer/MainActivity;->m7lambda$initializeVlc$0$comportalviewerMainActivity(Lorg/videolan/libvlc/MediaPlayer$Event;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/portal/viewer/MainActivity;

.field final synthetic val$event:Lorg/videolan/libvlc/MediaPlayer$Event;


# direct methods
.method constructor <init>(Lcom/portal/viewer/MainActivity;Lorg/videolan/libvlc/MediaPlayer$Event;)V
    .locals 0
    .param p1, "this$0"    # Lcom/portal/viewer/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 113
    iput-object p2, p0, Lcom/portal/viewer/MainActivity$3;->val$event:Lorg/videolan/libvlc/MediaPlayer$Event;

    iput-object p1, p0, Lcom/portal/viewer/MainActivity$3;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$3;->this$0:Lcom/portal/viewer/MainActivity;

    iget-object v1, p0, Lcom/portal/viewer/MainActivity$3;->val$event:Lorg/videolan/libvlc/MediaPlayer$Event;

    invoke-virtual {v0, v1}, Lcom/portal/viewer/MainActivity;->m8lambda$initializeVlc$1$comportalviewerMainActivity(Lorg/videolan/libvlc/MediaPlayer$Event;)V

    .line 117
    return-void
.end method
