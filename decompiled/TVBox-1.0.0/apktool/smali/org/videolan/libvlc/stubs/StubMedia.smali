.class public Lorg/videolan/libvlc/stubs/StubMedia;
.super Lorg/videolan/libvlc/stubs/StubVLCObject;
.source "StubMedia.java"

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IMedia;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/videolan/libvlc/stubs/StubVLCObject<",
        "Lorg/videolan/libvlc/interfaces/IMedia$Event;",
        ">;",
        "Lorg/videolan/libvlc/interfaces/IMedia;"
    }
.end annotation


# instance fields
.field private mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

.field private mType:I

.field private mUri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/content/res/AssetFileDescriptor;)V
    .locals 1
    .param p1, "ILibVLC"    # Lorg/videolan/libvlc/interfaces/ILibVLC;
    .param p2, "assetFileDescriptor"    # Landroid/content/res/AssetFileDescriptor;

    .line 31
    invoke-direct {p0}, Lorg/videolan/libvlc/stubs/StubVLCObject;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mType:I

    .line 32
    iput-object p1, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    .line 33
    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/net/Uri;)V
    .locals 1
    .param p1, "ILibVLC"    # Lorg/videolan/libvlc/interfaces/ILibVLC;
    .param p2, "uri"    # Landroid/net/Uri;

    .line 22
    invoke-direct {p0}, Lorg/videolan/libvlc/stubs/StubVLCObject;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mType:I

    .line 23
    iput-object p2, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    .line 24
    iput-object p1, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    .line 25
    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/io/FileDescriptor;)V
    .locals 1
    .param p1, "ILibVLC"    # Lorg/videolan/libvlc/interfaces/ILibVLC;
    .param p2, "fd"    # Ljava/io/FileDescriptor;

    .line 27
    invoke-direct {p0}, Lorg/videolan/libvlc/stubs/StubVLCObject;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mType:I

    .line 28
    iput-object p1, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    .line 29
    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/lang/String;)V
    .locals 1
    .param p1, "ILibVLC"    # Lorg/videolan/libvlc/interfaces/ILibVLC;
    .param p2, "path"    # Ljava/lang/String;

    .line 19
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/videolan/libvlc/stubs/StubMedia;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/net/Uri;)V

    .line 20
    return-void
.end method

.method private getTitle()Ljava/lang/String;
    .locals 2

    .line 109
    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 112
    iget-object v1, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    .line 109
    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 112
    :cond_0
    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addOption(Ljava/lang/String;)V
    .locals 0
    .param p1, "option"    # Ljava/lang/String;

    .line 128
    return-void
.end method

.method public addSlave(Lorg/videolan/libvlc/interfaces/IMedia$Slave;)V
    .locals 0
    .param p1, "slave"    # Lorg/videolan/libvlc/interfaces/IMedia$Slave;

    .line 133
    return-void
.end method

.method public clearSlaves()V
    .locals 0

    .line 138
    return-void
.end method

.method public getDuration()J
    .locals 2

    .line 37
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getLibVLC()Lorg/videolan/libvlc/interfaces/ILibVLC;
    .locals 1

    .line 182
    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    return-object v0
.end method

.method public getMeta(I)Ljava/lang/String;
    .locals 2
    .param p1, "id"    # I

    .line 92
    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 93
    return-object v1

    .line 94
    :cond_0
    sparse-switch p1, :sswitch_data_0

    .line 100
    return-object v1

    .line 98
    :sswitch_0
    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 96
    :sswitch_1
    invoke-direct {p0}, Lorg/videolan/libvlc/stubs/StubMedia;->getTitle()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_1
        0xa -> :sswitch_0
    .end sparse-switch
.end method

.method public getMeta(IZ)Ljava/lang/String;
    .locals 1
    .param p1, "id"    # I
    .param p2, "force"    # Z

    .line 105
    invoke-virtual {p0, p1}, Lorg/videolan/libvlc/stubs/StubMedia;->getMeta(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSlaves()[Lorg/videolan/libvlc/interfaces/IMedia$Slave;
    .locals 1

    .line 142
    const/4 v0, 0x0

    new-array v0, v0, [Lorg/videolan/libvlc/interfaces/IMedia$Slave;

    return-object v0
.end method

.method public getState()I
    .locals 1

    .line 42
    const/4 v0, 0x0

    return v0
.end method

.method public getStats()Lorg/videolan/libvlc/interfaces/IMedia$Stats;
    .locals 1

    .line 157
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTrack(I)Lorg/videolan/libvlc/interfaces/IMedia$Track;
    .locals 1
    .param p1, "idx"    # I

    .line 87
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTrackCount()I
    .locals 1

    .line 82
    const/4 v0, 0x0

    return v0
.end method

.method public getType()I
    .locals 1

    .line 77
    iget v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mType:I

    return v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 147
    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    return-object v0
.end method

.method public isParsed()Z
    .locals 1

    .line 152
    const/4 v0, 0x0

    return v0
.end method

.method public isReleased()Z
    .locals 1

    .line 177
    const/4 v0, 0x0

    return v0
.end method

.method public parse()Z
    .locals 1

    .line 57
    const/4 v0, 0x0

    return v0
.end method

.method public parse(I)Z
    .locals 1
    .param p1, "flags"    # I

    .line 52
    const/4 v0, 0x0

    return v0
.end method

.method public parseAsync()Z
    .locals 1

    .line 72
    const/4 v0, 0x0

    return v0
.end method

.method public parseAsync(I)Z
    .locals 1
    .param p1, "flags"    # I

    .line 67
    const/4 v0, 0x0

    return v0
.end method

.method public parseAsync(II)Z
    .locals 1
    .param p1, "flags"    # I
    .param p2, "timeout"    # I

    .line 62
    const/4 v0, 0x0

    return v0
.end method

.method public release()V
    .locals 0

    .line 173
    return-void
.end method

.method public retain()Z
    .locals 1

    .line 167
    const/4 v0, 0x0

    return v0
.end method

.method public setDefaultMediaPlayerOptions()V
    .locals 0

    .line 163
    return-void
.end method

.method public setEventListener(Lorg/videolan/libvlc/interfaces/IMedia$EventListener;)V
    .locals 0
    .param p1, "listener"    # Lorg/videolan/libvlc/interfaces/IMedia$EventListener;

    .line 123
    return-void
.end method

.method public setHWDecoderEnabled(ZZ)V
    .locals 0
    .param p1, "enabled"    # Z
    .param p2, "force"    # Z

    .line 118
    return-void
.end method

.method public setType(I)V
    .locals 0
    .param p1, "type"    # I

    .line 186
    iput p1, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mType:I

    .line 187
    return-void
.end method

.method public subItems()Lorg/videolan/libvlc/interfaces/IMediaList;
    .locals 1

    .line 47
    new-instance v0, Lorg/videolan/libvlc/stubs/StubMediaList;

    invoke-direct {v0}, Lorg/videolan/libvlc/stubs/StubMediaList;-><init>()V

    return-object v0
.end method
