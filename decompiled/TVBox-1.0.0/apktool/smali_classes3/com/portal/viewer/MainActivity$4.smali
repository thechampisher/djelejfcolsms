.class Lcom/portal/viewer/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/portal/viewer/MainActivity;

.field final synthetic val$event:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/portal/viewer/MainActivity;Ljava/lang/String;)V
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

    .line 153
    iput-object p2, p0, Lcom/portal/viewer/MainActivity$4;->val$event:Ljava/lang/String;

    iput-object p1, p0, Lcom/portal/viewer/MainActivity$4;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 156
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$4;->this$0:Lcom/portal/viewer/MainActivity;

    iget-object v1, p0, Lcom/portal/viewer/MainActivity$4;->val$event:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/portal/viewer/MainActivity;->m9lambda$notifyPage$0$comportalviewerMainActivity(Ljava/lang/String;)V

    .line 157
    return-void
.end method
