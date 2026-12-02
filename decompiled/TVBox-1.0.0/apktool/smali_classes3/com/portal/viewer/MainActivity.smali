.class public Lcom/portal/viewer/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/portal/viewer/MainActivity$NativeBridge;
    }
.end annotation


# static fields
.field private static final HOST:Ljava/lang/String; = "portal-gateway.githuba85.workers.dev"


# instance fields
.field private closing:Z

.field private final immersiveFlags:I

.field private libVLC:Lorg/videolan/libvlc/LibVLC;

.field private player:Lorg/videolan/libvlc/MediaPlayer;

.field private playerView:Lorg/videolan/libvlc/util/VLCVideoLayout;

.field private root:Landroid/widget/FrameLayout;

.field private web:Landroid/webkit/WebView;


# direct methods
.method static bridge synthetic -$$Nest$fgetplayer(Lcom/portal/viewer/MainActivity;)Lorg/videolan/libvlc/MediaPlayer;
    .locals 0

    iget-object p0, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 29
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/portal/viewer/MainActivity;->closing:Z

    .line 30
    const/16 v0, 0x1706

    iput v0, p0, Lcom/portal/viewer/MainActivity;->immersiveFlags:I

    return-void
.end method

.method private immersive()V
    .locals 2

    .line 38
    invoke-virtual {p0}, Lcom/portal/viewer/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 39
    return-void
.end method

