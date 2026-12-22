.class public Lcom/arcsoft/camera2/portability/CameraCapabilities;
.super Ljava/lang/Object;
.source "CameraCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;,
        Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;,
        Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;,
        Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;,
        Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;,
        Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;,
        Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;,
        Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;,
        Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;
    }
.end annotation


# static fields
.field public static final ANTIBANDING_PREFIX:Ljava/lang/String; = "antibanding"

.field public static final ISO_PREFIX:Ljava/lang/String; = "iso"

.field private static LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag; = null

.field protected static final ZOOM_RATIO_UNZOOMED:F = 1.0f


# instance fields
.field protected mAngleViewHorizontal:F

.field protected mAngleViewVertical:F

.field protected final mAntibandingSupported:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;",
            ">;"
        }
    .end annotation
.end field

.field protected mAreasFocusOfNumMax:I

.field protected mBalanceWhiteMax:F

.field protected final mBalancesWhiteSupported:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;",
            ">;"
        }
    .end annotation
.end field

.field protected mCameraExposureCompensationStep:F

.field protected mCameraMaxExposureCompensation:I

.field protected mCameraMinExposureCompensation:I

.field protected final mCameraSupportedFocusModes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;",
            ">;"
        }
    .end annotation
.end field

.field protected final mCameraSupportedPhotoFormats:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected final mCameraSupportedPreviewFormats:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mDistanceFocusMin:F

.field private final mDummyStringifier:Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

.field protected final mEffectColorSupported:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;",
            ">;"
        }
    .end annotation
.end field

.field protected final mFeaturesSupported:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;",
            ">;"
        }
    .end annotation
.end field

.field protected final mISOSupported:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;",
            ">;"
        }
    .end annotation
.end field

.field protected mMaxNumOfDetectedFacesSupported:I

.field protected mMaxNumOfMeteringArea:I

.field protected mMaxZoomRatio:F

.field protected final mModesDetectFaceSupported:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected final mModesFlashSupported:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;",
            ">;"
        }
    .end annotation
.end field

.field protected final mModesSceneSupported:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;",
            ">;"
        }
    .end annotation
.end field

.field protected mPreferredVideoPreviewSize:Lcom/arcsoft/camera2/portability/Size;

.field protected final mRangeFpsPreviewSupported:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field protected final mSizesPhotoSupported:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;"
        }
    .end annotation
.end field

.field protected final mSizesPreviewSupported:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;"
        }
    .end annotation
.end field

.field protected final mSizesThumbnailJpegSupported:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;"
        }
    .end annotation
.end field

.field protected final mSizesVideoSupported:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;"
        }
    .end annotation
.end field

.field protected mTimeExposureMax:J

