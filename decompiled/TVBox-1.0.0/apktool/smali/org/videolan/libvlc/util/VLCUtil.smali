.class public Lorg/videolan/libvlc/util/VLCUtil;
.super Ljava/lang/Object;
.source "VLCUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/videolan/libvlc/util/VLCUtil$ElfData;,
        Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;
    }
.end annotation


# static fields
.field private static final CPU_archs:[Ljava/lang/String;

.field private static final ELF_HEADER_SIZE:I = 0x34

.field private static final EM_386:I = 0x3

.field private static final EM_AARCH64:I = 0xb7

.field private static final EM_ARM:I = 0x28

.field private static final EM_MIPS:I = 0x8

.field private static final EM_X86_64:I = 0x3e

.field private static final SECTION_HEADER_SIZE:I = 0x28

.field private static final SHT_ARM_ATTRIBUTES:I = 0x70000003

.field public static final TAG:Ljava/lang/String; = "VLC/LibVLC/Util"

.field private static final URI_AUTHORIZED_CHARS:Ljava/lang/String; = "\'()*"

.field private static errorMsg:Ljava/lang/String;

.field private static isCompatible:Z

.field private static machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 45
    const/4 v0, 0x0

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    .line 46
    const/4 v1, 0x0

    sput-boolean v1, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    .line 263
    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    .line 326
    const-string v15, "*v7E-M"

    const-string v16, "*v8"

    const-string v2, "*Pre-v4"

    const-string v3, "*v4"

    const-string v4, "*v4T"

    const-string v5, "v5T"

    const-string v6, "v5TE"

    const-string v7, "v5TEJ"

    const-string v8, "v6"

    const-string v9, "v6KZ"

    const-string v10, "v6T2"

    const-string v11, "v6K"

    const-string v12, "v7"

    const-string v13, "*v6-M"

    const-string v14, "*v6S-M"

    filled-new-array/range {v2 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->CPU_archs:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static UriFromMrl(Ljava/lang/String;)Landroid/net/Uri;
    .locals 8
    .param p0, "mrl"    # Ljava/lang/String;

    .line 507
    if-nez p0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 508
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    .line 509
    .local v0, "array":[C
    new-instance v1, Ljava/lang/StringBuilder;

    array-length v2, v0

    const/4 v3, 0x2

    mul-int/2addr v2, v3

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 510
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v4, v0

    if-ge v2, v4, :cond_3

    .line 511
    aget-char v4, v0, v2

    .line 512
    .local v4, "c":C
    const/16 v5, 0x25

    if-ne v4, v5, :cond_2

    .line 513
    array-length v5, v0

    sub-int/2addr v5, v2

    const/4 v6, 0x3

    if-lt v5, v6, :cond_2

    .line 515
    :try_start_0
    new-instance v5, Ljava/lang/String;

    add-int/lit8 v6, v2, 0x1

    invoke-direct {v5, v0, v6, v3}, Ljava/lang/String;-><init>([CII)V

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    .line 516
    .local v5, "hex":I
    const-string v6, "\'()*"

    invoke-virtual {v6, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_1

    .line 517
    int-to-char v6, v5

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 518
    add-int/lit8 v2, v2, 0x2

    .line 519
    goto :goto_2

    .line 522
    .end local v5    # "hex":I
    :cond_1
    goto :goto_1

    .line 521
    :catch_0
    move-exception v5

    .line 525
    :cond_2
    :goto_1
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 510
    .end local v4    # "c":C
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 528
    .end local v2    # "i":I
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    return-object v2
.end method

.method private static close(Ljava/io/Closeable;)V
    .locals 1
    .param p0, "closeable"    # Ljava/io/Closeable;

    .line 554
    if-eqz p0, :cond_0

    .line 556
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 557
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    .line 558
    :cond_0
    :goto_1
    return-void
.end method

.method public static encodeVLCString(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "mrl"    # Ljava/lang/String;

    .line 540
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    .line 541
    .local v0, "array":[C
    new-instance v1, Ljava/lang/StringBuilder;

    array-length v2, v0

    mul-int/lit8 v2, v2, 0x2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 543
    .local v1, "sb":Ljava/lang/StringBuilder;
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-char v4, v0, v3

    .line 544
    .local v4, "c":C
    const-string v5, "\'()*"

    invoke-virtual {v5, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    .line 545
    const-string v5, "%"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 547
    :cond_0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 543
    .end local v4    # "c":C
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 549
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public static encodeVLCUri(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p0, "uri"    # Landroid/net/Uri;

    .line 532
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/videolan/libvlc/util/VLCUtil;->encodeVLCString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getABIList()[Ljava/lang/String;
    .locals 3

    .line 62
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 63
    .local v0, "abis":[Ljava/lang/String;
    const/4 v1, 0x0

    sget-object v2, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 64
    const/4 v1, 0x1

    sget-object v2, Landroid/os/Build;->CPU_ABI2:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 65
    return-object v0
.end method

.method public static getABIList21()[Ljava/lang/String;
    .locals 2

    .line 54
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    .line 55
    .local v0, "abis":[Ljava/lang/String;
    if-eqz v0, :cond_1

    array-length v1, v0

    if-nez v1, :cond_0

    goto :goto_0

    .line 57
    :cond_0
    return-object v0

    .line 56
    :cond_1
    :goto_0
    invoke-static {}, Lorg/videolan/libvlc/util/VLCUtil;->getABIList()[Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getErrorMsg()Ljava/lang/String;
    .locals 1

    .line 49
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    return-object v0
.end method

.method public static getMachineSpecs()Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;
    .locals 1

    .line 260
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    return-object v0
.end method

.method private static getString(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .locals 2
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 478
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 479
    .local v0, "sb":Ljava/lang/StringBuilder;
    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-lez v1, :cond_1

    .line 480
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    int-to-char v1, v1

    .line 481
    .local v1, "c":C
    if-nez v1, :cond_0

    .line 482
    goto :goto_1

    .line 483
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 484
    .end local v1    # "c":C
    goto :goto_0

    .line 485
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static getUleb128(Ljava/nio/ByteBuffer;)I
    .locals 3
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 489
    const/4 v0, 0x0

    .line 492
    .local v0, "ret":I
    :cond_0
    shl-int/lit8 v0, v0, 0x7

    .line 493
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 494
    .local v1, "c":I
    and-int/lit8 v2, v1, 0x7f

    or-int/2addr v0, v2

    .line 495
    and-int/lit16 v2, v1, 0x80

    if-gtz v2, :cond_0

    .line 497
    return v0
.end method

.method public static hasCompatibleCPU(Landroid/content/Context;)Z
    .locals 27
    .param p0, "context"    # Landroid/content/Context;

    .line 70
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    if-nez v0, :cond_2c

    sget-boolean v0, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    if-eqz v0, :cond_0

    goto/16 :goto_18

    .line 72
    :cond_0
    const/4 v0, 0x0

    .local v0, "hasNeon":Z
    const/4 v1, 0x0

    .local v1, "hasFpu":Z
    const/4 v2, 0x0

    .local v2, "hasArmV6":Z
    const/4 v3, 0x0

    .line 73
    .local v3, "hasPlaceHolder":Z
    const/4 v4, 0x0

    .local v4, "hasArmV7":Z
    const/4 v5, 0x0

    .local v5, "hasMips":Z
    const/4 v6, 0x0

    .local v6, "hasX86":Z
    const/4 v7, 0x0

    .local v7, "is64bits":Z
    const/4 v8, 0x0

    .line 74
    .local v8, "isIntel":Z
    const/high16 v9, -0x40800000    # -1.0f

    .line 75
    .local v9, "bogoMIPS":F
    const/4 v10, 0x0

    .line 79
    .local v10, "processors":I
    nop

    .line 80
    invoke-static {}, Lorg/videolan/libvlc/util/VLCUtil;->getABIList21()[Ljava/lang/String;

    move-result-object v11

    .line 84
    .local v11, "abis":[Ljava/lang/String;
    array-length v12, v11

    move v14, v7

    move v7, v6

    move v6, v4

    move v4, v2

    move v2, v0

    const/4 v0, 0x0

    .end local v0    # "hasNeon":Z
    .local v2, "hasNeon":Z
    .local v4, "hasArmV6":Z
    .local v6, "hasArmV7":Z
    .local v7, "hasX86":Z
    .local v14, "is64bits":Z
    :goto_0
    const-string v15, "x86"

    if-ge v0, v12, :cond_6

    const/16 v16, 0x0

    aget-object v13, v11, v0

    .line 85
    .local v13, "abi":Ljava/lang/String;
    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1

    .line 86
    const/4 v7, 0x1

    goto :goto_1

    .line 87
    :cond_1
    const-string v15, "x86_64"

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_2

    .line 88
    const/4 v7, 0x1

    .line 89
    const/4 v14, 0x1

    goto :goto_1

    .line 90
    :cond_2
    const-string v15, "armeabi-v7a"

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_3

    .line 91
    const/4 v6, 0x1

    .line 92
    const/4 v4, 0x1

    goto :goto_1

    .line 93
    :cond_3
    const-string v15, "armeabi"

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_4

    .line 94
    const/4 v4, 0x1

    goto :goto_1

    .line 95
    :cond_4
    const-string v15, "arm64-v8a"

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_5

    .line 96
    const/4 v2, 0x1

    .line 97
    const/4 v4, 0x1

    .line 98
    const/4 v6, 0x1

    .line 99
    const/4 v14, 0x1

    .line 84
    .end local v13    # "abi":Ljava/lang/String;
    :cond_5
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 104
    :cond_6
    const/16 v16, 0x0

    const/4 v0, 0x0

    .line 105
    .local v0, "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    const/4 v12, 0x0

    .line 106
    .local v12, "elfHasX86":Z
    const/4 v13, 0x0

    .line 107
    .local v13, "elfHasArm":Z
    const/16 v17, 0x0

    .line 108
    .local v17, "elfHasMips":Z
    const/16 v18, 0x0

    .line 109
    .local v18, "elfIs64bits":Z
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Lorg/videolan/libvlc/util/VLCUtil;->searchLibrary(Landroid/content/pm/ApplicationInfo;)Ljava/io/File;

    move-result-object v19

    .line 110
    .local v19, "lib":Ljava/io/File;
    move/from16 v20, v1

    .end local v1    # "hasFpu":Z
    .local v20, "hasFpu":Z
    const/16 v21, 0x1

    const-string v1, "VLC/LibVLC/Util"

    if-eqz v19, :cond_f

    invoke-static/range {v19 .. v19}, Lorg/videolan/libvlc/util/VLCUtil;->readLib(Ljava/io/File;)Lorg/videolan/libvlc/util/VLCUtil$ElfData;

    move-result-object v23

    move-object/from16 v0, v23

    if-eqz v23, :cond_f

    .line 111
    move/from16 v23, v2

    .end local v2    # "hasNeon":Z
    .local v23, "hasNeon":Z
    iget v2, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    move/from16 v24, v3

    .end local v3    # "hasPlaceHolder":Z
    .local v24, "hasPlaceHolder":Z
    const/4 v3, 0x3

    if-eq v2, v3, :cond_8

    iget v2, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    const/16 v3, 0x3e

    if-ne v2, v3, :cond_7

    goto :goto_2

    :cond_7
    move/from16 v2, v16

    goto :goto_3

    :cond_8
    :goto_2
    move/from16 v2, v21

    :goto_3
    move v12, v2

    .line 112
    iget v2, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    const/16 v3, 0x28

    if-eq v2, v3, :cond_a

    iget v2, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    const/16 v3, 0xb7

    if-ne v2, v3, :cond_9

    goto :goto_4

    :cond_9
    move/from16 v2, v16

    goto :goto_5

    :cond_a
    :goto_4
    move/from16 v2, v21

    :goto_5
    move v13, v2

    .line 113
    iget v2, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    const/16 v3, 0x8

    if-ne v2, v3, :cond_b

    move/from16 v2, v21

    goto :goto_6

    :cond_b
    move/from16 v2, v16

    :goto_6
    move/from16 v17, v2

    .line 114
    iget-boolean v2, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->is64bits:Z

    .line 116
    .end local v18    # "elfIs64bits":Z
    .local v2, "elfIs64bits":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v2

    .end local v2    # "elfIs64bits":Z
    .restart local v18    # "elfIs64bits":Z
    const-string v2, "ELF ABI = "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v13, :cond_c

    const-string v15, "arm"

    goto :goto_7

    :cond_c
    if-eqz v12, :cond_d

    goto :goto_7

    :cond_d
    const-string v15, "mips"

    :goto_7
    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 117
    if-eqz v18, :cond_e

    const-string v3, "64bits"

    goto :goto_8

    :cond_e
    const-string v3, "32bits"

    :goto_8
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 116
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ELF arch = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_arch:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ELF fpu = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_fpu:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v2, v0

    goto :goto_9

    .line 110
    .end local v23    # "hasNeon":Z
    .end local v24    # "hasPlaceHolder":Z
    .local v2, "hasNeon":Z
    .restart local v3    # "hasPlaceHolder":Z
    :cond_f
    move/from16 v23, v2

    move/from16 v24, v3

    .line 121
    .end local v2    # "hasNeon":Z
    .end local v3    # "hasPlaceHolder":Z
    .restart local v23    # "hasNeon":Z
    .restart local v24    # "hasPlaceHolder":Z
    const-string v2, "WARNING: Unable to read libvlcjni.so; cannot check device ABI!"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v2, v0

    .line 125
    .end local v0    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .local v2, "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    :goto_9
    const/4 v3, 0x0

    .line 126
    .local v3, "fileReader":Ljava/io/FileReader;
    const/4 v15, 0x0

    .line 128
    .local v15, "br":Ljava/io/BufferedReader;
    :try_start_0
    new-instance v0, Ljava/io/FileReader;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    move-object/from16 v25, v3

    .end local v3    # "fileReader":Ljava/io/FileReader;
    .local v25, "fileReader":Ljava/io/FileReader;
    :try_start_1
    const-string v3, "/proc/cpuinfo"

    invoke-direct {v0, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_5
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    move-object v3, v0

    .line 129
    .end local v25    # "fileReader":Ljava/io/FileReader;
    .restart local v3    # "fileReader":Ljava/io/FileReader;
    :try_start_2
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v15, v0

    .line 131
    :goto_a
    invoke-virtual {v15}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v25, v0

    .local v25, "line":Ljava/lang/String;
    if-eqz v0, :cond_1f

    .line 132
    const-string v0, "AArch64"
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move-object/from16 v26, v3

    move-object/from16 v3, v25

    .end local v25    # "line":Ljava/lang/String;
    .local v3, "line":Ljava/lang/String;
    .local v26, "fileReader":Ljava/io/FileReader;
    :try_start_3
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 133
    const/4 v0, 0x1

    .line 134
    .end local v6    # "hasArmV7":Z
    .local v0, "hasArmV7":Z
    const/4 v4, 0x1

    move v6, v0

    goto :goto_b

    .line 135
    .end local v0    # "hasArmV7":Z
    .restart local v6    # "hasArmV7":Z
    :cond_10
    const-string v0, "ARMv7"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 136
    const/4 v0, 0x1

    .line 137
    .end local v6    # "hasArmV7":Z
    .restart local v0    # "hasArmV7":Z
    const/4 v4, 0x1

    move v6, v0

    goto :goto_b

    .line 138
    .end local v0    # "hasArmV7":Z
    .restart local v6    # "hasArmV7":Z
    :cond_11
    const-string v0, "ARMv6"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 139
    const/4 v0, 0x1

    move v4, v0

    .end local v4    # "hasArmV6":Z
    .local v0, "hasArmV6":Z
    goto :goto_b

    .line 142
    .end local v0    # "hasArmV6":Z
    .restart local v4    # "hasArmV6":Z
    :cond_12
    const-string v0, "clflush size"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 143
    const/4 v0, 0x1

    move v7, v0

    .end local v7    # "hasX86":Z
    .local v0, "hasX86":Z
    goto :goto_b

    .line 144
    .end local v0    # "hasX86":Z
    .restart local v7    # "hasX86":Z
    :cond_13
    const-string v0, "GenuineIntel"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 145
    const/4 v0, 0x1

    move v7, v0

    .end local v7    # "hasX86":Z
    .restart local v0    # "hasX86":Z
    goto :goto_b

    .line 146
    .end local v0    # "hasX86":Z
    .restart local v7    # "hasX86":Z
    :cond_14
    const-string v0, "placeholder"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 147
    const/4 v0, 0x1

    move/from16 v24, v0

    .end local v24    # "hasPlaceHolder":Z
    .local v0, "hasPlaceHolder":Z
    goto :goto_b

    .line 148
    .end local v0    # "hasPlaceHolder":Z
    .restart local v24    # "hasPlaceHolder":Z
    :cond_15
    const-string v0, "CPU implementer"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "0x69"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 149
    const/4 v0, 0x1

    move v8, v0

    .end local v8    # "isIntel":Z
    .local v0, "isIntel":Z
    goto :goto_b

    .line 152
    .end local v0    # "isIntel":Z
    .restart local v8    # "isIntel":Z
    :cond_16
    const-string v0, "microsecond timers"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_17

    .line 153
    const/4 v0, 0x1

    move v5, v0

    .line 154
    :cond_17
    :goto_b
    :try_start_4
    const-string v0, "neon"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-nez v0, :cond_18

    :try_start_5
    const-string v0, "asimd"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz v0, :cond_19

    .line 155
    :cond_18
    const/4 v0, 0x1

    .end local v23    # "hasNeon":Z
    .local v0, "hasNeon":Z
    move/from16 v23, v0

    .line 156
    .end local v0    # "hasNeon":Z
    .restart local v23    # "hasNeon":Z
    :cond_19
    :try_start_6
    const-string v0, "vfp"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    if-nez v0, :cond_1a

    :try_start_7
    const-string v0, "Features"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "fp"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v0, :cond_1b

    .line 157
    :cond_1a
    const/4 v0, 0x1

    .end local v20    # "hasFpu":Z
    .local v0, "hasFpu":Z
    move/from16 v20, v0

    .line 158
    .end local v0    # "hasFpu":Z
    .restart local v20    # "hasFpu":Z
    :cond_1b
    :try_start_8
    const-string v0, "processor"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 159
    add-int/lit8 v10, v10, 0x1

    .line 160
    :cond_1c
    const/4 v0, 0x0

    cmpg-float v0, v9, v0

    if-gez v0, :cond_1d

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v3, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    move/from16 v25, v4

    .end local v4    # "hasArmV6":Z
    .local v25, "hasArmV6":Z
    :try_start_9
    const-string v4, "bogomips"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 161
    const-string v0, ":"

    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    move-object v4, v0

    .line 163
    .local v4, "bogo_parts":[Ljava/lang/String;
    :try_start_a
    aget-object v0, v4, v21

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_a .. :try_end_a} :catch_0
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 166
    .end local v9    # "bogoMIPS":F
    .local v0, "bogoMIPS":F
    move v9, v0

    goto :goto_c

    .line 164
    .end local v0    # "bogoMIPS":F
    .restart local v9    # "bogoMIPS":F
    :catch_0
    move-exception v0

    .line 165
    .local v0, "e":Ljava/lang/NumberFormatException;
    const/high16 v9, -0x40800000    # -1.0f

    .line 167
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    .end local v4    # "bogo_parts":[Ljava/lang/String;
    :goto_c
    move/from16 v4, v25

    move-object/from16 v3, v26

    goto/16 :goto_a

    .line 171
    .end local v3    # "line":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move/from16 v1, v20

    move/from16 v4, v25

    move-object/from16 v3, v26

    goto/16 :goto_d

    .line 169
    :catch_1
    move-exception v0

    move/from16 v4, v25

    move-object/from16 v3, v26

    goto/16 :goto_e

    .line 160
    .end local v25    # "hasArmV6":Z
    .restart local v3    # "line":Ljava/lang/String;
    .local v4, "hasArmV6":Z
    :cond_1d
    move/from16 v25, v4

    .line 131
    .end local v3    # "line":Ljava/lang/String;
    .end local v4    # "hasArmV6":Z
    .restart local v25    # "hasArmV6":Z
    :cond_1e
    move/from16 v4, v25

    move-object/from16 v3, v26

    goto/16 :goto_a

    .line 171
    .end local v25    # "hasArmV6":Z
    .restart local v4    # "hasArmV6":Z
    :catchall_1
    move-exception v0

    move/from16 v25, v4

    move/from16 v1, v20

    move-object/from16 v3, v26

    .end local v4    # "hasArmV6":Z
    .restart local v25    # "hasArmV6":Z
    goto :goto_d

    .line 169
    .end local v25    # "hasArmV6":Z
    .restart local v4    # "hasArmV6":Z
    :catch_2
    move-exception v0

    move/from16 v25, v4

    move-object/from16 v3, v26

    .end local v4    # "hasArmV6":Z
    .restart local v25    # "hasArmV6":Z
    goto :goto_e

    .line 171
    .end local v25    # "hasArmV6":Z
    .restart local v4    # "hasArmV6":Z
    :catchall_2
    move-exception v0

    move/from16 v1, v20

    move-object/from16 v3, v26

    goto :goto_d

    .line 169
    :catch_3
    move-exception v0

    move-object/from16 v3, v26

    goto :goto_e

    .line 131
    .end local v26    # "fileReader":Ljava/io/FileReader;
    .local v3, "fileReader":Ljava/io/FileReader;
    .local v25, "line":Ljava/lang/String;
    :cond_1f
    move-object/from16 v26, v3

    move-object/from16 v3, v25

    .line 171
    .end local v3    # "fileReader":Ljava/io/FileReader;
    .end local v25    # "line":Ljava/lang/String;
    .restart local v26    # "fileReader":Ljava/io/FileReader;
    invoke-static {v15}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 172
    invoke-static/range {v26 .. v26}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 173
    move-object/from16 v0, v26

    move/from16 v3, v20

    move/from16 v20, v8

    move/from16 v8, v23

    goto :goto_f

    .line 171
    .end local v26    # "fileReader":Ljava/io/FileReader;
    .restart local v3    # "fileReader":Ljava/io/FileReader;
    :catchall_3
    move-exception v0

    move-object/from16 v26, v3

    move/from16 v1, v20

    .end local v3    # "fileReader":Ljava/io/FileReader;
    .restart local v26    # "fileReader":Ljava/io/FileReader;
    goto :goto_d

    .line 169
    .end local v26    # "fileReader":Ljava/io/FileReader;
    .restart local v3    # "fileReader":Ljava/io/FileReader;
    :catch_4
    move-exception v0

    move-object/from16 v26, v3

    .end local v3    # "fileReader":Ljava/io/FileReader;
    .restart local v26    # "fileReader":Ljava/io/FileReader;
    goto :goto_e

    .line 171
    .end local v26    # "fileReader":Ljava/io/FileReader;
    .local v25, "fileReader":Ljava/io/FileReader;
    :catchall_4
    move-exception v0

    move/from16 v1, v20

    move-object/from16 v3, v25

    goto :goto_d

    .line 169
    :catch_5
    move-exception v0

    move-object/from16 v3, v25

    goto :goto_e

    .line 171
    .end local v25    # "fileReader":Ljava/io/FileReader;
    .restart local v3    # "fileReader":Ljava/io/FileReader;
    :catchall_5
    move-exception v0

    move-object/from16 v25, v3

    move/from16 v1, v20

    .end local v20    # "hasFpu":Z
    .restart local v1    # "hasFpu":Z
    :goto_d
    invoke-static {v15}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 172
    invoke-static {v3}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 173
    throw v0

    .line 169
    .end local v1    # "hasFpu":Z
    .restart local v20    # "hasFpu":Z
    :catch_6
    move-exception v0

    move-object/from16 v25, v3

    .line 171
    :goto_e
    invoke-static {v15}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 172
    invoke-static {v3}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 173
    move-object v0, v3

    move/from16 v3, v20

    move/from16 v20, v8

    move/from16 v8, v23

    .line 174
    .end local v23    # "hasNeon":Z
    .local v0, "fileReader":Ljava/io/FileReader;
    .local v3, "hasFpu":Z
    .local v8, "hasNeon":Z
    .local v20, "isIntel":Z
    :goto_f
    if-nez v10, :cond_20

    .line 175
    const/4 v10, 0x1

    .line 177
    :cond_20
    sput-boolean v21, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    .line 179
    if-eqz v2, :cond_29

    .line 181
    if-eqz v12, :cond_22

    if-nez v7, :cond_22

    .line 184
    if-eqz v24, :cond_21

    if-eqz v20, :cond_21

    .line 185
    move-object/from16 v21, v0

    .end local v0    # "fileReader":Ljava/io/FileReader;
    .local v21, "fileReader":Ljava/io/FileReader;
    const-string v0, "Emulated armv7 detected, trying to launch x86 libraries"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10

    .line 184
    .end local v21    # "fileReader":Ljava/io/FileReader;
    .restart local v0    # "fileReader":Ljava/io/FileReader;
    :cond_21
    move-object/from16 v21, v0

    .line 187
    .end local v0    # "fileReader":Ljava/io/FileReader;
    .restart local v21    # "fileReader":Ljava/io/FileReader;
    const-string v0, "x86 build on non-x86 device"

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    .line 188
    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    goto :goto_10

    .line 181
    .end local v21    # "fileReader":Ljava/io/FileReader;
    .restart local v0    # "fileReader":Ljava/io/FileReader;
    :cond_22
    move-object/from16 v21, v0

    .line 190
    .end local v0    # "fileReader":Ljava/io/FileReader;
    .restart local v21    # "fileReader":Ljava/io/FileReader;
    if-eqz v13, :cond_23

    if-nez v4, :cond_23

    .line 191
    const-string v0, "ARM build on non ARM device"

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    .line 192
    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    .line 195
    :cond_23
    :goto_10
    if-eqz v17, :cond_24

    if-nez v5, :cond_24

    .line 196
    const-string v0, "MIPS build on non-MIPS device"

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    .line 197
    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    goto :goto_11

    .line 198
    :cond_24
    if-eqz v13, :cond_25

    if-eqz v5, :cond_25

    .line 199
    const-string v0, "ARM build on MIPS device"

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    .line 200
    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    .line 203
    :cond_25
    :goto_11
    iget v0, v2, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    move-object/from16 v23, v11

    const/16 v11, 0x28

    .end local v11    # "abis":[Ljava/lang/String;
    .local v23, "abis":[Ljava/lang/String;
    if-ne v0, v11, :cond_26

    iget-object v0, v2, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_arch:Ljava/lang/String;

    const-string v11, "v7"

    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    if-nez v6, :cond_26

    .line 204
    const-string v0, "ARMv7 build on non-ARMv7 device"

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    .line 205
    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    .line 207
    :cond_26
    iget v0, v2, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    const/16 v11, 0x28

    if-ne v0, v11, :cond_28

    .line 208
    iget-object v0, v2, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_arch:Ljava/lang/String;

    const-string v11, "v6"

    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    if-nez v4, :cond_27

    .line 209
    const-string v0, "ARMv6 build on non-ARMv6 device"

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    .line 210
    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    goto :goto_12

    .line 211
    :cond_27
    iget-boolean v0, v2, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_fpu:Z

    if-eqz v0, :cond_28

    if-nez v3, :cond_28

    .line 212
    const-string v0, "FPU-enabled build on non-FPU device"

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    .line 213
    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    .line 216
    :cond_28
    :goto_12
    if-eqz v18, :cond_2a

    if-nez v14, :cond_2a

    .line 217
    const-string v0, "64bits build on 32bits device"

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    .line 218
    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    goto :goto_13

    .line 179
    .end local v21    # "fileReader":Ljava/io/FileReader;
    .end local v23    # "abis":[Ljava/lang/String;
    .restart local v0    # "fileReader":Ljava/io/FileReader;
    .restart local v11    # "abis":[Ljava/lang/String;
    :cond_29
    move-object/from16 v21, v0

    move-object/from16 v23, v11

    .line 222
    .end local v0    # "fileReader":Ljava/io/FileReader;
    .end local v11    # "abis":[Ljava/lang/String;
    .restart local v21    # "fileReader":Ljava/io/FileReader;
    .restart local v23    # "abis":[Ljava/lang/String;
    :cond_2a
    :goto_13
    const/high16 v11, -0x40800000    # -1.0f

    .line 223
    .local v11, "frequency":F
    const/16 v16, 0x0

    .line 224
    .end local v21    # "fileReader":Ljava/io/FileReader;
    .local v16, "fileReader":Ljava/io/FileReader;
    const/4 v15, 0x0

    .line 225
    const-string v21, ""

    .line 227
    .local v21, "line":Ljava/lang/String;
    :try_start_b
    new-instance v0, Ljava/io/FileReader;
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_c
    .catch Ljava/lang/NumberFormatException; {:try_start_b .. :try_end_b} :catch_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    move-object/from16 v22, v2

    .end local v2    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .local v22, "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    :try_start_c
    const-string v2, "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq"

    invoke-direct {v0, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_a
    .catch Ljava/lang/NumberFormatException; {:try_start_c .. :try_end_c} :catch_9
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    move-object v2, v0

    .line 228
    .end local v16    # "fileReader":Ljava/io/FileReader;
    .local v2, "fileReader":Ljava/io/FileReader;
    :try_start_d
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v15, v0

    .line 229
    invoke-virtual {v15}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v0

    .line 230
    if-eqz v21, :cond_2b

    .line 231
    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_8
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_d} :catch_7
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    const/high16 v16, 0x447a0000    # 1000.0f

    div-float v11, v0, v16

    .line 238
    :cond_2b
    invoke-static {v15}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 239
    invoke-static {v2}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 240
    goto/16 :goto_16

    .line 238
    :catchall_6
    move-exception v0

    move-object/from16 v16, v2

    move/from16 v25, v11

    goto/16 :goto_17

    .line 234
    :catch_7
    move-exception v0

    move-object/from16 v16, v2

    move-object/from16 v2, v21

    goto :goto_14

    .line 232
    :catch_8
    move-exception v0

    move-object/from16 v16, v2

    move/from16 v25, v11

    goto :goto_15

    .line 238
    .end local v2    # "fileReader":Ljava/io/FileReader;
    .restart local v16    # "fileReader":Ljava/io/FileReader;
    :catchall_7
    move-exception v0

    move/from16 v25, v11

    goto/16 :goto_17

    .line 234
    :catch_9
    move-exception v0

    move-object/from16 v2, v21

    goto :goto_14

    .line 232
    :catch_a
    move-exception v0

    move/from16 v25, v11

    goto :goto_15

    .line 238
    .end local v22    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .local v2, "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    :catchall_8
    move-exception v0

    move-object/from16 v22, v2

    move/from16 v25, v11

    .end local v2    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .restart local v22    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    goto/16 :goto_17

    .line 234
    .end local v22    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .restart local v2    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    :catch_b
    move-exception v0

    move-object/from16 v22, v2

    move-object/from16 v2, v21

    .line 235
    .end local v21    # "line":Ljava/lang/String;
    .local v0, "e":Ljava/lang/NumberFormatException;
    .local v2, "line":Ljava/lang/String;
    .restart local v22    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    :goto_14
    move-object/from16 v21, v0

    .end local v0    # "e":Ljava/lang/NumberFormatException;
    .local v21, "e":Ljava/lang/NumberFormatException;
    :try_start_e
    const-string v0, "Could not parse maximum CPU frequency!"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    move/from16 v25, v11

    .end local v11    # "frequency":F
    .local v25, "frequency":F
    :try_start_f
    const-string v11, "Failed to parse: "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    .line 238
    nop

    .end local v21    # "e":Ljava/lang/NumberFormatException;
    invoke-static {v15}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 239
    invoke-static/range {v16 .. v16}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 240
    move-object/from16 v21, v2

    move-object/from16 v2, v16

    move/from16 v11, v25

    goto :goto_16

    .line 238
    :catchall_9
    move-exception v0

    move-object/from16 v21, v2

    goto/16 :goto_17

    .end local v25    # "frequency":F
    .restart local v11    # "frequency":F
    :catchall_a
    move-exception v0

    move/from16 v25, v11

    move-object/from16 v21, v2

    .end local v11    # "frequency":F
    .restart local v25    # "frequency":F
    goto/16 :goto_17

    .line 232
    .end local v22    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .end local v25    # "frequency":F
    .local v2, "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .restart local v11    # "frequency":F
    .local v21, "line":Ljava/lang/String;
    :catch_c
    move-exception v0

    move-object/from16 v22, v2

    move/from16 v25, v11

    .line 233
    .end local v2    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .end local v11    # "frequency":F
    .local v0, "ex":Ljava/io/IOException;
    .restart local v22    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .restart local v25    # "frequency":F
    :goto_15
    :try_start_10
    const-string v2, "Could not find maximum CPU frequency!"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_b

    .line 238
    nop

    .end local v0    # "ex":Ljava/io/IOException;
    invoke-static {v15}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 239
    invoke-static/range {v16 .. v16}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 240
    move-object/from16 v2, v16

    move/from16 v11, v25

    .line 243
    .end local v16    # "fileReader":Ljava/io/FileReader;
    .end local v25    # "frequency":F
    .local v2, "fileReader":Ljava/io/FileReader;
    .restart local v11    # "frequency":F
    :goto_16
    new-instance v0, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    invoke-direct {v0}, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;-><init>()V

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v2

    .end local v2    # "fileReader":Ljava/io/FileReader;
    .restart local v16    # "fileReader":Ljava/io/FileReader;
    const-string v2, "machineSpecs: hasArmV6: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", hasArmV7: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", hasX86: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", is64bits: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    iput-boolean v4, v0, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasArmV6:Z

    .line 247
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    iput-boolean v6, v0, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasArmV7:Z

    .line 248
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    iput-boolean v3, v0, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasFpu:Z

    .line 249
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    iput-boolean v5, v0, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasMips:Z

    .line 250
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    iput-boolean v8, v0, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasNeon:Z

    .line 251
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    iput-boolean v7, v0, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasX86:Z

    .line 252
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    iput-boolean v14, v0, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->is64bits:Z

    .line 253
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    iput v9, v0, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->bogoMIPS:F

    .line 254
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    iput v10, v0, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->processors:I

    .line 255
    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    iput v11, v0, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->frequency:F

    .line 256
    sget-boolean v0, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    return v0

    .line 238
    .end local v11    # "frequency":F
    .restart local v25    # "frequency":F
    :catchall_b
    move-exception v0

    :goto_17
    invoke-static {v15}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 239
    invoke-static/range {v16 .. v16}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 240
    throw v0

    .line 70
    .end local v3    # "hasFpu":Z
    .end local v4    # "hasArmV6":Z
    .end local v5    # "hasMips":Z
    .end local v6    # "hasArmV7":Z
    .end local v7    # "hasX86":Z
    .end local v8    # "hasNeon":Z
    .end local v9    # "bogoMIPS":F
    .end local v10    # "processors":I
    .end local v12    # "elfHasX86":Z
    .end local v13    # "elfHasArm":Z
    .end local v14    # "is64bits":Z
    .end local v15    # "br":Ljava/io/BufferedReader;
    .end local v16    # "fileReader":Ljava/io/FileReader;
    .end local v17    # "elfHasMips":Z
    .end local v18    # "elfIs64bits":Z
    .end local v19    # "lib":Ljava/io/File;
    .end local v20    # "isIntel":Z
    .end local v21    # "line":Ljava/lang/String;
    .end local v22    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .end local v23    # "abis":[Ljava/lang/String;
    .end local v24    # "hasPlaceHolder":Z
    .end local v25    # "frequency":F
    :cond_2c
    :goto_18
    sget-boolean v0, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    return v0
.end method

.method private static readArmAttributes(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z
    .locals 11
    .param p0, "in"    # Ljava/io/RandomAccessFile;
    .param p1, "elf"    # Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 420
    iget v0, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->sh_size:I

    new-array v0, v0, [B

    .line 421
    .local v0, "bytes":[B
    iget v1, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->sh_offset:I

    int-to-long v1, v1

    invoke-virtual {p0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 422
    invoke-virtual {p0, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 425
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 426
    .local v1, "buffer":Ljava/nio/ByteBuffer;
    iget-object v2, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->order:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 430
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    const/16 v3, 0x41

    if-eq v2, v3, :cond_0

    .line 431
    const/4 v2, 0x0

    return v2

    .line 434
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    const/4 v3, 0x1

    if-lez v2, :cond_8

    .line 435
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 436
    .local v2, "start_section":I
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    .line 437
    .local v4, "length":I
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->getString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v5

    .line 438
    .local v5, "vendor":Ljava/lang/String;
    const-string v6, "aeabi"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 440
    :goto_1
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    add-int v7, v2, v4

    if-ge v6, v7, :cond_8

    .line 441
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    .line 442
    .local v6, "start":I
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    .line 443
    .local v7, "tag":I
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    .line 445
    .local v8, "size":I
    if-eq v7, v3, :cond_1

    .line 446
    add-int v9, v6, v8

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 447
    goto :goto_1

    .line 451
    :cond_1
    :goto_2
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v9

    add-int v10, v6, v8

    if-ge v9, v10, :cond_6

    .line 452
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->getUleb128(Ljava/nio/ByteBuffer;)I

    move-result v7

    .line 453
    const/4 v9, 0x6

    if-ne v7, v9, :cond_2

    .line 454
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->getUleb128(Ljava/nio/ByteBuffer;)I

    move-result v9

    .line 455
    .local v9, "arch":I
    sget-object v10, Lorg/videolan/libvlc/util/VLCUtil;->CPU_archs:[Ljava/lang/String;

    aget-object v10, v10, v9

    iput-object v10, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_arch:Ljava/lang/String;

    .line 456
    .end local v9    # "arch":I
    goto :goto_2

    :cond_2
    const/16 v9, 0x1b

    if-ne v7, v9, :cond_3

    .line 457
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->getUleb128(Ljava/nio/ByteBuffer;)I

    .line 458
    iput-boolean v3, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_fpu:Z

    goto :goto_2

    .line 463
    :cond_3
    rem-int/lit16 v7, v7, 0x80

    .line 464
    const/4 v9, 0x4

    if-eq v7, v9, :cond_5

    const/4 v9, 0x5

    if-eq v7, v9, :cond_5

    const/16 v9, 0x20

    if-eq v7, v9, :cond_5

    if-le v7, v9, :cond_4

    and-int/lit8 v9, v7, 0x1

    if-eqz v9, :cond_4

    goto :goto_3

    .line 467
    :cond_4
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->getUleb128(Ljava/nio/ByteBuffer;)I

    goto :goto_2

    .line 465
    :cond_5
    :goto_3
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->getString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    goto :goto_2

    .line 470
    .end local v6    # "start":I
    .end local v7    # "tag":I
    .end local v8    # "size":I
    :cond_6
    goto :goto_1

    .line 473
    .end local v2    # "start_section":I
    .end local v4    # "length":I
    .end local v5    # "vendor":Ljava/lang/String;
    :cond_7
    goto :goto_0

    .line 474
    :cond_8
    return v3
.end method

.method private static readHeader(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z
    .locals 6
    .param p0, "in"    # Ljava/io/RandomAccessFile;
    .param p1, "elf"    # Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 370
    const/16 v0, 0x34

    new-array v0, v0, [B

    .line 371
    .local v0, "bytes":[B
    invoke-virtual {p0, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 372
    const/4 v1, 0x0

    aget-byte v2, v0, v1

    const/16 v3, 0x7f

    if-ne v2, v3, :cond_3

    const/4 v2, 0x1

    aget-byte v3, v0, v2

    const/16 v4, 0x45

    if-ne v3, v4, :cond_3

    const/4 v3, 0x2

    aget-byte v4, v0, v3

    const/16 v5, 0x4c

    if-ne v4, v5, :cond_3

    const/4 v4, 0x3

    aget-byte v4, v0, v4

    const/16 v5, 0x46

    if-ne v4, v5, :cond_3

    const/4 v4, 0x4

    aget-byte v5, v0, v4

    if-eq v5, v2, :cond_0

    aget-byte v5, v0, v4

    if-eq v5, v3, :cond_0

    goto :goto_1

    .line 381
    :cond_0
    aget-byte v4, v0, v4

    if-ne v4, v3, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->is64bits:Z

    .line 382
    const/4 v1, 0x5

    aget-byte v1, v0, v1

    if-ne v1, v2, :cond_2

    .line 383
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    goto :goto_0

    .line 384
    :cond_2
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    :goto_0
    iput-object v1, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->order:Ljava/nio/ByteOrder;

    .line 387
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 388
    .local v1, "buffer":Ljava/nio/ByteBuffer;
    iget-object v3, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->order:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 390
    const/16 v3, 0x12

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v3

    iput v3, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    .line 391
    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    iput v3, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_shoff:I

    .line 392
    const/16 v3, 0x30

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v3

    iput v3, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_shnum:I

    .line 393
    return v2

    .line 377
    .end local v1    # "buffer":Ljava/nio/ByteBuffer;
    :cond_3
    :goto_1
    const-string v2, "VLC/LibVLC/Util"

    const-string v3, "ELF header invalid"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    return v1
.end method

.method private static readLib(Ljava/io/File;)Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .locals 5
    .param p0, "file"    # Ljava/io/File;

    .line 332
    const-string v0, "r"

    const/4 v1, 0x0

    .line 334
    .local v1, "in":Ljava/io/RandomAccessFile;
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/RandomAccessFile;

    invoke-direct {v3, p0, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v3

    .line 336
    new-instance v3, Lorg/videolan/libvlc/util/VLCUtil$ElfData;

    invoke-direct {v3, v2}, Lorg/videolan/libvlc/util/VLCUtil$ElfData;-><init>(Lorg/videolan/libvlc/util/VLCUtil-IA;)V

    .line 337
    .local v3, "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    invoke-static {v1, v3}, Lorg/videolan/libvlc/util/VLCUtil;->readHeader(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z

    move-result v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_0

    .line 338
    nop

    .line 363
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 338
    return-object v2

    .line 340
    :cond_0
    :try_start_1
    iget v4, v3, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    sparse-switch v4, :sswitch_data_0

    .line 357
    nop

    .line 363
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 357
    return-object v2

    .line 347
    :sswitch_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 348
    new-instance v4, Ljava/io/RandomAccessFile;

    invoke-direct {v4, p0, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v4

    .line 349
    invoke-static {v1, v3}, Lorg/videolan/libvlc/util/VLCUtil;->readSection(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z

    move-result v4
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v4, :cond_1

    .line 350
    nop

    .line 363
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 350
    return-object v2

    .line 351
    :cond_1
    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 352
    new-instance v4, Ljava/io/RandomAccessFile;

    invoke-direct {v4, p0, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v4

    .line 353
    invoke-static {v1, v3}, Lorg/videolan/libvlc/util/VLCUtil;->readArmAttributes(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z

    move-result v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v0, :cond_2

    .line 354
    nop

    .line 363
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 354
    return-object v2

    .line 359
    :cond_2
    nop

    .line 363
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 359
    return-object v3

    .line 345
    :sswitch_1
    nop

    .line 363
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 345
    return-object v3

    .line 363
    .end local v3    # "elf":Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    :catchall_0
    move-exception v0

    goto :goto_0

    .line 360
    :catch_0
    move-exception v0

    .line 361
    .local v0, "e":Ljava/io/IOException;
    :try_start_4
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 363
    .end local v0    # "e":Ljava/io/IOException;
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 364
    nop

    .line 365
    return-object v2

    .line 363
    :goto_0
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    .line 364
    throw v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_1
        0x8 -> :sswitch_1
        0x28 -> :sswitch_0
        0x3e -> :sswitch_1
        0xb7 -> :sswitch_1
    .end sparse-switch
.end method

.method private static readSection(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z
    .locals 5
    .param p0, "in"    # Ljava/io/RandomAccessFile;
    .param p1, "elf"    # Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 397
    const/16 v0, 0x28

    new-array v0, v0, [B

    .line 398
    .local v0, "bytes":[B
    iget v1, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_shoff:I

    int-to-long v1, v1

    invoke-virtual {p0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 400
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_shnum:I

    if-ge v1, v2, :cond_1

    .line 401
    invoke-virtual {p0, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 404
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 405
    .local v2, "buffer":Ljava/nio/ByteBuffer;
    iget-object v3, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->order:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 407
    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    .line 408
    .local v3, "sh_type":I
    const v4, 0x70000003

    if-eq v3, v4, :cond_0

    .line 409
    nop

    .line 400
    .end local v2    # "buffer":Ljava/nio/ByteBuffer;
    .end local v3    # "sh_type":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 411
    .restart local v2    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v3    # "sh_type":I
    :cond_0
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    iput v4, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->sh_offset:I

    .line 412
    const/16 v4, 0x14

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    iput v4, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->sh_size:I

    .line 413
    const/4 v4, 0x1

    return v4

    .line 416
    .end local v1    # "i":I
    .end local v2    # "buffer":Ljava/nio/ByteBuffer;
    .end local v3    # "sh_type":I
    :cond_1
    const/4 v1, 0x0

    return v1
.end method

.method private static searchLibrary(Landroid/content/pm/ApplicationInfo;)Ljava/io/File;
    .locals 8
    .param p0, "applicationInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 302
    iget v0, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 303
    const-string v0, "java.library.path"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 304
    .local v0, "property":Ljava/lang/String;
    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 305
    .local v0, "libraryPaths":[Ljava/lang/String;
    goto :goto_0

    .line 306
    .end local v0    # "libraryPaths":[Ljava/lang/String;
    :cond_0
    new-array v0, v1, [Ljava/lang/String;

    .line 307
    .restart local v0    # "libraryPaths":[Ljava/lang/String;
    iget-object v1, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    aput-object v1, v0, v2

    .line 309
    :goto_0
    aget-object v1, v0, v2

    const/4 v3, 0x0

    const-string v4, "VLC/LibVLC/Util"

    if-nez v1, :cond_1

    .line 310
    const-string v1, "can\'t find library path"

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    return-object v3

    .line 316
    :cond_1
    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_3

    aget-object v5, v0, v2

    .line 317
    .local v5, "libraryPath":Ljava/lang/String;
    new-instance v6, Ljava/io/File;

    const-string v7, "libvlcjni.so"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 318
    .local v6, "lib":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6}, Ljava/io/File;->canRead()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 319
    return-object v6

    .line 316
    .end local v5    # "libraryPath":Ljava/lang/String;
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 321
    .end local v6    # "lib":Ljava/io/File;
    :cond_3
    const-string v1, "WARNING: Can\'t find shared library"

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    return-object v3
.end method
