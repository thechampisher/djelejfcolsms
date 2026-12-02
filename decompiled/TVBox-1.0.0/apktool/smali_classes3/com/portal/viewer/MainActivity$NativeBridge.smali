.class Lcom/portal/viewer/MainActivity$NativeBridge;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/portal/viewer/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "NativeBridge"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/portal/viewer/MainActivity;


# direct methods
.method private constructor <init>(Lcom/portal/viewer/MainActivity;)V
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

    .line 171
    iput-object p1, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    return-void
.end method

.method synthetic constructor <init>(Lcom/portal/viewer/MainActivity;Lcom/portal/viewer/MainActivity-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/portal/viewer/MainActivity$NativeBridge;-><init>(Lcom/portal/viewer/MainActivity;)V

    return-void
.end method


# virtual methods
.method public exitApp()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-virtual {v0}, Lcom/portal/viewer/MainActivity;->finish()V

    return-void
.end method

.method public getLength()J
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 328
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    if-nez v0, :cond_0

    .line 329
    const-wide/16 v0, 0x0

    return-wide v0

    .line 331
    :cond_0
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTime()J
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 320
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    if-nez v0, :cond_0

    .line 321
    const-wide/16 v0, 0x0

    return-wide v0

    .line 323
    :cond_0
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public isPlaying()Z
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 336
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method m11lambda$pause$0$comportalviewerMainActivity$NativeBridge()V
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 250
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->pause()V

    .line 252
    :cond_0
    return-void
.end method

.method m12lambda$play$0$comportalviewerMainActivity$NativeBridge(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "headers"    # Ljava/lang/String;

    .line 186
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lcom/portal/viewer/MainActivity;->playUrl(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 187
    return-void
.end method

.method m13xd9f35756(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "headers"    # Ljava/lang/String;

    .line 206
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1}, Lcom/portal/viewer/MainActivity;->playUrl(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 207
    return-void
.end method

.method m14lambda$resume$0$comportalviewerMainActivity$NativeBridge()V
    .locals 1

    .line 266
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 267
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->play()V

    .line 269
    :cond_0
    return-void
.end method

.method m15lambda$seekBy$0$comportalviewerMainActivity$NativeBridge(J)V
    .locals 8
    .param p1, "milliseconds"    # J

    .line 283
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    if-nez v0, :cond_0

    .line 284
    return-void

    .line 286
    :cond_0
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getTime()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 287
    .local v0, "current":J
    iget-object v4, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v4}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v4

    invoke-virtual {v4}, Lorg/videolan/libvlc/MediaPlayer;->getLength()J

    move-result-wide v4

    .line 288
    .local v4, "length":J
    add-long v6, v0, p1

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 289
    .local v6, "target":J
    cmp-long v2, v4, v2

    if-lez v2, :cond_1

    .line 290
    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    .line 292
    :cond_1
    iget-object v2, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v2}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v2

    invoke-virtual {v2, v6, v7}, Lorg/videolan/libvlc/MediaPlayer;->setTime(J)J

    .line 293
    return-void
.end method

.method m16lambda$seekTo$0$comportalviewerMainActivity$NativeBridge(J)V
    .locals 6
    .param p1, "milliseconds"    # J

    .line 307
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    if-nez v0, :cond_0

    .line 308
    return-void

    .line 310
    :cond_0
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 311
    .local v2, "target":J
    iget-object v4, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v4}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v4

    invoke-virtual {v4}, Lorg/videolan/libvlc/MediaPlayer;->getLength()J

    move-result-wide v4

    .line 312
    .local v4, "length":J
    cmp-long v0, v4, v0

    if-lez v0, :cond_1

    .line 313
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    .line 315
    :cond_1
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Lorg/videolan/libvlc/MediaPlayer;->setTime(J)J

    .line 316
    return-void
.end method

.method m17lambda$stop$0$comportalviewerMainActivity$NativeBridge()V
    .locals 2

    .line 231
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 232
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    invoke-static {v0}, Lcom/portal/viewer/MainActivity;->-$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    .line 234
    :cond_0
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    const-string v1, "stopped"

    invoke-virtual {v0, v1}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    .line 235
    return-void
.end method

.method public pause()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 239
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    new-instance v1, Lcom/portal/viewer/MainActivity$NativeBridge$4;

    invoke-direct {v1, p0}, Lcom/portal/viewer/MainActivity$NativeBridge$4;-><init>(Lcom/portal/viewer/MainActivity$NativeBridge;)V

    invoke-virtual {v0, v1}, Lcom/portal/viewer/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 245
    return-void
.end method

.method public play(Ljava/lang/String;)V
    .locals 2
    .param p1, "url"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 176
    const-string v0, "{}"

    const-string v1, "auto"

    invoke-virtual {p0, p1, v0, v1}, Lcom/portal/viewer/MainActivity$NativeBridge;->play(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    return-void
.end method

.method public play(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "headers"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 181
    const-string v0, "auto"

    invoke-virtual {p0, p1, p2, v0}, Lcom/portal/viewer/MainActivity$NativeBridge;->play(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    return-void
.end method

.method public play(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "headers"    # Ljava/lang/String;
    .param p3, "streamType"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 191
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    new-instance v1, Lcom/portal/viewer/MainActivity$NativeBridge$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/portal/viewer/MainActivity$NativeBridge$1;-><init>(Lcom/portal/viewer/MainActivity$NativeBridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/portal/viewer/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 197
    return-void
.end method

.method public playSoftware(Ljava/lang/String;)V
    .locals 1
    .param p1, "url"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 201
    const-string v0, "{}"

    invoke-virtual {p0, p1, v0}, Lcom/portal/viewer/MainActivity$NativeBridge;->playSoftware(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    return-void
.end method

.method public playSoftware(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "headers"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 211
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    new-instance v1, Lcom/portal/viewer/MainActivity$NativeBridge$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/portal/viewer/MainActivity$NativeBridge$2;-><init>(Lcom/portal/viewer/MainActivity$NativeBridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/portal/viewer/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 217
    return-void
.end method

.method public resume()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 256
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    new-instance v1, Lcom/portal/viewer/MainActivity$NativeBridge$5;

    invoke-direct {v1, p0}, Lcom/portal/viewer/MainActivity$NativeBridge$5;-><init>(Lcom/portal/viewer/MainActivity$NativeBridge;)V

    invoke-virtual {v0, v1}, Lcom/portal/viewer/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 262
    return-void
.end method

.method public seekBy(J)V
    .locals 2
    .param p1, "milliseconds"    # J
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 273
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    new-instance v1, Lcom/portal/viewer/MainActivity$NativeBridge$6;

    invoke-direct {v1, p0, p1, p2}, Lcom/portal/viewer/MainActivity$NativeBridge$6;-><init>(Lcom/portal/viewer/MainActivity$NativeBridge;J)V

    invoke-virtual {v0, v1}, Lcom/portal/viewer/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 279
    return-void
.end method

.method public seekTo(J)V
    .locals 2
    .param p1, "milliseconds"    # J
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 297
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    new-instance v1, Lcom/portal/viewer/MainActivity$NativeBridge$7;

    invoke-direct {v1, p0, p1, p2}, Lcom/portal/viewer/MainActivity$NativeBridge$7;-><init>(Lcom/portal/viewer/MainActivity$NativeBridge;J)V

    invoke-virtual {v0, v1}, Lcom/portal/viewer/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 303
    return-void
.end method

.method public stop()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 221
    iget-object v0, p0, Lcom/portal/viewer/MainActivity$NativeBridge;->this$0:Lcom/portal/viewer/MainActivity;

    new-instance v1, Lcom/portal/viewer/MainActivity$NativeBridge$3;

    invoke-direct {v1, p0}, Lcom/portal/viewer/MainActivity$NativeBridge$3;-><init>(Lcom/portal/viewer/MainActivity$NativeBridge;)V

    invoke-virtual {v0, v1}, Lcom/portal/viewer/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 227
    return-void
.end method
