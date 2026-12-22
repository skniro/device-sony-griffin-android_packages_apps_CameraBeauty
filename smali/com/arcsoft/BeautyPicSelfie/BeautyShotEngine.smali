.class public Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;
.super Ljava/lang/Object;
.source "BeautyShotEngine.java"


# static fields
.field public static final ASVL_PAF_NV12:I = 0x801

.field public static final ASVL_PAF_NV21:I = 0x802

.field public static final PICSELFIE_MODEL_PERFORMANCE_FIRST:I = 0x2

.field public static final PICSELFIE_MODEL_QUALITY_FIRST:I = 0x1

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mEngine:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 31
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "BeautyShotEngine"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "mpbase"

    .line 40
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v0, "arcsoft_beautyshot"

    .line 41
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v0, "arcsoft_picselfie_algorithm"

    .line 42
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v0, "beauty_picselfie"

    .line 43
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 32
    iput-wide v0, p0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    return-void
.end method

.method private native _SetLogLevel(I)V
.end method

.method private native native_CaptureProcessYUV(J[BIII)[B
.end method

.method private native native_CaptureProcessYUVEx(J[BIIIIIIIFZZ)[B
.end method

.method private native native_CaptureProcessYUVEx2(J[Ljava/nio/ByteBuffer;IIIIIIIFZZ)[B
.end method

.method private native native_CaptureProcessYUVEx3(J[Ljava/nio/ByteBuffer;IIIIIIIIFZLcom/arcsoft/camera/engine/def/MFaceResult;)[B
.end method

.method private native native_EnableBeautyPicselfie(JZZ)V
.end method

.method public static native native_FDCreate(III)J
.end method

.method public static native native_FDDestroy(J)I
.end method

.method public static native native_FDProcessEx(J[Ljava/nio/ByteBuffer;IIII)Lcom/arcsoft/camera/engine/def/MFaceResult;
.end method

.method private native native_InitEngine(IIII)J
.end method

.method private native native_PreviewProcess(J[BIIIIIIIFZ)[B
.end method

.method private native native_PreviewProcessEx(J[Ljava/nio/ByteBuffer;III)V
.end method

.method private native native_PreviewProcessEx2(J[Ljava/nio/ByteBuffer;IIIIIIIIFLcom/arcsoft/camera/engine/def/MFaceResult;)V
.end method

.method private native native_SetParams(JIIIIF)V
.end method

.method private native native_UninitEngine(J)V
.end method


# virtual methods
.method public declared-synchronized CaptureProcess([BIII)[B
    .locals 7

    monitor-enter p0

    .line 79
    :try_start_0
    iget-wide v1, p0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    move-object v0, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_CaptureProcessYUV(J[BIII)[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized CaptureProcessYuvEx([BIIIIIIIFZZ)[B
    .locals 16

    move-object/from16 v15, p0

    monitor-enter p0

    .line 83
    :try_start_0
    iget-wide v2, v15, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    move-object/from16 v1, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move/from16 v12, p9

    move/from16 v13, p10

    move/from16 v14, p11

    invoke-direct/range {v1 .. v14}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_CaptureProcessYUVEx(J[BIIIIIIIFZZ)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized CaptureProcessYuvEx2([Ljava/nio/ByteBuffer;IIIIIIIFZZ)[B
    .locals 16

    move-object/from16 v15, p0

    monitor-enter p0

    .line 87
    :try_start_0
    iget-wide v2, v15, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    move-object/from16 v1, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move/from16 v12, p9

    move/from16 v13, p10

    move/from16 v14, p11

    invoke-direct/range {v1 .. v14}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_CaptureProcessYUVEx2(J[Ljava/nio/ByteBuffer;IIIIIIIFZZ)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized CaptureProcessYuvEx3([Ljava/nio/ByteBuffer;IIIIIIIIFZLcom/arcsoft/camera/engine/def/MFaceResult;)[B
    .locals 16

    move-object/from16 v15, p0

    monitor-enter p0

    .line 91
    :try_start_0
    iget-wide v2, v15, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    move-object/from16 v1, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move/from16 v12, p9

    move/from16 v13, p10

    move/from16 v14, p11

    move-object/from16 v15, p12

    invoke-direct/range {v1 .. v15}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_CaptureProcessYUVEx3(J[Ljava/nio/ByteBuffer;IIIIIIIIFZLcom/arcsoft/camera/engine/def/MFaceResult;)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized EnableBeautyPicselfie(ZZ)V
    .locals 2

    monitor-enter p0

    .line 65
    :try_start_0
    iget-wide v0, p0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_EnableBeautyPicselfie(JZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized Init(IIII)J
    .locals 3

    monitor-enter p0

    .line 47
    :try_start_0
    sget-object v0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Init width = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " height = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " format = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " picselfieMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 48
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_InitEngine(IIII)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    monitor-exit p0

    return-wide p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized PreviewProcess([BIIIIIIIFZ)[B
    .locals 15

    move-object v14, p0

    monitor-enter p0

    .line 69
    :try_start_0
    iget-wide v2, v14, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    move-object v1, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-direct/range {v1 .. v13}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_PreviewProcess(J[BIIIIIIIFZ)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized PreviewProcessEx([Ljava/nio/ByteBuffer;III)V
    .locals 7

    monitor-enter p0

    .line 73
    :try_start_0
    iget-wide v1, p0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    move-object v0, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_PreviewProcessEx(J[Ljava/nio/ByteBuffer;III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized PreviewProcessEx2([Ljava/nio/ByteBuffer;IIIIIIIIFLcom/arcsoft/camera/engine/def/MFaceResult;)V
    .locals 16

    move-object/from16 v15, p0

    monitor-enter p0

    .line 76
    :try_start_0
    iget-wide v2, v15, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    move-object/from16 v1, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move/from16 v12, p9

    move/from16 v13, p10

    move-object/from16 v14, p11

    invoke-direct/range {v1 .. v14}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_PreviewProcessEx2(J[Ljava/nio/ByteBuffer;IIIIIIIIFLcom/arcsoft/camera/engine/def/MFaceResult;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized SetParams(IIIIF)V
    .locals 8

    monitor-enter p0

    .line 61
    :try_start_0
    iget-wide v1, p0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    move-object v0, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_SetParams(JIIIIF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized Uninit()V
    .locals 3

    monitor-enter p0

    .line 54
    :try_start_0
    sget-object v0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Unint <----"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 55
    iget-wide v1, p0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_UninitEngine(J)V

    const-wide/16 v1, 0x0

    .line 56
    iput-wide v1, p0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->mEngine:J

    const-string v1, "Unint ---->"

    .line 57
    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
