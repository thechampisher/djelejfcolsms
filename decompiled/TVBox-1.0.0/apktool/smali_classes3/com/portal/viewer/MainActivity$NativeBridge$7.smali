.class Lcom/portal/viewer/MainActivity$NativeBridge$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/portal/viewer/MainActivity$NativeBridge;->seekTo(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/portal/viewer/MainActivity$NativeBridge;

.field final synthetic val$milliseconds:J


# direct methods
.method constructor <init>(Lcom/portal/viewer/MainActivity$NativeBridge;J)V
    .locals 0
    .param p1, "this$1"    # Lcom/portal/viewer/MainActivity$NativeBridge;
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

    .line 297
    iput-wide p2, p0, Lcom/portal/viewer/MainActivity$NativeBridge$7;->val$milliseconds:J

    iput-object p1, p0, Lcom/portal/viewer/MainActivity$NativeBridge$7;->this$1:Lcom/portal/viewer/MainActivity$NativeBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 300
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge$7;->this$1:Lcom/portal/viewer/MainActivity$NativeBridge;

    iget-wide v1, p0, Lcom/portal/viewer/MainActivity$NativeBridge$7;->val$milliseconds:J

    invoke-virtual {v0, v1, v2}, Lcom/portal/viewer/MainActivity$NativeBridge;->m16lambda$seekTo$0$comportalviewerMainActivity$NativeBridge(J)V

    .line 301
    return-void
.end method
