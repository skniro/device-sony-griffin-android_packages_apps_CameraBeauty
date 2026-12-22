.class public Lcom/arcsoft/camera/module/AutoModule;
.super Lcom/arcsoft/camera/module/PhotoModule;
.source "AutoModule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;
    }
.end annotation


# static fields
.field public static final AUTO_MODULE_STRING_ID:Ljava/lang/String; = "AutoModule"

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field protected final mJpegPictureCallback:Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 20
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "AutoModule"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/module/AutoModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/app/AppController;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;-><init>(Lcom/arcsoft/camera/app/AppController;)V

    .line 21
    new-instance p1, Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;-><init>(Lcom/arcsoft/camera/module/AutoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/AutoModule;->mJpegPictureCallback:Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;

    return-void
.end method

.method static synthetic access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 18
    sget-object v0, Lcom/arcsoft/camera/module/AutoModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method private oneShot()V
    .locals 7

    .line 103
    iget-object v0, p0, Lcom/arcsoft/camera/module/AutoModule;->mNamedImages:Lcom/arcsoft/camera/utils/NamedImages;

    iget-wide v1, p0, Lcom/arcsoft/camera/module/AutoModule;->mCaptureStartTime:J

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/utils/NamedImages;->nameNewImage(J)V

    .line 104
    iget-object v0, p0, Lcom/arcsoft/camera/module/AutoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_shutter_sound_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 105
    new-instance v0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;-><init>(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v3, v0

    .line 106
    iget-object v1, p0, Lcom/arcsoft/camera/module/AutoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v2, p0, Lcom/arcsoft/camera/module/AutoModule;->mMyHandler:Landroid/os/Handler;

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/arcsoft/camera/module/AutoModule;->mJpegPictureCallback:Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;

    invoke-virtual/range {v1 .. v6}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->takePicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V

    .line 107
    iget-object p0, p0, Lcom/arcsoft/camera/module/AutoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/4 v0, 0x1

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    return-void
.end method


# virtual methods
.method public capture()Z
    .locals 1

    .line 95
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->capture()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    invoke-direct {p0}, Lcom/arcsoft/camera/module/AutoModule;->oneShot()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    .line 50
    invoke-super {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    .line 51
    iget-object p1, p0, Lcom/arcsoft/camera/module/AutoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz p1, :cond_0

    .line 52
    iget-object p1, p0, Lcom/arcsoft/camera/module/AutoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 53
    iget-object p0, p0, Lcom/arcsoft/camera/module/AutoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->showSecondIndicators(Z)V

    :cond_0
    return-void
.end method

.method public onCloseCamera()V
    .locals 1

    .line 60
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onCloseCamera()V

    .line 61
    iget-object v0, p0, Lcom/arcsoft/camera/module/AutoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz v0, :cond_0

    .line 62
    iget-object p0, p0, Lcom/arcsoft/camera/module/AutoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI;->releaseIndicators()V

    :cond_0
    return-void
.end method

.method protected onPreviewStarted()V
    .locals 1

    .line 88
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewStarted()V

    .line 89
    iget-object p0, p0, Lcom/arcsoft/camera/module/AutoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->enableGlSurfaceView(Z)V

    return-void
.end method

.method public pause()V
    .locals 2

    .line 74
    sget-object v0, Lcom/arcsoft/camera/module/AutoModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "pause"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 75
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->pause()V

    return-void
.end method

.method public resetConfirm()V
    .locals 2

    .line 112
    sget-object v0, Lcom/arcsoft/camera/module/AutoModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "resetConfirm"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 113
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->resetConfirm()V

    return-void
.end method

.method public resume()V
    .locals 2

    .line 68
    sget-object v0, Lcom/arcsoft/camera/module/AutoModule;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "resume"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 69
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->resume()V

    return-void
.end method

.method public unInit()V
    .locals 2

    .line 80
    invoke-super {p0}, Lcom/arcsoft/camera/module/PhotoModule;->unInit()V

    .line 81
    iget-object v0, p0, Lcom/arcsoft/camera/module/AutoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->updateForceFlashEnable(Z)V

    .line 82
    iget-object v0, p0, Lcom/arcsoft/camera/module/AutoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera/module/AutoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/settings/SettingsManager;->restoreFlash(Ljava/lang/String;)V

    return-void
.end method
