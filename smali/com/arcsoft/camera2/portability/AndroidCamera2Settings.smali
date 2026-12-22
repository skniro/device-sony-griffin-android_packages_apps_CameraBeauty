.class public Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;
.super Lcom/arcsoft/camera2/portability/CameraSettings;
.source "AndroidCamera2Settings.java"


# static fields
.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private final mArrayActive:Landroid/graphics/Rect;

.field private final mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

.field private final mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

.field private final mRectangleCrop:Landroid/graphics/Rect;

.field protected mSizeCallbackPreviewCurrent:Lcom/arcsoft/camera2/portability/Size;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 117
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "AndCam2Set"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/hardware/camera2/CameraDevice;ILandroid/graphics/Rect;Lcom/arcsoft/camera2/portability/Size;Lcom/arcsoft/camera2/portability/Size;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    .line 154
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/CameraSettings;-><init>()V

    const-string v0, "Camera must not be null."

    .line 156
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "ActiveArray must not be null."

    .line 159
    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 162
    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 163
    new-instance p2, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    invoke-direct {p2}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;-><init>()V

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    .line 164
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mArrayActive:Landroid/graphics/Rect;

    .line 165
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p3

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    .line 167
    iput-boolean v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mLockedSizes:Z

    .line 169
    sget-object p3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p3}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/util/Range;

    if-eqz p3, :cond_0

    .line 171
    invoke-virtual {p3}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p3}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p0, v0, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->setPreviewFpsRange(II)V

    .line 173
    :cond_0
    invoke-virtual {p0, p4}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->setPreviewSize(Lcom/arcsoft/camera2/portability/Size;)Z

    .line 175
    invoke-virtual {p0, p5}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->setPhotoSize(Lcom/arcsoft/camera2/portability/Size;)Z

    const/16 p3, 0x23

    .line 177
    invoke-virtual {p0, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->setPreviewFormat(I)V

    .line 178
    iget p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mFormatPhotoCurrent:I

    invoke-virtual {p0, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->setPhotoFormat(I)V

    .line 179
    sget-object p3, Landroid/hardware/camera2/CaptureRequest;->JPEG_QUALITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p4

    invoke-direct {p0, p3, p4}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->queryTemplateDefaultOrMakeOneUp(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Byte;

    invoke-virtual {p3}, Ljava/lang/Byte;->byteValue()B

    move-result p3

    iput-byte p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mQualityCompressJpeg:B

    const/high16 p3, 0x3f800000    # 1.0f

    .line 182
    iput p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRatioZoomCurrent:F

    .line 184
    sget-object p3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-direct {p0, p3, p4}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->queryTemplateDefaultOrMakeOneUp(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    iput p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mIndexCompensationExposure:I

    .line 186
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->flashModeFromRequest()Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object p3

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    .line 187
    iget-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    if-nez p3, :cond_1

    .line 188
    sget-object p3, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    .line 190
    :cond_1
    sget-object p3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p3}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    if-eqz p3, :cond_2

    .line 192
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->focusModeFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object p3

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    .line 194
    :cond_2
    iget-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-nez p3, :cond_3

    .line 195
    sget-object p3, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    .line 198
    :cond_3
    sget-object p3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_SCENE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p3}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    if-eqz p3, :cond_4

    .line 200
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->sceneModeFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object p3

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    .line 202
    :cond_4
    iget-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-nez p3, :cond_5

    .line 203
    sget-object p3, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    .line 206
    :cond_5
    iget-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-eqz p3, :cond_6

    iget-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    sget-object p4, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-eq p3, p4, :cond_6

    .line 207
    sget-object p3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 p4, 0x2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 210
    :cond_6
    sget-object p2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-eqz p2, :cond_7

    .line 212
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->whiteBalanceFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object p2

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mBalanceWhite:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 214
    :cond_7
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mBalanceWhite:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    if-nez p2, :cond_8

    .line 215
    sget-object p2, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mBalanceWhite:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 218
    :cond_8
    sget-object p2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p0, p2, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->queryTemplateDefaultOrMakeOneUp(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_9

    goto :goto_0

    :cond_9
    move p3, v2

    :goto_0
    iput-boolean p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEnabledStabilizationVideo:Z

    .line 219
    sget-object p2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-direct {p0, p2, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->queryTemplateDefaultOrMakeOneUp(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    iput-boolean p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mLockedExposureAuto:Z

    .line 220
    sget-object p2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-direct {p0, p2, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->queryTemplateDefaultOrMakeOneUp(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    iput-boolean p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mLockedBalanceWhiteAuto:Z

    .line 223
    sget-object p2, Landroid/hardware/camera2/CaptureRequest;->JPEG_THUMBNAIL_SIZE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/util/Size;

    if-eqz p2, :cond_a

    .line 225
    new-instance p3, Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p4

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p2

    invoke-direct {p3, p4, p2}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    .line 227
    :cond_a
    sget-object p2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_ANTIBANDING_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-eqz p2, :cond_b

    .line 229
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->antibandingFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object p2

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummyAntibanding:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    .line 231
    :cond_b
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummyAntibanding:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    if-nez p2, :cond_c

    .line 232
    sget-object p2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDINGAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummyAntibanding:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    .line 235
    :cond_c
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummyISO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    if-nez p2, :cond_d

    .line 236
    sget-object p2, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISOAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummyISO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    .line 238
    :cond_d
    sget-object p2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_EFFECT_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_e

    .line 240
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->colorEffectFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEffectColor:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    .line 242
    :cond_e
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEffectColor:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    if-nez p1, :cond_f

    .line 243
    sget-object p1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->NONE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEffectColor:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    :cond_f
    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;)V
    .locals 2

    .line 248
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/CameraSettings;-><init>(Lcom/arcsoft/camera2/portability/CameraSettings;)V

    .line 249
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 250
    new-instance v0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    iget-object v1, p1, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;-><init>(Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    .line 251
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mArrayActive:Landroid/graphics/Rect;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mArrayActive:Landroid/graphics/Rect;

    .line 252
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p1, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    .line 253
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    iget-object p1, p1, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mSizeCallbackPreviewCurrent:Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mSizeCallbackPreviewCurrent:Lcom/arcsoft/camera2/portability/Size;

    return-void
.end method

.method private static effectiveCropRectFromRequested(Landroid/graphics/Rect;Lcom/arcsoft/camera2/portability/Size;)Landroid/graphics/Rect;
    .locals 4

    .line 865
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 866
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v2, p1

    cmpl-float p1, v2, v0

    if-ltz p1, :cond_0

    .line 871
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    div-float v0, p1, v2

    goto :goto_0

    .line 875
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float v0, p1

    mul-float p1, v0, v2

    .line 879
    :goto_0
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 880
    new-instance v2, Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, p1, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 883
    invoke-virtual {p0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result p1

    invoke-virtual {p0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result p0

    invoke-virtual {v1, p1, p0}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 884
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result p0

    neg-float p0, p0

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    neg-float p1, p1

    invoke-virtual {v1, p0, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 886
    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 889
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    .line 890
    invoke-virtual {v2, p0}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    return-object p0
.end method

.method private flashModeFromRequest()Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;
    .locals 3

    .line 292
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_5

    .line 294
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    const/4 p0, 0x4

    if-eq v0, p0, :cond_0

    goto :goto_0

    .line 307
    :cond_0
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->RED_EYE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    return-object p0

    .line 300
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eq p0, v1, :cond_2

    .line 301
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->ON:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    return-object p0

    .line 303
    :cond_2
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->TORCH:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    return-object p0

    .line 298
    :cond_3
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    return-object p0

    .line 296
    :cond_4
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    return-object p0

    :cond_5
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getFaceDetectMode(Lcom/arcsoft/camera2/portability/CameraCapabilities;)I
    .locals 1

    if-eqz p1, :cond_1

    const/4 p0, 0x2

    .line 449
    invoke-virtual {p1, p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supportFaceDetectMode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return p0

    :cond_0
    const/4 p0, 0x1

    .line 454
    invoke-virtual {p1, p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supportFaceDetectMode(I)Z

    move-result p1

    if-eqz p1, :cond_1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private legacyAreasToMeteringRectangles(Ljava/util/List;)[Landroid/hardware/camera2/params/MeteringRectangle;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;)[",
            "Landroid/hardware/camera2/params/MeteringRectangle;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 466
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 467
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Landroid/hardware/camera2/params/MeteringRectangle;

    const/4 v3, 0x0

    .line 468
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    move-object/from16 v4, p1

    .line 469
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/Camera$Area;

    .line 470
    iget-object v6, v5, Landroid/hardware/Camera$Area;->rect:Landroid/graphics/Rect;

    .line 472
    iget v7, v6, Landroid/graphics/Rect;->left:I

    add-int/lit16 v7, v7, 0x3e8

    int-to-double v7, v7

    const-wide v9, 0x409f400000000000L    # 2000.0

    div-double/2addr v7, v9

    .line 473
    iget v11, v6, Landroid/graphics/Rect;->top:I

    add-int/lit16 v11, v11, 0x3e8

    int-to-double v11, v11

    div-double/2addr v11, v9

    .line 474
    iget v13, v6, Landroid/graphics/Rect;->right:I

    add-int/lit16 v13, v13, 0x3e8

    int-to-double v13, v13

    div-double/2addr v13, v9

    .line 475
    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    add-int/lit16 v6, v6, 0x3e8

    move v15, v3

    int-to-double v2, v6

    div-double/2addr v2, v9

    .line 476
    iget-object v6, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->left:I

    iget-object v9, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v9

    int-to-double v9, v9

    mul-double/2addr v9, v7

    iget-object v7, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    const/4 v8, 0x0

    invoke-direct {v0, v9, v10, v8, v7}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->toIntConstrained(DII)I

    move-result v7

    add-int v17, v6, v7

    .line 477
    iget-object v6, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->top:I

    iget-object v7, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v7

    int-to-double v9, v7

    mul-double/2addr v9, v11

    iget-object v7, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-direct {v0, v9, v10, v8, v7}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->toIntConstrained(DII)I

    move-result v7

    add-int v18, v6, v7

    .line 478
    iget-object v6, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->left:I

    iget-object v7, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v7

    int-to-double v9, v7

    mul-double/2addr v9, v13

    iget-object v7, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-direct {v0, v9, v10, v8, v7}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->toIntConstrained(DII)I

    move-result v7

    add-int/2addr v6, v7

    .line 479
    iget-object v7, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->top:I

    iget-object v9, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v9

    int-to-double v9, v9

    mul-double/2addr v9, v2

    iget-object v2, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-direct {v0, v9, v10, v8, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->toIntConstrained(DII)I

    move-result v2

    add-int/2addr v7, v2

    .line 480
    new-instance v2, Landroid/hardware/camera2/params/MeteringRectangle;

    sub-int v19, v6, v17

    sub-int v20, v7, v18

    iget v3, v5, Landroid/hardware/Camera$Area;->weight:I

    move-object/from16 v16, v2

    move/from16 v21, v3

    invoke-direct/range {v16 .. v21}, Landroid/hardware/camera2/params/MeteringRectangle;-><init>(IIIII)V

    aput-object v2, v1, v15

    add-int/lit8 v3, v15, 0x1

    goto/16 :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    return-object v1
.end method

.method private matchesTemplateDefault(Landroid/hardware/camera2/CaptureRequest$Key;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "*>;)Z"
        }
    .end annotation

    .line 328
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_1

    .line 329
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mAreasFocus:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_0

    move v1, v2

    :cond_0
    return v1

    .line 330
    :cond_1
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    if-ne p1, v0, :cond_3

    .line 331
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mAreasMetering:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_2

    move v1, v2

    :cond_2
    return v1

    .line 332
    :cond_3
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    if-ne p1, v0, :cond_8

    .line 333
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Range;

    .line 334
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mMinRangeFpsPreview:I

    if-nez v0, :cond_4

    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mMaxRangeFpsPreview:I

    if-nez v0, :cond_4

    move v0, v2

    goto :goto_0

    :cond_4
    move v0, v1

    :goto_0
    if-eqz p1, :cond_5

    .line 335
    iget v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mMinRangeFpsPreview:I

    invoke-virtual {p1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v3, v4, :cond_5

    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mMaxRangeFpsPreview:I

    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p0, p1, :cond_5

    move p0, v2

    goto :goto_1

    :cond_5
    move p0, v1

    :goto_1
    if-nez v0, :cond_6

    if-eqz p0, :cond_7

    :cond_6
    move v1, v2

    :cond_7
    return v1

    .line 337
    :cond_8
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    if-ne p1, v0, :cond_9

    .line 338
    iget p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mIndexCompensationExposure:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 339
    :cond_9
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->JPEG_QUALITY:Landroid/hardware/camera2/CaptureRequest$Key;

    if-ne p1, v0, :cond_a

    .line 340
    iget-byte p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mQualityCompressJpeg:B

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->JPEG_QUALITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 341
    :cond_a
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    if-ne p1, v0, :cond_f

    .line 342
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 343
    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 344
    iget-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEnabledStabilizationVideo:Z

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_b

    move v0, v2

    goto :goto_2

    :cond_b
    move v0, v1

    .line 345
    :goto_2
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEnabledStabilizationVideo:Z

    if-nez p0, :cond_c

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez p0, :cond_c

    move p0, v2

    goto :goto_3

    :cond_c
    move p0, v1

    :goto_3
    if-eqz p1, :cond_e

    if-nez v0, :cond_d

    if-eqz p0, :cond_e

    :cond_d
    move v1, v2

    :cond_e
    return v1

    .line 347
    :cond_f
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    if-ne p1, v0, :cond_10

    .line 348
    iget-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mLockedBalanceWhiteAuto:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 349
    :cond_10
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    if-ne p1, v0, :cond_11

    .line 350
    iget-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mLockedExposureAuto:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 351
    :cond_11
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->JPEG_THUMBNAIL_SIZE:Landroid/hardware/camera2/CaptureRequest$Key;

    if-ne p1, v0, :cond_16

    .line 352
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->JPEG_THUMBNAIL_SIZE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Size;

    .line 353
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    if-nez v0, :cond_12

    move v0, v2

    goto :goto_4

    :cond_12
    move v0, v1

    :goto_4
    if-eqz p1, :cond_13

    .line 354
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v3

    .line 355
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v4

    if-ne v3, v4, :cond_13

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p0

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    if-ne p0, p1, :cond_13

    move p0, v2

    goto :goto_5

    :cond_13
    move p0, v1

    :goto_5
    if-nez v0, :cond_14

    if-eqz p0, :cond_15

    :cond_14
    move v1, v2

    :cond_15
    return v1

    .line 358
    :cond_16
    sget-object p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Settings implementation checked default of unhandled option key"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v2
.end method

.method private queryTemplateDefaultOrMakeOneUp(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "TT;>;TT;)TT;"
        }
    .end annotation

    .line 281
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v0, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 283
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsTemplate:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {p0, p1, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-object p2

    :cond_0
    return-object v0
.end method

.method private toIntConstrained(DII)I
    .locals 2

    int-to-double v0, p3

    .line 493
    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    int-to-double p2, p4

    .line 494
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    double-to-int p0, p0

    return p0
.end method

.method private updateRequestAntibanding()V
    .locals 3

    .line 769
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummyAntibanding:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    if-eqz v0, :cond_4

    .line 770
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings$1;->$SwitchMap$com$arcsoft$camera2$portability$CameraCapabilities$Antibanding:[I

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummyAntibanding:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v2, 0x4

    if-eq v0, v2, :cond_0

    .line 784
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to convert to API 2 Antibanding: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummyAntibanding:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 781
    :cond_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    .line 778
    :cond_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    .line 775
    :cond_2
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    .line 772
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :cond_4
    :goto_0
    const/4 v0, 0x0

    .line 788
    :goto_1
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_ANTIBANDING_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    return-void
.end method

.method private updateRequestColorEffect()V
    .locals 3

    .line 728
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEffectColor:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    if-eqz v0, :cond_0

    .line 729
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings$1;->$SwitchMap$com$arcsoft$camera2$portability$CameraCapabilities$ColorEffect:[I

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEffectColor:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 758
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to convert to API 2 effect: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEffectColor:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    :pswitch_0
    const/16 v0, 0x8

    .line 755
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_1
    const/4 v0, 0x6

    .line 752
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_2
    const/4 v0, 0x7

    .line 749
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_3
    const/4 v0, 0x5

    .line 746
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_4
    const/4 v0, 0x4

    .line 743
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_5
    const/4 v0, 0x3

    .line 740
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_6
    const/4 v0, 0x2

    .line 737
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_7
    const/4 v0, 0x1

    .line 734
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_8
    const/4 v0, 0x0

    .line 731
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, 0x0

    .line 763
    :goto_1
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_EFFECT_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private updateRequestFlashMode()V
    .locals 6

    .line 502
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 503
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings$1;->$SwitchMap$com$arcsoft$camera2$portability$CameraCapabilities$FlashMode:[I

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v3, :cond_4

    if-eq v0, v2, :cond_3

    const/4 v4, 0x3

    if-eq v0, v4, :cond_2

    const/4 v3, 0x4

    if-eq v0, v3, :cond_1

    const/4 v2, 0x5

    if-eq v0, v2, :cond_0

    .line 527
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to convert to API 2 flash mode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_1

    .line 523
    :cond_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    .line 519
    :cond_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    .line 514
    :cond_2
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 515
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    .line 509
    :cond_3
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v0, 0x0

    .line 510
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    .line 505
    :cond_4
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_0
    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    goto :goto_2

    :cond_5
    :goto_1
    move-object v0, v1

    .line 532
    :goto_2
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v2, v3, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 533
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    return-void
.end method

.method private updateRequestFocusDistance()V
    .locals 3

    .line 826
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateRequestFocusDistance,  mFocusDistance = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDistanceFocus:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 827
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDistanceFocus:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 829
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestFocusMode()V

    goto :goto_0

    .line 832
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 833
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDistanceFocus:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method private updateRequestFocusMode()V
    .locals 4

    .line 539
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-eqz v0, :cond_0

    .line 540
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings$1;->$SwitchMap$com$arcsoft$camera2$portability$CameraCapabilities$FocusMode:[I

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 567
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to convert to API 2 focus mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x0

    .line 563
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_1
    const/4 v0, 0x2

    .line 559
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_2
    const/4 v0, 0x5

    .line 554
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_3
    const/4 v0, 0x3

    .line 550
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_4
    const/4 v0, 0x4

    .line 546
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_5
    const/4 v0, 0x1

    .line 542
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, 0x0

    .line 572
    :goto_1
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->INFINITY:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-ne v1, v2, :cond_1

    .line 573
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 575
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private updateRequestGpsData()V
    .locals 3

    .line 713
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->methodProcessing:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 716
    :cond_0
    new-instance v0, Landroid/location/Location;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    iget-object v1, v1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->methodProcessing:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 717
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    iget-wide v1, v1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->stampTime:J

    invoke-virtual {v0, v1, v2}, Landroid/location/Location;->setTime(J)V

    .line 718
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    iget-wide v1, v1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyAltitude:D

    invoke-virtual {v0, v1, v2}, Landroid/location/Location;->setAltitude(D)V

    .line 719
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    iget-wide v1, v1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyLatitude:D

    invoke-virtual {v0, v1, v2}, Landroid/location/Location;->setLatitude(D)V

    .line 720
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    iget-wide v1, v1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyLongitude:D

    invoke-virtual {v0, v1, v2}, Landroid/location/Location;->setLongitude(D)V

    .line 721
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->JPEG_GPS_LOCATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    goto :goto_1

    .line 714
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->JPEG_GPS_LOCATION:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    :goto_1
    return-void
.end method

.method private updateRequestISOAndExposureTime()V
    .locals 4

    .line 794
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummyISO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummyISO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISOAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    if-eq v0, v1, :cond_0

    .line 795
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummyISO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->iso2Int(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 798
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 800
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v2, v0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 801
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-wide v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mTimeExposure:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    goto :goto_3

    .line 805
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    .line 806
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings$1;->$SwitchMap$com$arcsoft$camera2$portability$CameraCapabilities$FlashMode:[I

    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->ordinal()I

    move-result v3

    aget v0, v0, v3

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_4

    goto :goto_1

    :cond_2
    const/4 v1, 0x2

    goto :goto_2

    :cond_3
    :goto_1
    move v1, v2

    .line 817
    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 818
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->unset(Landroid/hardware/camera2/CaptureRequest$Key;)Z

    .line 819
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->unset(Landroid/hardware/camera2/CaptureRequest$Key;)Z

    :goto_3
    return-void
.end method

.method private updateRequestSceneMode()V
    .locals 6

    .line 581
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 582
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings$1;->$SwitchMap$com$arcsoft$camera2$portability$CameraCapabilities$SceneMode:[I

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x1

    const/4 v3, 0x2

    packed-switch v0, :pswitch_data_0

    .line 652
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to convert to API 2 scene mode: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 648
    :pswitch_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto/16 :goto_0

    :pswitch_1
    const/4 v0, 0x0

    .line 644
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto/16 :goto_0

    .line 640
    :pswitch_2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_3
    const/16 v0, 0x10

    .line 636
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_4
    const/16 v0, 0x8

    .line 632
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_5
    const/16 v0, 0xf

    .line 628
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_6
    const/16 v0, 0xc

    .line 624
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    .line 620
    :pswitch_7
    sget v0, Lcom/arcsoft/camera2/portability/LegacyVendorTags;->CONTROL_SCENE_MODE_HDR:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_8
    const/4 v0, 0x4

    .line 616
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_9
    const/4 v0, 0x5

    .line 612
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_a
    const/16 v0, 0xe

    .line 608
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_b
    const/4 v0, 0x3

    .line 604
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_c
    const/16 v0, 0x9

    .line 600
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_d
    const/16 v0, 0xd

    .line 596
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_e
    const/16 v0, 0xb

    .line 592
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_f
    const/16 v0, 0xa

    .line 588
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :pswitch_10
    const/4 v0, 0x7

    .line 584
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 656
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    sget-object v4, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-eq v0, v4, :cond_0

    .line 657
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    goto :goto_1

    .line 659
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 662
    :cond_1
    :goto_1
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_SCENE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private updateRequestSensitivityAndExposureTime()V
    .locals 4

    .line 840
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummySensitivity:I

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mTimeExposure:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 841
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 842
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mDummySensitivity:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 843
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-wide v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mTimeExposure:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private updateRequestSettingOrForceToDefault(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 363
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->matchesTemplateDefault(Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    return-void
.end method

.method private updateRequestWhiteBalance()V
    .locals 3

    .line 668
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mBalanceWhite:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    if-eqz v0, :cond_0

    .line 669
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings$1;->$SwitchMap$com$arcsoft$camera2$portability$CameraCapabilities$WhiteBalance:[I

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mBalanceWhite:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 703
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to convert to API 2 white balance: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mBalanceWhite:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x4

    .line 699
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_1
    const/4 v0, 0x7

    .line 695
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_2
    const/16 v0, 0x8

    .line 691
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_3
    const/4 v0, 0x2

    .line 687
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_4
    const/4 v0, 0x3

    .line 683
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_5
    const/4 v0, 0x5

    .line 679
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_6
    const/4 v0, 0x6

    .line 675
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :pswitch_7
    const/4 v0, 0x1

    .line 671
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, 0x0

    .line 708
    :goto_1
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public copy()Lcom/arcsoft/camera2/portability/CameraSettings;
    .locals 1

    .line 276
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;)V

    return-object v0
.end method

.method public getActiveArray()Landroid/graphics/Rect;
    .locals 0

    .line 489
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mArrayActive:Landroid/graphics/Rect;

    return-object p0
.end method

.method public getCurrentPreviewCallbackSize()Lcom/arcsoft/camera2/portability/Size;
    .locals 1

    .line 261
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mSizeCallbackPreviewCurrent:Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    return-object v0
.end method

.method public getRequestSettings(Lcom/arcsoft/camera2/portability/CameraCapabilities;)Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;
    .locals 5

    .line 369
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    const/high16 v1, 0x20000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 370
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mAreasMetering:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->legacyAreasToMeteringRectangles(Ljava/util/List;)[Landroid/hardware/camera2/params/MeteringRectangle;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestSettingOrForceToDefault(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 372
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    const/high16 v1, 0x40000000    # 2.0f

    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 373
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mAreasFocus:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->legacyAreasToMeteringRectangles(Ljava/util/List;)[Landroid/hardware/camera2/params/MeteringRectangle;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestSettingOrForceToDefault(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 375
    :cond_1
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_2

    .line 376
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    new-instance v1, Landroid/util/Range;

    iget v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mMinRangeFpsPreview:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mMaxRangeFpsPreview:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestSettingOrForceToDefault(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 379
    :cond_2
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_3

    .line 380
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->JPEG_QUALITY:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-byte v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mQualityCompressJpeg:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestSettingOrForceToDefault(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 383
    :cond_3
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_4

    .line 384
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->SCALER_CROP_REGION:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 387
    :cond_4
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_5

    .line 388
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mIndexCompensationExposure:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestSettingOrForceToDefault(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 391
    :cond_5
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_6

    .line 392
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestFlashMode()V

    .line 394
    :cond_6
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_7

    .line 395
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestFocusMode()V

    .line 397
    :cond_7
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_8

    .line 398
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestWhiteBalance()V

    .line 400
    :cond_8
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_9

    .line 401
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestSceneMode()V

    .line 403
    :cond_9
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    and-int/lit16 v0, v0, 0x1000

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    .line 404
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-boolean v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEnabledStabilizationVideo:Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestSettingOrForceToDefault(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 406
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->LENS_OPTICAL_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-boolean v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEnabledStabilizationVideo:Z

    if-eqz v3, :cond_a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_0

    :cond_a
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 408
    :cond_b
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    and-int/lit16 v0, v0, 0x2000

    if-eqz v0, :cond_c

    .line 409
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-boolean v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mLockedExposureAuto:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestSettingOrForceToDefault(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 411
    :cond_c
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_d

    .line 412
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-boolean v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mLockedBalanceWhiteAuto:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestSettingOrForceToDefault(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 415
    :cond_d
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    const/high16 v2, 0x10000

    and-int/2addr v0, v2

    if-eqz v0, :cond_e

    .line 416
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestGpsData()V

    .line 418
    :cond_e
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    const/high16 v2, 0x20000

    and-int/2addr v0, v2

    if-eqz v0, :cond_f

    .line 419
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->JPEG_THUMBNAIL_SIZE:Landroid/hardware/camera2/CaptureRequest$Key;

    new-instance v2, Landroid/util/Size;

    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v3

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/util/Size;-><init>(II)V

    invoke-direct {p0, v0, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestSettingOrForceToDefault(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 422
    :cond_f
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    const/high16 v2, 0x800000

    and-int/2addr v0, v2

    if-eqz v0, :cond_10

    .line 423
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestColorEffect()V

    .line 425
    :cond_10
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    const/high16 v2, 0x2000000

    and-int/2addr v0, v2

    if-eqz v0, :cond_11

    .line 426
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestAntibanding()V

    .line 428
    :cond_11
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    const/high16 v2, -0x80000000

    and-int/2addr v0, v2

    if-eqz v0, :cond_13

    .line 429
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->STATISTICS_FACE_DETECT_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 430
    iget-boolean v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mEnabledDetectionFace:Z

    if-eqz v3, :cond_12

    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->getFaceDetectMode(Lcom/arcsoft/camera2/portability/CameraCapabilities;)I

    move-result v1

    :cond_12
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 429
    invoke-virtual {v0, v2, p1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 433
    :cond_13
    iget p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    const/high16 v0, 0x1000000

    and-int/2addr p1, v0

    if-nez p1, :cond_14

    iget p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    const/high16 v0, 0x80000

    and-int/2addr p1, v0

    if-eqz p1, :cond_15

    .line 434
    :cond_14
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestISOAndExposureTime()V

    .line 436
    :cond_15
    iget p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    const v0, -0x7ffffffe

    and-int/2addr p1, v0

    if-eqz p1, :cond_16

    .line 437
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestFocusDistance()V

    .line 439
    :cond_16
    iget p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mChangedFlag:I

    const v0, -0x7fffffff

    and-int/2addr p1, v0

    if-eqz p1, :cond_17

    .line 440
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->updateRequestSensitivityAndExposureTime()V

    .line 442
    :cond_17
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mCameraSettingsRequest:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    return-object p0
.end method

.method public setPreviewCallbackSize(Lcom/arcsoft/camera2/portability/Size;)Z
    .locals 1

    .line 270
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mSizeCallbackPreviewCurrent:Lcom/arcsoft/camera2/portability/Size;

    const/4 p0, 0x1

    return p0
.end method

.method public setZoomRatio(F)V
    .locals 5

    .line 316
    invoke-super {p0, p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setZoomRatio(F)V

    .line 319
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mArrayActive:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRatioZoomCurrent:F

    div-float/2addr v0, v1

    float-to-double v0, v0

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mArrayActive:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->toIntConstrained(DII)I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mArrayActive:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRatioZoomCurrent:F

    div-float/2addr v1, v2

    float-to-double v1, v1

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mArrayActive:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->toIntConstrained(DII)I

    move-result v1

    invoke-virtual {p1, v3, v3, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 320
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mArrayActive:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mArrayActive:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->mRectangleCrop:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    sub-int/2addr v1, p0

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Rect;->offsetTo(II)V

    return-void
.end method
