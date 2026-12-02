.class Lcom/portal/viewer/MainActivity$NativeBridge$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/portal/viewer/MainActivity$NativeBridge;->resume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/portal/viewer/MainActivity$NativeBridge;


# direct methods
.method constructor <init>(Lcom/portal/viewer/MainActivity$NativeBridge;)V
    .locals 0
    .param p1, "this$1"    # Lcom/portal/viewer/MainActivity$NativeBridge;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 256
    iput-object p1, p0, Lcom/portal/viewer/MainActivity$NativeBridge$5;->this$1:Lcom/portal/viewer/MainActivity$NativeBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 259
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge$5;->this$1:Lcom/portal/viewer/MainActivity$NativeBridge;

    invoke-virtual {v0}, Lcom/portal/viewer/MainActivity$NativeBridge;->m14lambda$resume$0$comportalviewerMainActivity$NativeBridge()V

    .line 260
    return-void
.end method
