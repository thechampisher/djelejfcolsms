.class public final synthetic Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/portal/viewer/SplashActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/portal/viewer/SplashActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda5;->f$0:Lcom/portal/viewer/SplashActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/portal/viewer/SplashActivity$$ExternalSyntheticLambda5;->f$0:Lcom/portal/viewer/SplashActivity;

    invoke-virtual {v0}, Lcom/portal/viewer/SplashActivity;->lambda$finishIfReady$0$com-portal-viewer-SplashActivity()V

    return-void
.end method
