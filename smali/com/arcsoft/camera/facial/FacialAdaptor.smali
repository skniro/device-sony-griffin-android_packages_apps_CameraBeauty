.class public Lcom/arcsoft/camera/facial/FacialAdaptor;
.super Ljava/lang/Object;
.source "FacialAdaptor.java"

# interfaces
.implements Lcom/arcsoft/camera/module/PreviewCallBack;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/facial/FacialAdaptor$FaceDetectionCallback;,
        Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;
    }
.end annotation


# static fields
.field public static mbSupportHardWareFacial:Z = false


# instance fields
.field private final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private mArcFaceDetectEngine:J

.field private mArcSoftFaceDetectHandler:I

.field private mAreaMatrix:Lcom/arcsoft/camera/engine/def/MAreaMatrix;

.field private mCallback:Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;

.field private mCameraId:I

.field private mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private final mFaceDectionListener:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;

.field private mHandler:Landroid/os/Handler;

.field private mRatioX:F

.field private mRatioY:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/engine/def/MAreaMatrix;Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;)V
    .locals 2

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCameraId:I

    .line 28
    iput v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mArcSoftFaceDetectHandler:I

    const-wide/16 v0, 0x0

    .line 29
    iput-wide v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mArcFaceDetectEngine:J

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mAreaMatrix:Lcom/arcsoft/camera/engine/def/MAreaMatrix;

    .line 32
    iput-object v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCallback:Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;

    .line 33
    iput-object v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 34
    iput-object v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mHandler:Landroid/os/Handler;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 35
    iput v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mRatioX:F

    .line 36
    iput v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mRatioY:F

    .line 71
    new-instance v0, Lcom/arcsoft/camera/facial/FacialAdaptor$FaceDetectionCallback;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/facial/FacialAdaptor$FaceDetectionCallback;-><init>(Lcom/arcsoft/camera/facial/FacialAdaptor;)V

    iput-object v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mFaceDectionListener:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;

    .line 73
    iput-object p2, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCallback:Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;

    .line 74
    iput-object p1, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mAreaMatrix:Lcom/arcsoft/camera/engine/def/MAreaMatrix;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/facial/FacialAdaptor;)F
    .locals 0

    .line 17
    iget p0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mRatioX:F

    return p0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/facial/FacialAdaptor;)F
    .locals 0

    .line 17
    iget p0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mRatioY:F

    return p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/facial/FacialAdaptor;)Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object p0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/facial/FacialAdaptor;)Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCallback:Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;

    return-object p0
.end method


# virtual methods
.method public onPreviewFrame([Ljava/nio/ByteBuffer;IIIII)V
    .locals 8

    .line 132
    iget-wide v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mArcFaceDetectEngine:J

    const-wide/16 v2, 0x0

    cmp-long p5, v0, v2

    if-eqz p5, :cond_0

    .line 133
    const-class p5, Lcom/arcsoft/camera/facial/FacialAdaptor;

    monitor-enter p5

    .line 134
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[twoTag] onPreviewFrame, detectType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    invoke-static {v0, p6}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 136
    iget-wide v1, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mArcFaceDetectEngine:J

    const/16 v7, 0x802

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-static/range {v1 .. v7}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_FDProcessEx(J[Ljava/nio/ByteBuffer;IIII)Lcom/arcsoft/camera/engine/def/MFaceResult;

    move-result-object p1

    .line 137
    iget-object p0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCallback:Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;->onFaceResultCallback(Lcom/arcsoft/camera/engine/def/MFaceResult;)V

    .line 138
    monitor-exit p5

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit p5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_0
    :goto_0
    return-void
.end method

.method public setCamera(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;ILandroid/os/Handler;)V
    .locals 0

    .line 87
    iput p2, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCameraId:I

    .line 88
    iput-object p1, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 89
    iput-object p3, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public setCamera2Params(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 79
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 80
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    .line 81
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    int-to-float v0, v0

    div-float/2addr v1, v0

    iput v1, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mRatioX:F

    .line 82
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p2, v2

    int-to-float p1, p1

    div-float/2addr p2, p1

    iput p2, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mRatioY:F

    :cond_0
    return-void
.end method

.method public startFaceDetection(II)V
    .locals 4

    .line 93
    sget-boolean v0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mbSupportHardWareFacial:Z

    if-eqz v0, :cond_1

    .line 94
    iget-object p1, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz p1, :cond_2

    .line 95
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;

    move-result-object p1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->isFaceDetectionSupported()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 96
    iget-object p1, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object p2, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mFaceDectionListener:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;

    invoke-virtual {p1, p2, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setFaceDetectionCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;)V

    .line 98
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->startFaceDetection()V

    goto :goto_0

    .line 100
    :cond_1
    iget-wide v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mArcFaceDetectEngine:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    .line 101
    iget-object v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "startFaceDetection_FD_Create"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 102
    const-class v0, Lcom/arcsoft/camera/facial/FacialAdaptor;

    monitor-enter v0

    const/16 v1, 0x802

    .line 105
    :try_start_0
    invoke-static {p1, p2, v1}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_FDCreate(III)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mArcFaceDetectEngine:J

    .line 106
    iget-object p1, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCallback:Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;

    const/4 p2, 0x1

    invoke-interface {p1, p2, p0}, Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;->enablePreviewCallback(ZLcom/arcsoft/camera/module/PreviewCallBack;)V

    .line 107
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_2
    :goto_0
    return-void
.end method

.method public stopFaceDetection()V
    .locals 6

    .line 112
    sget-boolean v0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mbSupportHardWareFacial:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 113
    iget-object v0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_0

    .line 114
    invoke-virtual {v0, v1, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setFaceDetectionCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;)V

    .line 115
    iget-object p0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->stopFaceDetection()V

    :cond_0
    return-void

    .line 118
    :cond_1
    iget-wide v2, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mArcFaceDetectEngine:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_2

    .line 119
    const-class v0, Lcom/arcsoft/camera/facial/FacialAdaptor;

    monitor-enter v0

    .line 120
    :try_start_0
    iget-object v2, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mCallback:Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;

    const/4 v3, 0x0

    invoke-interface {v2, v3, v1}, Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;->enablePreviewCallback(ZLcom/arcsoft/camera/module/PreviewCallBack;)V

    .line 121
    iget-object v1, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "stopFaceDetection_FD_Destroy"

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 124
    iget-wide v1, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mArcFaceDetectEngine:J

    invoke-static {v1, v2}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->native_FDDestroy(J)I

    .line 125
    iput-wide v4, p0, Lcom/arcsoft/camera/facial/FacialAdaptor;->mArcFaceDetectEngine:J

    .line 126
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_2
    :goto_0
    return-void
.end method
