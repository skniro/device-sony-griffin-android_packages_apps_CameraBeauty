.class public Lcom/arcsoft/camera/module/IntentCaptureModule;
.super Lcom/arcsoft/camera/module/PhotoModule;
.source "IntentCaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;,
        Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;
    }
.end annotation


# static fields
.field private static final EXTRA_QUICK_CAPTURE:Ljava/lang/String; = "android.intent.extra.quickCapture"

.field public static final INTENT_CAPTURE_MODULE_STRING_ID:Ljava/lang/String; = "Intent_Capture_Module"

.field private static final REQUEST_CROP:I = 0x3e8

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mImgCaptureCropValue:Ljava/lang/String;

.field private mImgCaptureSaveUri:Landroid/net/Uri;

.field private mJpegImageData:[B

.field protected final mJpegPictureCallback:Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;

.field private mNeedDelayToShutterDone:Z

.field private mQuickCapture:Z

.field private mReviewIntent:Z

.field private mShutterSoundPlayed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 38
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Intent_Capture_Module"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/app/AppController;)V
    .locals 1

    .line 78
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;-><init>(Lcom/arcsoft/camera/app/AppController;)V

    const/4 p1, 0x0

    .line 39
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mQuickCapture:Z

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureCropValue:Ljava/lang/String;

    .line 42
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mReviewIntent:Z

    .line 43
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mNeedDelayToShutterDone:Z

    .line 44
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mShutterSoundPlayed:Z

    .line 50
    new-instance p1, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;-><init>(Lcom/arcsoft/camera/module/IntentCaptureModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mJpegPictureCallback:Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;

    return-void
.end method

.method static synthetic access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 34
    sget-object v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/module/IntentCaptureModule;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mNeedDelayToShutterDone:Z

    return p0
.end method

.method static synthetic access$102(Lcom/arcsoft/camera/module/IntentCaptureModule;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mNeedDelayToShutterDone:Z

    return p1
.end method

.method static synthetic access$202(Lcom/arcsoft/camera/module/IntentCaptureModule;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mShutterSoundPlayed:Z

    return p1
.end method

.method private handleQuickCamera([BI)V
    .locals 2

    .line 217
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mQuickCapture:Z

    if-nez v0, :cond_2

    .line 218
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    iget-boolean v1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mMirror:Z

    invoke-virtual {v0, p1, p2, v1}, Lcom/arcsoft/camera/PhotoUI;->showImage4Review([BIZ)V

    .line 219
    iget-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    const-string p2, "default_scope"

    const-string v0, "pref_shutter_sound_key"

    invoke-virtual {p1, p2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    .line 220
    iget-boolean p2, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mShutterSoundPlayed:Z

    if-nez p2, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 224
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mNeedDelayToShutterDone:Z

    goto :goto_1

    .line 221
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/IntentCaptureModule;->onReviewStart()V

    const/4 p1, 0x0

    .line 222
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mShutterSoundPlayed:Z

    goto :goto_1

    .line 227
    :cond_2
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/IntentCaptureModule;->onIntentCaptureDone()V

    :goto_1
    return-void
.end method

.method private initControlByIntent()V
    .locals 4

    .line 88
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->transitionToIntentLayout()V

    .line 89
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 91
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const-string v3, "output"

    if-lt v1, v2, :cond_0

    .line 92
    const-class v1, Landroid/net/Uri;

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    iput-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureSaveUri:Landroid/net/Uri;

    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    iput-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureSaveUri:Landroid/net/Uri;

    :cond_1
    :goto_0
    return-void
.end method

.method private onIntentCaptureReview(Z)V
    .locals 3

    .line 308
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz v0, :cond_1

    .line 309
    sget-object v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onIntentCaptureReview"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 310
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->transitionToIntentLayout()V

    .line 311
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/BottomBar;->setVisibility(I)V

    .line 312
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz v0, :cond_0

    .line 313
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/PhotoUI;->updateIntentReview(ZLandroid/graphics/Bitmap;)V

    .line 314
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->hidePostCaptureAlert()V

    .line 316
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mPaused:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    .line 317
    iget-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->showTopBar()V

    .line 318
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/IntentCaptureModule;->setupPreview()V

    :cond_1
    return-void
.end method

.method private saveIntentCaptureUri([B)Z
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 326
    :try_start_0
    iget-object v2, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v3, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureSaveUri:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v1

    .line 327
    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    .line 328
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 329
    sget-object p1, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "saved result to URI: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureSaveUri:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    invoke-static {v1}, Lcom/arcsoft/camera/utils/CameraUtils;->closeSilently(Ljava/io/Closeable;)V

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    invoke-static {v1}, Lcom/arcsoft/camera/utils/CameraUtils;->closeSilently(Ljava/io/Closeable;)V

    return v0

    :catch_1
    move-exception p1

    .line 331
    :try_start_1
    sget-object v2, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "exception saving result to URI: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureSaveUri:Landroid/net/Uri;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 337
    invoke-static {v1}, Lcom/arcsoft/camera/utils/CameraUtils;->closeSilently(Ljava/io/Closeable;)V

    return v0

    :goto_0
    invoke-static {v1}, Lcom/arcsoft/camera/utils/CameraUtils;->closeSilently(Ljava/io/Closeable;)V

    .line 338
    throw p0
.end method

.method private startCropActivity(Landroid/net/Uri;)V
    .locals 4

    .line 343
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 344
    iget-object v1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureCropValue:Ljava/lang/String;

    const-string v2, "circle"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "circleCrop"

    const-string v2, "true"

    .line 345
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureSaveUri:Landroid/net/Uri;

    if-nez v1, :cond_1

    const/4 v1, 0x1

    const-string v2, "return-data"

    .line 348
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_0

    .line 350
    :cond_1
    sget-object v1, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setting output of cropped file to: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureSaveUri:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 351
    iget-object v1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureSaveUri:Landroid/net/Uri;

    const-string v2, "output"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 355
    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.arcsoft.camera.action.CROP"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 356
    invoke-virtual {v1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 357
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 358
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    const/16 p1, 0x3e8

    invoke-virtual {p0, v1, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method


# virtual methods
.method public capture()Z
    .locals 7

    .line 168
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->capture()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 169
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mNamedImages:Lcom/arcsoft/camera/utils/NamedImages;

    iget-wide v1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCaptureStartTime:J

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/utils/NamedImages;->nameNewImage(J)V

    .line 170
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_shutter_sound_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 171
    new-instance v0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;-><init>(Lcom/arcsoft/camera/module/IntentCaptureModule;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v3, v0

    .line 172
    iget-object v1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v2, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mMyHandler:Landroid/os/Handler;

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mJpegPictureCallback:Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;

    invoke-virtual/range {v1 .. v6}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->takePicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getToolBarSpec()Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;
    .locals 0

    .line 162
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->getToolBarSpec()Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;

    move-result-object p0

    return-object p0
.end method

.method public init()V
    .locals 3

    .line 128
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->init()V

    .line 129
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.quickCapture"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mQuickCapture:Z

    return-void
.end method

.method public isImageCaptureIntent()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    .line 83
    invoke-super {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    .line 84
    invoke-direct {p0}, Lcom/arcsoft/camera/module/IntentCaptureModule;->initControlByIntent()V

    return-void
.end method

.method public onCloseCamera()V
    .locals 1

    .line 101
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onCloseCamera()V

    .line 102
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz v0, :cond_0

    .line 103
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI;->releaseIndicators()V

    :cond_0
    return-void
.end method

.method public onIntentCaptureCancelled()V
    .locals 3

    .line 303
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 304
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public onIntentCaptureDone()V
    .locals 6

    const-string v0, "crop-temp"

    .line 246
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mPaused:Z

    if-eqz v1, :cond_0

    return-void

    .line 249
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mJpegImageData:[B

    .line 251
    iget-object v2, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureCropValue:Ljava/lang/String;

    if-nez v2, :cond_2

    .line 252
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mImgCaptureSaveUri:Landroid/net/Uri;

    const/4 v2, -0x1

    if-nez v0, :cond_1

    .line 253
    invoke-static {v1}, Lcom/arcsoft/camera/Exif;->getExif([B)Lcom/arcsoft/camera/exif/ExifInterface;

    move-result-object v0

    .line 254
    invoke-static {v0}, Lcom/arcsoft/camera/Exif;->getOrientation(Lcom/arcsoft/camera/exif/ExifInterface;)I

    move-result v0

    const v3, 0xc800

    .line 255
    invoke-static {v1, v3}, Lcom/arcsoft/camera/utils/CameraUtils;->createBitmap([BI)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 256
    invoke-static {v1, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->rotate(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 257
    sget-object v1, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v3, "inlined bitmap into capture intent result"

    invoke-static {v1, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 260
    new-instance v1, Landroid/content/Intent;

    const-string v3, "inline-data"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "data"

    .line 261
    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 262
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v2, v1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 263
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 264
    :cond_1
    invoke-direct {p0, v1}, Lcom/arcsoft/camera/module/IntentCaptureModule;->saveIntentCaptureUri([B)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 265
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v2}, Landroid/app/Activity;->setResult(I)V

    .line 266
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 272
    :try_start_0
    iget-object v4, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4, v0}, Landroid/app/Activity;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 273
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 274
    iget-object v5, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v5, v0, v3}, Landroid/app/Activity;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v2

    .line 275
    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 276
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 277
    invoke-static {v4}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 278
    sget-object v1, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v4, "onCaptureDone: wrote temp file for crop to: crop-temp"

    invoke-static {v1, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 293
    invoke-static {v2}, Lcom/arcsoft/camera/utils/CameraUtils;->closeSilently(Ljava/io/Closeable;)V

    .line 296
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/module/IntentCaptureModule;->startCropActivity(Landroid/net/Uri;)V

    const-string p0, "starting CROP intent for capture"

    .line 297
    invoke-static {v1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 286
    :try_start_1
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 287
    sget-object v1, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v4, "onCaptureDone error writing temp crop file to: crop-temp"

    invoke-static {v1, v4, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 289
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v3}, Landroid/app/Activity;->setResult(I)V

    .line 290
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 293
    invoke-static {v2}, Lcom/arcsoft/camera/utils/CameraUtils;->closeSilently(Ljava/io/Closeable;)V

    return-void

    :catch_1
    move-exception v0

    .line 280
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 281
    iget-object v1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1, v3}, Landroid/app/Activity;->setResult(I)V

    .line 282
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 283
    sget-object p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "error writing temp cropping file to: crop-temp"

    invoke-static {p0, v1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 293
    invoke-static {v2}, Lcom/arcsoft/camera/utils/CameraUtils;->closeSilently(Ljava/io/Closeable;)V

    return-void

    :goto_1
    invoke-static {v2}, Lcom/arcsoft/camera/utils/CameraUtils;->closeSilently(Ljava/io/Closeable;)V

    .line 294
    throw p0
.end method

.method protected onPreviewStarted()V
    .locals 1

    .line 149
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewStarted()V

    .line 150
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->enableGlSurfaceView(Z)V

    return-void
.end method

.method public onReviewStart()V
    .locals 2

    const/4 v0, 0x1

    .line 232
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mReviewIntent:Z

    .line 233
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mMyHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/module/IntentCaptureModule$1;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/module/IntentCaptureModule$1;-><init>(Lcom/arcsoft/camera/module/IntentCaptureModule;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onShutterButtonClick()V
    .locals 1

    .line 142
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onShutterButtonClick()V

    const/4 v0, 0x0

    .line 143
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mShutterSoundPlayed:Z

    .line 144
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mNeedDelayToShutterDone:Z

    return-void
.end method

.method public onShutterRelease()V
    .locals 1

    .line 156
    sget-object p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "onShutterRelease   <---"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const-string v0, "onShutterRelease   --->"

    .line 157
    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public pause()V
    .locals 2

    .line 115
    sget-object v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "pause"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 116
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->pause()V

    const/4 v0, 0x0

    .line 117
    iput-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mJpegImageData:[B

    const/4 v0, 0x0

    .line 118
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mNeedDelayToShutterDone:Z

    .line 119
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mShutterSoundPlayed:Z

    .line 120
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mReviewIntent:Z

    if-eqz v1, :cond_0

    .line 121
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mReviewIntent:Z

    .line 122
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/module/IntentCaptureModule;->onIntentCaptureReview(Z)V

    :cond_0
    return-void
.end method

.method public resume()V
    .locals 2

    .line 109
    sget-object v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "resume"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 110
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->resume()V

    return-void
.end method

.method protected saveIntentPhoto([BLcom/arcsoft/camera/utils/NamedImages$NamedEntity;Lcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    .line 199
    sget-object p2, Lcom/arcsoft/camera/module/IntentCaptureModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p4, "saveIntentPhoto <---"

    invoke-static {p2, p4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-nez p1, :cond_0

    return-void

    .line 203
    :cond_0
    invoke-static {p3}, Lcom/arcsoft/camera/Exif;->getOrientation(Lcom/arcsoft/camera/exif/ExifInterface;)I

    move-result p3

    const/4 p4, 0x0

    .line 204
    iput-boolean p4, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mVolumeButtonClickedFlag:Z

    .line 206
    iput-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mJpegImageData:[B

    .line 207
    invoke-direct {p0, p1, p3}, Lcom/arcsoft/camera/module/IntentCaptureModule;->handleQuickCamera([BI)V

    .line 209
    iget-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    if-eqz p1, :cond_1

    .line 210
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/app/AppController;->updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    :cond_1
    const-string p0, "saveIntentPhoto --->"

    .line 212
    invoke-static {p2, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public unInit()V
    .locals 0

    .line 135
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->unInit()V

    return-void
.end method
