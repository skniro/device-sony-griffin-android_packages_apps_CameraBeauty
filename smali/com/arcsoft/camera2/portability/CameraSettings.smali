.class public abstract Lcom/arcsoft/camera2/portability/CameraSettings;
.super Ljava/lang/Object;
.source "CameraSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;
    }
.end annotation


# static fields
.field protected static final CAMERA_SETTING_ANTIBANDING:I = 0x2000000

.field protected static final CAMERA_SETTING_AUTO_EXPOSURE_LOCKED:I = 0x2000

.field protected static final CAMERA_SETTING_AUTO_WHITE_BALANCE_LOCKED:I = 0x4000

.field protected static final CAMERA_SETTING_COLOR_EFFECT:I = 0x800000

.field protected static final CAMERA_SETTING_CUSTOM_PARAM:I = 0x400000

.field protected static final CAMERA_SETTING_DENOISE:I = 0x10000000

.field protected static final CAMERA_SETTING_EXIF_THUMBNAIL_SIZE:I = 0x20000

.field protected static final CAMERA_SETTING_EXPOSURE:I = 0x80

.field protected static final CAMERA_SETTING_EXPOSURE_TIME:I = 0x80000

.field protected static final CAMERA_SETTING_FACE_DETECTION:I = -0x80000000

.field protected static final CAMERA_SETTING_FLASH_MODE:I = 0x100

.field protected static final CAMERA_SETTING_FLIP:I = 0x40000

.field protected static final CAMERA_SETTING_FOCUS_AREAS:I = 0x40000000

.field protected static final CAMERA_SETTING_FOCUS_DISTANCE:I = -0x7ffffffe

.field protected static final CAMERA_SETTING_FOCUS_MODE:I = 0x200

.field protected static final CAMERA_SETTING_GPS:I = 0x10000

.field protected static final CAMERA_SETTING_HDR_BURST:I = 0x100000

.field protected static final CAMERA_SETTING_ISO:I = 0x1000000

.field protected static final CAMERA_SETTING_JPEG_QUALITY:I = 0x10

.field protected static final CAMERA_SETTING_METERING_AREAS:I = 0x20000000

.field protected static final CAMERA_SETTING_PHOTO_FORMAT:I = 0x20

.field protected static final CAMERA_SETTING_PHOTO_SIZE:I = 0x8

.field protected static final CAMERA_SETTING_PREVIEW_FORMAT:I = 0x4

.field protected static final CAMERA_SETTING_PREVIEW_FPS:I = 0x1

.field protected static final CAMERA_SETTING_PREVIEW_SIZE:I = 0x2

.field protected static final CAMERA_SETTING_RECORDING_HINT:I = 0x8000

.field protected static final CAMERA_SETTING_SCENE_MODE:I = 0x400

.field protected static final CAMERA_SETTING_SENSITIVITY:I = -0x7fffffff

.field protected static final CAMERA_SETTING_SHOT_MODE:I = 0x200000

.field protected static final CAMERA_SETTING_VIDEO_SIZE:I = 0x4000000

.field protected static final CAMERA_SETTING_VIDEO_STABLIZATION:I = 0x1000

.field protected static final CAMERA_SETTING_WHITE_BALANCE:I = 0x800

.field protected static final CAMERA_SETTING_ZOOM_RATIO:I = 0x40

.field protected static final CAMERA_SETTING_ZSL:I = 0x8000000

.field public static final FOCUS_DISTANCE_AUTO:I = -0x1

.field private static final MAX_JPEG_COMPRESSION_QUALITY:I = 0x64

.field private static final MIN_JPEG_COMPRESSION_QUALITY:I = 0x1

.field private static final dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field protected final mAreasFocus:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;"
        }
    .end annotation
.end field

.field protected final mAreasMetering:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;"
        }
    .end annotation
.end field

.field protected mBalanceWhite:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

.field protected mChangedFlag:I

.field protected mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

.field protected mDistanceFocus:F

.field protected mDummyAntibanding:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

.field protected mDummyISO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

.field protected mDummySensitivity:I

.field protected mEffectColor:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

.field protected mEnabledBurstHdr:Z

.field protected mEnabledDenoise:Z

.field protected mEnabledDetectionFace:Z

.field protected mEnabledHintRecording:Z

.field protected mEnabledStabilizationVideo:Z

.field protected mEnabledZSL:Z

.field protected mFormatPhotoCurrent:I

.field private mFormatPreviewCurrent:I

.field protected mIndexCompensationExposure:I

