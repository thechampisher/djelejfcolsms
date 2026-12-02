.class Lorg/videolan/libvlc/MediaPlayer$2;
.super Landroid/content/BroadcastReceiver;
.source "MediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/videolan/libvlc/MediaPlayer;->createAudioPlugReceiver()Landroid/content/BroadcastReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/videolan/libvlc/MediaPlayer;


# direct methods
.method constructor <init>(Lorg/videolan/libvlc/MediaPlayer;)V
    .locals 0
    .param p1, "this$0"    # Lorg/videolan/libvlc/MediaPlayer;

    .line 516
    iput-object p1, p0, Lorg/videolan/libvlc/MediaPlayer$2;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 519
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 520
    .local v0, "action":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 521
    return-void

    .line 522
    :cond_0
    const-string v1, "android.media.action.HDMI_AUDIO_PLUG"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 523
    const-string v1, "android.media.extra.AUDIO_PLUG_STATE"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    move v2, v3

    .line 524
    .local v2, "hasHdmi":Z
    :cond_1
    if-nez v2, :cond_2

    const-wide/16 v3, 0x0

    goto :goto_0

    .line 525
    :cond_2
    iget-object v1, p0, Lorg/videolan/libvlc/MediaPlayer$2;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    const-string v3, "android.media.extra.ENCODINGS"

    invoke-virtual {p2, v3}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v3

    invoke-static {v1, v3}, Lorg/videolan/libvlc/MediaPlayer;->-$$Nest$mgetEncodingFlags(Lorg/videolan/libvlc/MediaPlayer;[I)J

    move-result-wide v3

    :goto_0
    nop

    .line 526
    .local v3, "encodingFlags":J
    iget-object v1, p0, Lorg/videolan/libvlc/MediaPlayer$2;->this$0:Lorg/videolan/libvlc/MediaPlayer;

    const-string v5, "stereo"

    invoke-static {v1, v3, v4, v5}, Lorg/videolan/libvlc/MediaPlayer;->-$$Nest$mupdateAudioOutputDevice(Lorg/videolan/libvlc/MediaPlayer;JLjava/lang/String;)V

    .line 528
    .end local v2    # "hasHdmi":Z
    .end local v3    # "encodingFlags":J
    :cond_3
    return-void
.end method
