.class public Lcom/arcsoft/camera/utils/CameraUtils;
.super Ljava/lang/Object;
.source "CameraUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;
    }
.end annotation


# static fields
.field public static final ACTION_CAMERA_SHUTTER_CLICK:Ljava/lang/String; = "com.android.camera.action.SHUTTER_CLICK"

.field public static final ACTION_CAMERA_STARTED:Ljava/lang/String; = "com.android.camera.action.CAMERA_STARTED"

.field public static final ACTION_CAMERA_STOPPED:Ljava/lang/String; = "com.android.camera.action.CAMERA_STOPPED"

.field public static final ACTION_NEW_PICTURE:Ljava/lang/String; = "android.hardware.action.NEW_PICTURE"

.field public static final ACTION_NEW_VIDEO:Ljava/lang/String; = "android.hardware.action.NEW_VIDEO"

.field private static final ANDROID_STRING:Ljava/lang/String; = "android"

.field private static final CONFIG_NAVIGATIONBAR_STRING:Ljava/lang/String; = "config_showNavigationBar"

.field private static final DIM_STRING:Ljava/lang/String; = "dimen"

.field public static final IS_CAMERA:Ljava/lang/String; = "isCamera"

.field public static final IS_SECURE_CAMERA:Ljava/lang/String; = "isSecureCamera"

.field public static final KEY_RETURN_DATA:Ljava/lang/String; = "return-data"

.field public static final KEY_SHOW_WHEN_LOCKED:Ljava/lang/String; = "showWhenLocked"

.field public static final KEY_TREAT_UP_AS_BACK:Ljava/lang/String; = "treat-up-as-back"

.field private static final MAX_PREVIEW_FPS_TIMES_1000:I = 0x61a80

.field public static final MIME_TYPE_JPEG:Ljava/lang/String; = "image/jpeg"

.field public static final ORIENTATION_HYSTERESIS:I = 0x5

.field private static final PREFERRED_PREVIEW_FPS_TIMES_1000:I = 0x7530

.field public static final REVIEW_ACTION:Ljava/lang/String; = "com.android.camera.action.REVIEW"

.field public static final SECURE_ALBUM:Ljava/lang/String; = "secureAlbum"

.field public static final SECURE_PATH:Ljava/lang/String; = "securePath"

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static sDensity:F

.field private static sImgFileNamer:Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;

.field private static sLocValue:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 56
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Util"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/utils/CameraUtils;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v0, 0x0

    .line 64
    sput-object v0, Lcom/arcsoft/camera/utils/CameraUtils;->sImgFileNamer:Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 65
    sput v0, Lcom/arcsoft/camera/utils/CameraUtils;->sDensity:F

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 73
    sput-object v0, Lcom/arcsoft/camera/utils/CameraUtils;->sLocValue:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Assert(Z)V
    .locals 0

    if-eqz p0, :cond_0

    return-void

    .line 196
    :cond_0
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0
.end method

.method public static addPixel(IID)I
    .locals 5

    const/high16 v0, 0xff0000

    and-int v1, p0, v0

    and-int v2, p1, v0

    int-to-double v2, v2

    mul-double/2addr v2, p2

    double-to-int v2, v2

    add-int/2addr v1, v2

    and-int/2addr v0, v1

    const v1, 0xff00

    and-int v2, p0, v1

    and-int v3, p1, v1

    int-to-double v3, v3

    mul-double/2addr v3, p2

    double-to-int v3, v3

    add-int/2addr v2, v3

    and-int/2addr v1, v2

    and-int/lit16 p0, p0, 0xff

    and-int/lit16 p1, p1, 0xff

    int-to-double v2, p1

    mul-double/2addr v2, p2

    double-to-int p1, v2

    add-int/2addr p0, p1

    and-int/lit16 p0, p0, 0xff

    const/high16 p1, -0x1000000

    or-int/2addr p1, v0

    or-int/2addr p1, v1

    or-int/2addr p0, p1

    return p0
.end method

