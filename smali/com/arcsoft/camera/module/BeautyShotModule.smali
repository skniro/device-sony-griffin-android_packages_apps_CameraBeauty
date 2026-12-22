.class public Lcom/arcsoft/camera/module/BeautyShotModule;
.super Lcom/arcsoft/camera/module/PhotoModule;
.source "BeautyShotModule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;,
        Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;,
        Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;,
        Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;
    }
.end annotation


# static fields
.field public static final ASVL_PAF_NV12:I = 0x801

.field public static final ASVL_PAF_NV21:I = 0x802

.field public static final AUTO_PREVIEW_WIDTH:I = 0x320

.field public static final BEAUTYSHOT_MODULE_CAPTURE_BENCHMARK:Ljava/lang/String; = "BeautyShotModule Capture"

.field public static final BEAUTYSHOT_MODULE_STRING_ID:Ljava/lang/String; = "BeautyShotModule"

.field private static final BEAUTY_DEBUG_PATH:Ljava/lang/String;

.field private static final CAPTURE_TIME_OUT:I = 0x78

.field public static final GENDER_TYPE_FEMALE:I = 0x1

.field public static final GENDER_TYPE_MALE:I = 0x0

.field public static final GENDER_TYPE_UNKNOWN:I = -0x1

.field private static final MSG_NEW_FRAME:I = 0x0

.field public static final MSG_NEW_IMG:I = 0x0

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field public static final THUMBNAIL_WIDTH:I = 0xc8

.field private static mDumpCount:I


# instance fields
.field private captureProcessRunnable:Ljava/lang/Runnable;

.field private mAutoPreviewdata:[B

.field private mBlurRatio:F

.field private mBlurStrength:F

.field private mCaptureProcessHandler:Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;

.field private mCaptureProcessThread:Landroid/os/HandlerThread;

.field private mExif:Lcom/arcsoft/camera/exif/ExifInterface;

.field private mEyeEnlarge:I

.field private mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

.field private mFormat:I

.field private mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

.field private final mOnFpsChangeListener:Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;

.field protected final mPictureCallback:Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;

.field private mPreviewProcessHandler:Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;

.field private mPreviewProcessThread:Landroid/os/HandlerThread;

.field private mProcessHandler:Landroid/os/Handler;

.field private mSkinBright:I

.field private mSkinBrightRatio:F

.field private mSkinSoften:I

.field private mSkinSoftenRatio:F

.field private mSlenderFace:I

.field private mUsePreviewProcessHandler:Z

.field private previewBuffers:[Ljava/nio/ByteBuffer;

.field private timeoutCounter:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 49
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "BeautyShotModule"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/arcsoft/camera/Storage;->DCIM:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/Debug/beauty/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->BEAUTY_DEBUG_PATH:Ljava/lang/String;

    const/4 v0, 0x0

    .line 64
    sput v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mDumpCount:I

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/app/AppController;)V
    .locals 1

    .line 495
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;-><init>(Lcom/arcsoft/camera/app/AppController;)V

    .line 52
    new-instance p1, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPictureCallback:Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;

    const p1, 0x3e99999a    # 0.3f

    .line 59
    iput p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoftenRatio:F

    const p1, 0x3ee66666    # 0.45f

    .line 60
    iput p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBrightRatio:F

    const p1, 0x3f333333    # 0.7f

    .line 61
    iput p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurRatio:F

    const/4 p1, 0x0

    .line 73
    iput p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->timeoutCounter:I

    .line 74
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mProcessHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    .line 77
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mUsePreviewProcessHandler:Z

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/nio/ByteBuffer;

    .line 78
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->previewBuffers:[Ljava/nio/ByteBuffer;

    const/16 p1, 0x801

    .line 80
    iput p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFormat:I

    .line 127
    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mExif:Lcom/arcsoft/camera/exif/ExifInterface;

    .line 128
    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAutoPreviewdata:[B

    .line 476
    new-instance p1, Lcom/arcsoft/camera/module/BeautyShotModule$2;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/BeautyShotModule$2;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mOnFpsChangeListener:Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;

    .line 493
    new-instance v0, Lcom/arcsoft/camera/utils/FpsStatistics;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera/utils/FpsStatistics;-><init>(Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;)V

    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    .line 989
    new-instance p1, Lcom/arcsoft/camera/module/BeautyShotModule$7;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/BeautyShotModule$7;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->captureProcessRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/module/BeautyShotModule;)Lcom/arcsoft/camera/exif/ExifInterface;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mExif:Lcom/arcsoft/camera/exif/ExifInterface;

    return-object p0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/module/BeautyShotModule;Landroid/media/Image;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/BeautyShotModule;->processPreviewYUVData(Landroid/media/Image;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/arcsoft/camera/module/BeautyShotModule;)Landroid/os/Handler;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mProcessHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/arcsoft/camera/module/BeautyShotModule;)Ljava/lang/Runnable;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->captureProcessRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/arcsoft/camera/module/BeautyShotModule;Z)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/BeautyShotModule;->updateCaptureUI(Z)V

    return-void
.end method