.field protected mLockedBalanceWhiteAuto:Z

.field protected mLockedExposureAuto:Z

.field protected mLockedSizes:Z

.field protected mMapParams:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected mMaxRangeFpsPreview:I

.field protected mMinRangeFpsPreview:I

.field protected mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

.field protected mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

.field protected mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

.field protected mModeShot:I

.field protected mQualityCompressJpeg:B

.field protected mRateFramePreview:I

.field protected mRatioZoomCurrent:F

.field protected mSizePhotoCurrent:Lcom/arcsoft/camera2/portability/Size;

.field protected mSizePreviewCurrent:Lcom/arcsoft/camera2/portability/Size;

.field protected mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

.field protected mSizeVideoCurrent:Lcom/arcsoft/camera2/portability/Size;

.field protected mTimeExposure:J

.field protected mValueFlip:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 34
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "CamSet"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    .line 80
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasMetering:Ljava/util/List;

    .line 81
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasFocus:Ljava/util/List;

    const/16 v1, 0x23

    .line 90
    iput v1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mFormatPhotoCurrent:I

    .line 102
    new-instance v1, Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v1, v0, v0}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    .line 120
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMapParams:Ljava/util/Map;

    return-void
.end method

.method protected constructor <init>(Lcom/arcsoft/camera2/portability/CameraSettings;)V
    .locals 4

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    .line 80
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasMetering:Ljava/util/List;

    .line 81
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasFocus:Ljava/util/List;

    const/16 v3, 0x23

    .line 90
    iput v3, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mFormatPhotoCurrent:I

    .line 102
    new-instance v3, Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v3, v0, v0}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    iput-object v3, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    .line 120
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMapParams:Ljava/util/Map;

    .line 173
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasMetering:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 174
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasFocus:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 175
    iget-boolean v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedSizes:Z

    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedSizes:Z

    .line 176
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mMinRangeFpsPreview:I

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMinRangeFpsPreview:I

    .line 177
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mMaxRangeFpsPreview:I

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMaxRangeFpsPreview:I

    .line 178
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mRateFramePreview:I

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mRateFramePreview:I

    .line 179
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizePreviewCurrent:Lcom/arcsoft/camera2/portability/Size;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    iget-object v2, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizePreviewCurrent:Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, v2}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    :goto_0
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizePreviewCurrent:Lcom/arcsoft/camera2/portability/Size;

    .line 180
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mFormatPreviewCurrent:I

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mFormatPreviewCurrent:I

    .line 181
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizePhotoCurrent:Lcom/arcsoft/camera2/portability/Size;

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_1

    :cond_1
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    iget-object v2, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizePhotoCurrent:Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, v2}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    :goto_1
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizePhotoCurrent:Lcom/arcsoft/camera2/portability/Size;

    .line 182
    iget-byte v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mQualityCompressJpeg:B

    iput-byte v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mQualityCompressJpeg:B

    .line 183
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mFormatPhotoCurrent:I

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mFormatPhotoCurrent:I

    .line 184
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mRatioZoomCurrent:F

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mRatioZoomCurrent:F

    .line 185
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mIndexCompensationExposure:I

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mIndexCompensationExposure:I

    .line 186
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    .line 187
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    .line 188
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    .line 189
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mBalanceWhite:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mBalanceWhite:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 190
    iget-boolean v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledStabilizationVideo:Z

    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledStabilizationVideo:Z

    .line 191
    iget-boolean v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedExposureAuto:Z

    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedExposureAuto:Z

    .line 192
    iget-boolean v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedBalanceWhiteAuto:Z

    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedBalanceWhiteAuto:Z

    .line 193
    iget-boolean v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledHintRecording:Z

    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledHintRecording:Z

    .line 194
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    .line 195
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    .line 197
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mEffectColor:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEffectColor:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    .line 198
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mDummyISO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDummyISO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    .line 199
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mDummyAntibanding:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDummyAntibanding:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    .line 200
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeVideoCurrent:Lcom/arcsoft/camera2/portability/Size;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    new-instance v1, Lcom/arcsoft/camera2/portability/Size;

    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeVideoCurrent:Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v1, v0}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    :goto_2
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeVideoCurrent:Lcom/arcsoft/camera2/portability/Size;

    .line 201
    iget-boolean v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledDetectionFace:Z

    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledDetectionFace:Z

    .line 202
    iget-boolean v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledZSL:Z

    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledZSL:Z

    .line 203
    iget-boolean v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledDenoise:Z

    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledDenoise:Z

    .line 204
    iget-object v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mValueFlip:Ljava/lang/String;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mValueFlip:Ljava/lang/String;

    .line 205
    iget-boolean v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledBurstHdr:Z

    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledBurstHdr:Z

    .line 206
    iget-wide v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mTimeExposure:J

    iput-wide v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mTimeExposure:J

    .line 207
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mDistanceFocus:F

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDistanceFocus:F

    .line 208
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mDummySensitivity:I

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDummySensitivity:I

    .line 209
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    .line 211
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeShot:I

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeShot:I

    .line 212
    iget-object p1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mMapParams:Ljava/util/Map;

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMapParams:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 33
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method