.method public static blur([I[IIII)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    .line 812
    new-array v4, v3, [D

    .line 813
    div-int/lit8 v5, v3, 0x2

    .line 815
    invoke-static {v4}, Lcom/arcsoft/camera/utils/CameraUtils;->getGaussianMask([D)V

    .line 817
    array-length v6, v0

    new-array v6, v6, [I

    const/4 v7, 0x0

    move v8, v7

    move v9, v8

    :goto_0
    if-ge v8, v2, :cond_2

    move v10, v7

    :goto_1
    if-ge v10, v1, :cond_1

    move v11, v7

    move v12, v11

    :goto_2
    if-ge v11, v3, :cond_0

    add-int v13, v10, v11

    sub-int/2addr v13, v5

    add-int/lit8 v14, v1, -0x1

    .line 824
    invoke-static {v13, v7, v14}, Lcom/arcsoft/camera/utils/CameraUtils;->clamp(III)I

    move-result v13

    add-int/2addr v13, v9

    .line 825
    aget v13, v0, v13

    aget-wide v14, v4, v11

    invoke-static {v12, v13, v14, v15}, Lcom/arcsoft/camera/utils/CameraUtils;->addPixel(IID)I

    move-result v12

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_0
    add-int v11, v10, v9

    .line 827
    aput v12, v6, v11

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_1
    add-int/2addr v9, v1

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_2
    move v0, v7

    :goto_3
    if-ge v0, v1, :cond_5

    move v8, v7

    move v9, v8

    :goto_4
    if-ge v8, v2, :cond_4

    move v10, v7

    move v11, v10

    :goto_5
    if-ge v10, v3, :cond_3

    add-int v12, v8, v10

    sub-int/2addr v12, v5

    add-int/lit8 v13, v2, -0x1

    .line 838
    invoke-static {v12, v7, v13}, Lcom/arcsoft/camera/utils/CameraUtils;->clamp(III)I

    move-result v12

    mul-int/2addr v12, v1

    add-int/2addr v12, v0

    .line 839
    aget v12, v6, v12

    aget-wide v13, v4, v10

    invoke-static {v11, v12, v13, v14}, Lcom/arcsoft/camera/utils/CameraUtils;->addPixel(IID)I

    move-result v11

    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    :cond_3
    add-int v10, v0, v9

    .line 841
    aput v11, p1, v10

    add-int/2addr v9, v1

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_5
    return-void
.end method

.method public static broadcastNewPicture(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 2

    .line 719
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.hardware.action.NEW_PICTURE"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 721
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.camera.NEW_PICTURE"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public static checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)TT;"
        }
    .end annotation

    .line 569
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method private static checkParamsForSnapshot(Lcom/arcsoft/camera2/portability/Size;ID)Z
    .locals 0

    if-eqz p0, :cond_1

    int-to-double p0, p1

    cmpg-double p0, p2, p0

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static clamp(FFF)F
    .locals 1

    cmpl-float v0, p0, p2

    if-lez v0, :cond_0

    return p2

    :cond_0
    cmpg-float p2, p0, p1

    if-gez p2, :cond_1

    return p1

    :cond_1
    return p0
.end method

.method public static clamp(III)I
    .locals 0

    if-le p0, p2, :cond_0

    return p2

    :cond_0
    if-ge p0, p1, :cond_1

    return p1

    :cond_1
    return p0
.end method

.method public static closeSilently(Ljava/io/Closeable;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 186
    :cond_0
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 188
    sget-object v0, Lcom/arcsoft/camera/utils/CameraUtils;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static computeInitSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    .locals 8

    .line 143
    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-double v0, v0

    .line 144
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-double v2, p0

    if-gez p1, :cond_0

    const/16 p0, 0x80

    goto :goto_0

    :cond_0
    int-to-double v4, p1

    div-double v6, v0, v4

    .line 145
    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    div-double v4, v2, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    double-to-int p0, v4

    :goto_0
    if-gez p2, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    mul-double/2addr v0, v2

    int-to-double v2, p2

    div-double/2addr v0, v2

    .line 146
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    :goto_1
    if-ge p0, v0, :cond_2

    return v0

    .line 150
    :cond_2
    invoke-static {p1, p2, p0, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->helpSampleSize(IIII)I

    move-result p0

    return p0
.end method

.method public static computeSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    .locals 0

    .line 129
    invoke-static {p0, p1, p2}, Lcom/arcsoft/camera/utils/CameraUtils;->computeInitSampleSize(Landroid/graphics/BitmapFactory$Options;II)I

    move-result p0

    const/16 p1, 0x8

    if-gt p0, p1, :cond_0

    const/4 p1, 0x1

    :goto_0
    if-ge p1, p0, :cond_1

    shl-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 p0, p0, 0x7

    .line 137
    div-int/2addr p0, p1

    mul-int/2addr p1, p0

    :cond_1
    return p1
.end method

.method public static createBitmap([BI)Landroid/graphics/Bitmap;
    .locals 5

    const/4 v0, 0x0

    .line 163
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 164
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 165
    array-length v2, p0

    const/4 v3, 0x0

    invoke-static {p0, v3, v2, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 166
    iget-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->mCancel:Z

    const/4 v4, -0x1

    if-nez v2, :cond_0

    iget v2, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-ne v2, v4, :cond_1

    :cond_0
    iget v2, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-eq v2, v4, :cond_2

    .line 167
    :cond_1
    iput-boolean v3, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 168
    iput-boolean v3, v1, Landroid/graphics/BitmapFactory$Options;->inDither:Z

    .line 169
    invoke-static {v1, v4, p1}, Lcom/arcsoft/camera/utils/CameraUtils;->computeSampleSize(Landroid/graphics/BitmapFactory$Options;II)I

    move-result p1

    iput p1, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 170
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object p1, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 171
    array-length p1, p0

    invoke-static {p0, v3, p1, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :cond_2
    return-object v0

    :catch_0
    move-exception p0

    .line 176
    invoke-virtual {p0}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 177
    sget-object p1, Lcom/arcsoft/camera/utils/CameraUtils;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "createBitmap oom exception "

    invoke-static {p1, v1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public static createJpegName(J)Ljava/lang/String;
    .locals 2

    .line 713
    sget-object v0, Lcom/arcsoft/camera/utils/CameraUtils;->sImgFileNamer:Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;

    monitor-enter v0

    .line 714
    :try_start_0
    sget-object v1, Lcom/arcsoft/camera/utils/CameraUtils;->sImgFileNamer:Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;

    invoke-virtual {v1, p0, p1}, Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;->generateName(J)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 715
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static distance(FFFF)F
    .locals 0

    sub-float/2addr p0, p2

    sub-float/2addr p1, p3

    mul-float/2addr p1, p1

    mul-float/2addr p0, p0

    add-float/2addr p1, p0

    float-to-double p0, p1

    .line 588
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method public static downSample([BI)Landroid/graphics/Bitmap;
    .locals 2

    .line 656
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 657
    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 658
    array-length p1, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, p1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static dpToPixel(I)I
    .locals 1

    int-to-float p0, p0

    .line 204
    sget v0, Lcom/arcsoft/camera/utils/CameraUtils;->sDensity:F

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static dumpRect(Landroid/graphics/RectF;Ljava/lang/String;)V
    .locals 3

    .line 641
    sget-object v0, Lcom/arcsoft/camera/utils/CameraUtils;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "=("

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Landroid/graphics/RectF;->left:F

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v2, p0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v2, p0, Landroid/graphics/RectF;->right:F

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public static fadeIn(Landroid/view/View;FFJ)V
    .locals 1

    .line 702
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 706
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 707
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v0, p1, p2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 708
    invoke-virtual {v0, p3, p4}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 709
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static getDefaultDisplaySize(Landroid/content/Context;)Lcom/arcsoft/camera/utils/Size;
    .locals 1

    const-string/jumbo v0, "window"

    .line 301
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 302
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 303
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 304
    new-instance p0, Lcom/arcsoft/camera/utils/Size;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/utils/Size;-><init>(Landroid/graphics/Point;)V

    return-object p0
.end method

.method public static getDisplayRotation(Landroid/content/Context;)I
    .locals 1

    const-string/jumbo v0, "window"

    .line 269
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 270
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/16 p0, 0x10e

    return p0

    :cond_1
    const/16 p0, 0xb4

    return p0

    :cond_2
    const/16 p0, 0x5a

    return p0
.end method

.method private static getFPSRangeIndex(Ljava/util/List;I)I
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[I>;I)I"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    move v2, v0

    move v3, v2

    .line 778
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_1

    .line 779
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 780
    aget v5, v4, v0

    const/4 v6, 0x1

    .line 781
    aget v4, v4, v6

    if-ne v5, p1, :cond_0

    if-ge v3, v4, :cond_0

    move v1, v2

    move v3, v4

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static getFullScreenSize(Landroid/content/Context;)Lcom/arcsoft/camera/utils/Size;
    .locals 4

    const-string/jumbo v0, "window"

    .line 995
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 996
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 997
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xd

    if-lt v0, v1, :cond_1

    .line 998
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 999
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x11

    if-lt v1, v2, :cond_0

    .line 1000
    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 1001
    iget p0, v0, Landroid/graphics/Point;->x:I

    .line 1002
    iget v0, v0, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 1004
    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 1005
    iget p0, v0, Landroid/graphics/Point;->x:I

    .line 1006
    iget v0, v0, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 1009
    :cond_1
    invoke-virtual {p0}, Landroid/view/Display;->getWidth()I

    move-result v0

    .line 1010
    invoke-virtual {p0}, Landroid/view/Display;->getHeight()I

    move-result p0

    move v3, v0

    move v0, p0

    move p0, v3

    .line 1013
    :goto_0
    new-instance v1, Lcom/arcsoft/camera/utils/Size;

    invoke-direct {v1, p0, v0}, Lcom/arcsoft/camera/utils/Size;-><init>(II)V

    return-object v1
.end method

.method private static getGaussianMask([D)V
    .locals 12

    .line 878
    array-length v0, p0

    .line 879
    div-int/lit8 v1, v0, 0x2

    int-to-double v2, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v6, v4

    :goto_0
    if-gt v6, v1, :cond_1

    sub-int v7, v6, v1

    neg-int v8, v7

    mul-int/2addr v8, v7

    mul-int v7, v1, v1

    .line 883
    div-int/2addr v8, v7

    int-to-double v7, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    mul-double/2addr v9, v2

    mul-double/2addr v9, v2

    div-double/2addr v7, v9

    add-int/lit8 v9, v0, -0x1

    sub-int/2addr v9, v6

    .line 885
    aput-wide v7, p0, v6

    .line 886
    aput-wide v7, p0, v9

    float-to-double v7, v5

    .line 887
    aget-wide v10, p0, v6

    add-double/2addr v7, v10

    double-to-float v5, v7

    if-eq v6, v9, :cond_0

    float-to-double v7, v5

    .line 889
    aget-wide v9, p0, v9

    add-double/2addr v7, v9

    double-to-float v5, v7

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 893
    :cond_1
    :goto_1
    array-length v0, p0

    if-ge v4, v0, :cond_2

    .line 894
    aget-wide v0, p0, v4

    float-to-double v2, v5

    div-double/2addr v0, v2

    aput-wide v0, p0, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public static getJpegThumbnailSize(Ljava/util/List;D)Lcom/arcsoft/camera2/portability/Size;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;D)",
            "Lcom/arcsoft/camera2/portability/Size;"
        }
    .end annotation

    if-eqz p0, :cond_6

    .line 316
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    :cond_0
    const/4 v0, 0x0

    const/4 v1, -0x1

    move v2, v1

    .line 322
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_4

    .line 323
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/arcsoft/camera2/portability/Size;

    .line 324
    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v4

    int-to-double v4, v4

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v6

    int-to-double v6, v6

    div-double/2addr v4, v6

    sub-double/2addr v4, p1

    .line 325
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v6, 0x3f847ae147ae147bL    # 0.01

    cmpl-double v4, v4, v6

    if-lez v4, :cond_1

    goto :goto_2

    :cond_1
    if-ne v1, v2, :cond_2

    goto :goto_1

    .line 332
    :cond_2
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/arcsoft/camera2/portability/Size;

    .line 333
    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v5

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v3

    mul-int/2addr v5, v3

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v3

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v4

    mul-int/2addr v3, v4

    if-le v5, v3, :cond_3

    :goto_1
    move v2, v0

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    if-ne v1, v2, :cond_5

    .line 340
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera2/portability/Size;

    return-object p0

    .line 342
    :cond_5
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera2/portability/Size;

    return-object p0

    :cond_6
    :goto_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getMaxPreviewFPSRange(Ljava/util/List;)[I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[I>;)[I"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 805
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 806
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    return-object p0

    :cond_0
    const/4 p0, 0x0

    new-array p0, p0, [I

    return-object p0
.end method

.method public static getMaxPreviewSizeIndex(Landroid/content/Context;Ljava/util/List;D)I
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/utils/Size;",
            ">;D)I"
        }
    .end annotation

    const/4 p0, -0x1

    if-nez p1, :cond_0

    return p0

    :cond_0
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move v4, p0

    move v3, v2

    .line 418
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_3

    .line 419
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/arcsoft/camera/utils/Size;

    .line 420
    invoke-virtual {v5}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v6

    int-to-double v6, v6

    invoke-virtual {v5}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v8

    int-to-double v8, v8

    div-double/2addr v6, v8

    sub-double/2addr v6, p2

    .line 421
    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    const-wide v8, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v6, v6, v8

    if-gtz v6, :cond_2

    invoke-virtual {v5}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v6

    rem-int/lit8 v6, v6, 0x4

    if-eqz v6, :cond_1

    goto :goto_1

    .line 425
    :cond_1
    invoke-virtual {v5}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v5

    sub-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    int-to-double v5, v5

    cmpl-double v7, v5, v0

    if-lez v7, :cond_2

    move v4, v3

    move-wide v0, v5

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-ne p0, v4, :cond_5

    const-wide p2, 0x7fefffffffffffffL    # Double.MAX_VALUE

    move p0, v2

    .line 434
    :goto_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p0, v0, :cond_5

    .line 435
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/utils/Size;

    .line 436
    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-double v5, v1

    cmpg-double v1, v5, p2

    if-gez v1, :cond_4

    .line 438
    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result p2

    sub-int/2addr p2, v2

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    int-to-double p2, p2

    move v4, p0

    :cond_4
    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    :cond_5
    return v4
.end method

.method public static getMaximumPreviewSize(Landroid/content/Context;Ljava/util/List;D)Lcom/arcsoft/camera2/portability/Size;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;D)",
            "Lcom/arcsoft/camera2/portability/Size;"
        }
    .end annotation

    .line 400
    invoke-static {p1}, Lcom/arcsoft/camera/utils/Size;->convert(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0, p2, p3}, Lcom/arcsoft/camera/utils/CameraUtils;->getMaxPreviewSizeIndex(Landroid/content/Context;Ljava/util/List;D)I

    move-result p0

    const/4 p2, -0x1

    if-eq p0, p2, :cond_0

    .line 402
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera2/portability/Size;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getMinPreviewSizeIndex(Landroid/content/Context;Ljava/util/List;D)I
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/utils/Size;",
            ">;D)I"
        }
    .end annotation

    move-object/from16 v0, p1

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-wide v2, 0x7fefffffffffffffL    # Double.MAX_VALUE

    const/4 v4, 0x0

    move v6, v1

    move-wide v7, v2

    move v5, v4

    .line 456
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v9

    if-ge v5, v9, :cond_4

    .line 457
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/arcsoft/camera/utils/Size;

    .line 458
    invoke-virtual {v9}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v10

    int-to-double v10, v10

    invoke-virtual {v9}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v12

    int-to-double v12, v12

    div-double/2addr v10, v12

    sub-double v10, v10, p2

    .line 459
    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    const-wide v12, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v10, v10, v12

    if-gtz v10, :cond_3

    invoke-virtual {v9}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v10

    rem-int/lit8 v10, v10, 0x4

    if-eqz v10, :cond_1

    goto :goto_2

    .line 463
    :cond_1
    invoke-virtual {v9}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v10

    sub-int/2addr v10, v4

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    int-to-double v10, v10

    cmpg-double v12, v10, v7

    if-gez v12, :cond_2

    goto :goto_1

    :cond_2
    sub-double v12, v10, v7

    .line 467
    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    const-wide v14, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v12, v12, v14

    if-gez v12, :cond_3

    invoke-virtual {v9}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v9

    if-gez v9, :cond_3

    :goto_1
    move v6, v5

    move-wide v7, v10

    :cond_3
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    if-ne v1, v6, :cond_6

    move v1, v4

    .line 475
    :goto_3
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_6

    .line 476
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/arcsoft/camera/utils/Size;

    .line 477
    invoke-virtual {v5}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v7

    sub-int/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    int-to-double v7, v7

    cmpg-double v7, v7, v2

    if-gez v7, :cond_5

    .line 479
    invoke-virtual {v5}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v2

    sub-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-double v2, v2

    move v6, v1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_6
    return v6
.end method

.method public static getMinimumPreviewSize(Landroid/content/Context;Ljava/util/List;D)Lcom/arcsoft/camera2/portability/Size;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;D)",
            "Lcom/arcsoft/camera2/portability/Size;"
        }
    .end annotation

    .line 390
    invoke-static {p1}, Lcom/arcsoft/camera/utils/Size;->convert(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0, p2, p3}, Lcom/arcsoft/camera/utils/CameraUtils;->getMinPreviewSizeIndex(Landroid/content/Context;Ljava/util/List;D)I

    move-result p0

    const/4 p2, -0x1

    if-eq p0, p2, :cond_0

    .line 392
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera2/portability/Size;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getOptimalPreviewSize(Landroid/content/Context;Ljava/util/List;D)Lcom/arcsoft/camera2/portability/Size;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;D)",
            "Lcom/arcsoft/camera2/portability/Size;"
        }
    .end annotation

    .line 501
    invoke-static {p1}, Lcom/arcsoft/camera/utils/Size;->convert(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0, p2, p3}, Lcom/arcsoft/camera/utils/CameraUtils;->getOptimalPreviewSizeIndex(Landroid/content/Context;Ljava/util/List;D)I

    move-result p0

    const/4 p2, -0x1

    if-eq p0, p2, :cond_0

    .line 503
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera2/portability/Size;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getOptimalPreviewSizeIndex(Landroid/content/Context;Ljava/util/List;D)I
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/utils/Size;",
            ">;D)I"
        }
    .end annotation

    move-object/from16 v0, p1

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 355
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/arcsoft/camera/utils/CameraUtils;->getDefaultDisplaySize(Landroid/content/Context;)Lcom/arcsoft/camera/utils/Size;

    move-result-object v2

    .line 356
    invoke-virtual {v2}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    const-wide v4, 0x7fefffffffffffffL    # Double.MAX_VALUE

    move v7, v1

    move v6, v3

    move-wide v8, v4

    .line 358
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v10

    if-ge v6, v10, :cond_4

    .line 359
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/arcsoft/camera/utils/Size;

    .line 360
    invoke-virtual {v10}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v11

    int-to-double v11, v11

    invoke-virtual {v10}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v13

    int-to-double v13, v13

    div-double/2addr v11, v13

    sub-double v11, v11, p2

    .line 361
    invoke-static {v11, v12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    const-wide v13, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v11, v11, v13

    if-gtz v11, :cond_3

    invoke-virtual {v10}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v11

    rem-int/lit8 v11, v11, 0x4

    if-eqz v11, :cond_1

    goto :goto_2

    .line 365
    :cond_1
    invoke-virtual {v10}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v11

    sub-int/2addr v11, v2

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    int-to-double v11, v11

    cmpg-double v13, v11, v8

    if-gez v13, :cond_2

    goto :goto_1

    :cond_2
    sub-double v13, v11, v8

    .line 369
    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    const-wide v15, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v13, v13, v15

    if-gez v13, :cond_3

    invoke-virtual {v10}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v10

    if-ge v10, v2, :cond_3

    :goto_1
    move v7, v6

    move-wide v8, v11

    :cond_3
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_4
    if-ne v1, v7, :cond_6

    .line 377
    :goto_3
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_6

    .line 378
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/utils/Size;

    .line 379
    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v6

    sub-int/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    int-to-double v8, v6

    cmpg-double v6, v8, v4

    if-gez v6, :cond_5

    .line 381
    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-double v4, v1

    move v7, v3

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_6
    return v7
.end method

.method public static getOptimalVideoSnapshotPictureSize(Ljava/util/List;DI)Lcom/arcsoft/camera2/portability/Size;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;DI)",
            "Lcom/arcsoft/camera2/portability/Size;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const v1, 0x7fffffff

    .line 519
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/arcsoft/camera2/portability/Size;

    .line 520
    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v4

    int-to-double v4, v4

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v6

    int-to-double v6, v6

    div-double/2addr v4, v6

    sub-double/2addr v4, p1

    .line 521
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v6, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v4, v4, v6

    if-lez v4, :cond_2

    goto :goto_0

    .line 524
    :cond_2
    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v4

    sub-int/2addr v4, p3

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    int-to-double v4, v4

    .line 525
    invoke-static {v0, v1, v4, v5}, Lcom/arcsoft/camera/utils/CameraUtils;->checkParamsForSnapshot(Lcom/arcsoft/camera2/portability/Size;ID)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 527
    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v0

    sub-int/2addr v0, p3

    move v1, v0

    move-object v0, v3

    goto :goto_0

    :cond_3
    if-nez v0, :cond_5

    .line 531
    sget-object p1, Lcom/arcsoft/camera/utils/CameraUtils;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "No picture size match the aspect ratio"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 532
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/arcsoft/camera2/portability/Size;

    .line 533
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p2

    sub-int/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    int-to-double v2, p2

    .line 534
    invoke-static {v0, v1, v2, v3}, Lcom/arcsoft/camera/utils/CameraUtils;->checkParamsForSnapshot(Lcom/arcsoft/camera2/portability/Size;ID)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 536
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p2

    sub-int/2addr p2, p3

    move-object v0, p1

    move v1, p2

    goto :goto_1

    :cond_5
    return-object v0
.end method

.method public static getPhotoPreviewFPSRange(Lcom/arcsoft/camera2/portability/CameraCapabilities;)[I
    .locals 0

    .line 848
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getSupportedPreviewFpsRange()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera/utils/CameraUtils;->getPhotoPreviewFPSRange(Ljava/util/List;)[I

    move-result-object p0

    return-object p0
.end method

.method public static getPhotoPreviewFPSRange(Ljava/util/List;)[I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[I>;)[I"
        }
    .end annotation

    .line 753
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    const v0, 0x61a80

    .line 755
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 756
    aget v4, v3, v1

    const/4 v5, 0x1

    .line 757
    aget v3, v3, v5

    const/16 v5, 0x7530

    if-lt v3, v5, :cond_0

    if-gt v4, v5, :cond_0

    if-ge v4, v0, :cond_0

    move v0, v4

    goto :goto_0

    .line 763
    :cond_1
    invoke-static {p0, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->getFPSRangeIndex(Ljava/util/List;I)I

    move-result v0

    if-ltz v0, :cond_2

    .line 765
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    return-object p0

    .line 767
    :cond_2
    sget-object p0, Lcom/arcsoft/camera/utils/CameraUtils;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "Can\'t find an appropiate frame rate range!"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    new-array p0, v1, [I

    return-object p0

    .line 771
    :cond_3
    sget-object p0, Lcom/arcsoft/camera/utils/CameraUtils;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "No suppoted frame rates returned!"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    new-array p0, v1, [I

    return-object p0
.end method

.method public static getRelativeLocation(Landroid/view/View;Landroid/view/View;)[I
    .locals 4

    .line 594
    sget-object v0, Lcom/arcsoft/camera/utils/CameraUtils;->sLocValue:[I

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 595
    sget-object p0, Lcom/arcsoft/camera/utils/CameraUtils;->sLocValue:[I

    const/4 v0, 0x0

    aget v1, p0, v0

    const/4 v2, 0x1

    .line 596
    aget v3, p0, v2

    .line 597
    invoke-virtual {p1, p0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 598
    sget-object p0, Lcom/arcsoft/camera/utils/CameraUtils;->sLocValue:[I

    aget p1, p0, v0

    sub-int/2addr p1, v1

    aput p1, p0, v0

    .line 599
    aget p1, p0, v2

    sub-int/2addr p1, v3

    aput p1, p0, v2

    return-object p0
.end method

.method public static getSystemNavigationBarHeight(Landroid/content/Context;)I
    .locals 4

    .line 940
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "config_showNavigationBar"

    const-string v1, "bool"

    const-string v2, "android"

    .line 941
    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 944
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    const-string v0, "navigation_bar_height"

    const-string v3, "dimen"

    .line 948
    invoke-virtual {p0, v0, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_1

    .line 950
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    :cond_1
    return v1
.end method

.method public static getSystemNavigationBarWidth(Landroid/content/Context;)I
    .locals 4

    .line 959
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "config_showNavigationBar"

    const-string v1, "bool"

    const-string v2, "android"

    .line 960
    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 963
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    const-string v0, "navigation_bar_width"

    const-string v3, "dimen"

    .line 967
    invoke-virtual {p0, v0, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_1

    .line 969
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    :cond_1
    return v1
.end method

.method private static helpSampleSize(IIII)I
    .locals 0

    if-gez p1, :cond_0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-ltz p0, :cond_1

    return p2

    :cond_1
    return p3
.end method

.method public static initialize(Landroid/content/Context;)V
    .locals 2

    const-string/jumbo v0, "window"

    .line 930
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 931
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 932
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 933
    iget v0, v1, Landroid/util/DisplayMetrics;->density:F

    sput v0, Lcom/arcsoft/camera/utils/CameraUtils;->sDensity:F

    const v0, 0x7f1000d0

    .line 934
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 935
    new-instance v0, Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/utils/CameraUtils;->sImgFileNamer:Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;

    return-void
.end method

.method public static isDefaultToPortrait(Landroid/content/Context;)Z
    .locals 2

    const-string/jumbo v0, "window"

    .line 252
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 253
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 254
    invoke-virtual {p0, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 255
    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0

    if-eqz p0, :cond_1

    const/4 v1, 0x2

    if-ne p0, v1, :cond_0

    goto :goto_0

    .line 262
    :cond_0
    iget p0, v0, Landroid/graphics/Point;->y:I

    .line 263
    iget v0, v0, Landroid/graphics/Point;->x:I

    goto :goto_1

    .line 259
    :cond_1
    :goto_0
    iget p0, v0, Landroid/graphics/Point;->x:I

    .line 260
    iget v0, v0, Landroid/graphics/Point;->y:I

    :goto_1
    if-ge p0, v0, :cond_2

    const/4 p0, 0x1

    goto :goto_2

    :cond_2
    const/4 p0, 0x0

    :goto_2
    return p0
.end method

.method public static isEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    if-eq p0, p1, :cond_1

    if-eqz p0, :cond_0

    .line 222
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isIntent(Landroid/content/Intent;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 903
    :cond_0
    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const-string v1, "android.media.action.VIDEO_CAPTURE"

    .line 907
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "android.media.action.IMAGE_CAPTURE"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "android.media.action.IMAGE_CAPTURE_SECURE"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method public static isIntentVideo(Landroid/content/Intent;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 914
    :cond_0
    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const-string v0, "android.media.action.VIDEO_CAPTURE"

    .line 918
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isMimeTypeImage(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "image/"

    .line 922
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isMimeTypeVideo(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "video/"

    .line 926
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isMmsCapable(Landroid/content/Context;)Z
    .locals 4

    const-string v0, "phone"

    .line 550
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    :try_start_0
    new-array v1, v0, [Ljava/lang/Class;

    .line 555
    const-class v2, Landroid/telephony/TelephonyManager;

    const-string v3, "isVoiceCapable"

    invoke-virtual {v2, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    .line 557
    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 558
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 560
    sget-object v0, Lcom/arcsoft/camera/utils/CameraUtils;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static isRatio4x3(II)Z
    .locals 2

    .line 1046
    div-int/lit8 p0, p0, 0x3

    div-int/lit8 p1, p1, 0x4

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    int-to-double p0, p0

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    cmpg-double p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isUriValid(Landroid/net/Uri;Landroid/content/ContentResolver;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    :try_start_0
    const-string v1, "r"

    .line 612
    invoke-virtual {p1, p0, v1}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    if-nez p1, :cond_0

    .line 614
    sget-object p1, Lcom/arcsoft/camera/utils/CameraUtils;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Fail to open URI. URI="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v0

    .line 617
    :cond_0
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    .line 619
    sget-object p1, Lcom/arcsoft/camera/utils/CameraUtils;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {p0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_1
    return v0
.end method

.method public static lerp(FFF)F
    .locals 0

    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p1, p0

    return p1
.end method

.method public static nextPowerOf2(I)I
    .locals 1

    add-int/lit8 p0, p0, -0x1

    ushr-int/lit8 v0, p0, 0x10

    or-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0x8

    or-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0x4

    or-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0x2

    or-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0x1

    or-int/2addr p0, v0

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static normalizedSensorCoordsForNormalizedDisplayCoords(FFI)Landroid/graphics/PointF;
    .locals 2

    if-eqz p2, :cond_3

    const/16 v0, 0x5a

    const/high16 v1, 0x3f800000    # 1.0f

    if-eq p2, v0, :cond_2

    const/16 v0, 0xb4

    if-eq p2, v0, :cond_1

    const/16 v0, 0x10e

    if-eq p2, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 245
    :cond_0
    new-instance p2, Landroid/graphics/PointF;

    sub-float/2addr v1, p1

    invoke-direct {p2, v1, p0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p2

    .line 243
    :cond_1
    new-instance p2, Landroid/graphics/PointF;

    sub-float p0, v1, p0

    sub-float/2addr v1, p1

    invoke-direct {p2, p0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p2

    .line 241
    :cond_2
    new-instance p2, Landroid/graphics/PointF;

    sub-float/2addr v1, p0

    invoke-direct {p2, p1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p2

    .line 239
    :cond_3
    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2, p0, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p2
.end method

.method public static prepareMatrix(Landroid/graphics/Matrix;ZIII)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    const/high16 p1, -0x40800000    # -1.0f

    goto :goto_0

    :cond_0
    move p1, v0

    .line 649
    :goto_0
    invoke-virtual {p0, p1, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    int-to-float p1, p2

    .line 650
    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    int-to-float p1, p3

    const/high16 p2, 0x44fa0000    # 2000.0f

    div-float p3, p1, p2

    int-to-float p4, p4

    div-float p2, p4, p2

    .line 651
    invoke-virtual {p0, p3, p2}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    div-float/2addr p4, p2

    .line 652
    invoke-virtual {p0, p1, p4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method public static prepareMatrix(Landroid/graphics/Matrix;ZILandroid/graphics/Rect;)V
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    const/high16 p1, -0x40800000    # -1.0f

    goto :goto_0

    :cond_0
    move p1, v0

    .line 690
    :goto_0
    invoke-virtual {p0, p1, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    int-to-float p1, p2

    .line 692
    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 696
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 697
    new-instance p2, Landroid/graphics/RectF;

    const/high16 v0, -0x3b860000    # -1000.0f

    const/high16 v1, 0x447a0000    # 1000.0f

    invoke-direct {p2, v0, v0, v1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {p3}, Lcom/arcsoft/camera/utils/CameraUtils;->rectToRectF(Landroid/graphics/Rect;)Landroid/graphics/RectF;

    move-result-object p3

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, p2, p3, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 698
    invoke-virtual {p0, p1, p0}, Landroid/graphics/Matrix;->setConcat(Landroid/graphics/Matrix;Landroid/graphics/Matrix;)Z

    return-void
.end method

.method public static prepareMatrixCamera2(Landroid/graphics/Matrix;ZIIIII)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p2, :cond_4

    const/16 v1, 0xb4

    if-ne p2, v1, :cond_0

    goto :goto_1

    :cond_0
    int-to-float v1, p2

    .line 671
    invoke-virtual {p0, v1}, Landroid/graphics/Matrix;->postRotate(F)Z

    const/16 v1, 0x5a

    if-eqz p1, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    const/high16 v0, -0x40800000    # -1.0f

    .line 673
    invoke-virtual {p0, p1, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    if-ne p2, v1, :cond_3

    int-to-float p1, p6

    int-to-float p2, p5

    .line 675
    invoke-virtual {p0, p1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    :cond_1
    if-ne p2, v1, :cond_2

    int-to-float p1, p6

    .line 679
    invoke-virtual {p0, p1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    :cond_2
    int-to-float p1, p5

    .line 681
    invoke-virtual {p0, v0, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :cond_3
    :goto_0
    int-to-float p1, p3

    int-to-float p2, p6

    div-float/2addr p1, p2

    int-to-float p2, p4

    int-to-float p3, p5

    div-float/2addr p2, p3

    .line 684
    invoke-virtual {p0, p1, p2}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto :goto_3

    :cond_4
    :goto_1
    if-nez p1, :cond_5

    int-to-float p1, p3

    int-to-float p5, p5

    div-float/2addr p1, p5

    int-to-float p5, p4

    int-to-float p6, p6

    div-float/2addr p5, p6

    .line 664
    invoke-virtual {p0, p1, p5}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto :goto_2

    :cond_5
    neg-int p1, p3

    int-to-float p1, p1

    int-to-float p5, p5

    div-float/2addr p1, p5

    int-to-float p5, p4

    int-to-float p6, p6

    div-float/2addr p5, p6

    .line 666
    invoke-virtual {p0, p1, p5}, Landroid/graphics/Matrix;->postScale(FF)Z

    int-to-float p1, p3

    .line 667
    invoke-virtual {p0, p1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :goto_2
    int-to-float p1, p2

    .line 669
    div-int/lit8 p3, p3, 0x2

    int-to-float p2, p3

    div-int/lit8 p4, p4, 0x2

    int-to-float p3, p4

    invoke-virtual {p0, p1, p2, p3}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    :goto_3
    return-void
.end method

.method public static ptInView(FFLandroid/view/View;)Z
    .locals 4

    .line 605
    sget-object v0, Lcom/arcsoft/camera/utils/CameraUtils;->sLocValue:[I

    invoke-virtual {p2, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 606
    sget-object v0, Lcom/arcsoft/camera/utils/CameraUtils;->sLocValue:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    int-to-float v2, v2

    cmpl-float v2, p0, v2

    const/4 v3, 0x1

    if-ltz v2, :cond_0

    aget v0, v0, v1

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v2

    add-int/2addr v0, v2

    int-to-float v0, v0

    cmpg-float p0, p0, v0

    if-gez p0, :cond_0

    sget-object p0, Lcom/arcsoft/camera/utils/CameraUtils;->sLocValue:[I

    aget v0, p0, v3

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    aget p0, p0, v3

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    add-int/2addr p0, p2

    int-to-float p0, p0

    cmpg-float p0, p1, p0

    if-gez p0, :cond_0

    move v1, v3

    :cond_0
    return v1
.end method

.method public static ratioString2RatioDouble(Ljava/lang/String;)D
    .locals 2

    const-string v0, "4:3"

    .line 309
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-wide v0, 0x3ff5555555555555L    # 1.3333333333333333

    goto :goto_0

    :cond_0
    const-wide v0, 0x3ffc71c71c71c71cL    # 1.7777777777777777

    :goto_0
    return-wide v0
.end method

.method public static rectFToRect(Landroid/graphics/RectF;)Landroid/graphics/Rect;
    .locals 1

    .line 628
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 629
    invoke-static {p0, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->rectFToRect(Landroid/graphics/RectF;Landroid/graphics/Rect;)V

    return-object v0
.end method

.method public static rectFToRect(Landroid/graphics/RectF;Landroid/graphics/Rect;)V
    .locals 1

    .line 634
    iget v0, p0, Landroid/graphics/RectF;->left:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 635
    iget v0, p0, Landroid/graphics/RectF;->right:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 636
    iget v0, p0, Landroid/graphics/RectF;->bottom:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    .line 637
    iget p0, p0, Landroid/graphics/RectF;->top:F

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    iput p0, p1, Landroid/graphics/Rect;->top:I

    return-void
.end method

.method public static rectToRectF(Landroid/graphics/Rect;)Landroid/graphics/RectF;
    .locals 4

    .line 645
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, p0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget v3, p0, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    int-to-float p0, p0

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public static rotate(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    .line 200
    invoke-static {p0, p1, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->rotateAndMirror(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static rotateAndMirror(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
    .locals 7

    if-nez p1, :cond_0

    if-eqz p2, :cond_7

    :cond_0
    if-eqz p0, :cond_7

    .line 99
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    if-eqz p2, :cond_5

    const/high16 p2, -0x40800000    # -1.0f

    const/high16 v0, 0x3f800000    # 1.0f

    .line 101
    invoke-virtual {v5, p2, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    add-int/lit16 p1, p1, 0x168

    .line 102
    rem-int/lit16 p1, p1, 0x168

    const/16 p2, 0x5a

    const/4 v0, 0x0

    if-eq p1, p2, :cond_4

    const/16 p2, 0x10e

    if-ne p1, p2, :cond_1

    goto :goto_1

    :cond_1
    if-eqz p1, :cond_3

    const/16 p2, 0xb4

    if-ne p1, p2, :cond_2

    goto :goto_0

    .line 108
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid degrees="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 106
    :cond_3
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v5, p2, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_2

    .line 104
    :cond_4
    :goto_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v5, p2, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :cond_5
    :goto_2
    if-eqz p1, :cond_6

    int-to-float p1, p1

    .line 112
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float p2, p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v0

    invoke-virtual {v5, p1, p2, v1}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    :cond_6
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 116
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eq p0, p1, :cond_7

    .line 118
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    move-object p0, p1

    goto :goto_3

    :catch_0
    move-exception p1

    .line 122
    invoke-virtual {p1}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    :cond_7
    :goto_3
    return-object p0
.end method

.method public static roundOrientation(II)I
    .locals 3

    const/4 v0, 0x1

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    sub-int v1, p0, p1

    .line 290
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    rsub-int v2, v1, 0x168

    .line 291
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v2, 0x32

    if-lt v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    add-int/lit8 p0, p0, 0x2d

    .line 295
    div-int/lit8 p0, p0, 0x5a

    mul-int/lit8 p0, p0, 0x5a

    rem-int/lit16 p0, p0, 0x168

    return p0

    :cond_2
    return p1
.end method

.method public static setGPSParam(Lcom/arcsoft/camera2/portability/CameraSettings;Landroid/location/Location;)V
    .locals 18

    move-object/from16 v0, p0

    .line 726
    invoke-virtual/range {p0 .. p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->clearGpsData()V

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    if-eqz p1, :cond_1

    .line 733
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    .line 734
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v6

    sub-double/2addr v4, v2

    .line 735
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v8, 0x3e112e0be826d695L    # 1.0E-9

    cmpl-double v4, v4, v8

    if-gtz v4, :cond_0

    sub-double/2addr v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    cmpl-double v4, v4, v8

    if-lez v4, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    const-wide/16 v4, 0x3e8

    if-nez v1, :cond_2

    .line 739
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    div-long v13, v1, v4

    .line 740
    new-instance v1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const/4 v15, 0x0

    move-object v6, v1

    invoke-direct/range {v6 .. v15}, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;-><init>(DDDJLjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setGpsData(Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;)V

    goto :goto_1

    .line 742
    :cond_2
    sget-object v1, Lcom/arcsoft/camera/utils/CameraUtils;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v6, "Set gps location"

    invoke-static {v1, v6}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 743
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getTime()J

    move-result-wide v6

    div-long/2addr v6, v4

    const-wide/16 v4, 0x0

    cmp-long v1, v6, v4

    if-eqz v1, :cond_3

    goto :goto_0

    .line 744
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    :goto_0
    move-wide v15, v6

    .line 745
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v9

    .line 746
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v11

    .line 747
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->hasAltitude()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v2

    :cond_4
    move-wide v13, v2

    .line 748
    new-instance v1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v17

    move-object v8, v1

    invoke-direct/range {v8 .. v17}, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;-><init>(DDDJLjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setGpsData(Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;)V

    :goto_1
    return-void
.end method

.method public static setNavigationBarToLowProfileMode(Landroid/app/Activity;I)V
    .locals 2

    .line 985
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/high16 v0, 0x8000000

    .line 986
    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 987
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x201

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/high16 v0, -0x80000000

    .line 988
    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    .line 989
    invoke-virtual {p0, p1}, Landroid/view/Window;->setNavigationBarColor(I)V

    return-void
.end method

.method public static setNavigationBarToNormal(Landroid/app/Activity;)V
    .locals 2

    .line 977
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/high16 v0, 0x8000000

    .line 978
    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 979
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x200

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/high16 v0, -0x80000000

    .line 980
    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    const/4 v0, 0x0

    .line 981
    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    return-void
.end method

.method public static showCompareView(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    const-string v0, "arcsoft.android.compareview.CompareViewDemo"

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 1018
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 1019
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 1022
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :try_start_0
    const-string v2, "/"

    .line 1026
    invoke-virtual {p2, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 1027
    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 1028
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    const-string v5, "arcsoft.android.compareview"

    .line 1029
    invoke-virtual {v4, v5, v0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1031
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    const-string/jumbo v6, "workdir"

    .line 1032
    invoke-virtual {v5, v6, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "srcfilePath"

    .line 1033
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "resfilePath"

    .line 1034
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1035
    invoke-virtual {v4, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 1037
    invoke-virtual {p0, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "CompareView is not installed!"

    .line 1039
    invoke-static {p0, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1040
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1041
    invoke-virtual {p1}, Landroid/content/ActivityNotFoundException;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method public static showErrorAndFinish(Landroid/app/Activity;I)V
    .locals 5

    .line 208
    new-instance v0, Lcom/arcsoft/camera/utils/CameraUtils$1;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/utils/CameraUtils$1;-><init>(Landroid/app/Activity;)V

    .line 214
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 215
    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const v3, 0x1010355

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 216
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_0

    .line 217
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    invoke-virtual {v2, p0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const v2, 0x7f10008a

    invoke-virtual {p0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    iget p1, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const p1, 0x7f1000a0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method public static throwIfCameraDisabled(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcsoft/camera/CameraDisabledException;
        }
    .end annotation

    const-string v0, "device_policy"

    .line 791
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/admin/DevicePolicyManager;

    const/4 v0, 0x0

    .line 792
    invoke-virtual {p0, v0}, Landroid/app/admin/DevicePolicyManager;->getCameraDisabled(Landroid/content/ComponentName;)Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    .line 793
    :cond_0
    new-instance p0, Lcom/arcsoft/camera/CameraDisabledException;

    invoke-direct {p0}, Lcom/arcsoft/camera/CameraDisabledException;-><init>()V

    throw p0
.end method
