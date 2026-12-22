.class Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;
.super Lcom/arcsoft/camera2/portability/CameraCapabilities;
.source "AndroidCameraCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;,
        Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;
    }
.end annotation


# static fields
.field private static final SUPPORT_AEBRACKET_KEY:Ljava/lang/String; = "ae-bracket-hdr-values"

.field private static final SUPPORT_DENOISE_KEY:Ljava/lang/String; = "denoise-values"

.field private static final SUPPORT_FLIP_KEY:Ljava/lang/String; = "flip-mode-values"

.field private static final SUPPORT_ISO_KEY:Ljava/lang/String; = "iso-values"

.field private static final SUPPORT_ZSL_KEY:Ljava/lang/String; = "zsl-values"

.field public static final ZOOM_MULTIPLIER:F = 100.0f


# instance fields
.field private final mFpsComparator:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;

.field private final mSizeComparator:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;


# direct methods
.method constructor <init>(Landroid/hardware/Camera$Parameters;)V
    .locals 4

    .line 28
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    invoke-direct {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;-><init>()V

    invoke-direct {p0, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;-><init>(Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;)V

    .line 24
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$1;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFpsComparator:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;

    .line 25
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$1;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mSizeComparator:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;

    .line 29
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getMaxExposureCompensation()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraMaxExposureCompensation:I

    .line 30
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getMinExposureCompensation()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraMinExposureCompensation:I

    .line 31
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getExposureCompensationStep()F

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraExposureCompensationStep:F

    .line 32
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getMaxNumDetectedFaces()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mMaxNumOfDetectedFacesSupported:I

    .line 33
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getMaxNumMeteringAreas()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mMaxNumOfMeteringArea:I

    .line 34
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getPreferredPreviewSizeForVideo()Landroid/hardware/Camera$Size;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/arcsoft/camera2/portability/Size;-><init>(Landroid/hardware/Camera$Size;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mPreferredVideoPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    .line 35
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraSupportedPreviewFormats:Ljava/util/Set;

    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFormats()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 36
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraSupportedPhotoFormats:Ljava/util/Set;

    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedPictureFormats()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 37
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->isZoomSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getZoomRatios()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getMaxZoom()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mMaxZoomRatio:F

    .line 38
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getHorizontalViewAngle()F

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mAngleViewHorizontal:F

    .line 39
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getVerticalViewAngle()F

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mAngleViewVertical:F

    .line 40
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraPreviewFpsRange(Landroid/hardware/Camera$Parameters;)V

    .line 41
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraPreviewSizes(Landroid/hardware/Camera$Parameters;)V

    .line 42
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraVideoSizes(Landroid/hardware/Camera$Parameters;)V

    .line 43
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraPictureSizes(Landroid/hardware/Camera$Parameters;)V

    .line 44
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraSceneModes(Landroid/hardware/Camera$Parameters;)V

    .line 45
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraFlashModes(Landroid/hardware/Camera$Parameters;)V

    .line 46
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraFocusModes(Landroid/hardware/Camera$Parameters;)V

    .line 47
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraWhiteBalances(Landroid/hardware/Camera$Parameters;)V

    .line 49
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->isZoomSupported()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 50
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZOOM:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 52
    :cond_1
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->isVideoSnapshotSupported()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 53
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_SNAPSHOT:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 55
    :cond_2
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 56
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getMaxNumFocusAreas()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mAreasFocusOfNumMax:I

    .line 57
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mAreasFocusOfNumMax:I

    if-lez v0, :cond_3

    .line 58
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FOCUS_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 61
    :cond_3
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mMaxNumOfMeteringArea:I

    if-lez v0, :cond_4

    .line 62
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->METERING_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 64
    :cond_4
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->isAutoExposureLockSupported()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 65
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_EXPOSURE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 67
    :cond_5
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->isAutoWhiteBalanceLockSupported()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 68
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_WHITE_BALANCE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 70
    :cond_6
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->isVideoStabilizationSupported()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 71
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_STABILIZATION:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_7
    const-string/jumbo v0, "zsl-values"

    .line 73
    invoke-virtual {p1, v0}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 74
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_8

    .line 75
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZSL:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_8
    const-string v0, "denoise-values"

    .line 78
    invoke-virtual {p1, v0}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 79
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_9

    .line 80
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->DENOISE:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_9
    const-string v0, "flip-mode-values"

    .line 82
    invoke-virtual {p1, v0}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 83
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_a

    .line 84
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FLIP:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_a
    const-string v0, "ae-bracket-hdr-values"

    .line 86
    invoke-virtual {p1, v0}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 87
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b

    .line 88
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->HDR_BURST:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 90
    :cond_b
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraMinExposureCompensation:I

    const/4 v1, 0x0

    if-nez v0, :cond_c

    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraMaxExposureCompensation:I

    if-eqz v0, :cond_d

    :cond_c
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraExposureCompensationStep:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_d

    .line 91
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->EXPOSURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 95
    :cond_d
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraISOs(Landroid/hardware/Camera$Parameters;)V

    .line 96
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildColorEffect(Landroid/hardware/Camera$Parameters;)V

    .line 97
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildAntibanding(Landroid/hardware/Camera$Parameters;)V

    const-wide/16 v2, 0x0

    .line 98
    iput-wide v2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mTimeExposureMax:J

    .line 99
    iput-wide v2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mTimeExposureMin:J

    .line 100
    iput v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mDistanceFocusMin:F

    return-void
.end method

.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;)V
    .locals 1

    .line 104
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;-><init>(Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    .line 24
    new-instance p1, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$1;)V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFpsComparator:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;

    .line 25
    new-instance p1, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;

    invoke-direct {p1, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$1;)V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mSizeComparator:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;

    return-void
.end method

.method private buildCameraISOs(Landroid/hardware/Camera$Parameters;)V
    .locals 5

    const-string v0, "iso-values"

    .line 292
    invoke-virtual {p1, v0}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 293
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_9

    :cond_0
    const-string v0, ","

    .line 295
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 296
    array-length v0, p1

    if-lez v0, :cond_11

    const/4 v0, 0x3

    .line 299
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_11

    aget-object v3, p1, v2

    .line 300
    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISOAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_f

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISOAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_7

    .line 302
    :cond_1
    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO100:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_e

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO100:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto/16 :goto_6

    .line 304
    :cond_2
    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO200:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_d

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO200:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto/16 :goto_5

    .line 306
    :cond_3
    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO400:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_c

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO400:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto/16 :goto_4

    .line 308
    :cond_4
    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO800:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO800:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto/16 :goto_3

    .line 310
    :cond_5
    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO1600:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO1600:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_2

    .line 312
    :cond_6
    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO3200:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_9

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO3200:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_1

    .line 314
    :cond_7
    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO6400:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_8

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO6400:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 315
    :cond_8
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mISOSupported:Ljava/util/List;

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO6400:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 313
    :cond_9
    :goto_1
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mISOSupported:Ljava/util/List;

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO3200:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 311
    :cond_a
    :goto_2
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mISOSupported:Ljava/util/List;

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO1600:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 309
    :cond_b
    :goto_3
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mISOSupported:Ljava/util/List;

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO800:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 307
    :cond_c
    :goto_4
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mISOSupported:Ljava/util/List;

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO400:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 305
    :cond_d
    :goto_5
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mISOSupported:Ljava/util/List;

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO200:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 303
    :cond_e
    :goto_6
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mISOSupported:Ljava/util/List;

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO100:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 301
    :cond_f
    :goto_7
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mISOSupported:Ljava/util/List;

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISOAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_10
    :goto_8
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_11
    :goto_9
    return-void
.end method

.method private buildCameraPictureSizes(Landroid/hardware/Camera$Parameters;)V
    .locals 4

    .line 136
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedPictureSizes()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 138
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/Camera$Size;

    .line 139
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mSizesPhotoSupported:Ljava/util/List;

    new-instance v2, Lcom/arcsoft/camera2/portability/Size;

    iget v3, v0, Landroid/hardware/Camera$Size;->width:I

    iget v0, v0, Landroid/hardware/Camera$Size;->height:I

    invoke-direct {v2, v3, v0}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 142
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mSizesPhotoSupported:Ljava/util/List;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mSizeComparator:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private buildCameraPreviewFpsRange(Landroid/hardware/Camera$Parameters;)V
    .locals 1

    .line 108
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFpsRange()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 110
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mRangeFpsPreviewSupported:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 112
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mRangeFpsPreviewSupported:Ljava/util/List;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mFpsComparator:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private buildCameraPreviewSizes(Landroid/hardware/Camera$Parameters;)V
    .locals 4

    .line 116
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 118
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/Camera$Size;

    .line 119
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mSizesPreviewSupported:Ljava/util/List;

    new-instance v2, Lcom/arcsoft/camera2/portability/Size;

    iget v3, v0, Landroid/hardware/Camera$Size;->width:I

    iget v0, v0, Landroid/hardware/Camera$Size;->height:I

    invoke-direct {v2, v3, v0}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 122
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mSizesPreviewSupported:Ljava/util/List;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mSizeComparator:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private buildCameraSceneModes(Landroid/hardware/Camera$Parameters;)V
    .locals 2

    .line 147
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedSceneModes()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 149
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "auto"

    .line 150
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 151
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const-string v1, "theatre"

    .line 152
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 153
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->THEATRE:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const-string v1, "sunset"

    .line 154
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 155
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->SUNSET:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    const-string v1, "steadyphoto"

    .line 156
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 157
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->STEADYPHOTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    const-string v1, "sports"

    .line 158
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 159
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->SPORTS:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    const-string v1, "snow"

    .line 160
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 161
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->SNOW:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    const-string v1, "portrait"

    .line 162
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 163
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->PORTRAIT:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_7
    const-string v1, "party"

    .line 164
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 165
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->PARTY:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_8
    const-string v1, "night-portrait"

    .line 166
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 167
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->NIGHT_PORTRAIT:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_9
    const-string v1, "night"

    .line 168
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 169
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->NIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_a
    const-string v1, "landscape"

    .line 170
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 171
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->LANDSCAPE:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_b
    const-string v1, "hdr"

    .line 172
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 173
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->HDR:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_c
    const-string v1, "fireworks"

    .line 174
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 175
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->FIREWORKS:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_d
    const-string v1, "candlelight"

    .line 176
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 177
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->CANDLELIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_e
    const-string v1, "beach"

    .line 178
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 179
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->BEACH:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_f
    const-string v1, "barcode"

    .line 180
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 181
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->BARCODE:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_10
    const-string v1, "action"

    .line 182
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 183
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->ACTION:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_11
    return-void
.end method

.method private buildCameraVideoSizes(Landroid/hardware/Camera$Parameters;)V
    .locals 4

    .line 126
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedVideoSizes()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 128
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/Camera$Size;

    .line 129
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mSizesVideoSupported:Ljava/util/List;

    new-instance v2, Lcom/arcsoft/camera2/portability/Size;

    iget v3, v0, Landroid/hardware/Camera$Size;->width:I

    iget v0, v0, Landroid/hardware/Camera$Size;->height:I

    invoke-direct {v2, v3, v0}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 132
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mSizesVideoSupported:Ljava/util/List;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mSizeComparator:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private buildColorEffect(Landroid/hardware/Camera$Parameters;)V
    .locals 2

    .line 266
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedColorEffects()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 267
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 270
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 271
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->NONE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 272
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->NONE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 273
    :cond_2
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->MONO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 274
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->MONO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 275
    :cond_3
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->NEGATIVE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 276
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->NEGATIVE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 277
    :cond_4
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->BROWN:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 278
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->BROWN:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 279
    :cond_5
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->SEPIA:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 280
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->SEPIA:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 281
    :cond_6
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->AQUA:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 282
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->AQUA:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 283
    :cond_7
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->WHITEBOARD:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 284
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->WHITEBOARD:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 285
    :cond_8
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->BLACKBOARD:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 286
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->BLACKBOARD:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_9
    :goto_1
    return-void
.end method


# virtual methods
.method public buildAntibanding(Landroid/hardware/Camera$Parameters;)V
    .locals 3

    .line 322
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mAntibandingSupported:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 323
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedAntibanding()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 324
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    const/16 v0, 0xb

    .line 327
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 328
    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDINGOFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 329
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mAntibandingSupported:Ljava/util/Set;

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDINGOFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 330
    :cond_1
    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDING50HZ:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 331
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mAntibandingSupported:Ljava/util/Set;

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDING50HZ:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 332
    :cond_2
    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDING60HZ:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 333
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mAntibandingSupported:Ljava/util/Set;

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDING60HZ:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 334
    :cond_3
    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDINGAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 335
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mAntibandingSupported:Ljava/util/Set;

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDINGAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    return-void
.end method

.method protected buildCameraFlashModes(Landroid/hardware/Camera$Parameters;)V
    .locals 2

    .line 190
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 191
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedFlashModes()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 194
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    sget-object p1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->NO_FLASH:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 196
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "auto"

    .line 197
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 198
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const-string v1, "off"

    .line 199
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 200
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    const-string v1, "on"

    .line 201
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 202
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->ON:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    const-string v1, "red-eye"

    .line 203
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 204
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->RED_EYE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    const-string v1, "torch"

    .line 205
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 206
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->TORCH:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    :goto_1
    return-void
.end method

.method protected buildCameraFocusModes(Landroid/hardware/Camera$Parameters;)V
    .locals 2

    .line 241
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 242
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 246
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "auto"

    .line 247
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 248
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const-string v1, "macro"

    .line 249
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 250
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->MACRO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    const-string v1, "infinity"

    .line 251
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 252
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->INFINITY:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    const-string v1, "fixed"

    .line 253
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 254
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->FIXED:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    const-string v1, "edof"

    .line 255
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 256
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->EDOF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    const-string v1, "continuous-video"

    .line 257
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 258
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_VIDEO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_7
    const-string v1, "continuous-picture"

    .line 259
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 260
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_PICTURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_8
    return-void
.end method

.method protected buildCameraWhiteBalances(Landroid/hardware/Camera$Parameters;)V
    .locals 2

    .line 213
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 214
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedWhiteBalance()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 216
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "auto"

    .line 217
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 218
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const-string v1, "sunset"

    .line 219
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 220
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->SUNSET:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const-string v1, "warm-fluorescent"

    .line 221
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 222
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->WARM_FLUORESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    const-string v1, "twilight"

    .line 223
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 224
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->TWILIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    const-string v1, "shade"

    .line 225
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 226
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->SHADE:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    const-string v1, "incandescent"

    .line 227
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 228
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->INCANDESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    const-string v1, "fluorescent"

    .line 229
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 230
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->FLUORESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_7
    const-string v1, "daylight"

    .line 231
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 232
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->DAYLIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_8
    const-string v1, "cloudy-daylight"

    .line 233
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 234
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_9
    return-void
.end method