# virtual methods
.method public clearCustomValue()V
    .locals 0

    .line 771
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMapParams:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearGpsData()V
    .locals 2

    const/4 v0, 0x0

    .line 738
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    .line 739
    iget v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v1, 0x10000

    or-int/2addr v0, v1

    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public abstract copy()Lcom/arcsoft/camera2/portability/CameraSettings;
.end method

.method public getActiveArray()Landroid/graphics/Rect;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getAntibanding()Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;
    .locals 0

    .line 612
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDummyAntibanding:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    return-object p0
.end method

.method public getCurrentColorEffect()Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;
    .locals 0

    .line 567
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEffectColor:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object p0
.end method

.method public getCurrentFlashMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;
    .locals 0

    .line 477
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    return-object p0
.end method

.method public getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;
    .locals 0

    .line 502
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    return-object p0
.end method

.method public getCurrentISO()Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;
    .locals 0

    .line 587
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDummyISO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0
.end method

.method public getCurrentPhotoFormat()I
    .locals 0

    .line 390
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mFormatPhotoCurrent:I

    return p0
.end method

.method public getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;
    .locals 1

    .line 354
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizePhotoCurrent:Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    return-object v0
.end method

.method public getCurrentPreviewCallbackSize()Lcom/arcsoft/camera2/portability/Size;
    .locals 0

    .line 317
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPreviewSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentPreviewFormat()I
    .locals 0

    .line 345
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mFormatPreviewCurrent:I

    return p0
.end method

.method public getCurrentPreviewSize()Lcom/arcsoft/camera2/portability/Size;
    .locals 1

    .line 294
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizePreviewCurrent:Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    return-object v0
.end method

.method public getCurrentSceneMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;
    .locals 0

    .line 547
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0
.end method

.method public getCurrentVideoSize()Lcom/arcsoft/camera2/portability/Size;
    .locals 1

    .line 632
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeVideoCurrent:Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    return-object v0
.end method

.method public getCurrentZoomRatio()F
    .locals 0

    .line 419
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mRatioZoomCurrent:F

    return p0
.end method

.method public getCustomValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 767
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMapParams:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getDenoiseEnabled()Z
    .locals 3

    .line 678
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getDenoiseEnabled mZSLEnabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledDenoise:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 679
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledDenoise:Z

    return p0
.end method

.method public getExifThumbnailSize()Lcom/arcsoft/camera2/portability/Size;
    .locals 1

    .line 794
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    return-object v0
.end method

.method public getExposureCompensationIndex()I
    .locals 0

    .line 446
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mIndexCompensationExposure:I

    return p0
.end method

.method public getExposureTime()J
    .locals 2

    .line 743
    iget-wide v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mTimeExposure:J

    return-wide v0
.end method

.method public getFlip()Ljava/lang/String;
    .locals 3

    .line 689
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getFlip filp="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mValueFlip:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 690
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mValueFlip:Ljava/lang/String;

    return-object p0
.end method

.method public getFocusAreas()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;"
        }
    .end annotation

    .line 518
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasFocus:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getGpsData()Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;
    .locals 1

    .line 734
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;-><init>(Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;)V

    move-object p0, v0

    :goto_0
    return-object p0
.end method

.method public getHdrBurstEnabled()Z
    .locals 3

    .line 700
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getHdrBurstEnabled mHdrBurstEnabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledBurstHdr:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 701
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledBurstHdr:Z

    return p0
.end method

.method public getMeteringAreas()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;"
        }
    .end annotation

    .line 471
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasMetering:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getPhotoJpegCompressionQuality()I
    .locals 0

    .line 410
    iget-byte p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mQualityCompressJpeg:B

    return p0
.end method

.method public getPreviewFpsRangeMax()I
    .locals 0

    .line 268
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMaxRangeFpsPreview:I

    return p0
