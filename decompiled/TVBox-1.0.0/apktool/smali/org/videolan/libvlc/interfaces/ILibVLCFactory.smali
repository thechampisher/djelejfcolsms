.class public interface abstract Lorg/videolan/libvlc/interfaces/ILibVLCFactory;
.super Ljava/lang/Object;
.source "ILibVLCFactory.java"

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IComponentFactory;


# static fields
.field public static final factoryId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    const-class v0, Lorg/videolan/libvlc/interfaces/ILibVLCFactory;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/videolan/libvlc/interfaces/ILibVLCFactory;->factoryId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getFromContext(Landroid/content/Context;)Lorg/videolan/libvlc/interfaces/ILibVLC;
.end method

.method public abstract getFromOptions(Landroid/content/Context;Ljava/util/List;)Lorg/videolan/libvlc/interfaces/ILibVLC;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/videolan/libvlc/interfaces/ILibVLC;"
        }
    .end annotation
.end method
