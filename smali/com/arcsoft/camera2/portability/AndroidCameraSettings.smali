.class public Lcom/arcsoft/camera2/portability/AndroidCameraSettings;
.super Lcom/arcsoft/camera2/portability/CameraSettings;
.source "AndroidCameraSettings.java"


# static fields
.field public static final AEBRACKET_KEY:Ljava/lang/String; = "ae-bracket-hdr"

.field public static final BURST_EXPOSURE_KEY:Ljava/lang/String; = "capture-burst-exposures"

.field public static final CAMERA_MODE:Ljava/lang/String; = "cam-mode"

.field public static final DENOISE_KEY:Ljava/lang/String; = "denoise"

.field public static final FLIP_H:Ljava/lang/String; = "flip-h"

.field public static final FLIP_KEY:Ljava/lang/String; = "snapshot-picture-flip"

.field public static final FLIP_OFF:Ljava/lang/String; = "off"

.field public static final FLIP_V:Ljava/lang/String; = "flip-v"

.field public static final ISO_KEY:Ljava/lang/String; = "iso"

.field public static final NUMSNAP_PER_SHUTTER:Ljava/lang/String; = "num-snaps-per-shutter"

.field private static final RECORDING_HINT:Ljava/lang/String; = "recording-hint"

.field public static final SNAPSHOT_BURST_NUM:Ljava/lang/String; = "snapshot-burst-num"

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final TRUE:Ljava/lang/String; = "true"

.field public static final VIDEO_SIZE_KEY:Ljava/lang/String; = "video-size"

.field public static final ZSL_KEY:Ljava/lang/String; = "zsl"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 12
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "AndCamSet"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraSettings;)V
    .locals 0

    .line 89
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/CameraSettings;-><init>(Lcom/arcsoft/camera2/portability/CameraSettings;)V

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera2/portability/CameraCapabilities;Landroid/hardware/Camera$Parameters;)V
    .locals 5

    .line 33
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/CameraSettings;-><init>()V

    if-nez p2, :cond_0

    .line 35
    sget-object p0, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Settings ctor requires a non-null Camera.Parameters."

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 39
    :cond_0
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v0

    const/4 v1, 0x0

    .line 41
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setSizesLocked(Z)V

    .line 43
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object v2

    .line 44
    new-instance v3, Lcom/arcsoft/camera2/portability/Size;

    iget v4, v2, Landroid/hardware/Camera$Size;->width:I

    iget v2, v2, Landroid/hardware/Camera$Size;->height:I

    invoke-direct {v3, v4, v2}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    invoke-virtual {p0, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setPreviewSize(Lcom/arcsoft/camera2/portability/Size;)Z

    .line 45
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getPreviewFrameRate()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setPreviewFrameRate(I)V

    const/4 v2, 0x2

    new-array v2, v2, [I

    .line 47
    invoke-virtual {p2, v2}, Landroid/hardware/Camera$Parameters;->getPreviewFpsRange([I)V

    aget v3, v2, v1

    const/4 v4, 0x1

    aget v2, v2, v4

    .line 48
    invoke-virtual {p0, v3, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setPreviewFpsRange(II)V

    .line 49
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getPreviewFormat()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setPreviewFormat(I)V

    .line 52
    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZOOM:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 53
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getZoomRatios()Ljava/util/List;

    move-result-object v2

    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getZoom()I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setZoomRatio(F)V

    goto :goto_0

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    .line 55
    invoke-virtual {p0, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setZoomRatio(F)V

    .line 57
    :goto_0
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getExposureCompensation()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setExposureCompensationIndex(I)V

    .line 58
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getFlashMode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->flashModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setFlashMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)V

    .line 59
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getFocusMode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->focusModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    .line 60
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getSceneMode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->sceneModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setSceneMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;)V

    .line 63
    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_STABILIZATION:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 64
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getVideoStabilization()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setVideoStabilization(Z)V

    :cond_2
    const-string p1, "recording-hint"

    .line 66
    invoke-virtual {p2, p1}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "true"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setRecordingHintEnabled(Z)V

    .line 69
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getJpegQuality()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setPhotoJpegCompressionQuality(I)V

    .line 70
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getPictureSize()Landroid/hardware/Camera$Size;

    move-result-object p1

    .line 71
    new-instance v2, Lcom/arcsoft/camera2/portability/Size;

    iget v3, p1, Landroid/hardware/Camera$Size;->width:I

    iget p1, p1, Landroid/hardware/Camera$Size;->height:I

    invoke-direct {v2, v3, p1}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setPhotoSize(Lcom/arcsoft/camera2/portability/Size;)Z

    .line 72
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getPictureFormat()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setPhotoFormat(I)V

    const-string p1, "iso"

    .line 75
    invoke-virtual {p2, p1}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->isoFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setISO(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)V

    .line 76
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getColorEffect()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->colorEffectFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setColorEffect(Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;)V

    .line 77
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getAntibanding()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->antibandingFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setAntibanding(Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;)V

    .line 78
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getWhiteBalance()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->whiteBalanceFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setWhiteBalance(Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;)V

    const-string p1, "video-size"

    .line 80
    invoke-virtual {p2, p1}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 81
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_3

    const-string/jumbo p2, "x"

    .line 82
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 83
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    add-int/2addr p2, v4

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 84
    new-instance p2, Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {p2, v0, p1}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    invoke-virtual {p0, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;->setVideoSize(Lcom/arcsoft/camera2/portability/Size;)Z

    :cond_3
    return-void
.end method


# virtual methods
.method public copy()Lcom/arcsoft/camera2/portability/CameraSettings;
    .locals 1

    .line 94
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraSettings;)V

    return-object v0
.end method
