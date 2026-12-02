.class public Lorg/videolan/libvlc/util/Extensions;
.super Ljava/lang/Object;
.source "Extensions.java"


# static fields
.field public static final AUDIO:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final PLAYLIST:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUBTITLES:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final VIDEO:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 63

    .line 28
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lorg/videolan/libvlc/util/Extensions;->VIDEO:Ljava/util/HashSet;

    .line 29
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lorg/videolan/libvlc/util/Extensions;->AUDIO:Ljava/util/HashSet;

    .line 30
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lorg/videolan/libvlc/util/Extensions;->SUBTITLES:Ljava/util/HashSet;

    .line 31
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lorg/videolan/libvlc/util/Extensions;->PLAYLIST:Ljava/util/HashSet;

    .line 35
    const-string v61, ".wtv"

    const-string v62, ".xesc"

    const-string v1, ".3g2"

    const-string v2, ".3gp"

    const-string v3, ".3gp2"

    const-string v4, ".3gpp"

    const-string v5, ".amv"

    const-string v6, ".asf"

    const-string v7, ".avi"

    const-string v8, ".bik"

    const-string v9, ".divx"

    const-string v10, ".drc"

    const-string v11, ".dv"

    const-string v12, ".f4v"

    const-string v13, ".flv"

    const-string v14, ".gvi"

    const-string v15, ".gxf"

    const-string v16, ".h264"

    const-string v17, ".ismv"

    const-string v18, ".iso"

    const-string v19, ".m1v"

    const-string v20, ".m2v"

    const-string v21, ".m2t"

    const-string v22, ".m2ts"

    const-string v23, ".m4v"

    const-string v24, ".mkv"

    const-string v25, ".mov"

    const-string v26, ".mp2"

    const-string v27, ".mp2v"

    const-string v28, ".mp4"

    const-string v29, ".mp4v"

    const-string v30, ".mpe"

    const-string v31, ".mpeg"

    const-string v32, ".mpeg1"

    const-string v33, ".mpeg2"

    const-string v34, ".mpeg4"

    const-string v35, ".mpg"

    const-string v36, ".mpv2"

    const-string v37, ".mts"

    const-string v38, ".mtv"

    const-string v39, ".mxf"

    const-string v40, ".mxg"

    const-string v41, ".nsv"

    const-string v42, ".nut"

    const-string v43, ".nuv"

    const-string v44, ".ogm"

    const-string v45, ".ogv"

    const-string v46, ".ogx"

    const-string v47, ".ps"

    const-string v48, ".rec"

    const-string v49, ".rm"

    const-string v50, ".rmvb"

    const-string v51, ".rpl"

    const-string v52, ".thp"

    const-string v53, ".tod"

    const-string v54, ".ts"

    const-string v55, ".tts"

    const-string v56, ".vob"

    const-string v57, ".vro"

    const-string v58, ".webm"

    const-string v59, ".wm"

    const-string v60, ".wmv"

    filled-new-array/range {v1 .. v62}, [Ljava/lang/String;

    move-result-object v0

    .line 44
    .local v0, "videoExtensions":[Ljava/lang/String;
    const-string v52, ".xa"

    const-string v53, ".xm"

    const-string v1, ".3ga"

    const-string v2, ".669"

    const-string v3, ".a52"

    const-string v4, ".aac"

    const-string v5, ".ac3"

    const-string v6, ".adt"

    const-string v7, ".adts"

    const-string v8, ".aif"

    const-string v9, ".aifc"

    const-string v10, ".aiff"

    const-string v11, ".alac"

    const-string v12, ".amr"

    const-string v13, ".aob"

    const-string v14, ".ape"

    const-string v15, ".au"

    const-string v16, ".awb"

    const-string v17, ".caf"

    const-string v18, ".dts"

    const-string v19, ".flac"

    const-string v20, ".it"

    const-string v21, ".m4a"

    const-string v22, ".m4b"

    const-string v23, ".m4p"

    const-string v24, ".mid"

    const-string v25, ".mka"

    const-string v26, ".mlp"

    const-string v27, ".mod"

    const-string v28, ".mpa"

    const-string v29, ".mp1"

    const-string v30, ".mp2"

    const-string v31, ".mp3"

    const-string v32, ".mpc"

    const-string v33, ".mpga"

    const-string v34, ".oga"

    const-string v35, ".ogg"

    const-string v36, ".oma"

    const-string v37, ".opus"

    const-string v38, ".qcp"

    const-string v39, ".ra"

    const-string v40, ".ram"

    const-string v41, ".rmi"

    const-string v42, ".s3m"

    const-string v43, ".snd"

    const-string v44, ".spx"

    const-string v45, ".tta"

    const-string v46, ".voc"

    const-string v47, ".vqf"

    const-string v48, ".w64"

    const-string v49, ".wav"

    const-string v50, ".wma"

    const-string v51, ".wv"

    filled-new-array/range {v1 .. v53}, [Ljava/lang/String;

    move-result-object v1

    .line 52
    .local v1, "audioExtensions":[Ljava/lang/String;
    const-string v24, ".ttml"

    const-string v25, ".mks"

    const-string v2, ".idx"

    const-string v3, ".sub"

    const-string v4, ".srt"

    const-string v5, ".ssa"

    const-string v6, ".ass"

    const-string v7, ".smi"

    const-string v8, ".utf"

    const-string v9, ".utf8"

    const-string v10, ".utf-8"

    const-string v11, ".rt"

    const-string v12, ".aqt"

    const-string v13, ".txt"

    const-string v14, ".usf"

    const-string v15, ".jss"

    const-string v16, ".cdg"

    const-string v17, ".psb"

    const-string v18, ".mpsub"

    const-string v19, ".mpl2"

    const-string v20, ".pjs"

    const-string v21, ".dks"

    const-string v22, ".stl"

    const-string v23, ".vtt"

    filled-new-array/range {v2 .. v25}, [Ljava/lang/String;

    move-result-object v2

    .line 57
    .local v2, "subtitlesExtensions":[Ljava/lang/String;
    const-string v7, ".xspf"

    const-string v8, ".wpl"

    const-string v3, ".m3u"

    const-string v4, ".asx"

    const-string v5, ".b4s"

    const-string v6, ".pls"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v3

    .line 59
    .local v3, "playlistExtensions":[Ljava/lang/String;
    sget-object v4, Lorg/videolan/libvlc/util/Extensions;->VIDEO:Ljava/util/HashSet;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 60
    sget-object v4, Lorg/videolan/libvlc/util/Extensions;->AUDIO:Ljava/util/HashSet;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 61
    sget-object v4, Lorg/videolan/libvlc/util/Extensions;->SUBTITLES:Ljava/util/HashSet;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 62
    sget-object v4, Lorg/videolan/libvlc/util/Extensions;->PLAYLIST:Ljava/util/HashSet;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 63
    .end local v0    # "videoExtensions":[Ljava/lang/String;
    .end local v1    # "audioExtensions":[Ljava/lang/String;
    .end local v2    # "subtitlesExtensions":[Ljava/lang/String;
    .end local v3    # "playlistExtensions":[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
