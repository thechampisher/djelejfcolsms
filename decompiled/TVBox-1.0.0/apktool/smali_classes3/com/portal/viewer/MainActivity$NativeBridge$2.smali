.class Lcom/portal/viewer/MainActivity$NativeBridge$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/portal/viewer/MainActivity$NativeBridge;->playSoftware(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/portal/viewer/MainActivity$NativeBridge;

.field final synthetic val$headers:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/portal/viewer/MainActivity$NativeBridge;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$1"    # Lcom/portal/viewer/MainActivity$NativeBridge;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 211
    iput-object p2, p0, Lcom/portal/viewer/MainActivity$NativeBridge$2;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcom/portal/viewer/MainActivity$NativeBridge$2;->val$headers:Ljava/lang/String;

    iput-object p1, p0, Lcom/portal/viewer/MainActivity$NativeBridge$2;->this$1:Lcom/portal/viewer/MainActivity$NativeBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 214
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge$2;->this$1:Lcom/portal/viewer/MainActivity$NativeBridge;

    iget-object v1, p0, Lcom/portal/viewer/MainActivity$NativeBridge$2;->val$url:Ljava/lang/String;

    iget-object v2, p0, Lcom/portal/viewer/MainActivity$NativeBridge$2;->val$headers:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/portal/viewer/MainActivity$NativeBridge;->m13xd9f35756(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    return-void
.end method
