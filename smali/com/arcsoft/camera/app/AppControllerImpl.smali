.class public Lcom/arcsoft/camera/app/AppControllerImpl;
.super Ljava/lang/Object;
.source "AppControllerImpl.java"

# interfaces
.implements Lcom/arcsoft/camera/app/AppController;
.implements Lcom/arcsoft/camera/app/ModuleManager;
.implements Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;
.implements Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;


# static fields
.field public static mSleepTime:I


# instance fields
.field private final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private bShowFps:Z

.field private bShowTimeConsuming:Z

.field private dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

.field private mActivity:Lcom/arcsoft/camera/CameraActivity;

.field private mAppContext:Landroid/content/Context;

.field private mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

.field private mCameraAgentFactory:Lcom/arcsoft/camera2/portability/CameraAgentFactory;

.field private mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

.field private mCameraController:Lcom/arcsoft/camera/app/CameraController;

.field private final mCameraDefaultExceptionCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

.field private mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private mCameraId:I

.field private mCurrentModeIndex:I

.field private mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

.field private mDefaultModuleId:I

.field private mFrontCameraModes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mIsClickResetButton:Z

.field private mIsLittleMode:Z

.field private mLastLayoutOrientation:I

.field private mLastModeIndex:I

.field private mLastRawOrientation:I

.field private mLocationManager:Lcom/arcsoft/camera/app/LocationManager;

.field private mMainCameraModes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mMainHandler:Landroid/os/Handler;

.field private mOrientationManager:Lcom/arcsoft/camera/app/OrientationManagerImpl;

.field private mPendingSwitchCameraId:I

.field private final mRegisteredModuleAgents:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;",
            ">;"
        }
    .end annotation
.end field

.field private mResetToPreviewOnResume:Z

.field private mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

.field private mZoomValue:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/CameraActivity;Landroid/os/Handler;)V
    .locals 2

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "AppControllerImpl"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mResetToPreviewOnResume:Z

    .line 63
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    const/4 v0, -0x1

    .line 64
    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mDefaultModuleId:I

    const/4 v1, 0x0

    .line 71
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    .line 73
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainCameraModes:Ljava/util/List;

    .line 74
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mFrontCameraModes:Ljava/util/List;

    .line 75
    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    .line 76
    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mPendingSwitchCameraId:I

    const/4 v0, 0x0

    .line 81
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mIsClickResetButton:Z

    const/high16 v1, 0x3f800000    # 1.0f

    .line 88
    iput v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mZoomValue:F

    .line 90
    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgentFactory;

    invoke-direct {v1}, Lcom/arcsoft/camera2/portability/CameraAgentFactory;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraAgentFactory:Lcom/arcsoft/camera2/portability/CameraAgentFactory;

    .line 91
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mIsLittleMode:Z

    .line 92
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->bShowFps:Z

    .line 93
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->bShowTimeConsuming:Z

    .line 97
    new-instance v0, Lcom/arcsoft/camera/app/AppControllerImpl$1;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/app/AppControllerImpl$1;-><init>(Lcom/arcsoft/camera/app/AppControllerImpl;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraDefaultExceptionCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

    .line 106
    iput-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    .line 107
    iput-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainHandler:Landroid/os/Handler;

    .line 108
    invoke-virtual {p1}, Lcom/arcsoft/camera/CameraActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object p0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/CameraActivity;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/app/AppControllerImpl;)Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mIsClickResetButton:Z

    return p0
.end method

