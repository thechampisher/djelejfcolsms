.class public abstract Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;
.super Ljava/lang/Object;
.source "AbstractVLCEvent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;
    }
.end annotation


# instance fields
.field protected final arg1:J

.field protected final arg2:J

.field protected final argf1:F

.field protected final args1:Ljava/lang/String;

.field public final type:I


# direct methods
.method public constructor <init>(I)V
    .locals 2
    .param p1, "type"    # I

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    .line 34
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg2:J

    iput-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    .line 35
    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->argf1:F

    .line 36
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->args1:Ljava/lang/String;

    .line 37
    return-void
.end method

.method public constructor <init>(IF)V
    .locals 2
    .param p1, "type"    # I
    .param p2, "argf"    # F

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    .line 54
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg2:J

    iput-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    .line 55
    iput p2, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->argf1:F

    .line 56
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->args1:Ljava/lang/String;

    .line 57
    return-void
.end method

.method public constructor <init>(IJ)V
    .locals 2
    .param p1, "type"    # I
    .param p2, "arg1"    # J

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    .line 40
    iput-wide p2, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    .line 41
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg2:J

    .line 42
    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->argf1:F

    .line 43
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->args1:Ljava/lang/String;

    .line 44
    return-void
.end method

.method public constructor <init>(IJJ)V
    .locals 1
    .param p1, "type"    # I
    .param p2, "arg1"    # J
    .param p4, "arg2"    # J

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    .line 47
    iput-wide p2, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    .line 48
    iput-wide p4, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg2:J

    .line 49
    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->argf1:F

    .line 50
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->args1:Ljava/lang/String;

    .line 51
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;)V
    .locals 2
    .param p1, "type"    # I
    .param p2, "arg1"    # J
    .param p4, "args1"    # Ljava/lang/String;

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    .line 60
    iput-wide p2, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    .line 61
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg2:J

    .line 62
    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->argf1:F

    .line 63
    iput-object p4, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->args1:Ljava/lang/String;

    .line 64
    return-void
.end method


# virtual methods
.method public release()V
    .locals 0

    .line 68
    return-void
.end method