.method private initializeVlc()V
    .locals 6

    .line 90
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 91
    .local v0, "options":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "--no-drop-late-frames"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    const-string v1, "--no-skip-frames"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    const-string v1, "--avcodec-hw=any"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    const-string v1, "--network-caching=1500"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    const-string v1, "--http-reconnect"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    new-instance v1, Lorg/videolan/libvlc/LibVLC;

    invoke-direct {v1, p0, v0}, Lorg/videolan/libvlc/LibVLC;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v1, p0, Lcom/portal/viewer/MainActivity;->libVLC:Lorg/videolan/libvlc/LibVLC;

    .line 97
    new-instance v1, Lorg/videolan/libvlc/MediaPlayer;

    iget-object v2, p0, Lcom/portal/viewer/MainActivity;->libVLC:Lorg/videolan/libvlc/LibVLC;

    invoke-direct {v1, v2}, Lorg/videolan/libvlc/MediaPlayer;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;)V

    iput-object v1, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    .line 98
    iget-object v1, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    iget-object v2, p0, Lcom/portal/viewer/MainActivity;->playerView:Lorg/videolan/libvlc/util/VLCVideoLayout;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Lorg/videolan/libvlc/MediaPlayer;->attachViews(Lorg/videolan/libvlc/util/VLCVideoLayout;Lorg/videolan/libvlc/util/DisplayManager;ZZ)V

    .line 99
    iget-object v1, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    new-instance v2, Lcom/portal/viewer/MainActivity$2;

    invoke-direct {v2, p0}, Lcom/portal/viewer/MainActivity$2;-><init>(Lcom/portal/viewer/MainActivity;)V

    invoke-virtual {v1, v2}, Lorg/videolan/libvlc/MediaPlayer;->setEventListener(Lorg/videolan/libvlc/MediaPlayer$EventListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 108
    .end local v0    # "options":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    goto :goto_0

    .line 105
    :catch_0
    move-exception v0

    .line 106
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "LibVLCPlayback"

    const-string v2, "LibVLC ba\u015flat\u0131lamad\u0131"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    const-string v1, "error"

    invoke-virtual {p0, v1}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    .line 109
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private playUrl(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "address"    # Ljava/lang/String;
    .param p2, "headersJson"    # Ljava/lang/String;

    .line 341
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/portal/viewer/MainActivity;->playUrl(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 342
    return-void
.end method


# virtual methods
.method m10lambda$onBackPressed$0$comportalviewerMainActivity(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method m7lambda$initializeVlc$0$comportalviewerMainActivity(Lorg/videolan/libvlc/MediaPlayer$Event;)V
    .locals 1
    .param p1, "event"    # Lorg/videolan/libvlc/MediaPlayer$Event;

    .line 113
    new-instance v0, Lcom/portal/viewer/MainActivity$3;

    invoke-direct {v0, p0, p1}, Lcom/portal/viewer/MainActivity$3;-><init>(Lcom/portal/viewer/MainActivity;Lorg/videolan/libvlc/MediaPlayer$Event;)V

    invoke-virtual {p0, v0}, Lcom/portal/viewer/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 119
    return-void
.end method

.method m8lambda$initializeVlc$1$comportalviewerMainActivity(Lorg/videolan/libvlc/MediaPlayer$Event;)V
    .locals 3
    .param p1, "event"    # Lorg/videolan/libvlc/MediaPlayer$Event;

    .line 123
    iget-boolean v0, p0, Lcom/portal/viewer/MainActivity;->closing:Z

    if-eqz v0, :cond_0

    .line 124
    return-void

    .line 126
    :cond_0
    iget v0, p1, Lorg/videolan/libvlc/MediaPlayer$Event;->type:I

    const/16 v1, 0x102

    const-string v2, "buffering"

    if-ne v0, v1, :cond_1

    .line 127
    invoke-virtual {p0, v2}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    .line 128
    return-void

    .line 130
    :cond_1
    iget v0, p1, Lorg/videolan/libvlc/MediaPlayer$Event;->type:I

    const/16 v1, 0x103

    if-ne v0, v1, :cond_2

    .line 131
    invoke-virtual {p0, v2}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    .line 132
    return-void

    .line 134
    :cond_2
    iget v0, p1, Lorg/videolan/libvlc/MediaPlayer$Event;->type:I

    const/16 v1, 0x104

    if-ne v0, v1, :cond_3

    .line 135
    const-string v0, "playing"

    invoke-virtual {p0, v0}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    .line 136
    const-string v0, "video"

    invoke-virtual {p0, v0}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    .line 137
    return-void

    .line 139
    :cond_3
    iget v0, p1, Lorg/videolan/libvlc/MediaPlayer$Event;->type:I

    const/16 v1, 0x105

    if-ne v0, v1, :cond_4

    .line 140
    const-string v0, "paused"

    invoke-virtual {p0, v0}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    .line 141
    return-void

    .line 143
    :cond_4
    iget v0, p1, Lorg/videolan/libvlc/MediaPlayer$Event;->type:I

    const/16 v1, 0x10a

    if-ne v0, v1, :cond_5

    .line 144
    const-string v0, "LibVLCPlayback"

    const-string v1, "Yay\u0131n a\u00e7\u0131lamad\u0131"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    const-string v0, "error"

    invoke-virtual {p0, v0}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    goto :goto_0

    .line 146
    :cond_5
    iget v0, p1, Lorg/videolan/libvlc/MediaPlayer$Event;->type:I

    const/16 v1, 0x109

    if-eq v0, v1, :cond_6

    iget v0, p1, Lorg/videolan/libvlc/MediaPlayer$Event;->type:I

    const/16 v1, 0x106

    if-ne v0, v1, :cond_7

    .line 147
    :cond_6
    const-string v0, "stopped"

    invoke-virtual {p0, v0}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    .line 149
    :cond_7
    :goto_0
    return-void
.end method

.method m9lambda$notifyPage$0$comportalviewerMainActivity(Ljava/lang/String;)V
    .locals 3
    .param p1, "event"    # Ljava/lang/String;

    .line 163
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/portal/viewer/MainActivity;->closing:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "if(window.onNativeVlcEvent)window.onNativeVlcEvent(\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\');"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 167
    return-void

    .line 164
    :cond_1
    :goto_0
    return-void
.end method

.method public notifyPage(Ljava/lang/String;)V
    .locals 1
    .param p1, "event"    # Ljava/lang/String;

    .line 153
    new-instance v0, Lcom/portal/viewer/MainActivity$4;

    invoke-direct {v0, p0, p1}, Lcom/portal/viewer/MainActivity$4;-><init>(Lcom/portal/viewer/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/portal/viewer/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 159
    return-void
.end method

.method public onBackPressed()V
    .locals 3

    iget-boolean v0, p0, Lcom/portal/viewer/MainActivity;->closing:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/portal/viewer/MainActivity$5;

    invoke-direct {v1, p0}, Lcom/portal/viewer/MainActivity$5;-><init>(Lcom/portal/viewer/MainActivity;)V

    const-string v2, "(function(){if(typeof window.portalHandleBack===\'function\'){window.portalHandleBack();return true;}return false;})()"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "state"    # Landroid/os/Bundle;

    .line 43
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 44
    invoke-virtual {p0}, Lcom/portal/viewer/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 45
    invoke-direct {p0}, Lcom/portal/viewer/MainActivity;->immersive()V

    .line 46
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/portal/viewer/MainActivity;->root:Landroid/widget/FrameLayout;

    .line 47
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->root:Landroid/widget/FrameLayout;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 48
    new-instance v0, Lorg/videolan/libvlc/util/VLCVideoLayout;

    invoke-direct {v0, p0}, Lorg/videolan/libvlc/util/VLCVideoLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/portal/viewer/MainActivity;->playerView:Lorg/videolan/libvlc/util/VLCVideoLayout;

    .line 49
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/portal/viewer/MainActivity;->playerView:Lorg/videolan/libvlc/util/VLCVideoLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    invoke-direct {p0}, Lcom/portal/viewer/MainActivity;->initializeVlc()V

    .line 51
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    .line 52
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 53
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v2, 0x2

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4}, Landroid/webkit/WebView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 54
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 55
    .local v0, "settings":Landroid/webkit/WebSettings;
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 56
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 57
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 58
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 59
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 60
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 61
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    iget-object v5, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1, v5, v2}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 62
    iget-object v1, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Lcom/portal/viewer/MainActivity$NativeBridge;

    invoke-direct {v2, p0, v4}, Lcom/portal/viewer/MainActivity$NativeBridge;-><init>(Lcom/portal/viewer/MainActivity;Lcom/portal/viewer/MainActivity-IA;)V

    const-string v4, "NativeVLC"

    invoke-virtual {v1, v2, v4}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    iget-object v1, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Landroid/webkit/WebChromeClient;

    invoke-direct {v2}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 64
    iget-object v1, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Lcom/portal/viewer/MainActivity$1;

    invoke-direct {v2, p0}, Lcom/portal/viewer/MainActivity$1;-><init>(Lcom/portal/viewer/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 82
    iget-object v1, p0, Lcom/portal/viewer/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    iget-object v1, p0, Lcom/portal/viewer/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1}, Lcom/portal/viewer/MainActivity;->setContentView(Landroid/view/View;)V

    .line 84
    invoke-direct {p0}, Lcom/portal/viewer/MainActivity;->immersive()V

    .line 85
    iget-object v1, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    const-string v2, "https://portal-gateway.githuba85.workers.dev/"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 86
    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 441
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/portal/viewer/MainActivity;->closing:Z

    .line 442
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 443
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 444
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    const-string v2, "NativeVLC"

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 445
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 446
    iput-object v1, p0, Lcom/portal/viewer/MainActivity;->web:Landroid/webkit/WebView;

    .line 448
    :cond_0
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_1

    .line 450
    :try_start_0
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    .line 451
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->detachViews()V

    .line 452
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 454
    goto :goto_0

    .line 453
    :catch_0
    move-exception v0

    .line 455
    :goto_0
    iput-object v1, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    .line 457
    :cond_1
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->libVLC:Lorg/videolan/libvlc/LibVLC;

    if-eqz v0, :cond_2

    .line 459
    :try_start_1
    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->libVLC:Lorg/videolan/libvlc/LibVLC;

    invoke-virtual {v0}, Lorg/videolan/libvlc/LibVLC;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 461
    goto :goto_1

    .line 460
    :catch_1
    move-exception v0

    .line 462
    :goto_1
    iput-object v1, p0, Lcom/portal/viewer/MainActivity;->libVLC:Lorg/videolan/libvlc/LibVLC;

    .line 464
    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 465
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 435
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 436
    invoke-direct {p0}, Lcom/portal/viewer/MainActivity;->immersive()V

    .line 437
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0
    .param p1, "hasFocus"    # Z

    .line 427
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 428
    if-eqz p1, :cond_0

    .line 429
    invoke-direct {p0}, Lcom/portal/viewer/MainActivity;->immersive()V

    .line 431
    :cond_0
    return-void
.end method

.method public playUrl(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 12
    .param p1, "address"    # Ljava/lang/String;
    .param p2, "headersJson"    # Ljava/lang/String;
    .param p3, "softwareDecode"    # Z

    .line 347
    iget-boolean v0, p0, Lcom/portal/viewer/MainActivity;->closing:Z

    const-string v1, "error"

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/portal/viewer/MainActivity;->libVLC:Lorg/videolan/libvlc/LibVLC;

    if-eqz v0, :cond_c

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_8

    .line 351
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 352
    .local v0, "url":Ljava/lang/String;
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 353
    .local v2, "uri":Landroid/net/Uri;
    const-string v3, "http"

    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "https"

    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 354
    invoke-virtual {p0, v1}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    .line 355
    return-void

    .line 358
    :cond_1
    :try_start_0
    iget-object v3, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v3}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    .line 359
    new-instance v3, Lorg/videolan/libvlc/Media;

    iget-object v4, p0, Lcom/portal/viewer/MainActivity;->libVLC:Lorg/videolan/libvlc/LibVLC;

    invoke-direct {v3, v4, v2}, Lorg/videolan/libvlc/Media;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/net/Uri;)V

    .line 360
    .local v3, "media":Lorg/videolan/libvlc/Media;
    const-string v4, ":network-caching=1500"

    invoke-virtual {v3, v4}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    .line 361
    const-string v4, ":clock-jitter=0"

    invoke-virtual {v3, v4}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    .line 362
    const-string v4, ":http-reconnect"

    invoke-virtual {v3, v4}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    .line 363
    if-eqz p3, :cond_2

    .line 364
    const-string v4, ":avcodec-hw=none"

    .local v4, "str":Ljava/lang/String;
    goto :goto_0

    .line 366
    .end local v4    # "str":Ljava/lang/String;
    :cond_2
    const-string v4, ":avcodec-hw=any"

    .line 368
    .restart local v4    # "str":Ljava/lang/String;
    :goto_0
    invoke-virtual {v3, v4}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    .line 369
    new-instance v5, Lorg/json/JSONObject;

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_1

    :cond_3
    move-object v6, p2

    goto :goto_2

    :cond_4
    :goto_1
    const-string v6, "{}"

    :goto_2
    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 370
    .local v5, "object":Lorg/json/JSONObject;
    const/4 v6, 0x0

    .line 371
    .local v6, "sourceCookie":Ljava/lang/String;
    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    .line 372
    .local v7, "keys":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    .line 373
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 374
    .local v8, "key":Ljava/lang/String;
    const-string v9, ""

    invoke-virtual {v5, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 375
    .local v9, "value":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_8

    const/16 v10, 0xa

    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    if-gez v10, :cond_8

    const/16 v10, 0xd

    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    if-gez v10, :cond_8

    .line 376
    const-string v10, "User-Agent"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_5

    .line 377
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, ":http-user-agent="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    goto :goto_5

    .line 378
    :cond_5
    const-string v10, "Referer"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_7

    const-string v10, "Referrer"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_6

    goto :goto_4

    .line 380
    :cond_6
    const-string v10, "Cookie"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 381
    move-object v6, v9

    goto :goto_5

    .line 379
    :cond_7
    :goto_4
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, ":http-referrer="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 384
    .end local v8    # "key":Ljava/lang/String;
    .end local v9    # "value":Ljava/lang/String;
    :cond_8
    :goto_5
    goto :goto_3

    .line 385
    :cond_9
    if-nez v6, :cond_a

    .line 387
    :try_start_1
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v8

    invoke-virtual {v8, v0}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v6, v8

    .line 389
    goto :goto_6

    .line 388
    :catch_0
    move-exception v8

    .line 391
    :cond_a
    :goto_6
    if-eqz v6, :cond_b

    :try_start_2
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_b

    .line 392
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, ":http-cookies="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    .line 394
    :cond_b
    iget-object v8, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    const/16 v9, 0x64

    invoke-virtual {v8, v9}, Lorg/videolan/libvlc/MediaPlayer;->setVolume(I)I

    .line 395
    iget-object v8, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v8, v3}, Lorg/videolan/libvlc/MediaPlayer;->setMedia(Lorg/videolan/libvlc/interfaces/IMedia;)V

    .line 396
    invoke-virtual {v3}, Lorg/videolan/libvlc/Media;->release()V

    .line 397
    iget-object v8, p0, Lcom/portal/viewer/MainActivity;->player:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v8}, Lorg/videolan/libvlc/MediaPlayer;->play()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 401
    .end local v3    # "media":Lorg/videolan/libvlc/Media;
    .end local v5    # "object":Lorg/json/JSONObject;
    .end local v6    # "sourceCookie":Ljava/lang/String;
    .end local v7    # "keys":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    goto :goto_7

    .line 398
    .end local v4    # "str":Ljava/lang/String;
    :catch_1
    move-exception v3

    .line 399
    .local v3, "e2":Ljava/lang/Exception;
    const-string v4, "LibVLCPlayback"

    const-string v5, "Yay\u0131n ba\u015flatma hatas\u0131"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 400
    invoke-virtual {p0, v1}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    .line 402
    .end local v3    # "e2":Ljava/lang/Exception;
    :goto_7
    return-void

    .line 348
    .end local v0    # "url":Ljava/lang/String;
    .end local v2    # "uri":Landroid/net/Uri;
    :cond_c
    :goto_8
    invoke-virtual {p0, v1}, Lcom/portal/viewer/MainActivity;->notifyPage(Ljava/lang/String;)V

    .line 349
    return-void
.end method