.method static synthetic access$202(Lcom/arcsoft/camera/app/AppControllerImpl;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mIsClickResetButton:Z

    return p1
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/app/CameraAppUI;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    return-object p0
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/module/CameraModule;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    return-object p0
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/settings/SettingsManager;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    return-object p0
.end method

.method static synthetic access$600(Lcom/arcsoft/camera/app/AppControllerImpl;)Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mIsLittleMode:Z

    return p0
.end method

.method static synthetic access$602(Lcom/arcsoft/camera/app/AppControllerImpl;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mIsLittleMode:Z

    return p1
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/app/AppControllerImpl;Z)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->initShotModeArrayList(Z)V

    return-void
.end method

.method static synthetic access$802(Lcom/arcsoft/camera/app/AppControllerImpl;F)F
    .locals 0

    .line 54
    iput p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mZoomValue:F

    return p1
.end method

.method static synthetic access$900(Lcom/arcsoft/camera/app/AppControllerImpl;)I
    .locals 0

    .line 54
    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    return p0
.end method

.method static synthetic access$902(Lcom/arcsoft/camera/app/AppControllerImpl;I)I
    .locals 0

    .line 54
    iput p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    return p1
.end method

.method private closeCamera(Z)V
    .locals 1

    .line 706
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-virtual {v0}, Lcom/arcsoft/camera/module/CameraModule;->onCloseCamera()V

    .line 707
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraController;->closeCamera(Z)V

    return-void
.end method

.method private closeModule(Lcom/arcsoft/camera/module/CameraModule;)V
    .locals 0

    .line 523
    invoke-virtual {p1}, Lcom/arcsoft/camera/module/CameraModule;->pause()V

    .line 524
    invoke-virtual {p1}, Lcom/arcsoft/camera/module/CameraModule;->unInit()V

    .line 525
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->clearModuleUI()V

    return-void
.end method

.method private getIntentData()V
    .locals 6

    .line 1262
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 1263
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    if-eqz v1, :cond_4

    const-string v2, "com.sonyericsson.android.camera.extra.GRID_LINES"

    const/4 v3, 0x0

    .line 1265
    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    const-string v4, "default_scope"

    const-string v5, "pref_camera_grid_lines"

    .line 1264
    invoke-virtual {v1, v4, v5, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1267
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v2, "com.sonyericsson.android.camera.extra.SOUND"

    .line 1268
    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    const-string v5, "pref_shutter_sound_key"

    .line 1267
    invoke-virtual {v1, v4, v5, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1270
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v2, "com.sonyericsson.android.camera.extra.SAVE_LOCATION"

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    .line 1271
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getLocationManager()Lcom/arcsoft/camera/app/LocationManager;

    move-result-object v5

    .line 1270
    invoke-static {v1, v2, v5}, Lcom/arcsoft/camera/settings/Keys;->setLocation(Lcom/arcsoft/camera/settings/SettingsManager;ZLcom/arcsoft/camera/app/LocationManager;)V

    const-string v1, "com.sonyericsson.android.camera.extra.AUTO_PHOTO_PREVIEW"

    .line 1273
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1274
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1275
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const v5, 0x7f10002c

    invoke-virtual {v2, v5}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    .line 1276
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    xor-int/lit8 v1, v1, 0x1

    const-string v5, "pref_camera_auto_photo_preview"

    invoke-virtual {v2, v4, v5, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_0
    const-string v1, "com.sonyericsson.android.camera.extra.DATA_STORAGE"

    .line 1279
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1280
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1281
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v5, "pref_camera_data_storage"

    invoke-virtual {v2, v4, v5, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1282
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {v1, v2}, Lcom/arcsoft/camera/Storage;->setDataStoragePath(Ljava/lang/String;Landroid/content/Context;)V

    :cond_1
    const-string v1, "com.sonyericsson.android.camera.extra.FRONT_ANGLE"

    .line 1285
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1287
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1288
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const v5, 0x7f1000ae

    invoke-virtual {v2, v5}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    .line 1289
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v5, "pref_camera_front_angle_default"

    invoke-virtual {v2, v4, v5, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_0
    const-string v2, "com.sonyericsson.android.camera.extra.WIDE_ZOOM_TARGET_RATIO"

    const/high16 v4, 0x3f800000    # 1.0f

    .line 1292
    invoke-virtual {v0, v2, v4}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result v2

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    move v4, v2

    .line 1294
    :goto_1
    iput v4, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mZoomValue:F

    const-string v1, "SHOW_FPS"

    .line 1295
    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->bShowFps:Z

    .line 1296
    invoke-direct {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->setSelfTimerMode()V

    .line 1297
    invoke-direct {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->setUseVolumeKeyAs()V

    const-string v1, "SHOW_TIME_CONSUMING"

    .line 1299
    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->bShowTimeConsuming:Z

    .line 1300
    invoke-static {v1}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->setDebugMode(Z)V

    const-string p0, "SLEEP_TIME"

    .line 1301
    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    sput p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSleepTime:I

    :cond_4
    return-void
.end method

.method private handleFlash(II)V
    .locals 1

    .line 996
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->helpFlash(I)Z

    move-result p1

    .line 997
    invoke-direct {p0, p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->helpFlash(I)Z

    move-result p2

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    return-void

    :cond_0
    const-string v0, "pref_camera_flashmode_key"

    if-eqz p2, :cond_1

    .line 1005
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    .line 1006
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->copyAutoToOthers([Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    .line 1010
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    .line 1011
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->copyOthersToAuto([Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private handleISO(II)V
    .locals 1

    .line 927
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->helpISO(I)Z

    move-result p1

    .line 928
    invoke-direct {p0, p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->helpISO(I)Z

    move-result p2

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const-string v0, "pref_camera_iso_key"

    if-eqz p1, :cond_1

    .line 932
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    .line 933
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->copyAutoToOthers([Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 936
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    .line 937
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->copyOthersToAuto([Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private handleResolution(II)V
    .locals 0

    .line 969
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->helpResolution(I)Z

    move-result p1

    .line 971
    invoke-direct {p0, p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->helpResolution(I)Z

    move-result p2

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 979
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->restorePictureResolution()V

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 983
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->backupPictureResolution()V

    :cond_2
    :goto_0
    return-void
.end method

.method private handleSpecialPreference(II)V
    .locals 0

    .line 915
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->handleResolution(II)V

    .line 916
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->handleFlash(II)V

    .line 917
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->handleTimer(II)V

    .line 918
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->handleISO(II)V

    return-void
.end method

.method private handleTimer(II)V
    .locals 1

    .line 948
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->helpTimer(I)Z

    move-result p1

    .line 949
    invoke-direct {p0, p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->helpTimer(I)Z

    move-result p2

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const-string v0, "pref_camera_countdown_duration_key"

    if-eqz p1, :cond_1

    .line 953
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    .line 954
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->copyAutoToOthers([Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 957
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    .line 958
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->copyOthersToAuto([Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private helpFlash(I)Z
    .locals 2

    .line 988
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a001a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 989
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0018

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 990
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0015

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 991
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a000c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 992
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0010

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    if-ne p1, p0, :cond_0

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

.method private helpISO(I)Z
    .locals 2

    .line 921
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0011

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 922
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0016

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 923
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a000d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 924
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0014

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    if-ne p1, p0, :cond_0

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

.method private helpResolution(I)Z
    .locals 2

    .line 962
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0016

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 963
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0013

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 964
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a000d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 965
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a001d

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    if-ne p1, p0, :cond_0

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

.method private helpTimer(I)Z
    .locals 2

    .line 941
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0016

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 942
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a000d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 943
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a001d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 944
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0013

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, v0, :cond_1

    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 945
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0019

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    if-ne p1, p0, :cond_0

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

.method private initShotModeArrayList(Z)V
    .locals 2

    if-nez p1, :cond_2

    .line 561
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainCameraModes:Ljava/util/List;

    if-eqz p1, :cond_0

    return-void

    .line 564
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mFrontCameraModes:Ljava/util/List;

    if-eqz p1, :cond_1

    return-void

    .line 567
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainCameraModes:Ljava/util/List;

    .line 568
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mFrontCameraModes:Ljava/util/List;

    goto :goto_0

    .line 570
    :cond_2
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainCameraModes:Ljava/util/List;

    if-eqz p1, :cond_3

    .line 571
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 573
    :cond_3
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mFrontCameraModes:Ljava/util/List;

    if-eqz p1, :cond_4

    .line 574
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 578
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainCameraModes:Ljava/util/List;

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a000a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 580
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mFrontCameraModes:Ljava/util/List;

    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private needCloseCamera(ZZZZ)Z
    .locals 0

    const/4 p0, 0x1

    if-nez p1, :cond_2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    if-nez p3, :cond_2

    if-eqz p4, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :cond_2
    :goto_0
    return p0
.end method

.method private onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 1

    .line 534
    iput-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 536
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    .line 538
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    if-eqz v0, :cond_0

    .line 539
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/module/CameraModule;->onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    goto :goto_0

    .line 541
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "mCurrentModule null, not invoking onCameraAvailable"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private onModeSelectedFromSwitchCamera()V
    .locals 2

    .line 688
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getModeIndex()I

    move-result v0

    .line 689
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->closeModule(Lcom/arcsoft/camera/module/CameraModule;)V

    .line 691
    iget v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    .line 693
    invoke-direct {p0, v1, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->setModulePreference(II)V

    .line 695
    iget v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    iput v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLastModeIndex:I

    .line 698
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->setModuleFromModeIndex(I)V

    .line 700
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->openModule(Lcom/arcsoft/camera/module/CameraModule;)V

    .line 702
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLastRawOrientation:I

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/module/CameraModule;->onOrientationChanged(I)V

    return-void
.end method

.method private openModule(Lcom/arcsoft/camera/module/CameraModule;)V
    .locals 0

    .line 517
    invoke-virtual {p1}, Lcom/arcsoft/camera/module/CameraModule;->init()V

    .line 518
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/module/CameraModule;->hardResetSettings(Lcom/arcsoft/camera/settings/SettingsManager;)V

    .line 519
    invoke-virtual {p1}, Lcom/arcsoft/camera/module/CameraModule;->resume()V

    return-void
.end method

.method private setModuleFromModeIndex(I)V
    .locals 1

    .line 493
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->getModuleAgent(I)Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 497
    :cond_0
    invoke-interface {p1}, Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;->getModuleId()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    .line 498
    invoke-interface {p1, p0}, Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;->createModule(Lcom/arcsoft/camera/app/AppController;)Lcom/arcsoft/camera/module/ModuleController;

    move-result-object p1

    check-cast p1, Lcom/arcsoft/camera/module/CameraModule;

    iput-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    return-void
.end method

.method private setModulePreference(II)V
    .locals 1

    .line 876
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->handleSpecialPreference(II)V

    .line 877
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a000a

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_0

    .line 878
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setBeautyShotPreferences()V

    goto/16 :goto_1

    .line 879
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a000b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_1

    .line 880
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setBestShotPreferences()V

    goto/16 :goto_1

    .line 881
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a000e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_2

    .line 882
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setBurstShotPreferences()V

    goto/16 :goto_1

    .line 883
    :cond_2
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a0011

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_3

    .line 884
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setHDRPreferences()V

    goto/16 :goto_1

    .line 885
    :cond_3
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a0018

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_4

    .line 886
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setSmartShotPreferences()V

    goto/16 :goto_1

    .line 887
    :cond_4
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a0019

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_5

    .line 888
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setSmileShotPreferences()V

    goto/16 :goto_1

    .line 889
    :cond_5
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a0016

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-eq p2, p1, :cond_10

    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a000d

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_6

    goto/16 :goto_0

    .line 891
    :cond_6
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a0013

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_7

    .line 892
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setMultiAngelPreferences()V

    goto/16 :goto_1

    .line 893
    :cond_7
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a001c

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_8

    .line 894
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setVideoModulePreferences()V

    goto/16 :goto_1

    .line 895
    :cond_8
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a001d

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_9

    .line 896
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setWideSelfiePreferences()V

    goto/16 :goto_1

    .line 897
    :cond_9
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a000c

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_a

    .line 898
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setBestFacePreferences()V

    goto/16 :goto_1

    .line 899
    :cond_a
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a0014

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_b

    .line 900
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setNightPreferences()V

    goto/16 :goto_1

    .line 901
    :cond_b
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a001a

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_c

    .line 902
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setStandardPreferences()V

    goto :goto_1

    .line 903
    :cond_c
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a0012

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_d

    .line 904
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setMagicLightPreferences()V

    goto :goto_1

    .line 905
    :cond_d
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a0015

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_e

    .line 906
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setNoteShotPreferences()V

    goto :goto_1

    .line 907
    :cond_e
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a0017

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_f

    .line 908
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setPicFocusPreferences()V

    goto :goto_1

    .line 909
    :cond_f
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0a0010

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    if-ne p2, p1, :cond_11

    .line 910
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setStandardPreferences()V

    goto :goto_1

    .line 890
    :cond_10
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setVideoPMKPreferences()V

    :cond_11
    :goto_1
    return-void
.end method

.method private setSelfTimerMode()V
    .locals 4

    .line 1321
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonyericsson.android.camera.extra.SELF_TIMER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1322
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1323
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0079

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 1324
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const v3, 0x7f1001fd

    invoke-virtual {v2, v3}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1325
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0077

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    goto :goto_0

    .line 1326
    :cond_0
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const v3, 0x7f1001fe

    invoke-virtual {v2, v3}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1327
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0078

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 1330
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    const-string v2, "pref_camera_countdown_duration_key"

    invoke-virtual {v0, p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_2
    return-void
.end method

.method private setUseVolumeKeyAs()V
    .locals 4

    .line 1306
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonyericsson.android.camera.extra.USE_VOLUME_KEY_AS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1307
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1308
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const v2, 0x7f1001d3

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1309
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const v3, 0x7f1001d1

    invoke-virtual {v2, v3}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1310
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 1312
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1313
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const v1, 0x7f1001cf

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1316
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p0

    const-string v1, "default_scope"

    const-string v2, "pref_volume_key"

    invoke-virtual {p0, v1, v2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private showAppModeDialog()V
    .locals 3

    const/4 v0, 0x0

    .line 835
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mIsClickResetButton:Z

    .line 836
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f100234

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f10022d

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera/app/AppControllerImpl$7;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/app/AppControllerImpl$7;-><init>(Lcom/arcsoft/camera/app/AppControllerImpl;)V

    const v2, 0x1040009

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera/app/AppControllerImpl$6;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/app/AppControllerImpl$6;-><init>(Lcom/arcsoft/camera/app/AppControllerImpl;)V

    const v2, 0x1040013

    .line 840
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera/app/AppControllerImpl$5;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/app/AppControllerImpl$5;-><init>(Lcom/arcsoft/camera/app/AppControllerImpl;)V

    .line 858
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 869
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    const/16 v0, 0x701

    .line 870
    invoke-static {p0, v0}, Lcom/arcsoft/camera/utils/JUtils;->updateDialogNavBar(Landroid/app/Dialog;I)V

    .line 871
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    :cond_0
    return-void
.end method

.method private showResetDialog()V
    .locals 3

    const/4 v0, 0x0

    .line 791
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mIsClickResetButton:Z

    .line 792
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f100234

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f100231

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera/app/AppControllerImpl$4;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/app/AppControllerImpl$4;-><init>(Lcom/arcsoft/camera/app/AppControllerImpl;)V

    const v2, 0x1040009

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera/app/AppControllerImpl$3;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/app/AppControllerImpl$3;-><init>(Lcom/arcsoft/camera/app/AppControllerImpl;)V

    const v2, 0x1040013

    .line 796
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera/app/AppControllerImpl$2;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/app/AppControllerImpl$2;-><init>(Lcom/arcsoft/camera/app/AppControllerImpl;)V

    .line 816
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 827
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    const/16 v0, 0x701

    .line 828
    invoke-static {p0, v0}, Lcom/arcsoft/camera/utils/JUtils;->updateDialogNavBar(Landroid/app/Dialog;I)V

    .line 829
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    :cond_0
    return-void
.end method


# virtual methods
.method public addCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V
    .locals 0

    .line 1038
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->addPreviewAreaChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    return-void
.end method

.method public backupZoomValue(F)V
    .locals 0

    .line 1233
    iput p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mZoomValue:F

    return-void
.end method

.method public enableKeepScreenOn(Z)V
    .locals 0

    .line 316
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/CameraActivity;->enableKeepScreenOn(Z)V

    return-void
.end method

.method public finish(Z)V
    .locals 5

    .line 1335
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1337
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v2, "default_scope"

    const-string v3, "pref_camera_front_angle_default"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 1338
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    if-eqz v1, :cond_0

    const v1, 0x7f1000ae

    goto :goto_0

    :cond_0
    const v1, 0x7f1000ad

    :goto_0
    invoke-virtual {v2, v1}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.sonyericsson.android.camera.extra.FRONT_ANGLE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1341
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_countdown_duration_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1342
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const v3, 0x7f10002c

    invoke-virtual {v2, v3}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1343
    iget-object v3, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a0077

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    if-ne v1, v3, :cond_1

    .line 1344
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const v2, 0x7f1001fd

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 1345
    :cond_1
    iget-object v3, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a0078

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    if-ne v1, v3, :cond_2

    .line 1346
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const v2, 0x7f1001fe

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    :cond_2
    :goto_1
    const-string v1, "com.sonyericsson.android.camera.extra.SELF_TIMER"

    .line 1349
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1350
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->isSecureCamera()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1352
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/arcsoft/camera/CameraActivity;->getMediaUriManager()Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/arcsoft/camera/systemmgr/MediaUriManager;->getUris()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    const-string v2, "com.sonyericsson.android.camera.extra.CAPTURED_URIS"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 1355
    :cond_3
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    if-eqz p1, :cond_4

    const/4 p1, 0x2

    goto :goto_2

    :cond_4
    const/4 p1, -0x1

    :goto_2
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/CameraActivity;->setResult(ILandroid/content/Intent;)V

    return-void
.end method

.method public freezeScreenUntilPreviewReady()V
    .locals 0

    .line 1023
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->freezeScreenUntilPreviewReady()V

    return-void
.end method

.method public getActivity()Landroid/app/Activity;
    .locals 0

    .line 1213
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    return-object p0
.end method

.method public getAndroidContext()Landroid/content/Context;
    .locals 0

    .line 1208
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    return-object p0
.end method

.method public getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;
    .locals 0

    .line 1018
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    return-object p0
.end method

.method public getCameraFullscreenRect()Landroid/graphics/RectF;
    .locals 0

    .line 1069
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->getFullscreenRect()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getCameraIntent()Landroid/content/Intent;
    .locals 0

    .line 276
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public getCameraModuleLayoutRoot()Landroid/widget/FrameLayout;
    .locals 0

    .line 1084
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->getModuleRootView()Landroid/widget/FrameLayout;

    move-result-object p0

    return-object p0
.end method

.method public getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;
    .locals 0

    .line 659
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    return-object p0
.end method

.method public getCameraScope()Ljava/lang/String;
    .locals 4

    .line 777
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getCurrentCameraId()I

    move-result v0

    const-string v1, "_preferences_camera_back_"

    if-gez v0, :cond_0

    .line 779
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getting camera scope with no open camera, using id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-object v1

    .line 782
    :cond_0
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    invoke-virtual {v2, v0}, Lcom/arcsoft/camera/app/CameraController;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraController;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isFrontCamera()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "_preferences_camera_front_"

    return-object p0

    :cond_1
    return-object v1
.end method

.method public getCameraServices()Lcom/arcsoft/camera/app/CameraServices;
    .locals 0

    .line 651
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    if-eqz p0, :cond_0

    .line 652
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getApplication()Landroid/app/Application;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera/app/CameraServices;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;
    .locals 0

    .line 585
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    return-object p0
.end method

.method public getCurrentCameraId()I
    .locals 0

    .line 664
    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    return p0
.end method

.method public getCurrentModuleController()Lcom/arcsoft/camera/module/ModuleController;
    .locals 0

    .line 513
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    return-object p0
.end method

.method public getCurrentModuleIndex()I
    .locals 0

    .line 508
    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    return p0
.end method

.method public getDefaultModuleIndex()I
    .locals 0

    .line 420
    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mDefaultModuleId:I

    return p0
.end method

.method public getGEOValue()Z
    .locals 2

    .line 119
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    if-eqz p0, :cond_0

    const-string v0, "default_scope"

    const-string v1, "pref_camera_recordlocation_key"

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public getIsLittleModeOn()Z
    .locals 2

    .line 112
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    if-eqz p0, :cond_0

    const-string v0, "default_scope"

    const-string v1, "pref_app_mode_key"

    .line 113
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getLastModeIndex()I
    .locals 0

    .line 503
    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLastModeIndex:I

    return p0
.end method

.method public getLocationManager()Lcom/arcsoft/camera/app/LocationManager;
    .locals 0

    .line 1196
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLocationManager:Lcom/arcsoft/camera/app/LocationManager;

    return-object p0
.end method

.method public getModeAfterChange()I
    .locals 3

    .line 478
    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a000c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-eq v0, v1, :cond_2

    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 479
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a000d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-eq v0, v1, :cond_2

    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    .line 480
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0015

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 482
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a001d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 483
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0012

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0

    .line 485
    :cond_1
    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    return p0

    .line 481
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0018

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getModeIndex()I
    .locals 3

    .line 436
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a000a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 445
    iget v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    const-string v2, "default_scope"

    if-nez v1, :cond_0

    .line 446
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v1, "camera.startup_module_back"

    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    .line 448
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v1, "camera.startup_module_front"

    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :goto_0
    if-gez p0, :cond_1

    goto :goto_1

    :cond_1
    move v0, p0

    :goto_1
    return v0
.end method

.method public getModeIndexAfterReset()I
    .locals 4

    .line 459
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0018

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 460
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0012

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 461
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a001c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    .line 462
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/arcsoft/camera/CameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.media.action.VIDEO_CAMERA"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/arcsoft/camera/CameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.media.action.VIDEO_CAPTURE"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 464
    :cond_0
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/arcsoft/camera/CameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.media.action.IMAGE_CAPTURE"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 465
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a000f

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    goto :goto_1

    .line 468
    :cond_1
    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_1

    .line 463
    :cond_3
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a001b

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    :goto_1
    return v0
.end method

.method public getModuleAgent(I)Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;
    .locals 1

    .line 425
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;

    if-nez p1, :cond_0

    .line 427
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mDefaultModuleId:I

    invoke-virtual {p1, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;

    return-object p0

    :cond_0
    return-object p1
.end method

.method public getModuleManager()Lcom/arcsoft/camera/app/ModuleManager;
    .locals 0

    return-object p0
.end method

.method public getModulesOfFrontCamera()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 552
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mFrontCameraModes:Ljava/util/List;

    return-object p0
.end method

.method public getModulesOfMainCamera()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 547
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainCameraModes:Ljava/util/List;

    return-object p0
.end method

.method public getRegisteredModuleAgents()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;",
            ">;"
        }
    .end annotation

    .line 393
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 394
    :goto_0
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 395
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;
    .locals 0

    .line 772
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    return-object p0
.end method

.method public getStorageSpaceInBytes()J
    .locals 2

    .line 1228
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getStorageSpaceInBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getSupportedModeIndexList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 402
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 403
    :goto_0
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 404
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getZoomValue()F
    .locals 0

    .line 1238
    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mZoomValue:F

    return p0
.end method

.method public isAutoRotateScreenEnabled()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isCameraShutterEnabled()Z
    .locals 0

    .line 1094
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->isShutterButtonEnabled()Z

    move-result p0

    return p0
.end method

.method public isCaptureIntent()Z
    .locals 0

    .line 281
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera/utils/CameraUtils;->isIntent(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method

.method public isDeviceLowBattery()Z
    .locals 0

    .line 1243
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->isLowBattery()Z

    move-result p0

    return p0
.end method

.method public isFrontCamera()Z
    .locals 1

    .line 1248
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraId()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isFrontCamera()Z

    move-result p0

    return p0
.end method

.method public isPaused()Z
    .locals 0

    .line 1218
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->isPaused()Z

    move-result p0

    return p0
.end method

.method public isSecureCamera()Z
    .locals 0

    .line 1223
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->isSecureCamera()Z

    move-result p0

    return p0
.end method

.method public isShowFps()Z
    .locals 0

    .line 1253
    iget-boolean p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->bShowFps:Z

    return p0
.end method

.method public isShowTimeConsuming()Z
    .locals 0

    .line 1258
    iget-boolean p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->bShowTimeConsuming:Z

    return p0
.end method

.method public launchActivityByIntent(Landroid/content/Intent;)V
    .locals 1

    const/4 v0, -0x1

    .line 286
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->launchActivityByIntent(Landroid/content/Intent;I)V

    return-void
.end method

.method public launchActivityByIntent(Landroid/content/Intent;I)V
    .locals 1

    const/4 v0, 0x0

    .line 292
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mResetToPreviewOnResume:Z

    const/high16 v0, 0x80000

    .line 293
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v0, -0x1

    if-ne v0, p2, :cond_0

    .line 296
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/CameraActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 298
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/CameraActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_0
    return-void
.end method

.method public lockOrientation()V
    .locals 0

    .line 1131
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mOrientationManager:Lcom/arcsoft/camera/app/OrientationManagerImpl;

    if-eqz p0, :cond_0

    .line 1132
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/OrientationManagerImpl;->lockOrientation()V

    :cond_0
    return-void
.end method

.method public notifyNewMedia(ZLandroid/net/Uri;)V
    .locals 3

    .line 1099
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 1101
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 1105
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    if-eqz v1, :cond_2

    const/4 v2, 0x0

    .line 1106
    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/CameraActivity;->updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    .line 1108
    :cond_2
    invoke-virtual {v0, p2}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    .line 1110
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "error new media with MIME type == null, uri:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 1113
    :cond_3
    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->isMimeTypeVideo(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1114
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.hardware.action.NEW_VIDEO"

    invoke-direct {v1, v2, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    .line 1115
    :cond_4
    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->isMimeTypeImage(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1116
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/arcsoft/camera/utils/CameraUtils;->broadcastNewPicture(Landroid/content/Context;Landroid/net/Uri;)V

    .line 1122
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/CameraActivity;->addSecureAlbumItemIfNeeded(ZLandroid/net/Uri;)V

    return-void

    .line 1118
    :cond_5
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown new media with MIME type:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", uri:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 302
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onActivityResult<---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 303
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    if-eqz v0, :cond_0

    .line 304
    invoke-virtual {v0, p1, p2, p3}, Lcom/arcsoft/camera/module/CameraModule;->onActivityResult(IILandroid/content/Intent;)V

    .line 306
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "onActivityResult--->"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onBackPressed()Z
    .locals 3

    .line 334
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->onBackPressed()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 337
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-virtual {v0}, Lcom/arcsoft/camera/module/CameraModule;->onBackPressed()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 341
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/settings/SettingsManager;->removeAllListeners()V

    .line 342
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/settings/SettingsManager;->removePreferencesExitActivity()V

    .line 345
    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    const-string v1, "default_scope"

    if-nez v0, :cond_2

    .line 346
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v2, "camera.startup_module_back"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    .line 348
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v2, "camera.startup_module_front"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 351
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0016

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-eq v0, v1, :cond_3

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0013

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 352
    :cond_3
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->restorePictureResolution()V

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public onCameraDisabled(I)V
    .locals 3

    .line 739
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera disabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 740
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const p1, 0x7f100089

    invoke-static {p0, p1}, Lcom/arcsoft/camera/utils/CameraUtils;->showErrorAndFinish(Landroid/app/Activity;I)V

    return-void
.end method

.method public onCameraOpened(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 5

    .line 712
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onCameraOpened"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 713
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 714
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "received onCameraOpened but activity is paused, closing Camera"

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 715
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->closeCamera(Z)V

    return-void

    .line 724
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v1, "default_scope"

    const-string v2, "pref_flash_supported_back_camera"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->isSet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 725
    new-instance v0, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;

    iget-object v3, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;-><init>(Lcom/arcsoft/camera/app/CameraProvider;Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    .line 726
    iget-object v3, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-interface {v0}, Lcom/arcsoft/camera/hardware/HardwareSpec;->isFlashSupported()Z

    move-result v0

    invoke-virtual {v3, v1, v2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 729
    :cond_1
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    .line 733
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "invoking onChangeCamera"

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 734
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->onChangeCamera()V

    return-void
.end method

.method public onCameraPreviewReadyToStart()V
    .locals 0

    .line 1028
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->onPreviewReadyToStart()V

    return-void
.end method

.method public onCameraPreviewStarted()V
    .locals 0

    .line 1033
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->onPreviewStarted()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 1144
    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLastLayoutOrientation:I

    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    if-eq v0, v1, :cond_1

    .line 1145
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    iput p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLastLayoutOrientation:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1147
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/module/CameraModule;->onLayoutOrientationChanged(Z)V

    .line 1148
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->onLayoutOrientationChanged(Z)V

    :cond_1
    return-void
.end method

.method public onCreate()V
    .locals 8

    .line 131
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/arcsoft/camera/module/ModulesInfo;->setupModules(Landroid/content/Context;Lcom/arcsoft/camera/app/ModuleManager;)V

    .line 133
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getCameraServices()Lcom/arcsoft/camera/app/CameraServices;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraServices;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    .line 134
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getIsLittleModeOn()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mIsLittleMode:Z

    .line 135
    invoke-static {v0}, Lcom/arcsoft/camera/ArcGlobalDef;->setCameraIsLittleMode(Z)V

    .line 137
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/arcsoft/camera/settings/Keys;->setDefaults(Lcom/arcsoft/camera/settings/SettingsManager;Landroid/content/Context;)V

    .line 139
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a000a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const-string v3, "default_scope"

    const-string v4, "camera.startup_module_back"

    invoke-virtual {v0, v3, v4, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 140
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const-string v2, "camera.startup_module_front"

    invoke-virtual {v0, v3, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 143
    sget-object v0, Lcom/arcsoft/camera/ArcGlobalDef;->CAMERA_API_TO_USE:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    .line 144
    invoke-static {v0}, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->validateApiChoice(Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;)Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    move-result-object v6

    .line 145
    new-instance v7, Lcom/arcsoft/camera/app/CameraController;

    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraAgentFactory:Lcom/arcsoft/camera2/portability/CameraAgentFactory;

    invoke-virtual {v1, v2, v0}, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->getAndroidCameraAgent(Landroid/content/Context;Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;)Lcom/arcsoft/camera2/portability/CameraAgent;

    move-result-object v5

    move-object v1, v7

    move-object v3, p0

    invoke-direct/range {v1 .. v6}, Lcom/arcsoft/camera/app/CameraController;-><init>(Landroid/content/Context;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent;Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;)V

    iput-object v7, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    .line 146
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraDefaultExceptionCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {v7, v0, v1}, Lcom/arcsoft/camera/app/CameraController;->setCameraDefaultExceptionCallback(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;Landroid/os/Handler;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 148
    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mZoomValue:F

    .line 150
    new-instance v0, Lcom/arcsoft/camera/app/CameraAppUI;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const v2, 0x7f090046

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/CameraActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/ui/MainActivityLayout;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->isCaptureIntent()Z

    move-result v2

    iget-object v3, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/arcsoft/camera/app/CameraAppUI;-><init>(Lcom/arcsoft/camera/app/AppController;Lcom/arcsoft/camera/ui/MainActivityLayout;ZLandroid/os/Handler;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    .line 152
    new-instance v0, Lcom/arcsoft/camera/app/LocationManager;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/app/LocationManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLocationManager:Lcom/arcsoft/camera/app/LocationManager;

    .line 154
    new-instance v0, Lcom/arcsoft/camera/app/OrientationManagerImpl;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/app/OrientationManagerImpl;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mOrientationManager:Lcom/arcsoft/camera/app/OrientationManagerImpl;

    .line 155
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera/app/OrientationManagerImpl;->addOnOrientationChangeListener(Landroid/os/Handler;Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;)V

    .line 158
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraController;->getFirstFrontCameraId()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    const/4 v0, 0x0

    .line 160
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->initShotModeArrayList(Z)V

    .line 161
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getModeIndex()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->setModuleFromModeIndex(I)V

    .line 163
    invoke-direct {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getIntentData()V

    .line 164
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->prepareModuleUI()V

    .line 165
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-virtual {v0}, Lcom/arcsoft/camera/module/CameraModule;->init()V

    .line 166
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    if-nez v0, :cond_0

    .line 168
    new-instance v0, Lcom/arcsoft/camera/ui/DialogManager;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/ui/DialogManager;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 4

    .line 239
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 240
    invoke-virtual {v0}, Lcom/arcsoft/camera/module/CameraModule;->unInit()V

    .line 241
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    .line 243
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/settings/SettingsManager;->removeAllListeners()V

    .line 244
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraController;->removeCallbackReceiver()V

    .line 245
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLocationManager:Lcom/arcsoft/camera/app/LocationManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/LocationManager;->release()V

    .line 247
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->onDestroy()V

    .line 249
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    .line 250
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    .line 251
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mOrientationManager:Lcom/arcsoft/camera/app/OrientationManagerImpl;

    .line 254
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraAgentFactory:Lcom/arcsoft/camera2/portability/CameraAgentFactory;

    sget-object v2, Lcom/arcsoft/camera/ArcGlobalDef;->CAMERA_API_TO_USE:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->recycle(Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;)V

    .line 255
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraAgentFactory:Lcom/arcsoft/camera2/portability/CameraAgentFactory;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 257
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v3, "CameraAgentFactory exception during destroy"

    invoke-static {v2, v3, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 260
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainCameraModes:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 261
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 262
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainCameraModes:Ljava/util/List;

    .line 264
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mFrontCameraModes:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 265
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 266
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mFrontCameraModes:Ljava/util/List;

    .line 269
    :cond_2
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    .line 270
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainHandler:Landroid/os/Handler;

    .line 271
    iput-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    return-void
.end method

.method public onDeviceOpenFailure(ILjava/lang/String;)V
    .locals 3

    .line 745
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera open failure: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 747
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    if-eqz p0, :cond_0

    .line 749
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/DialogManager;->showDialog(I)V

    :cond_0
    return-void
.end method

.method public onDeviceOpenedAlready(ILjava/lang/String;)V
    .locals 3

    .line 755
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera open already: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 756
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const p1, 0x7f10008c

    invoke-static {p0, p1}, Lcom/arcsoft/camera/utils/CameraUtils;->showErrorAndFinish(Landroid/app/Activity;I)V

    return-void
.end method

.method public onGallerySelected()V
    .locals 0

    .line 311
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->onGallerySelected()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 320
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/module/CameraModule;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 327
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/module/CameraModule;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onModeSelected(I)V
    .locals 7

    .line 590
    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 598
    sput-boolean v0, Lcom/arcsoft/camera/ArcGlobalDef;->ENABLE_CAPTURE_SUPPORT_NV12:Z

    .line 599
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "onModeSelected"

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 601
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->closeModule(Lcom/arcsoft/camera/module/CameraModule;)V

    .line 603
    iget v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    .line 605
    iget-object v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a001c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    const/4 v4, 0x1

    if-ne p1, v2, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v0

    .line 606
    :goto_0
    iget v5, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    iget-object v6, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    if-ne v5, v3, :cond_2

    move v3, v4

    goto :goto_1

    :cond_2
    move v3, v0

    :goto_1
    if-eqz v2, :cond_3

    .line 608
    iget-object v5, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {v5}, Lcom/arcsoft/camera/settings/SettingsManager;->backupAutoModulePreferences()V

    :cond_3
    if-eqz v3, :cond_4

    .line 611
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {v1}, Lcom/arcsoft/camera/settings/SettingsManager;->restoreAutoModulePreferences()V

    goto :goto_2

    .line 613
    :cond_4
    invoke-direct {p0, v1, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->setModulePreference(II)V

    .line 616
    :goto_2
    iget v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    iput v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLastModeIndex:I

    .line 618
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->setModuleFromModeIndex(I)V

    .line 620
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->openModule(Lcom/arcsoft/camera/module/CameraModule;)V

    .line 622
    iget v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    const-string v5, "default_scope"

    if-nez v1, :cond_5

    .line 623
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v6, "camera.startup_module_back"

    invoke-virtual {v1, v5, v6, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_3

    .line 625
    :cond_5
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v6, "camera.startup_module_front"

    invoke-virtual {v1, v5, v6, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 628
    :goto_3
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v5, 0x7f0a000d

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-ne p1, v1, :cond_6

    move p1, v4

    goto :goto_4

    :cond_6
    move p1, v0

    .line 629
    :goto_4
    iget v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLastModeIndex:I

    iget-object v6, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v5

    if-ne v1, v5, :cond_7

    move v0, v4

    .line 631
    :cond_7
    invoke-direct {p0, v2, v3, p1, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->needCloseCamera(ZZZZ)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraController;->isUsingNewApi()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 632
    invoke-direct {p0, v4}, Lcom/arcsoft/camera/app/AppControllerImpl;->closeCamera(Z)V

    .line 633
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/app/CameraController;->requestCamera(I)V

    goto :goto_5

    .line 635
    :cond_8
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/module/CameraModule;->onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    .line 638
    :goto_5
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLastRawOrientation:I

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/module/CameraModule;->onOrientationChanged(I)V

    return-void
.end method

.method public onOrientationChanged(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_6

    .line 1155
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mOrientationManager:Lcom/arcsoft/camera/app/OrientationManagerImpl;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/OrientationManagerImpl;->isPause()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 1158
    invoke-static {p1, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->roundOrientation(II)I

    move-result v0

    .line 1160
    iget v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLastRawOrientation:I

    if-eq v1, v0, :cond_1

    .line 1161
    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLastRawOrientation:I

    .line 1164
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    if-eqz v1, :cond_2

    .line 1165
    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/module/CameraModule;->onOrientationChanged(I)V

    .line 1169
    :cond_2
    invoke-static {}, Lcom/arcsoft/camera/app/OrientationConfig;->getOrientationDirecton()I

    move-result v0

    .line 1170
    invoke-static {p1}, Lcom/arcsoft/camera/app/OrientationConfig;->parseOrientationDirecton(I)I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    move p1, v0

    goto :goto_0

    :cond_3
    const/4 v1, 0x3

    if-ne p1, v1, :cond_4

    const/4 p1, 0x1

    :cond_4
    :goto_0
    if-eq p1, v0, :cond_6

    .line 1179
    invoke-static {p1}, Lcom/arcsoft/camera/app/OrientationConfig;->setOrientationDirecton(I)V

    .line 1180
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz v0, :cond_5

    .line 1181
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->rotateUI(I)V

    .line 1182
    :cond_5
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    if-eqz p0, :cond_6

    .line 1183
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/module/CameraModule;->rotateUI(I)V

    :cond_6
    :goto_1
    return-void
.end method

.method public onPause()V
    .locals 4

    .line 207
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->onPause()V

    .line 208
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->isCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_1

    .line 209
    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    const-string v1, "default_scope"

    if-nez v0, :cond_0

    .line 210
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    const-string v3, "camera.startup_module_back"

    invoke-virtual {v0, v1, v3, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 212
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget v2, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    const-string v3, "camera.startup_module_front"

    invoke-virtual {v0, v1, v3, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_1
    :goto_0
    const/4 v0, -0x1

    .line 217
    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mPendingSwitchCameraId:I

    .line 219
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-virtual {v0}, Lcom/arcsoft/camera/module/CameraModule;->pause()V

    .line 220
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mOrientationManager:Lcom/arcsoft/camera/app/OrientationManagerImpl;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/OrientationManagerImpl;->pause()V

    const/4 v0, 0x0

    .line 222
    invoke-static {v0}, Lcom/arcsoft/camera/app/OrientationConfig;->setOrientationDirecton(I)V

    const/4 v0, 0x1

    .line 225
    :try_start_0
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->closeCamera(Z)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 227
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "Exception while closing camera"

    invoke-static {v1, v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 228
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 229
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->finish()V

    :cond_2
    :goto_1
    return-void
.end method

.method public onReconnectionFailure(Lcom/arcsoft/camera2/portability/CameraAgent;Ljava/lang/String;)V
    .locals 2

    .line 761
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Camera reconnection failure:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 762
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    const p1, 0x7f10008c

    invoke-static {p0, p1}, Lcom/arcsoft/camera/utils/CameraUtils;->showErrorAndFinish(Landroid/app/Activity;I)V

    return-void
.end method

.method public onResume()V
    .locals 3

    const/4 v0, -0x1

    .line 183
    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mPendingSwitchCameraId:I

    .line 185
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    iget v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraController;->requestCamera(I)V

    .line 187
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mAppContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLastLayoutOrientation:I

    .line 189
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mOrientationManager:Lcom/arcsoft/camera/app/OrientationManagerImpl;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/OrientationManagerImpl;->resume()V

    .line 191
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/module/CameraModule;->hardResetSettings(Lcom/arcsoft/camera/settings/SettingsManager;)V

    .line 192
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    invoke-virtual {v0}, Lcom/arcsoft/camera/module/CameraModule;->resume()V

    .line 194
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/arcsoft/camera/CameraActivity;->isSecureCamera()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/arcsoft/camera/CameraActivity;->getLatestDateModified()J

    move-result-wide v1

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/app/CameraAppUI;->refreshGalleryThumbnail(J)V

    const/4 v0, 0x1

    .line 195
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mResetToPreviewOnResume:Z

    .line 197
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->syncLocationManagerSetting()V

    .line 198
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->onResume()V

    .line 200
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz v0, :cond_1

    .line 201
    invoke-static {}, Lcom/arcsoft/camera/app/OrientationConfig;->getOrientationDirecton()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->rotateUI(I)V

    .line 202
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModule:Lcom/arcsoft/camera/module/CameraModule;

    if-eqz p0, :cond_2

    .line 203
    invoke-static {}, Lcom/arcsoft/camera/app/OrientationConfig;->getOrientationDirecton()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/CameraModule;->rotateUI(I)V

    :cond_2
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 173
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getModeIndex()I

    move-result v0

    .line 174
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->isCaptureIntent()Z

    move-result v1

    if-nez v1, :cond_0

    iget v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCurrentModeIndex:I

    if-eq v1, v0, :cond_0

    .line 175
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->onModeSelected(I)V

    .line 177
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mResetToPreviewOnResume:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 178
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mResetToPreviewOnResume:Z

    :cond_1
    return-void
.end method

.method public onStop()V
    .locals 0

    .line 235
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLocationManager:Lcom/arcsoft/camera/app/LocationManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/LocationManager;->disconnect()V

    return-void
.end method

.method public registerModule(Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;)V
    .locals 2

    const-string v0, "Registering a null ModuleAgent."

    .line 367
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 369
    invoke-interface {p1}, Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;->getModuleId()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 373
    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 376
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    invoke-virtual {p0, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void

    .line 374
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Module ID is registered already:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 371
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ModuleManager: The module ID can not be MODULE_INDEX_NONE"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public removeCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V
    .locals 0

    .line 1043
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->removePreviewAreaChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    return-void
.end method

.method public setCameraPreviewStatusListener(Lcom/arcsoft/camera/ui/PreviewStatusListener;)V
    .locals 0

    .line 1079
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->setPreviewStatusListener(Lcom/arcsoft/camera/ui/PreviewStatusListener;)V

    return-void
.end method

.method public setCameraShutterEnabled(Z)V
    .locals 0

    .line 1089
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->setShutterButtonEnabled(Z)V

    return-void
.end method

.method public setDefaultModuleIndex(I)Z
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 412
    iput p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mDefaultModuleId:I

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setGEOValue(Z)V
    .locals 2

    .line 124
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    if-eqz p0, :cond_0

    const-string v0, "default_scope"

    const-string v1, "pref_camera_recordlocation_key"

    .line 125
    invoke-virtual {p0, v0, v1, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public setupOneShotPreviewListener()V
    .locals 3

    .line 1048
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mMainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/arcsoft/camera/app/AppControllerImpl$8;

    invoke-direct {v2, p0}, Lcom/arcsoft/camera/app/AppControllerImpl$8;-><init>(Lcom/arcsoft/camera/app/AppControllerImpl;)V

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/app/CameraController;->setOneShotPreviewCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V

    return-void
.end method

.method public showErrorAndFinish(I)V
    .locals 0

    .line 767
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {p0, p1}, Lcom/arcsoft/camera/utils/CameraUtils;->showErrorAndFinish(Landroid/app/Activity;I)V

    return-void
.end method

.method public switchCamera()V
    .locals 4

    .line 669
    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mPendingSwitchCameraId:I

    const-string v1, "pref_camera_id_key"

    const-string v2, "default_scope"

    if-gez v0, :cond_0

    .line 670
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {v0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mPendingSwitchCameraId:I

    .line 672
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mPendingSwitchCameraId:I

    const/4 v3, 0x1

    add-int/2addr v0, v3

    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mPendingSwitchCameraId:I

    .line 673
    rem-int/lit8 v0, v0, 0x2

    .line 675
    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    const/4 v0, -0x1

    .line 676
    iput v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mPendingSwitchCameraId:I

    .line 678
    invoke-direct {p0, v3}, Lcom/arcsoft/camera/app/AppControllerImpl;->closeCamera(Z)V

    .line 680
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget v3, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    invoke-virtual {v0, v2, v1, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 682
    invoke-direct {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->onModeSelectedFromSwitchCamera()V

    .line 684
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraController:Lcom/arcsoft/camera/app/CameraController;

    iget p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mCameraId:I

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/app/CameraController;->requestCamera(I)V

    return-void
.end method

.method public syncLocationManagerSetting()V
    .locals 1

    .line 1203
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mLocationManager:Lcom/arcsoft/camera/app/LocationManager;

    invoke-static {v0, p0}, Lcom/arcsoft/camera/settings/Keys;->syncLocationManager(Lcom/arcsoft/camera/settings/SettingsManager;Lcom/arcsoft/camera/app/LocationManager;)V

    return-void
.end method

.method public unlockOrientation()V
    .locals 0

    .line 1138
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mOrientationManager:Lcom/arcsoft/camera/app/OrientationManagerImpl;

    if-eqz p0, :cond_0

    .line 1139
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/OrientationManagerImpl;->unlockOrientation()V

    :cond_0
    return-void
.end method

.method public unregisterModule(I)Z
    .locals 1

    .line 381
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 384
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mRegisteredModuleAgents:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->delete(I)V

    .line 385
    iget v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mDefaultModuleId:I

    if-ne p1, v0, :cond_1

    const/4 p1, -0x1

    .line 386
    iput p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mDefaultModuleId:I

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public updateCameraPreviewAspectRatio(F)V
    .locals 0

    .line 1059
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->updatePreviewAspectRatio(F)V

    return-void
.end method

.method public updateCameraPreviewTransform(Landroid/graphics/Matrix;)V
    .locals 0

    .line 1074
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->updatePreviewTransform(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public updateCameraPreviewTransformFullscreen(Landroid/graphics/Matrix;F)V
    .locals 0

    .line 1064
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mArcCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/app/CameraAppUI;->updatePreviewTransformFullscreen(Landroid/graphics/Matrix;F)V

    return-void
.end method

.method public updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V
    .locals 0

    .line 359
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl;->mActivity:Lcom/arcsoft/camera/CameraActivity;

    if-eqz p0, :cond_0

    .line 360
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/CameraActivity;->updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    :cond_0
    return-void
.end method