.end method

.method public getPreviewFpsRangeMin()I
    .locals 0

    .line 261
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMinRangeFpsPreview:I

    return p0
.end method

.method public getPreviewFrameRate()I
    .locals 0

    .line 287
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mRateFramePreview:I

    return p0
.end method

.method public getShotMode()I
    .locals 0

    .line 758
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeShot:I

    return p0
.end method

.method public getWhiteBalance()Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;
    .locals 0

    .line 529
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mBalanceWhite:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-object p0
.end method

.method public getZSLEnabled()Z
    .locals 3

    .line 667
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getZSLEnabled mZSLEnabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledZSL:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 668
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledZSL:Z

    return p0
.end method

.method public isAutoExposureLocked()Z
    .locals 0

    .line 455
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedExposureAuto:Z

    return p0
.end method

.method public isAutoWhiteBalanceLocked()Z
    .locals 0

    .line 538
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedBalanceWhiteAuto:Z

    return p0
.end method

.method public isFaceDetectionEnabled()Z
    .locals 0

    .line 657
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledDetectionFace:Z

    return p0
.end method

.method public isRecordingHintEnabled()Z
    .locals 0

    .line 725
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledHintRecording:Z

    return p0
.end method

.method public isVideoStabilizationEnabled()Z
    .locals 0

    .line 716
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledStabilizationVideo:Z

    return p0
.end method

.method public resetFlag()V
    .locals 1

    const/4 v0, 0x0

    .line 798
    iput v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setAntibanding(Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;)V
    .locals 1

    .line 624
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDummyAntibanding:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    .line 625
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x2000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setAutoExposureLock(Z)V
    .locals 0

    .line 450
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedExposureAuto:Z

    .line 451
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit16 p1, p1, 0x2000

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setAutoWhiteBalanceLock(Z)V
    .locals 0

    .line 533
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedBalanceWhiteAuto:Z

    .line 534
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit16 p1, p1, 0x4000

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setColorEffect(Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;)V
    .locals 1

    .line 579
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEffectColor:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    .line 580
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x800000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setCustomValue(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 775
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMapParams:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 776
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 p2, 0x400000

    or-int/2addr p1, p2

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setDenoise(Z)V
    .locals 3

    .line 672
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDenoise enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 673
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledDenoise:Z

    .line 674
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x10000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setExifThumbnailSize(Lcom/arcsoft/camera2/portability/Size;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 786
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    goto :goto_0

    .line 788
    :cond_0
    new-instance p1, Lcom/arcsoft/camera2/portability/Size;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeThumbnailExif:Lcom/arcsoft/camera2/portability/Size;

    .line 790
    :goto_0
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x20000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setExposureCompensationIndex(I)V
    .locals 0

    .line 438
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mIndexCompensationExposure:I

    .line 439
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit16 p1, p1, 0x80

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setExposureTime(J)V
    .locals 0

    .line 747
    iput-wide p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mTimeExposure:J

    .line 748
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 p2, 0x80000

    or-int/2addr p1, p2

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setFaceDetection(Z)V
    .locals 1

    .line 652
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledDetectionFace:Z

    .line 653
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setFlashMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)V
    .locals 0

    .line 481
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeFlashCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    .line 482
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit16 p1, p1, 0x100

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setFlip(Ljava/lang/String;)V
    .locals 3

    .line 683
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFlip flip="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 684
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mValueFlip:Ljava/lang/String;

    .line 685
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x40000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setFocusAreas(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;)V"
        }
    .end annotation

    .line 510
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasFocus:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_0

    .line 512
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasFocus:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 514
    :cond_0
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x40000000    # 2.0f

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setFocusDistance(F)V
    .locals 3

    .line 752
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFocusDistance focusDistance="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledBurstHdr:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 753
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDistanceFocus:F

    .line 754
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const v0, -0x7ffffffe

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V
    .locals 0

    .line 494
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeFocusCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    .line 495
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit16 p1, p1, 0x200

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setGpsData(Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;)V
    .locals 1

    .line 729
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;-><init>(Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDataGps:Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    .line 730
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x10000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setHdrBurst(Z)V
    .locals 3

    .line 694
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setHdrBurst enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 695
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledBurstHdr:Z

    .line 696
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x100000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setISO(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)V
    .locals 1

    .line 599
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDummyISO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    .line 600
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x1000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setMeteringAreas(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;)V"
        }
    .end annotation

    .line 463
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasMetering:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_0

    .line 465
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mAreasMetering:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 467
    :cond_0
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x20000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setPhotoFormat(I)V
    .locals 0

    .line 381
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mFormatPhotoCurrent:I

    .line 382
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit8 p1, p1, 0x20

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setPhotoJpegCompressionQuality(I)V
    .locals 1

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const/16 v0, 0x64

    if-le p1, v0, :cond_0

    goto :goto_0

    :cond_0
    int-to-byte p1, p1

    .line 405
    iput-byte p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mQualityCompressJpeg:B

    .line 406
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit8 p1, p1, 0x10

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void

    .line 401
    :cond_1
    :goto_0
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Ignoring JPEG quality that falls outside the expected range"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public setPhotoSize(Lcom/arcsoft/camera2/portability/Size;)Z
    .locals 1

    .line 363
    iget-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedSizes:Z

    if-eqz v0, :cond_0

    .line 364
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Attempt to change photo size while locked"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 368
    :cond_0
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizePhotoCurrent:Lcom/arcsoft/camera2/portability/Size;

    .line 369
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/4 p0, 0x1

    return p0
