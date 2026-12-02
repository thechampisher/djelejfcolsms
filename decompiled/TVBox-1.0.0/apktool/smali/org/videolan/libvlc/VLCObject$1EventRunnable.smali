.class Lorg/videolan/libvlc/VLCObject$1EventRunnable;
.super Ljava/lang/Object;
.source "VLCObject.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/videolan/libvlc/VLCObject;->dispatchEventFromNative(IJJFLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "EventRunnable"
.end annotation


# instance fields
.field private final event:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final listener:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<",
            "TT;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/videolan/libvlc/VLCObject;


# direct methods
.method private constructor <init>(Lorg/videolan/libvlc/VLCObject;Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;)V
    .locals 0
    .param p1, "this$0"    # Lorg/videolan/libvlc/VLCObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 164
    .local p0, "this":Lorg/videolan/libvlc/VLCObject$1EventRunnable;, "Lorg/videolan/libvlc/VLCObject$1EventRunnable;"
    .local p2, "listener":Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;, "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<TT;>;"
    .local p3, "event":Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;, "TT;"
    iput-object p1, p0, Lorg/videolan/libvlc/VLCObject$1EventRunnable;->this$0:Lorg/videolan/libvlc/VLCObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    iput-object p2, p0, Lorg/videolan/libvlc/VLCObject$1EventRunnable;->listener:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;

    .line 166
    iput-object p3, p0, Lorg/videolan/libvlc/VLCObject$1EventRunnable;->event:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;

    .line 167
    return-void
.end method

.method synthetic constructor <init>(Lorg/videolan/libvlc/VLCObject;Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;Lorg/videolan/libvlc/VLCObject-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/videolan/libvlc/VLCObject$1EventRunnable;-><init>(Lorg/videolan/libvlc/VLCObject;Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 170
    .local p0, "this":Lorg/videolan/libvlc/VLCObject$1EventRunnable;, "Lorg/videolan/libvlc/VLCObject$1EventRunnable;"
    iget-object v0, p0, Lorg/videolan/libvlc/VLCObject$1EventRunnable;->listener:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;

    iget-object v1, p0, Lorg/videolan/libvlc/VLCObject$1EventRunnable;->event:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;

    invoke-interface {v0, v1}, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;->onEvent(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;)V

    .line 171
    iget-object v0, p0, Lorg/videolan/libvlc/VLCObject$1EventRunnable;->event:Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;

    invoke-virtual {v0}, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->release()V

    .line 172
    return-void
.end method
