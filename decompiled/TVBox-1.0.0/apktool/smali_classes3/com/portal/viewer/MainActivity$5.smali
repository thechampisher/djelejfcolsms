.class Lcom/portal/viewer/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/portal/viewer/MainActivity;->onBackPressed()V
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

    .line 409
    iput-object p1, p0, Lcom/portal/viewer/MainActivity$5;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 2
    .param p1, "obj"    # Ljava/lang/Object;

    .line 412
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$5;->this$0:Lcom/portal/viewer/MainActivity;

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/portal/viewer/MainActivity;->m10lambda$onBackPressed$0$comportalviewerMainActivity(Ljava/lang/String;)V

    .line 413
    return-void
.end method