.end method

.method public setPreviewCallbackSize(Lcom/arcsoft/camera2/portability/Size;)Z
    .locals 0

    .line 326
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setPreviewSize(Lcom/arcsoft/camera2/portability/Size;)Z

    move-result p0

    return p0
.end method

.method public setPreviewFormat(I)V
    .locals 0

    .line 336
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mFormatPreviewCurrent:I

    .line 337
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setPreviewFpsRange(II)V
    .locals 1

    if-le p1, p2, :cond_0

    goto :goto_0

    :cond_0
    move v0, p2

    move p2, p1

    move p1, v0

    .line 251
    :goto_0
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMaxRangeFpsPreview:I

    .line 252
    iput p2, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMinRangeFpsPreview:I

    const/4 p1, -0x1

    .line 253
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mRateFramePreview:I

    .line 254
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setPreviewFrameRate(I)V
    .locals 0

    if-lez p1, :cond_0

    .line 279
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mRateFramePreview:I

    .line 280
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMaxRangeFpsPreview:I

    .line 281
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mMinRangeFpsPreview:I

    .line 282
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    :cond_0
    return-void
.end method

.method public setPreviewSize(Lcom/arcsoft/camera2/portability/Size;)Z
    .locals 1

    .line 303
    iget-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedSizes:Z

    if-eqz v0, :cond_0

    .line 304
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Attempt to change preview size while locked"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 308
    :cond_0
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizePreviewCurrent:Lcom/arcsoft/camera2/portability/Size;

    .line 309
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/4 p0, 0x1

    return p0
.end method

.method public setRecordingHintEnabled(Z)V
    .locals 1

    .line 720
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledHintRecording:Z

    .line 721
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const v0, 0x8000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setSceneMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;)V
    .locals 0

    .line 559
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeSceneCurrent:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    .line 560
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit16 p1, p1, 0x400

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setSensitivity(I)V
    .locals 1

    .line 604
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mDummySensitivity:I

    .line 605
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const v0, -0x7fffffff

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setShotMode(I)V
    .locals 1

    .line 762
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeShot:I

    .line 763
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x200000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setSizesLocked(Z)V
    .locals 0

    .line 230
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedSizes:Z

    return-void
.end method

.method public setVideoSize(Lcom/arcsoft/camera2/portability/Size;)Z
    .locals 1

    .line 641
    iget-boolean v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mLockedSizes:Z

    if-eqz v0, :cond_0

    .line 642
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Attempt to change video size while locked"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 646
    :cond_0
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mSizeVideoCurrent:Lcom/arcsoft/camera2/portability/Size;

    .line 647
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x4000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/4 p0, 0x1

    return p0
.end method

.method public setVideoStabilization(Z)V
    .locals 0

    .line 711
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledStabilizationVideo:Z

    .line 712
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit16 p1, p1, 0x1000

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setWhiteBalance(Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;)V
    .locals 0

    .line 524
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mBalanceWhite:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 525
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit16 p1, p1, 0x800

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setZSL(Z)V
    .locals 3

    .line 661
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraSettings;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setZSL enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 662
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mEnabledZSL:Z

    .line 663
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v0, 0x8000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method

.method public setZoomRatio(F)V
    .locals 0

    .line 431
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mRatioZoomCurrent:F

    .line 432
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    or-int/lit8 p1, p1, 0x40

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    return-void
.end method
