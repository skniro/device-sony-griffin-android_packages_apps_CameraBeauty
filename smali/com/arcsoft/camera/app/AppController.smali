.class public interface abstract Lcom/arcsoft/camera/app/AppController;
.super Ljava/lang/Object;
.source "AppController.java"


# virtual methods
.method public abstract addCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V
.end method

.method public abstract backupZoomValue(F)V
.end method

.method public abstract enableKeepScreenOn(Z)V
.end method

.method public abstract freezeScreenUntilPreviewReady()V
.end method

.method public abstract getActivity()Landroid/app/Activity;
.end method

.method public abstract getAndroidContext()Landroid/content/Context;
.end method

.method public abstract getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;
.end method

.method public abstract getCameraFullscreenRect()Landroid/graphics/RectF;
.end method

.method public abstract getCameraIntent()Landroid/content/Intent;
.end method

.method public abstract getCameraModuleLayoutRoot()Landroid/widget/FrameLayout;
.end method

.method public abstract getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;
.end method

.method public abstract getCameraScope()Ljava/lang/String;
.end method

.method public abstract getCameraServices()Lcom/arcsoft/camera/app/CameraServices;
.end method

.method public abstract getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;
.end method

.method public abstract getCurrentCameraId()I
.end method

.method public abstract getCurrentModuleController()Lcom/arcsoft/camera/module/ModuleController;
.end method

.method public abstract getCurrentModuleIndex()I
.end method

.method public abstract getLastModeIndex()I
.end method

.method public abstract getLocationManager()Lcom/arcsoft/camera/app/LocationManager;
.end method

.method public abstract getModuleManager()Lcom/arcsoft/camera/app/ModuleManager;
.end method

.method public abstract getModulesOfFrontCamera()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getModulesOfMainCamera()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;
.end method

.method public abstract getStorageSpaceInBytes()J
.end method

.method public abstract getZoomValue()F
.end method

.method public abstract isAutoRotateScreenEnabled()Z
.end method

.method public abstract isCameraShutterEnabled()Z
.end method

.method public abstract isCaptureIntent()Z
.end method

.method public abstract isDeviceLowBattery()Z
.end method

.method public abstract isFrontCamera()Z
.end method

.method public abstract isPaused()Z
.end method

.method public abstract isSecureCamera()Z
.end method

.method public abstract isShowFps()Z
.end method

.method public abstract isShowTimeConsuming()Z
.end method

.method public abstract launchActivityByIntent(Landroid/content/Intent;)V
.end method

.method public abstract launchActivityByIntent(Landroid/content/Intent;I)V
.end method

.method public abstract lockOrientation()V
.end method

.method public abstract notifyNewMedia(ZLandroid/net/Uri;)V
.end method

.method public abstract onBackPressed()Z
.end method

.method public abstract onCameraPreviewReadyToStart()V
.end method

.method public abstract onCameraPreviewStarted()V
.end method

.method public abstract onGallerySelected()V
.end method

.method public abstract onModeSelected(I)V
.end method

.method public abstract removeCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V
.end method

.method public abstract setCameraPreviewStatusListener(Lcom/arcsoft/camera/ui/PreviewStatusListener;)V
.end method

.method public abstract setCameraShutterEnabled(Z)V
.end method

.method public abstract setupOneShotPreviewListener()V
.end method

.method public abstract showErrorAndFinish(I)V
.end method

.method public abstract switchCamera()V
.end method

.method public abstract unlockOrientation()V
.end method

.method public abstract updateCameraPreviewAspectRatio(F)V
.end method

.method public abstract updateCameraPreviewTransform(Landroid/graphics/Matrix;)V
.end method

.method public abstract updateCameraPreviewTransformFullscreen(Landroid/graphics/Matrix;F)V
.end method

.method public abstract updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V
.end method