.field protected mTimeExposureMin:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "CamCapabs"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;)V
    .locals 1

    .line 594
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mRangeFpsPreviewSupported:Ljava/util/List;

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesPreviewSupported:Ljava/util/List;

    .line 25
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedPreviewFormats:Ljava/util/Set;

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesVideoSupported:Ljava/util/List;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesPhotoSupported:Ljava/util/List;

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesThumbnailJpegSupported:Ljava/util/List;

    .line 30
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedPhotoFormats:Ljava/util/Set;

    .line 31
    const-class v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    .line 32
    const-class v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    .line 33
    const-class v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    .line 34
    const-class v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesDetectFaceSupported:Ljava/util/List;

    .line 38
    const-class v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    .line 56
    const-class v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    .line 57
    const-class v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAntibandingSupported:Ljava/util/Set;

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mISOSupported:Ljava/util/List;

    .line 595
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mDummyStringifier:Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera2/portability/CameraCapabilities;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 604
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mRangeFpsPreviewSupported:Ljava/util/List;

    .line 24
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesPreviewSupported:Ljava/util/List;

    .line 25
    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    iput-object v4, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedPreviewFormats:Ljava/util/Set;

    .line 26
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesVideoSupported:Ljava/util/List;

    .line 27
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesPhotoSupported:Ljava/util/List;

    .line 28
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesThumbnailJpegSupported:Ljava/util/List;

    .line 30
    new-instance v8, Ljava/util/TreeSet;

    invoke-direct {v8}, Ljava/util/TreeSet;-><init>()V

    iput-object v8, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedPhotoFormats:Ljava/util/Set;

    .line 31
    const-class v9, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-static {v9}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v9

    iput-object v9, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    .line 32
    const-class v10, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-static {v10}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v10

    iput-object v10, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    .line 33
    const-class v11, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-static {v11}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v11

    iput-object v11, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    .line 34
    const-class v12, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-static {v12}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v12

    iput-object v12, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    .line 36
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    iput-object v13, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesDetectFaceSupported:Ljava/util/List;

    .line 38
    const-class v13, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-static {v13}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v13

    iput-object v13, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    .line 56
    const-class v14, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-static {v14}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v14

    iput-object v14, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    .line 57
    const-class v15, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-static {v15}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v15

    iput-object v15, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAntibandingSupported:Ljava/util/Set;

    move-object/from16 v16, v15

    .line 58
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    iput-object v15, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mISOSupported:Ljava/util/List;

    move-object/from16 v17, v12

    .line 605
    iget-object v12, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mRangeFpsPreviewSupported:Ljava/util/List;

    invoke-interface {v2, v12}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 606
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesPreviewSupported:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 607
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedPreviewFormats:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 608
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesVideoSupported:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 609
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesPhotoSupported:Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 610
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesThumbnailJpegSupported:Ljava/util/List;

    invoke-interface {v7, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 611
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedPhotoFormats:Ljava/util/Set;

    invoke-interface {v8, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 612
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    invoke-interface {v9, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 614
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    invoke-interface {v13, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 615
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mPreferredVideoPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    iput-object v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mPreferredVideoPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    .line 616
    iget v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraMaxExposureCompensation:I

    iput v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraMaxExposureCompensation:I

    .line 617
    iget v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraMinExposureCompensation:I

    iput v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraMinExposureCompensation:I

    .line 618
    iget v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraExposureCompensationStep:F

    iput v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraExposureCompensationStep:F

    .line 619
    iget v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mMaxNumOfDetectedFacesSupported:I

    iput v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mMaxNumOfDetectedFacesSupported:I

    .line 620
    iget v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAreasFocusOfNumMax:I

    iput v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAreasFocusOfNumMax:I

    .line 621
    iget v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mMaxNumOfMeteringArea:I

    iput v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mMaxNumOfMeteringArea:I

    .line 622
    iget v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mMaxZoomRatio:F

    iput v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mMaxZoomRatio:F

    .line 623
    iget v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAngleViewHorizontal:F

    iput v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAngleViewHorizontal:F

    .line 624
    iget v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAngleViewVertical:F

    iput v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAngleViewVertical:F

    .line 625
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mDummyStringifier:Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    iput-object v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mDummyStringifier:Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    .line 628
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    invoke-interface {v14, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 629
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mISOSupported:Ljava/util/List;

    invoke-interface {v15, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 631
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    invoke-interface {v10, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 632
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    invoke-interface {v11, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 633
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    move-object/from16 v3, v17

    invoke-interface {v3, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 634
    iget-object v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAntibandingSupported:Ljava/util/Set;

    move-object/from16 v3, v16

    invoke-interface {v3, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 636
    iget-wide v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mTimeExposureMax:J

    iput-wide v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mTimeExposureMax:J

    .line 637
    iget-wide v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mTimeExposureMin:J

    iput-wide v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mTimeExposureMin:J

    .line 639
    iget v2, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mDistanceFocusMin:F

    iput v2, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mDistanceFocusMin:F

    .line 640
    iget v1, v1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mBalanceWhiteMax:F

    iput v1, v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mBalanceWhiteMax:F

    return-void
.end method

.method private exposureCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z
    .locals 3

    .line 902
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getExposureCompensationIndex()I

    move-result p1

    .line 903
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMaxExposureCompensationFunc()I

    move-result v0

    if-gt p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMinExposureCompensationFunc()I

    move-result v0

    if-ge p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    .line 904
    :cond_1
    :goto_0
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exposure compensation index is not supported. Min = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMinExposureCompensationFunc()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", max = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMaxExposureCompensationFunc()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", setting = "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private flashCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z
    .locals 2

    .line 927
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFlashMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object p1

    .line 928
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 931
    :cond_0
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Flash mode not supported:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->name()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p1, "null"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private focusCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z
    .locals 3

    .line 911
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v0

    .line 912
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 915
    :cond_0
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->FIXED:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {p0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 917
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "Focus mode not supported... trying FIXED"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 918
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->FIXED:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    return v2

    .line 921
    :cond_1
    sget-object p1, Lcom/arcsoft/camera2/portability/CameraCapabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Focus mode not supported:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v0, "null"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 922
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public static iso2Int(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)I
    .locals 1

    .line 971
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$1;->$SwitchMap$com$arcsoft$camera2$portability$CameraCapabilities$ISO:[I

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/16 v0, 0x64

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/16 v0, 0x1900

    goto :goto_0

    :pswitch_1
    const/16 v0, 0x12c0

    goto :goto_0

    :pswitch_2
    const/16 v0, 0xc80

    goto :goto_0

    :pswitch_3
    const/16 v0, 0xaf0

    goto :goto_0

    :pswitch_4
    const/16 v0, 0x960

    goto :goto_0

    :pswitch_5
    const/16 v0, 0x7d0

    goto :goto_0

    :pswitch_6
    const/16 v0, 0x640

    goto :goto_0

    :pswitch_7
    const/16 v0, 0x578

    goto :goto_0

    :pswitch_8
    const/16 v0, 0x4b0

    goto :goto_0

    :pswitch_9
    const/16 v0, 0x3e8

    goto :goto_0

    :pswitch_a
    const/16 v0, 0x320

    goto :goto_0

    :pswitch_b
    const/16 v0, 0x2bc

    goto :goto_0

    :pswitch_c
    const/16 v0, 0x258

    goto :goto_0

    :pswitch_d
    const/16 v0, 0x1f4

    goto :goto_0

    :pswitch_e
    const/16 v0, 0x190

    goto :goto_0

    :pswitch_f
    const/16 v0, 0x12c

    goto :goto_0

    :pswitch_10
    const/16 v0, 0xc8

    :goto_0
    :pswitch_11
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_11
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

.method private photoSizeCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z
    .locals 2

    .line 936
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object p1

    .line 937
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesPhotoSupported:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 938
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unsupported photo size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private videoStabilizationCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z
    .locals 0

    .line 954
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->isVideoStabilizationEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_STABILIZATION:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 957
    :cond_0
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Video stabilization is not supported"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private zoomCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z
    .locals 3

    .line 886
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentZoomRatio()F

    move-result v0

    .line 887
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZOOM:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p0

    .line 888
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    float-to-double p0, p0

    const-wide v0, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpl-double p0, p0, v0

    if-lez p0, :cond_1

    .line 889
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Zoom is not supported"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v2

    .line 893
    :cond_0
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentZoomRatio()F

    move-result v0

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMaxZoomRatioFunc()F

    move-result p0

    cmpl-float p0, v0, p0

    if-lez p0, :cond_1

    .line 894
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Zoom ratio is not supported: ratio = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentZoomRatio()F

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v2

    :cond_1
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method protected addFeature(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)V
    .locals 0

    .line 962
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final getCameraSupportedAntibanding()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;",
            ">;"
        }
    .end annotation

    .line 809
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAntibandingSupported:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final getCameraSupportedColorEffect()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;",
            ">;"
        }
    .end annotation

    .line 781
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final getCameraSupportedFeature()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;",
            ">;"
        }
    .end annotation

    .line 820
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final getCameraSupportedFlashModes()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;",
            ">;"
        }
    .end annotation

    .line 739
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final getCameraSupportedFocusModes()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;",
            ">;"
        }
    .end annotation

    .line 753
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final getCameraSupportedISO()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;",
            ">;"
        }
    .end annotation

    .line 795
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mISOSupported:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final getCameraSupportedWhiteBalance()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;",
            ">;"
        }
    .end annotation

    .line 767
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final getExposureCompensationStepFunc()F
    .locals 0

    .line 852
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraExposureCompensationStep:F

    return p0
.end method

.method public getHorizontalViewAngle()F
    .locals 0

    .line 648
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAngleViewHorizontal:F

    return p0
.end method

.method public final getMaxExposureCompensationFunc()I
    .locals 0

    .line 845
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraMaxExposureCompensation:I

    return p0
.end method

.method public final getMaxExposureTimeFunc()J
    .locals 2

    .line 860
    iget-wide v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mTimeExposureMax:J

    return-wide v0
.end method

.method public final getMaxWhiteBalanceFunc()F
    .locals 0

    .line 868
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mBalanceWhiteMax:F

    return p0
.end method

.method public getMaxZoomRatioFunc()F
    .locals 0

    .line 831
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mMaxZoomRatio:F

    return p0
.end method

.method public final getMinExposureCompensationFunc()I
    .locals 0

    .line 838
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraMinExposureCompensation:I

    return p0
.end method

.method public final getMinExposureTimeFunc()J
    .locals 2

    .line 856
    iget-wide v0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mTimeExposureMin:J

    return-wide v0
.end method

.method public final getMinFocusDistanceFunc()F
    .locals 0

    .line 864
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mDistanceFocusMin:F

    return p0
.end method

.method public final getPreferredPreviewSizeForVideoFunc()Lcom/arcsoft/camera2/portability/Size;
    .locals 1

    .line 700
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mPreferredVideoPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    return-object v0
.end method

.method public getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;
    .locals 0

    .line 882
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mDummyStringifier:Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    return-object p0
.end method

.method public getSupportedJpegThumbnailSizes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;"
        }
    .end annotation

    .line 682
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesThumbnailJpegSupported:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getSupportedPhotoFormats()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 659
    new-instance v0, Ljava/util/TreeSet;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedPhotoFormats:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getSupportedPhotoSizes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;"
        }
    .end annotation

    .line 675
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesPhotoSupported:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getSupportedPreviewFormats()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 668
    new-instance v0, Ljava/util/TreeSet;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedPreviewFormats:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final getSupportedPreviewFpsRange()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation

    .line 689
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mRangeFpsPreviewSupported:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final getSupportedPreviewSizesFunc()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;"
        }
    .end annotation

    .line 696
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesPreviewSupported:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final getSupportedSceneModesFunc()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;",
            ">;"
        }
    .end annotation

    .line 714
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final getSupportedVideoSizesFunc()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;"
        }
    .end annotation

    .line 707
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesVideoSupported:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getVerticalViewAngle()F
    .locals 0

    .line 652
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAngleViewVertical:F

    return p0
.end method

.method public final isFaceDetectionSupported()Z
    .locals 0

    .line 875
    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mMaxNumOfDetectedFacesSupported:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public previewSizeCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z
    .locals 2

    .line 945
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPreviewSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object p1

    .line 946
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mSizesPreviewSupported:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 947
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unsupported preview size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method protected removeFeature(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)V
    .locals 0

    .line 966
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final supportFaceDetectMode(I)Z
    .locals 0

    .line 644
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesDetectFaceSupported:Ljava/util/List;

    if-eqz p0, :cond_0

    if-ltz p1, :cond_0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 816
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mAntibandingSupported:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 788
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mEffectColorSupported:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 824
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mFeaturesSupported:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 746
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesFlashSupported:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 760
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 802
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mISOSupported:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 721
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mModesSceneSupported:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 774
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraCapabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public supports(Lcom/arcsoft/camera2/portability/CameraSettings;)Z
    .locals 1

    .line 725
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->zoomCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->exposureCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 726
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->focusCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 727
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->flashCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 728
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->previewSizeCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 729
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->videoStabilizationCheckFunc(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