.method static synthetic access$1300(Lcom/arcsoft/camera/module/BeautyShotModule;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/arcsoft/camera/module/BeautyShotModule;->refresh()V

    return-void
.end method

.method static synthetic access$1400(Lcom/arcsoft/camera/module/BeautyShotModule;)Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessHandler:Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/arcsoft/camera/module/BeautyShotModule;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/arcsoft/camera/module/BeautyShotModule;->initCaptureProcessHanler()V

    return-void
.end method

.method static synthetic access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 44
    sget-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/module/BeautyShotModule;)[B
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAutoPreviewdata:[B

    return-object p0
.end method

.method static synthetic access$302(Lcom/arcsoft/camera/module/BeautyShotModule;[B)[B
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAutoPreviewdata:[B

    return-object p1
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/module/BeautyShotModule;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    return p0
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/module/BeautyShotModule;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    return p0
.end method

.method static synthetic access$600(Lcom/arcsoft/camera/module/BeautyShotModule;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    return p0
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/module/BeautyShotModule;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    return p0
.end method

.method static synthetic access$800(Lcom/arcsoft/camera/module/BeautyShotModule;)F
    .locals 0

    .line 44
    iget p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    return p0
.end method

.method static synthetic access$900(Lcom/arcsoft/camera/module/BeautyShotModule;)Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    return-object p0
.end method

.method private doBeauty(Lcom/arcsoft/camera/exif/ExifInterface;Landroid/media/Image;)[B
    .locals 16

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez p2, :cond_0

    return-object v1

    .line 284
    :cond_0
    sget-boolean v2, Lcom/arcsoft/camera/ArcGlobalDef;->ENABLE_CAPTURE_YUV_FORMAT_FOR_CAMERA2:Z

    if-eqz v2, :cond_1

    .line 285
    iget-object v2, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v2

    goto :goto_0

    .line 287
    :cond_1
    invoke-virtual/range {p0 .. p1}, Lcom/arcsoft/camera/module/BeautyShotModule;->getImageSizeFromJpeg(Lcom/arcsoft/camera/exif/ExifInterface;)Lcom/arcsoft/camera2/portability/Size;

    move-result-object v2

    .line 289
    :goto_0
    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v5

    .line 290
    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v6

    const/4 v2, 0x2

    new-array v4, v2, [Ljava/nio/ByteBuffer;

    .line 293
    invoke-virtual/range {p2 .. p2}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    const/4 v7, 0x0

    aget-object v3, v3, v7

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    aput-object v3, v4, v7

    const/4 v3, 0x1

    .line 294
    invoke-virtual/range {p2 .. p2}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v8

    aget-object v2, v8, v2

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    aput-object v2, v4, v3

    .line 296
    invoke-virtual/range {p2 .. p2}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v2

    aget-object v2, v2, v7

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v7

    .line 298
    sget-object v2, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Capture, slenderFace= "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ",skinSoften = "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ",skinBright = "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ",eyeEnlarge = "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ",strength = "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 299
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[arc_tag] Capture, Ori skinSoften = "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ", ori mSkinSoftenRatio = "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoftenRatio:F

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 303
    iget-object v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPreviewSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v3

    .line 304
    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v8

    mul-int/lit8 v8, v8, 0x3

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v9

    mul-int/lit8 v9, v9, 0x4

    if-ne v8, v9, :cond_2

    const v8, 0x3e99999a    # 0.3f

    .line 305
    iput v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoftenRatio:F

    goto :goto_1

    .line 306
    :cond_2
    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v8

    mul-int/lit8 v8, v8, 0x9

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v9

    mul-int/lit8 v9, v9, 0x10

    if-ne v8, v9, :cond_3

    const v8, 0x3ecccccd    # 0.4f

    .line 307
    iput v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoftenRatio:F

    .line 309
    :cond_3
    :goto_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[arc_tag] preW = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", preH = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v3

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 310
    iget v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    int-to-float v3, v3

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoftenRatio:F

    mul-float/2addr v3, v8

    float-to-int v3, v3

    .line 311
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[arc_tag] Capture, Final skinSoften = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ", mSkinSoftenRatio = "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoftenRatio:F

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 312
    sget-boolean v2, Lcom/arcsoft/camera/ArcGlobalDef;->ENABLE_CAPTURE_YUV_FORMAT_FOR_CAMERA2:Z

    if-eqz v2, :cond_4

    iget-object v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    if-eqz v3, :cond_4

    const/16 v8, 0x802

    .line 317
    iget v9, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    iget v10, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    iget v11, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    iget v12, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    iget v1, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    iget v2, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurRatio:F

    mul-float v13, v1, v2

    iget-boolean v14, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mbCaptureMirror:Z

    .line 318
    invoke-virtual {v0, v5}, Lcom/arcsoft/camera/module/BeautyShotModule;->converFaceForCapture(I)Lcom/arcsoft/camera/engine/def/MFaceResult;

    move-result-object v15

    .line 317
    invoke-virtual/range {v3 .. v15}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->CaptureProcessYuvEx3([Ljava/nio/ByteBuffer;IIIIIIIIFZLcom/arcsoft/camera/engine/def/MFaceResult;)[B

    move-result-object v1

    :cond_4
    return-object v1
.end method

.method private doBeauty(Lcom/arcsoft/camera/exif/ExifInterface;[BJ)[B
    .locals 14

    move-object v0, p0

    .line 260
    sget-boolean v1, Lcom/arcsoft/camera/ArcGlobalDef;->ENABLE_CAPTURE_YUV_FORMAT_FOR_CAMERA2:Z

    if-eqz v1, :cond_0

    .line 261
    iget-object v1, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v1

    goto :goto_0

    .line 263
    :cond_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/module/BeautyShotModule;->getImageSizeFromJpeg(Lcom/arcsoft/camera/exif/ExifInterface;)Lcom/arcsoft/camera2/portability/Size;

    move-result-object v1

    .line 265
    :goto_0
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v4

    .line 266
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v5

    .line 268
    sget-object v1, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Capture, slenderFace= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",skinSoften = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",skinBright = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",eyeEnlarge = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",strength = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 269
    sget-boolean v1, Lcom/arcsoft/camera/ArcGlobalDef;->ENABLE_CAPTURE_YUV_FORMAT_FOR_CAMERA2:Z

    if-eqz v1, :cond_1

    iget-object v2, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    if-eqz v2, :cond_1

    const/16 v6, 0x802

    .line 271
    iget v7, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    iget v9, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    iget v10, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    iget v11, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    iget-boolean v12, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mbCaptureMirror:Z

    const/4 v13, 0x1

    move-object/from16 v3, p2

    invoke-virtual/range {v2 .. v13}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->CaptureProcessYuvEx([BIIIIIIIFZZ)[B

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object/from16 v0, p2

    :goto_1
    return-object v0
.end method

.method private doDumpKpi(J)V
    .locals 2

    .line 935
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDumpKpiLog()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 936
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 937
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "PreviewProcessEx["

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFaceCount:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " faces] cost "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",skinSoften="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",skinBright="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", slenderface="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", eyeenlarge="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",bokean="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 942
    iget-object p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mMyHandler:Landroid/os/Handler;

    new-instance v0, Lcom/arcsoft/camera/module/BeautyShotModule$6;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera/module/BeautyShotModule$6;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private dumpBeautyShotModuleData([BJLjava/lang/String;II)V
    .locals 1

    .line 463
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    const-string/jumbo v0, "yyMMddkkmmss"

    invoke-static {v0, p2, p3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    .line 464
    sget-object p3, Lcom/arcsoft/camera/module/BeautyShotModule;->BEAUTY_DEBUG_PATH:Ljava/lang/String;

    .line 466
    sget-boolean v0, Lcom/arcsoft/camera/ArcGlobalDef;->ENABLE_CAPTURE_YUV_FORMAT_FOR_CAMERA2:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 468
    invoke-static {p3}, Lcom/arcsoft/camera/utils/FileUtil;->createDirectory(Ljava/lang/String;)Z

    .line 469
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "_"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string/jumbo p3, "x"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ".nv12"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 470
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p1, p0}, Lcom/arcsoft/camera/utils/FileUtil;->saveByteArrayToFile(Ljava/lang/String;[BLandroid/content/Context;)Z

    :cond_0
    return-void
.end method

.method private dumpCaptureData([BIIZ)V
    .locals 4

    .line 246
    sget-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "dumpCaptureData +"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const-string v1, "_"

    const-string/jumbo v2, "x"

    const-string v3, "beautyPicselfie_"

    if-eqz p4, :cond_0

    .line 249
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget p3, Lcom/arcsoft/camera/module/BeautyShotModule;->mDumpCount:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ".jpg"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 251
    :cond_0
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget p3, Lcom/arcsoft/camera/module/BeautyShotModule;->mDumpCount:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ".nv21"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 252
    :goto_0
    sget p3, Lcom/arcsoft/camera/module/BeautyShotModule;->mDumpCount:I

    add-int/lit8 p3, p3, 0x1

    sput p3, Lcom/arcsoft/camera/module/BeautyShotModule;->mDumpCount:I

    .line 253
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p4, Lcom/arcsoft/camera/Storage;->DCIM:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "/Debug/BeautyPicselfie/"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 254
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mActivity:Landroid/app/Activity;

    invoke-static {p3, p2, p1, p0}, Lcom/arcsoft/camera/utils/JUtils;->saveImageFile(Ljava/lang/String;Ljava/lang/String;[BLandroid/content/Context;)Z

    const-string p0, "dumpCaptureData -"

    .line 255
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method private getAutoReviewOrientation(IZ)I
    .locals 2

    const/16 p0, 0x5a

    if-eqz p1, :cond_2

    const/16 v0, 0x10e

    if-eq p1, p0, :cond_0

    const/16 v1, 0xb4

    if-eq p1, v1, :cond_2

    if-eq p1, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    move p0, v0

    :cond_2
    :goto_0
    return p0
.end method

.method private initCaptureProcessHanler()V
    .locals 4

    .line 521
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "BeautyCaptureProcess"

    const/16 v2, -0x13

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessThread:Landroid/os/HandlerThread;

    .line 522
    sget-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "init mProcessHanlderThread ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getPriority()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 523
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessThread:Landroid/os/HandlerThread;

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Landroid/os/HandlerThread;->setPriority(I)V

    .line 524
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getPriority()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 525
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 526
    new-instance v0, Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;

    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessHandler:Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;

    return-void
.end method

.method private initPreviewProcessHanler()V
    .locals 2

    .line 530
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "BeautyPreviewProcess"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewProcessThread:Landroid/os/HandlerThread;

    .line 531
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 532
    new-instance v0, Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;

    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewProcessHandler:Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;

    return-void
.end method

.method private isSuperWideMode()Z
    .locals 1

    .line 973
    iget p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mWideZoomValue:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private processPreviewYUVData(Landroid/media/Image;)V
    .locals 18

    move-object/from16 v0, p0

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 868
    iput-boolean v1, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mIsDrawscreen:Z

    .line 870
    iget-object v2, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    if-eqz v2, :cond_1

    .line 871
    invoke-virtual {v2}, Lcom/arcsoft/camera/utils/FpsStatistics;->onFrameAvailable()V

    .line 874
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v2

    .line 875
    sget-object v11, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "rowstride "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " width "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getWidth()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v4, 0x2

    new-array v15, v4, [Ljava/nio/ByteBuffer;

    .line 878
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v5

    aget-object v5, v5, v3

    invoke-virtual {v5}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v5

    aput-object v5, v15, v3

    .line 879
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v5

    aget-object v4, v5, v4

    invoke-virtual {v4}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    aput-object v4, v15, v1

    .line 881
    iget-object v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

    if-eqz v4, :cond_2

    .line 882
    iget-object v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

    iget v6, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewWidth:I

    iget v7, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewHeight:I

    const/4 v9, 0x1

    iget v10, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mDetectType:I

    move-object v5, v15

    move v8, v2

    invoke-interface/range {v4 .. v10}, Lcom/arcsoft/camera/module/PreviewCallBack;->onPreviewFrame([Ljava/nio/ByteBuffer;IIIII)V

    .line 886
    :cond_2
    iget-object v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    if-eqz v4, :cond_3

    iget-object v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget v4, v4, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    const/4 v5, 0x3

    if-le v4, v5, :cond_3

    .line 887
    iget-object v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iput v5, v4, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    .line 890
    :cond_3
    iget-object v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    if-eqz v4, :cond_5

    .line 891
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mPreviewWidth = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewWidth:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ,mPreviewHeight = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewHeight:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ,mFormat = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFormat:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",skinSoften= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",skinBright= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",slenderFace= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",eyeenlarge="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",strength= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 895
    iget v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    if-nez v4, :cond_4

    iget v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    if-nez v4, :cond_4

    iget v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    if-nez v4, :cond_4

    iget v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    if-nez v4, :cond_4

    iget v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-eqz v4, :cond_5

    .line 896
    :cond_4
    iget-object v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    iget v6, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewWidth:I

    iget v7, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewHeight:I

    iget v9, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFormat:I

    iget v10, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    iget v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    int-to-float v5, v5

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBrightRatio:F

    mul-float/2addr v5, v8

    float-to-int v11, v5

    iget v12, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    iget v13, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    iget v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    iget v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurRatio:F

    mul-float v14, v5, v8

    iget-object v8, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    move-object v5, v15

    move-object/from16 v16, v8

    move v8, v2

    move-object/from16 v17, v15

    move-object/from16 v15, v16

    invoke-virtual/range {v4 .. v15}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->PreviewProcessEx2([Ljava/nio/ByteBuffer;IIIIIIIIFLcom/arcsoft/camera/engine/def/MFaceResult;)V

    goto :goto_0

    :cond_5
    move-object/from16 v17, v15

    :goto_0
    aget-object v4, v17, v3

    .line 901
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    aget-object v4, v17, v1

    .line 902
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    :try_start_0
    aget-object v4, v17, v3

    .line 905
    iget-object v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewRltData0:[B

    aget-object v6, v17, v3

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    invoke-virtual {v4, v5, v3, v6}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    aget-object v4, v17, v1

    .line 906
    iget-object v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewRltData1:[B

    aget-object v6, v17, v1

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    invoke-virtual {v4, v5, v3, v6}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 913
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->close()V

    .line 915
    iget-object v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewRltData0:[B

    if-eqz v4, :cond_6

    iget-object v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewRltData1:[B

    if-eqz v4, :cond_6

    .line 916
    iget-object v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->previewBuffers:[Ljava/nio/ByteBuffer;

    iget-object v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewRltData0:[B

    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    aput-object v5, v4, v3

    .line 917
    iget-object v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->previewBuffers:[Ljava/nio/ByteBuffer;

    iget-object v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewRltData1:[B

    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    aput-object v4, v3, v1

    .line 918
    iget-object v1, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    iget-object v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->previewBuffers:[Ljava/nio/ByteBuffer;

    iget v4, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewWidth:I

    iget v5, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewHeight:I

    invoke-virtual {v1, v3, v4, v5, v2}, Lcom/arcsoft/camera/app/CameraAppUI;->drawGlSurfaceviewPreviewFrame([Ljava/nio/ByteBuffer;III)V

    const-string v1, "preview_frame"

    .line 919
    invoke-static {v1}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->stop(Ljava/lang/String;)J

    move-result-wide v1

    .line 920
    iget-object v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v3}, Lcom/arcsoft/camera/app/AppController;->isShowTimeConsuming()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 921
    iget-object v3, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mMyHandler:Landroid/os/Handler;

    new-instance v4, Lcom/arcsoft/camera/module/BeautyShotModule$5;

    invoke-direct {v4, v0, v1, v2}, Lcom/arcsoft/camera/module/BeautyShotModule$5;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule;J)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_6
    return-void

    :catch_0
    move-exception v0

    .line 908
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 909
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->close()V

    return-void
.end method

.method private refresh()V
    .locals 3

    .line 569
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_0

    .line 570
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiUpdate()V

    .line 571
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->onPreviewStarted()V

    .line 574
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/BeautyShotModule;->onCaptureAlgorithmProcessing()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 575
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    .line 576
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/app/CameraAppUI;->onCapturing(Z)V

    .line 577
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    .line 579
    :cond_1
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/module/BeautyShotModule;->setCameraState(I)V

    return-void
.end method

.method private uninitCaptureProcessHandler()V
    .locals 1

    .line 665
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_0

    .line 666
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 669
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->join()V

    const/4 v0, 0x0

    .line 670
    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessThread:Landroid/os/HandlerThread;

    .line 671
    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureProcessHandler:Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 673
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private updateCaptureUI(Z)V
    .locals 2

    .line 704
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mIsCaptureProcessing:Z

    .line 705
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mMyHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/module/BeautyShotModule$3;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/module/BeautyShotModule$3;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public capture()Z
    .locals 8

    .line 728
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->capture()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 731
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_shutter_sound_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 732
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->enableShutterSound(Z)V

    .line 733
    new-instance v4, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;

    const/4 v0, 0x1

    invoke-direct {v4, p0, v0}, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;-><init>(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    .line 735
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mProcessHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->captureProcessRunnable:Ljava/lang/Runnable;

    const-wide/16 v5, 0x5dc

    invoke-virtual {v1, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 738
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mIsCaptureProcessing:Z

    .line 739
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mIsCapturing:Z

    .line 740
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFaceCount:I

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->setmFaceNum(I)V

    .line 741
    sget-boolean v1, Lcom/arcsoft/camera/ArcGlobalDef;->ENABLE_CAPTURE_YUV_FORMAT_FOR_CAMERA2:Z

    if-eqz v1, :cond_0

    .line 742
    iget-object v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mMyHandler:Landroid/os/Handler;

    iget-object v5, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPictureCallback:Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->takePicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V

    goto :goto_0

    .line 744
    :cond_0
    iget-object v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mMyHandler:Landroid/os/Handler;

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPictureCallback:Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;

    invoke-virtual/range {v2 .. v7}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->takePicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V

    .line 745
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mNamedImages:Lcom/arcsoft/camera/utils/NamedImages;

    iget-wide v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCaptureStartTime:J

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/utils/NamedImages;->nameNewImage(J)V

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getDataFormatInModule()I
    .locals 1

    .line 966
    sget-boolean v0, Lcom/arcsoft/camera/ArcGlobalDef;->ENABLE_CAPTURE_YUV_FORMAT_FOR_CAMERA2:Z

    if-eqz v0, :cond_0

    const/16 p0, 0x23

    return p0

    .line 968
    :cond_0
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->getDataFormatInModule()I

    move-result p0

    return p0
.end method

.method protected getPreviewProcessHandler()Landroid/os/Handler;
    .locals 1

    .line 859
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mUsePreviewProcessHandler:Z

    if-eqz v0, :cond_0

    .line 860
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewProcessHandler:Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public init()V
    .locals 3

    .line 500
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->init()V

    .line 501
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 502
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_slenderface_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    .line 503
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_skinsoften_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    .line 504
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_skinbright_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    .line 505
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_eyeenlarge_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    .line 506
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_blur_strength_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    iput v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    const-string v1, "default_scope"

    const-string v2, "pref_camera_mirror_key"

    .line 507
    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mbCaptureMirror:Z

    .line 508
    sget-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[fourTag] init, mSlenderFace = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",mSkinSoften = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",mSkinBright ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",mEyeEnlarge = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",mBlurStrength = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/16 v0, 0x802

    .line 510
    iput v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFormat:I

    .line 516
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mUsePreviewProcessHandler:Z

    if-eqz v0, :cond_0

    .line 517
    invoke-direct {p0}, Lcom/arcsoft/camera/module/BeautyShotModule;->initPreviewProcessHanler()V

    :cond_0
    return-void
.end method

.method public onBackPressed()Z
    .locals 0

    .line 613
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onBackPressed()Z

    move-result p0

    return p0
.end method

.method public onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 3

    .line 586
    invoke-super {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    .line 587
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 588
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v1, 0x2

    invoke-direct {p0}, Lcom/arcsoft/camera/module/BeautyShotModule;->isSuperWideMode()Z

    move-result v2

    invoke-virtual {p1, v1, v2}, Lcom/arcsoft/camera/PhotoUI;->showIndicatorForStates(IZ)V

    .line 589
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 590
    sget-object p1, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "[arc_debug] onCameraAvailable(), call showWholeIndicators"

    invoke-static {p1, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 591
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/PhotoUI;->showSecondIndicators(Z)V

    .line 594
    :cond_0
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mIsCapturing:Z

    .line 595
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mIsCaptureProcessing:Z

    return-void
.end method

.method public onCaptureAlgorithmProcessing()Z
    .locals 0

    .line 700
    iget-boolean p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mIsCaptureProcessing:Z

    return p0
.end method

.method public onCloseCamera()V
    .locals 1

    .line 600
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onCloseCamera()V

    .line 601
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz v0, :cond_0

    .line 602
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI;->releaseIndicators()V

    :cond_0
    return-void
.end method

.method public onPageClosed()V
    .locals 0

    .line 961
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onPageClosed()V

    return-void
.end method

.method public onPageOpend()V
    .locals 0

    .line 955
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onPageOpend()V

    return-void
.end method

.method public onPreviewFrame([Ljava/nio/ByteBuffer;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)Z
    .locals 4

    .line 805
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object p1

    invoke-interface {p1}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    if-eqz p2, :cond_5

    if-nez p3, :cond_0

    goto :goto_1

    .line 809
    :cond_0
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPaused:Z

    if-eqz p1, :cond_1

    .line 810
    invoke-virtual {p3}, Landroid/media/Image;->close()V

    return v0

    .line 832
    :cond_1
    iput v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->timeoutCounter:I

    .line 833
    invoke-virtual {p3}, Landroid/media/Image;->getWidth()I

    move-result p1

    .line 834
    invoke-virtual {p3}, Landroid/media/Image;->getHeight()I

    move-result p2

    .line 836
    sget-object v1, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onPreviewFrame : mPreviewRatioChanged = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewRatioChanged:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 837
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewRatioChanged:Z

    if-eqz v1, :cond_2

    .line 838
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mMyHandler:Landroid/os/Handler;

    new-instance v2, Lcom/arcsoft/camera/module/BeautyShotModule$4;

    invoke-direct {v2, p0, p1, p2}, Lcom/arcsoft/camera/module/BeautyShotModule$4;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule;II)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 847
    :cond_2
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mUsePreviewProcessHandler:Z

    if-eqz p1, :cond_3

    .line 848
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewProcessHandler:Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;

    if-eqz p0, :cond_4

    .line 849
    invoke-virtual {p0, v0, p3}, Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 852
    :cond_3
    invoke-direct {p0, p3}, Lcom/arcsoft/camera/module/BeautyShotModule;->processPreviewYUVData(Landroid/media/Image;)V

    :cond_4
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_5
    :goto_1
    return v0
.end method

.method protected onPreviewSizeChanged(II)V
    .locals 4

    .line 786
    invoke-super {p0, p1, p2}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewSizeChanged(II)V

    .line 787
    sget-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onPreviewFrame <--- ReInit by PreviewSizeChanged!!!"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 789
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    if-eqz v1, :cond_0

    .line 790
    invoke-virtual {v1}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->Uninit()V

    const/4 v1, 0x0

    .line 791
    iput-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    .line 794
    :cond_0
    new-instance v1, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    invoke-direct {v1}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    .line 795
    iget v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFormat:I

    const/4 v3, 0x2

    invoke-virtual {v1, p1, p2, v2, v3}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->Init(IIII)J

    .line 796
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v2}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->EnableBeautyPicselfie(ZZ)V

    .line 797
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPreviewSizeChanged, width = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " ,height = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " ,mFormat = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFormat:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected onPreviewStarted()V
    .locals 6

    .line 539
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewStarted()V

    .line 540
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 541
    new-instance v0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    invoke-direct {v0}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    .line 542
    iget v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewWidth:I

    iget v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewHeight:I

    iget v4, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFormat:I

    const/4 v5, 0x2

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->Init(IIII)J

    .line 543
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    invoke-virtual {v0, v1, v1}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->EnableBeautyPicselfie(ZZ)V

    .line 544
    sget-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onPreviewStarted, width = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewWidth:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ,height = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewHeight:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ,mFormat = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFormat:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 547
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz v0, :cond_1

    .line 548
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->enableGlSurfaceView(Z)V

    .line 551
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    if-eqz p0, :cond_2

    .line 552
    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/FpsStatistics;->start()V

    :cond_2
    return-void
.end method

.method public onPreviewUIDestroyed()V
    .locals 2

    .line 564
    sget-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onPreviewUIDestroyed"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 565
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewUIDestroyed()V

    return-void
.end method

.method public onPreviewUIReady()V
    .locals 2

    .line 558
    sget-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onPreviewUIReady"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 559
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewUIReady()V

    return-void
.end method

.method public onSettingChanged(Lcom/arcsoft/camera/settings/SettingsManager;Ljava/lang/String;)V
    .locals 7

    const-string v0, "pref_beautyshot_slenderface_key"

    .line 753
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "pref_beautyshot_blur_strength_key"

    const-string v3, "pref_beautyshot_eyeenlarge_key"

    const-string v4, "pref_beautyshot_skinbright_key"

    const-string v5, "pref_beautyshot_skinsoften_key"

    if-eqz v1, :cond_0

    .line 754
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    goto/16 :goto_0

    .line 755
    :cond_0
    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 756
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v5}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    goto :goto_0

    .line 757
    :cond_1
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 758
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    goto :goto_0

    .line 759
    :cond_2
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 760
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    goto :goto_0

    .line 761
    :cond_3
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/high16 v1, 0x3f800000    # 1.0f

    .line 762
    iget-object v6, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v6}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v6, v1

    iput v6, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    goto :goto_0

    :cond_4
    const-string v1, "pref_camera_mirror_key"

    .line 763
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v6, "default_scope"

    .line 764
    invoke-virtual {p1, v6, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mbCaptureMirror:Z

    .line 767
    :cond_5
    :goto_0
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 768
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 769
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 770
    :cond_6
    iget v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSlenderFace:I

    if-nez v0, :cond_8

    iget v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinSoften:I

    if-nez v0, :cond_8

    iget v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mSkinBright:I

    if-nez v0, :cond_8

    iget v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mEyeEnlarge:I

    if-nez v0, :cond_8

    iget v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mBlurStrength:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    .line 771
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    if-eqz v0, :cond_7

    .line 772
    invoke-virtual {v0}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->Uninit()V

    const/4 v0, 0x0

    .line 773
    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    .line 775
    :cond_7
    new-instance v0, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    invoke-direct {v0}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    .line 776
    iget v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewWidth:I

    iget v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewHeight:I

    iget v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFormat:I

    const/4 v4, 0x2

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->Init(IIII)J

    .line 777
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->EnableBeautyPicselfie(ZZ)V

    .line 781
    :cond_8
    invoke-super {p0, p1, p2}, Lcom/arcsoft/camera/module/PhotoModule;->onSettingChanged(Lcom/arcsoft/camera/settings/SettingsManager;Ljava/lang/String;)V

    return-void
.end method

.method public onShutterButtonClick()V
    .locals 0

    .line 608
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onShutterButtonClick()V

    return-void
.end method

.method public pause()V
    .locals 3

    .line 624
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->pause()V

    .line 625
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 626
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->enableShutterSound(Z)V

    .line 629
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 630
    invoke-virtual {v0}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->Uninit()V

    .line 631
    iput-object v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFBEngine:Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    .line 636
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/module/BeautyShotModule;->uninitCaptureProcessHandler()V

    .line 638
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewProcessThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_2

    .line 639
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 642
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewProcessThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->join()V

    .line 643
    iput-object v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewProcessThread:Landroid/os/HandlerThread;

    .line 644
    iput-object v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewProcessHandler:Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 646
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 651
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    if-eqz v0, :cond_3

    .line 652
    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/FpsStatistics;->stop()V

    .line 655
    :cond_3
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mIsCapturing:Z

    .line 656
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mIsCaptureProcessing:Z

    .line 657
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mProcessHandler:Landroid/os/Handler;

    if-eqz v0, :cond_4

    .line 658
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->captureProcessRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 661
    :cond_4
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/PhotoUI;->setProcessBarVisibility(I)V

    return-void
.end method

.method public declared-synchronized processCaptureYUVData(Landroid/media/Image;)[B
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_6

    .line 329
    :try_start_0
    iget-object v4, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v4

    .line 330
    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v14

    .line 331
    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v4

    .line 332
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v5

    aget-object v5, v5, v3

    invoke-virtual {v5}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v15

    .line 341
    invoke-direct {v1, v2, v0}, Lcom/arcsoft/camera/module/BeautyShotModule;->doBeauty(Lcom/arcsoft/camera/exif/ExifInterface;Landroid/media/Image;)[B

    move-result-object v13
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 343
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v5

    aget-object v5, v5, v3

    invoke-virtual {v5}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v16

    .line 344
    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->close()V

    .line 347
    iget-boolean v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mbAutoPhotoView:Z
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_2

    const/high16 v0, 0x44480000    # 800.0f

    int-to-float v5, v4

    mul-float/2addr v5, v0

    int-to-float v0, v14

    div-float/2addr v5, v0

    float-to-int v0, v5

    .line 351
    :try_start_2
    rem-int/lit8 v5, v0, 0x2

    if-eqz v5, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    move v11, v0

    const v9, 0x70000002

    const/16 v10, 0x320

    .line 354
    sget v12, Lcom/arcsoft/camera/utils/JniPP;->MPAF_RGB16_R5G6B5:I

    iget v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mJpegRotation:I

    iget-boolean v5, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mbCaptureMirror:Z

    .line 356
    invoke-direct {v1, v0, v5}, Lcom/arcsoft/camera/module/BeautyShotModule;->getAutoReviewOrientation(IZ)I

    move-result v0
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v5, v13

    move v6, v14

    move v7, v4

    move/from16 v8, v16

    move-object/from16 p1, v13

    move v13, v0

    .line 354
    :try_start_3
    invoke-static/range {v5 .. v13}, Lcom/arcsoft/camera/utils/YuvUtil;->YuvToJavaBitmap([BIIIIIIII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 358
    iget-object v5, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mMyHandler:Landroid/os/Handler;

    new-instance v6, Lcom/arcsoft/camera/module/BeautyShotModule$1;

    invoke-direct {v6, v1, v0}, Lcom/arcsoft/camera/module/BeautyShotModule$1;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule;Landroid/graphics/Bitmap;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const v9, 0x70000002

    const/16 v10, 0xc8

    const/16 v11, 0x70

    .line 367
    sget v12, Lcom/arcsoft/camera/utils/JniPP;->MPAF_RGB16_R5G6B5:I

    .line 369
    iget-boolean v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mbCaptureMirror:Z

    if-eqz v0, :cond_1

    iget v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mJpegRotation:I

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/module/BeautyShotModule;->getMirrorOrientation(I)I

    move-result v0

    goto :goto_0

    :cond_1
    iget v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mJpegRotation:I

    :goto_0
    move v13, v0

    move-object/from16 v5, p1

    move v6, v14

    move v7, v4

    move/from16 v8, v16

    .line 367
    invoke-static/range {v5 .. v13}, Lcom/arcsoft/camera/utils/YuvUtil;->YuvToJavaBitmap([BIIIIIIII)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mExifThumbnail:Landroid/graphics/Bitmap;

    goto :goto_2

    :catch_0
    move-exception v0

    move-object/from16 p1, v13

    goto/16 :goto_4

    :cond_2
    move-object/from16 p1, v13

    const/high16 v0, 0x43480000    # 200.0f

    int-to-float v5, v4

    mul-float/2addr v5, v0

    int-to-float v0, v14

    div-float/2addr v5, v0

    float-to-int v0, v5

    .line 373
    rem-int/lit8 v5, v0, 0x2

    if-eqz v5, :cond_3

    add-int/lit8 v0, v0, 0x1

    :cond_3
    move v11, v0

    const v9, 0x70000002

    const/16 v10, 0xc8

    .line 376
    sget v12, Lcom/arcsoft/camera/utils/JniPP;->MPAF_RGB16_R5G6B5:I

    .line 377
    iget-boolean v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mbCaptureMirror:Z

    if-eqz v0, :cond_4

    iget v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mJpegRotation:I

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/module/BeautyShotModule;->getMirrorOrientation(I)I

    move-result v0

    goto :goto_1

    :cond_4
    iget v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mJpegRotation:I

    :goto_1
    move v13, v0

    move-object/from16 v5, p1

    move v6, v14

    move v7, v4

    move/from16 v8, v16

    .line 376
    invoke-static/range {v5 .. v13}, Lcom/arcsoft/camera/utils/YuvUtil;->YuvToJavaBitmap([BIIIIIIII)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mExifThumbnail:Landroid/graphics/Bitmap;

    .line 380
    :goto_2
    iget-object v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mExifThumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/module/BeautyShotModule;->refreshGalleryThumbnail(Landroid/graphics/Bitmap;)V

    .line 381
    invoke-direct {v1, v3}, Lcom/arcsoft/camera/module/BeautyShotModule;->updateCaptureUI(Z)V

    .line 382
    iput-object v2, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mAutoPreviewdata:[B

    .line 384
    new-array v0, v4, [I

    move v2, v3

    :goto_3
    if-ge v2, v4, :cond_5

    .line 386
    aput v15, v0, v2
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_5
    move-object/from16 v2, p1

    .line 387
    :try_start_4
    invoke-static {v2, v14, v4, v0}, Lcom/arcsoft/camera/utils/YuvUtil;->encodeNv21([BII[I)[B

    move-result-object v2

    if-eqz v2, :cond_7

    .line 390
    iget-object v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCaptureIso()I

    move-result v0

    iput v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mExifISO:I

    .line 391
    iget-object v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCaptureExposureTime()J

    move-result-wide v4

    iput-wide v4, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mExifExpouseTime:J

    .line 392
    sget-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onPictureTaken : Iso "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mExifISO:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 393
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onPictureTaken: ExposureTime "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mExifExpouseTime:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 394
    invoke-static {v2}, Lcom/arcsoft/camera/Exif;->getExif([B)Lcom/arcsoft/camera/exif/ExifInterface;

    move-result-object v0

    iput-object v0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mExif:Lcom/arcsoft/camera/exif/ExifInterface;

    .line 395
    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/module/BeautyShotModule;->makeupExif(Lcom/arcsoft/camera/exif/ExifInterface;)V
    :try_end_4
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_6

    :catch_1
    move-exception v0

    :goto_4
    move-object/from16 v2, p1

    goto :goto_5

    :catch_2
    move-exception v0

    move-object v2, v13

    goto :goto_5

    :catch_3
    move-exception v0

    .line 398
    :goto_5
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 399
    invoke-direct {v1, v3}, Lcom/arcsoft/camera/module/BeautyShotModule;->updateCaptureUI(Z)V

    goto :goto_6

    .line 402
    :cond_6
    invoke-direct {v1, v3}, Lcom/arcsoft/camera/module/BeautyShotModule;->updateCaptureUI(Z)V

    .line 403
    sget-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v3, "processCaptureData data is null"

    invoke-static {v0, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_7
    :goto_6
    const-string v0, "capture_s2s"

    .line 405
    invoke-static {v0}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->stop(Ljava/lang/String;)J
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 406
    monitor-exit p0

    return-object v2

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public resume()V
    .locals 2

    .line 618
    sget-object v0, Lcom/arcsoft/camera/module/BeautyShotModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "reSume"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 619
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->resume()V

    return-void
.end method

.method public stopPreview()V
    .locals 0

    .line 691
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->stopPreview()V

    .line 692
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    if-eqz p0, :cond_0

    .line 693
    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/FpsStatistics;->stop()V

    :cond_0
    return-void
.end method

.method public unInit()V
    .locals 2

    .line 681
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->unInit()V

    .line 682
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 683
    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/FpsStatistics;->stop()V

    .line 684
    iput-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    .line 686
    :cond_0
    iput-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAutoPreviewdata:[B

    return-void
.end method
