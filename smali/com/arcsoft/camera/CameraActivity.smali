.class public Lcom/arcsoft/camera/CameraActivity;
.super Landroid/app/Activity;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;,
        Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;,
        Lcom/arcsoft/camera/CameraActivity$MainHandler;,
        Lcom/arcsoft/camera/CameraActivity$CameraAppModeCallback;,
        Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;,
        Lcom/arcsoft/camera/CameraActivity$GEOCallback;
    }
.end annotation


# static fields
.field private static final AUTO_OFF_MS:J = 0x2bf20L

.field private static final DISPLAY_18X9:F = 2.0f

.field public static final LOW_BATTERY:I = 0xf

.field private static final MIN_TIME_INTERVAL:I = 0x64

.field private static final MSG_AUTO_OFF:I = 0x4

.field private static final MSG_AUTO_OFF_HINT:I = 0x3

.field private static final MSG_CLEAR_SCREEN_ON_FLAG:I = 0x2

.field private static final SCREEN_DELAY_MS:J = 0x1d4c0L

.field private static final SECURE_CAMERA_AUTO_OFF_MS:J = 0x7530L

.field private static final SECURE_CAMERA_EXTRA:Ljava/lang/String; = "secure_camera"

.field private static final SECURE_CAMERA_LATEST_DATE_MODIFIED_EXTRA:Ljava/lang/String; = "secure_camera_latest_date_modified"

.field private static final TotalPermissions:[Ljava/lang/String;

.field protected static sSecureAlbumId:I


# instance fields
.field private final REQUEST_CODE_ASK_AGAIN_PERMISSION:I

.field private final REQUEST_CODE_ASK_MULTIPLE_PERMISSIONS:I

.field private final REQUEST_CODE_ASK_SINGLE_PERMISSION:I

.field private final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private bAutoOff:Z

.field private hasPermissioned:Z

.field private mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

.field private final mBatteryBroadcastReciver:Landroid/content/BroadcastReceiver;

.field private mCameraAppModeCallback:Lcom/arcsoft/camera/CameraActivity$CameraAppModeCallback;

.field private mCurrentQuantityOfBattary:I

.field private mGEOCallback:Lcom/arcsoft/camera/CameraActivity$GEOCallback;

.field private mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

.field private mIsCheckPermission:Z

.field private mIsGotoGallery:Z

.field private mIsNeedPermission:Z

.field private mKeepScreenOn:Z

.field private volatile mLastTouchDownTime:J

.field private mLatestDateModified:J

.field private final mLightsOutRunnable:Ljava/lang/Runnable;

.field private mMainHandler:Landroid/os/Handler;

.field private mMediaUriManager:Lcom/arcsoft/camera/systemmgr/MediaUriManager;

.field private mPath:Ljava/lang/String;

.field private mPromptReceiver:Lcom/arcsoft/camera/PromptReceiver;

.field private final mScreenOffReceiver:Landroid/content/BroadcastReceiver;

.field private mSecureArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mSecureCamera:Z

.field private mStorageHint:Lcom/arcsoft/camera/OnScreenHint;

.field private mStorageSpaceBytes:J

.field private final mStorageSpaceLock:Ljava/lang/Object;

.field private mStorageUpdateThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

.field private mThermalReceiver:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

.field private volatile mbActivityRunning:Z

.field private mbDispathEvent:Z

.field private volatile mbFirstPointInPreview:Z

.field private volatile mbPaused:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "android.permission.CAMERA"

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    .line 59
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/CameraActivity;->TotalPermissions:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 57
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/16 v0, 0x63

    .line 61
    iput v0, p0, Lcom/arcsoft/camera/CameraActivity;->REQUEST_CODE_ASK_MULTIPLE_PERMISSIONS:I

    const/16 v0, 0x64

    .line 62
    iput v0, p0, Lcom/arcsoft/camera/CameraActivity;->REQUEST_CODE_ASK_SINGLE_PERMISSION:I

    const/16 v0, 0x65

    .line 63
    iput v0, p0, Lcom/arcsoft/camera/CameraActivity;->REQUEST_CODE_ASK_AGAIN_PERMISSION:I

    .line 64
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "CameraActivity"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbActivityRunning:Z

    .line 76
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureCamera:Z

    .line 77
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIsGotoGallery:Z

    const-wide/16 v1, 0x0

    .line 78
    iput-wide v1, p0, Lcom/arcsoft/camera/CameraActivity;->mLatestDateModified:J

    .line 79
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIsCheckPermission:Z

    const/4 v3, 0x0

    .line 82
    iput-object v3, p0, Lcom/arcsoft/camera/CameraActivity;->mPath:Ljava/lang/String;

    .line 83
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureArray:Ljava/util/ArrayList;

    .line 85
    new-instance v4, Lcom/arcsoft/camera/CameraActivity$1;

    invoke-direct {v4, p0}, Lcom/arcsoft/camera/CameraActivity$1;-><init>(Lcom/arcsoft/camera/CameraActivity;)V

    iput-object v4, p0, Lcom/arcsoft/camera/CameraActivity;->mLightsOutRunnable:Ljava/lang/Runnable;

    const/4 v4, 0x1

    .line 92
    iput-boolean v4, p0, Lcom/arcsoft/camera/CameraActivity;->mbDispathEvent:Z

    .line 93
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbFirstPointInPreview:Z

    .line 94
    iput-wide v1, p0, Lcom/arcsoft/camera/CameraActivity;->mLastTouchDownTime:J

    .line 106
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageSpaceLock:Ljava/lang/Object;

    const-wide/32 v1, 0x2faf080

    .line 107
    iput-wide v1, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageSpaceBytes:J

    .line 108
    iput-object v3, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageUpdateThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    .line 113
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIsNeedPermission:Z

    .line 117
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->bAutoOff:Z

    .line 119
    new-instance v0, Lcom/arcsoft/camera/CameraActivity$2;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/CameraActivity$2;-><init>(Lcom/arcsoft/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mBatteryBroadcastReciver:Landroid/content/BroadcastReceiver;

    .line 132
    new-instance v0, Lcom/arcsoft/camera/CameraActivity$3;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/CameraActivity$3;-><init>(Lcom/arcsoft/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mScreenOffReceiver:Landroid/content/BroadcastReceiver;

    .line 138
    iput-boolean v4, p0, Lcom/arcsoft/camera/CameraActivity;->hasPermissioned:Z

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/CameraActivity;)I
    .locals 0

    .line 57
    iget p0, p0, Lcom/arcsoft/camera/CameraActivity;->mCurrentQuantityOfBattary:I

    return p0
.end method

.method static synthetic access$002(Lcom/arcsoft/camera/CameraActivity;I)I
    .locals 0

    .line 57
    iput p1, p0, Lcom/arcsoft/camera/CameraActivity;->mCurrentQuantityOfBattary:I

    return p1
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/arcsoft/camera/CameraActivity;)Landroid/os/Handler;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object p0
.end method

.method static synthetic access$202(Lcom/arcsoft/camera/CameraActivity;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureCamera:Z

    return p1
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/app/AppControllerImpl;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    return-object p0
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/CameraActivity;)Z
    .locals 0

    .line 57
    iget-boolean p0, p0, Lcom/arcsoft/camera/CameraActivity;->mbPaused:Z

    return p0
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/OnScreenHint;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageHint:Lcom/arcsoft/camera/OnScreenHint;

    return-object p0
.end method

.method static synthetic access$502(Lcom/arcsoft/camera/CameraActivity;Lcom/arcsoft/camera/OnScreenHint;)Lcom/arcsoft/camera/OnScreenHint;
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageHint:Lcom/arcsoft/camera/OnScreenHint;

    return-object p1
.end method

.method static synthetic access$602(Lcom/arcsoft/camera/CameraActivity;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lcom/arcsoft/camera/CameraActivity;->bAutoOff:Z

    return p1
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/CameraActivity;)Ljava/lang/Object;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageSpaceLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$800(Lcom/arcsoft/camera/CameraActivity;)J
    .locals 2

    .line 57
    iget-wide v0, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageSpaceBytes:J

    return-wide v0
.end method

.method static synthetic access$802(Lcom/arcsoft/camera/CameraActivity;J)J
    .locals 0

    .line 57
    iput-wide p1, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageSpaceBytes:J

    return-wide p1
.end method

.method static synthetic access$900(Lcom/arcsoft/camera/CameraActivity;J)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/CameraActivity;->updateStorageHint(J)V

    return-void
.end method

.method private checkPermission()Z
    .locals 1

    const-string v0, "android.permission.CAMERA"

    .line 280
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/CameraActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    .line 281
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/CameraActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.permission.READ_MEDIA_IMAGES"

    .line 282
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/CameraActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.permission.READ_MEDIA_VIDEO"

    .line 283
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/CameraActivity;->checkSelfPermission(Ljava/lang/String;)I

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

.method private getNavigationBarHeight()I
    .locals 5

    .line 783
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "config_showNavigationBar"

    const-string v2, "bool"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 787
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 792
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "navigation_bar_height"

    const-string v4, "dimen"

    invoke-virtual {v0, v2, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_1

    .line 796
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    :cond_1
    return v1
.end method

.method private initScreenSize()V
    .locals 7

    .line 760
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    .line 761
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 763
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 764
    invoke-virtual {v1, v2}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 766
    new-instance v1, Lcom/arcsoft/camera/utils/Size;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/utils/Size;-><init>(Landroid/graphics/Point;)V

    invoke-static {v1}, Lcom/arcsoft/camera/ui/UIGlobalDef;->setScreenSize(Lcom/arcsoft/camera/utils/Size;)V

    .line 767
    invoke-direct {p0}, Lcom/arcsoft/camera/CameraActivity;->getNavigationBarHeight()I

    move-result p0

    invoke-static {p0}, Lcom/arcsoft/camera/ui/UIGlobalDef;->setNavigationBarHeight(I)V

    .line 770
    new-instance p0, Landroid/util/DisplayMetrics;

    invoke-direct {p0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 771
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 774
    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v0

    iget v0, v0, Lcom/arcsoft/camera/utils/Size;->width:I

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v1

    iget v1, v1, Lcom/arcsoft/camera/utils/Size;->height:I

    if-ge v0, v1, :cond_0

    .line 775
    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v0

    iget v1, v0, Lcom/arcsoft/camera/utils/Size;->width:I

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v0

    iget v2, v0, Lcom/arcsoft/camera/utils/Size;->height:I

    iget v3, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v4, 0x438

    const/16 v5, 0x780

    const/16 v6, 0x140

    invoke-static/range {v1 .. v6}, Lcom/arcsoft/camera/utils/ScaleUtils;->scaleInit(IIIIII)V

    goto :goto_0

    .line 777
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v0

    iget v1, v0, Lcom/arcsoft/camera/utils/Size;->width:I

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v0

    iget v2, v0, Lcom/arcsoft/camera/utils/Size;->height:I

    iget v3, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v4, 0x780

    const/16 v5, 0x438

    const/16 v6, 0x140

    invoke-static/range {v1 .. v6}, Lcom/arcsoft/camera/utils/ScaleUtils;->scaleInit(IIIIII)V

    :goto_0
    return-void
.end method

.method private keepScreenOnForAWhile()V
    .locals 1

    .line 829
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mKeepScreenOn:Z

    if-eqz v0, :cond_0

    return-void

    .line 833
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x80

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    return-void
.end method

.method private resetScreenOn()V
    .locals 1

    const/4 v0, 0x0

    .line 838
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mKeepScreenOn:Z

    .line 840
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x80

    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method

.method private setWindowRotateAnim()V
    .locals 2

    .line 808
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 809
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x1

    .line 810
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->rotationAnimation:I

    .line 811
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method private startAutoOff()V
    .locals 4

    .line 265
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 267
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureCamera:Z

    if-eqz v0, :cond_0

    .line 269
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 272
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const-wide/32 v2, 0x2bf20

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 274
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageHint:Lcom/arcsoft/camera/OnScreenHint;

    if-eqz p0, :cond_1

    .line 275
    invoke-virtual {p0}, Lcom/arcsoft/camera/OnScreenHint;->hide()V

    :cond_1
    return-void
.end method

.method private updateStorageHint(J)V
    .locals 4

    .line 1044
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbActivityRunning:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const p1, 0x7f100146

    .line 1049
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-wide/16 v2, -0x3

    cmp-long v0, p1, v2

    if-nez v0, :cond_2

    const p1, 0x7f10001b

    .line 1051
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const-wide/32 v2, 0x2faf080

    cmp-long v0, p1, v2

    if-gtz v0, :cond_3

    const p1, 0x7f100227

    .line 1053
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_3
    const-wide/16 v2, -0x2

    cmp-long p1, p1, v2

    if-nez p1, :cond_4

    const p1, 0x7f1001e4

    .line 1055
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_4
    move-object p1, v1

    :goto_0
    if-eqz p1, :cond_6

    .line 1059
    iget-object p2, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Storage warning: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1060
    iget-object p2, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageHint:Lcom/arcsoft/camera/OnScreenHint;

    if-nez p2, :cond_5

    .line 1061
    invoke-static {p0, p1}, Lcom/arcsoft/camera/OnScreenHint;->makeText(Landroid/app/Activity;Ljava/lang/CharSequence;)Lcom/arcsoft/camera/OnScreenHint;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageHint:Lcom/arcsoft/camera/OnScreenHint;

    goto :goto_1

    .line 1063
    :cond_5
    invoke-virtual {p2, p1}, Lcom/arcsoft/camera/OnScreenHint;->setText(Ljava/lang/CharSequence;)V

    .line 1065
    :goto_1
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageHint:Lcom/arcsoft/camera/OnScreenHint;

    invoke-virtual {p0}, Lcom/arcsoft/camera/OnScreenHint;->show()V

    goto :goto_2

    .line 1066
    :cond_6
    iget-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageHint:Lcom/arcsoft/camera/OnScreenHint;

    if-eqz p1, :cond_7

    .line 1067
    invoke-virtual {p1}, Lcom/arcsoft/camera/OnScreenHint;->hide()V

    .line 1068
    iput-object v1, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageHint:Lcom/arcsoft/camera/OnScreenHint;

    :cond_7
    :goto_2
    return-void
.end method


# virtual methods
.method public addSecureAlbumItemIfNeeded(ZLandroid/net/Uri;)V
    .locals 3

    .line 693
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureCamera:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbPaused:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbPaused:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIsGotoGallery:Z

    if-eqz v0, :cond_2

    .line 694
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addSecureAlbumItemIfNeeded uri = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 695
    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    if-eqz p1, :cond_1

    const-string p1, "+true"

    goto :goto_0

    :cond_1
    const-string p1, "+false"

    .line 699
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 700
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureArray:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method public changeAppMode(Z)V
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mCameraAppModeCallback:Lcom/arcsoft/camera/CameraActivity$CameraAppModeCallback;

    if-eqz p0, :cond_0

    .line 170
    invoke-interface {p0, p1}, Lcom/arcsoft/camera/CameraActivity$CameraAppModeCallback;->onAppModeSelected(Z)V

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 901
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " dispatchTouchEvent MotionEvent Action = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 903
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x205

    if-ne v0, v2, :cond_0

    .line 904
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, " dispatchTouchEvent forbid 3rd point touch."

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1

    .line 906
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v2, 0x105

    if-ne v0, v2, :cond_2

    .line 907
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/arcsoft/camera/systemmgr/EventUtil;->isPointInPreview(Landroid/content/Context;FF)Z

    move-result v0

    .line 908
    iget-object v2, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " dispatchTouchEvent FirstPointInPreview = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/arcsoft/camera/CameraActivity;->mbFirstPointInPreview:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", SecondPointInPreview = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 909
    iget-boolean v2, p0, Lcom/arcsoft/camera/CameraActivity;->mbFirstPointInPreview:Z

    if-eqz v2, :cond_1

    if-nez v0, :cond_5

    .line 910
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, " dispatchTouchEvent two points are not in preview at same time."

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1

    .line 913
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_4

    .line 914
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, " dispatchTouchEvent ACTION_DOWN."

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 916
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/arcsoft/camera/CameraActivity;->mLastTouchDownTime:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x64

    cmp-long v0, v2, v4

    if-gez v0, :cond_3

    .line 917
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, " dispatchTouchEvent two points time interval is too short."

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1

    .line 920
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/arcsoft/camera/CameraActivity;->mLastTouchDownTime:J

    .line 922
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/arcsoft/camera/systemmgr/EventUtil;->isPointInPreview(Landroid/content/Context;FF)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbFirstPointInPreview:Z

    .line 923
    iput-boolean v1, p0, Lcom/arcsoft/camera/CameraActivity;->mbDispathEvent:Z

    goto :goto_0

    .line 924
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_5

    .line 925
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, " dispatchTouchEvent ACTION_UP."

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 926
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbFirstPointInPreview:Z

    .line 929
    :cond_5
    :goto_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbDispathEvent:Z

    if-nez v0, :cond_6

    return v1

    .line 932
    :cond_6
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public enableKeepScreenOn(Z)V
    .locals 1

    .line 815
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbPaused:Z

    if-eqz v0, :cond_0

    return-void

    .line 819
    :cond_0
    iput-boolean p1, p0, Lcom/arcsoft/camera/CameraActivity;->mKeepScreenOn:Z

    if-eqz p1, :cond_1

    .line 822
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 p1, 0x80

    invoke-virtual {p0, p1}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 824
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/CameraActivity;->keepScreenOnForAWhile()V

    :goto_0
    return-void
.end method

.method public finish()V
    .locals 2

    .line 1078
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1080
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    if-eqz v0, :cond_1

    .line 1081
    iget-boolean v1, p0, Lcom/arcsoft/camera/CameraActivity;->bAutoOff:Z

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->finish(Z)V

    .line 1083
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public getLatestDateModified()J
    .locals 2

    .line 725
    iget-wide v0, p0, Lcom/arcsoft/camera/CameraActivity;->mLatestDateModified:J

    return-wide v0
.end method

.method public getMediaUriManager()Lcom/arcsoft/camera/systemmgr/MediaUriManager;
    .locals 0

    .line 1087
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mMediaUriManager:Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    return-object p0
.end method

.method public getPath()Ljava/lang/String;
    .locals 0

    .line 678
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mPath:Ljava/lang/String;

    return-object p0
.end method

.method protected getSecureAlbum()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 682
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureArray:Ljava/util/ArrayList;

    return-object p0
.end method

.method public getStorageSpaceInBytes()J
    .locals 3

    .line 990
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageSpaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 991
    :try_start_0
    iget-wide v1, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageSpaceBytes:J

    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception p0

    .line 992
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isLowBattery()Z
    .locals 1

    .line 1073
    iget p0, p0, Lcom/arcsoft/camera/CameraActivity;->mCurrentQuantityOfBattary:I

    const/16 v0, 0xf

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isPaused()Z
    .locals 0

    .line 717
    iget-boolean p0, p0, Lcom/arcsoft/camera/CameraActivity;->mbPaused:Z

    return p0
.end method

.method public isSecureCamera()Z
    .locals 0

    .line 721
    iget-boolean p0, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureCamera:Z

    return p0
.end method

.method public notifyGotoGallery()V
    .locals 1

    const/4 v0, 0x1

    .line 674
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIsGotoGallery:Z

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 706
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v0, p1, p2, p3}, Lcom/arcsoft/camera/app/AppControllerImpl;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p2, 0x10

    if-ne p1, p2, :cond_0

    const-string p1, "com.sonyericsson.android.camera.permission.result"

    const/4 p2, 0x0

    .line 708
    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/arcsoft/camera/CameraActivity;->mIsNeedPermission:Z

    .line 709
    iput-boolean p2, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureCamera:Z

    if-eqz p1, :cond_0

    .line 711
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->finish()V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 3

    .line 977
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->onBackPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 980
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v0

    const-string v1, "N/A(Empty)"

    const-string v2, "OTHER"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->launchSonyCameraAppModes(Ljava/lang/String;Ljava/lang/String;)V

    .line 981
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 749
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 750
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onConfigurationChanged"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 751
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    if-nez v0, :cond_0

    return-void

    .line 754
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/CameraActivity;->initScreenSize()V

    .line 755
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 177
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onCreate <-----"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 178
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 180
    # Signature/callingActivity check bypassed for A15 port
    goto :cond_1

    .line 186
    :cond_1
    invoke-static {p0}, Lcom/arcsoft/camera/utils/CameraUtils;->getDefaultDisplaySize(Landroid/content/Context;)Lcom/arcsoft/camera/utils/Size;

    move-result-object p1

    .line 187
    invoke-static {p0}, Lcom/arcsoft/camera/utils/CameraUtils;->getSystemNavigationBarHeight(Landroid/content/Context;)I

    move-result v0

    .line 188
    iget v1, p1, Lcom/arcsoft/camera/utils/Size;->height:I

    add-int/2addr v1, v0

    int-to-float v0, v1

    iget p1, p1, Lcom/arcsoft/camera/utils/Size;->width:I

    int-to-float p1, p1

    div-float/2addr v0, p1

    const/high16 p1, 0x40000000    # 2.0f

    cmpl-float p1, p1, v0

    if-nez p1, :cond_2

    const/16 p1, 0xa

    goto :goto_0

    :cond_2
    const/16 p1, 0xb

    .line 189
    :goto_0
    invoke-static {p1}, Lcom/arcsoft/camera/ConfigManager;->setDisplayType(I)V

    .line 191
    invoke-static {}, Lcom/arcsoft/camera/app/CameraApp;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/arcsoft/camera/ConfigManager;->initConfig(Landroid/content/Context;)Z

    .line 192
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 193
    new-instance p1, Landroid/content/Intent;

    const-string v0, "arcsoft.camera.start"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 194
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/CameraActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 197
    :cond_3
    sget-boolean p1, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_ROTATION_ANIMATION:Z

    if-eqz p1, :cond_4

    .line 198
    invoke-direct {p0}, Lcom/arcsoft/camera/CameraActivity;->setWindowRotateAnim()V

    .line 200
    :cond_4
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/Window;->requestFeature(I)Z

    .line 202
    invoke-direct {p0}, Lcom/arcsoft/camera/CameraActivity;->initScreenSize()V

    const p1, 0x7f0c001c

    .line 203
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/CameraActivity;->setContentView(I)V

    .line 205
    new-instance p1, Lcom/arcsoft/camera/CameraActivity$MainHandler;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, p0, v0}, Lcom/arcsoft/camera/CameraActivity$MainHandler;-><init>(Lcom/arcsoft/camera/CameraActivity;Lcom/arcsoft/camera/CameraActivity;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    .line 206
    new-instance p1, Lcom/arcsoft/camera/app/AppControllerImpl;

    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    invoke-direct {p1, p0, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;-><init>(Lcom/arcsoft/camera/CameraActivity;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    .line 207
    invoke-virtual {p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->onCreate()V

    const-string p1, "keyguard"

    .line 208
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/CameraActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/KeyguardManager;

    .line 209
    invoke-virtual {p1}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureCamera:Z

    .line 211
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getIntent()Landroid/content/Intent;

    .line 213
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureCamera:Z

    if-eqz v0, :cond_5

    .line 214
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0}, Lcom/arcsoft/camera/systemmgr/MediaManager;->getLatestDateModified(Landroid/content/ContentResolver;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/arcsoft/camera/CameraActivity;->mLatestDateModified:J

    .line 215
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CameraActivity onCreate: mLatestDateModified = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/arcsoft/camera/CameraActivity;->mLatestDateModified:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 216
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/secure/all/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/arcsoft/camera/CameraActivity;->sSecureAlbumId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mPath:Ljava/lang/String;

    const/4 v0, 0x0

    .line 217
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/CameraActivity;->setShowWhenLocked(Z)V

    .line 220
    :cond_5
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 221
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity;->mScreenOffReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/CameraActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 223
    invoke-direct {p0}, Lcom/arcsoft/camera/CameraActivity;->checkPermission()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIsNeedPermission:Z

    if-eqz v0, :cond_6

    .line 225
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/arcsoft/camera/WizardActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0x10

    .line 226
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/CameraActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_1

    .line 228
    :cond_6
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureCamera:Z

    if-eqz v0, :cond_7

    .line 229
    new-instance v0, Lcom/arcsoft/camera/CameraActivity$4;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/CameraActivity$4;-><init>(Lcom/arcsoft/camera/CameraActivity;)V

    invoke-virtual {p1, p0, v0}, Landroid/app/KeyguardManager;->requestDismissKeyguard(Landroid/app/Activity;Landroid/app/KeyguardManager$KeyguardDismissCallback;)V

    .line 249
    :cond_7
    :goto_1
    new-instance p1, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    invoke-direct {p1, p0, v0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;-><init>(Landroid/content/Context;Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;)V

    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mThermalReceiver:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    .line 250
    new-instance p1, Lcom/arcsoft/camera/PromptReceiver;

    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    invoke-direct {p1, v0}, Lcom/arcsoft/camera/PromptReceiver;-><init>(Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;)V

    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mPromptReceiver:Lcom/arcsoft/camera/PromptReceiver;

    .line 252
    new-instance p1, Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    invoke-static {}, Lcom/arcsoft/camera/app/CameraApp;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/arcsoft/camera/systemmgr/MediaUriManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mMediaUriManager:Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    .line 254
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 255
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "com.sonyericsson.android.camera.extra.CAPTURED_URIS"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 256
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mMediaUriManager:Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/systemmgr/MediaUriManager;->addUris(Ljava/util/List;)V

    .line 259
    :cond_8
    iget-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->getLocationManager()Lcom/arcsoft/camera/app/LocationManager;

    move-result-object p1

    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/app/LocationManager;->setIndicatorStateCallback(Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;)V

    .line 260
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "onCreate -----> "

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 3

    .line 586
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onDestroy <----"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 587
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 588
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    if-eqz v0, :cond_0

    .line 589
    invoke-virtual {v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->onDestroy()V

    :cond_0
    const/4 v0, 0x0

    .line 592
    iput-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    .line 595
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageUpdateThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    .line 596
    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->stop(Z)V

    .line 597
    iput-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageUpdateThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    .line 599
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mScreenOffReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/CameraActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 601
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 602
    new-instance v0, Landroid/content/Intent;

    const-string v1, "arcsoft.camera.stop"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 603
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/CameraActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 605
    :cond_2
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->releaseConfig()V

    .line 606
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "onDestroy ---->"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onGallerySelected()V
    .locals 0

    .line 619
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->openGallery()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 938
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v0, p1, p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x54

    if-eq p1, v0, :cond_1

    const/16 v0, 0x52

    if-ne p1, v0, :cond_2

    .line 942
    :cond_1
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 945
    :cond_2
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 952
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v0, p1, p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x52

    if-eq p1, v0, :cond_3

    const/16 v0, 0x15

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x16

    if-ne p1, v0, :cond_2

    return v1

    .line 962
    :cond_2
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 967
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 968
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->onBackPressed()V

    const/4 p0, 0x1

    return p0

    .line 971
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public onPause()V
    .locals 3

    .line 510
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onPause <-----"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 511
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 512
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mMainHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 514
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIsNeedPermission:Z

    if-eqz v0, :cond_0

    return-void

    .line 517
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mBatteryBroadcastReciver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/CameraActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 518
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mThermalReceiver:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    invoke-virtual {v0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->onPause()V

    .line 519
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "[arc_tag] unregister PromptReceiver"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 520
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mPromptReceiver:Lcom/arcsoft/camera/PromptReceiver;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/CameraActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 521
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIsCheckPermission:Z

    .line 523
    iget-boolean v1, p0, Lcom/arcsoft/camera/CameraActivity;->hasPermissioned:Z

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    .line 524
    iput-boolean v1, p0, Lcom/arcsoft/camera/CameraActivity;->mbPaused:Z

    .line 526
    iget-boolean v1, p0, Lcom/arcsoft/camera/CameraActivity;->mIsGotoGallery:Z

    if-nez v1, :cond_1

    .line 527
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureArray:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 530
    :cond_1
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbFirstPointInPreview:Z

    const-wide/16 v1, 0x0

    .line 531
    iput-wide v1, p0, Lcom/arcsoft/camera/CameraActivity;->mLastTouchDownTime:J

    .line 533
    invoke-direct {p0}, Lcom/arcsoft/camera/CameraActivity;->resetScreenOn()V

    .line 549
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->onPause()V

    .line 552
    :cond_2
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    if-eqz v1, :cond_3

    .line 553
    invoke-virtual {v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/arcsoft/camera/app/CameraAppUI;->clearFocusUI()V

    .line 554
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 555
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    .line 559
    :cond_3
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "onPause ----->"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 9

    const-string v0, "onRequestPermissionsResult permissions allowed and app ongoing!!"

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x63

    if-ne p1, v4, :cond_2

    .line 376
    :goto_0
    array-length p1, p3

    if-ge v3, p1, :cond_1

    .line 378
    aget-object p1, p2, v3

    sget-object v4, Lcom/arcsoft/camera/CameraActivity;->TotalPermissions:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-virtual {p1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    aget p1, p3, v3

    if-eqz p1, :cond_0

    .line 380
    iget-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "Some permission is not allowed, exit app!!"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 382
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->finish()V

    goto :goto_1

    .line 385
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onRequestPermissionsResult current allowed permission["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, p2, v3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 389
    :cond_1
    :goto_1
    array-length p1, p3

    if-ne v3, p1, :cond_a

    .line 390
    iget-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 391
    iput-boolean v2, p0, Lcom/arcsoft/camera/CameraActivity;->hasPermissioned:Z

    .line 393
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->onStart()V

    .line 394
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->onResume()V

    goto/16 :goto_6

    :cond_2
    const/16 v4, 0x64

    const v5, 0x7f1001ff

    const/4 v6, -0x1

    if-ne p1, v4, :cond_6

    move p1, v3

    .line 398
    :goto_2
    array-length v4, p3

    if-ge p1, v4, :cond_5

    .line 399
    aget-object v4, p2, p1

    sget-object v7, Lcom/arcsoft/camera/CameraActivity;->TotalPermissions:[Ljava/lang/String;

    aget-object v8, v7, v1

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    aget v4, p3, p1

    if-ne v4, v6, :cond_3

    .line 400
    iget-object v4, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v4, v3}, Lcom/arcsoft/camera/app/AppControllerImpl;->setGEOValue(Z)V

    .line 401
    aget-object v4, v7, v1

    invoke-virtual {p0, v4}, Lcom/arcsoft/camera/CameraActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 404
    invoke-static {p0, v5, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    goto :goto_3

    .line 408
    :cond_3
    iget-object v4, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v4, v2}, Lcom/arcsoft/camera/app/AppControllerImpl;->setGEOValue(Z)V

    :cond_4
    :goto_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 414
    :cond_5
    array-length p2, p3

    if-ne p1, p2, :cond_a

    .line 415
    iget-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 416
    iput-boolean v2, p0, Lcom/arcsoft/camera/CameraActivity;->hasPermissioned:Z

    goto :goto_6

    :cond_6
    const/16 v0, 0x65

    if-ne p1, v0, :cond_a

    move p1, v3

    .line 421
    :goto_4
    array-length v0, p3

    if-ge p1, v0, :cond_a

    .line 422
    aget-object v0, p2, p1

    sget-object v4, Lcom/arcsoft/camera/CameraActivity;->TotalPermissions:[Ljava/lang/String;

    aget-object v7, v4, v1

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    aget v0, p3, p1

    if-ne v0, v6, :cond_8

    .line 423
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v0, v3}, Lcom/arcsoft/camera/app/AppControllerImpl;->setGEOValue(Z)V

    .line 424
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mGEOCallback:Lcom/arcsoft/camera/CameraActivity$GEOCallback;

    if-eqz v0, :cond_7

    .line 425
    invoke-interface {v0, v3}, Lcom/arcsoft/camera/CameraActivity$GEOCallback;->GEOCheckCallback(Z)V

    .line 427
    :cond_7
    aget-object v0, v4, v1

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/CameraActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 430
    invoke-static {p0, v5, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_5

    .line 434
    :cond_8
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/app/AppControllerImpl;->setGEOValue(Z)V

    :cond_9
    :goto_5
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_a
    :goto_6
    return-void
.end method

.method public onResume()V
    .locals 3

    .line 455
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onResume <----- mIsCheckPermission = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera/CameraActivity;->mIsCheckPermission:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 456
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 457
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIsNeedPermission:Z

    if-eqz v0, :cond_0

    return-void

    .line 460
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/CameraActivity;->startAutoOff()V

    .line 461
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 462
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity;->mBatteryBroadcastReciver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/CameraActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 464
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mThermalReceiver:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    invoke-virtual {v0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->onResume()V

    .line 465
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "[arc_tag] register PromptReceiver"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 466
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.sonyericsson.psm.action.CAMERA_HEATED_CLOSE_TO_SHUTDOWN"

    .line 467
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.sonyericsson.psm.action.CAMERA_HEATED_OVER_CRITICAL"

    .line 468
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 469
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity;->mPromptReceiver:Lcom/arcsoft/camera/PromptReceiver;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Lcom/arcsoft/camera/CameraActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 471
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->hasPermissioned:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 472
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbPaused:Z

    .line 473
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIsGotoGallery:Z

    .line 475
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbFirstPointInPreview:Z

    const-wide/16 v1, 0x0

    .line 476
    iput-wide v1, p0, Lcom/arcsoft/camera/CameraActivity;->mLastTouchDownTime:J

    const/4 v1, 0x0

    .line 478
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/CameraActivity;->updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    .line 480
    invoke-direct {p0}, Lcom/arcsoft/camera/CameraActivity;->keepScreenOnForAWhile()V

    .line 482
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x701

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 483
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 500
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mMediaUriManager:Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/systemmgr/MediaUriManager;->checkUrisIfNeed()V

    .line 501
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureCamera:Z

    if-nez v0, :cond_1

    .line 502
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->onResume()V

    .line 504
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "onResume ----->"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 444
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onStart <-----"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 445
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    const/4 v0, 0x1

    .line 446
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbActivityRunning:Z

    .line 447
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    if-eqz v0, :cond_0

    .line 448
    invoke-virtual {v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->onStart()V

    .line 450
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "onStart ----->"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 565
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onStop <-----"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 566
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 567
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIsNeedPermission:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 570
    iput-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mbActivityRunning:Z

    .line 571
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    if-eqz v0, :cond_1

    .line 572
    invoke-virtual {v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->onStop()V

    .line 575
    :cond_1
    iget-boolean v0, p0, Lcom/arcsoft/camera/CameraActivity;->mSecureCamera:Z

    if-nez v0, :cond_5

    iget-boolean v1, p0, Lcom/arcsoft/camera/CameraActivity;->mIsGotoGallery:Z

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    if-nez v1, :cond_4

    .line 580
    :cond_3
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->finish()V

    .line 581
    :cond_4
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "onStop ----->"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public onUserInteraction()V
    .locals 1

    .line 730
    invoke-super {p0}, Landroid/app/Activity;->onUserInteraction()V

    .line 731
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 732
    invoke-direct {p0}, Lcom/arcsoft/camera/CameraActivity;->startAutoOff()V

    .line 733
    invoke-direct {p0}, Lcom/arcsoft/camera/CameraActivity;->keepScreenOnForAWhile()V

    :cond_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 3

    .line 740
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWindowFocusChanged, hasFocus = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 741
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 743
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 p1, 0x701

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_0
    return-void
.end method

.method public openGallery()V
    .locals 6

    .line 623
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mMediaUriManager:Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    if-nez v0, :cond_0

    return-void

    .line 625
    :cond_0
    invoke-virtual {v0}, Lcom/arcsoft/camera/systemmgr/MediaUriManager;->getCurrentMediaUri()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 629
    :cond_1
    invoke-static {p0, v0}, Lcom/arcsoft/camera/utils/JUtils;->getMimeTypeForUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    .line 630
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 631
    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.category.DEFAULT"

    .line 632
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 634
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const-string v3, "android.intent.action.VIEW"

    if-le v0, v1, :cond_2

    const-string v0, "com.android.camera.action.REVIEW"

    .line 635
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_1

    .line 637
    :cond_2
    invoke-static {}, Lcom/arcsoft/camera/utils/JUtils;->isSonyDevice()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "com.sonymobile.album.action.VIEW"

    goto :goto_0

    :cond_3
    move-object v0, v3

    :goto_0
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 646
    :goto_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->isSecureCamera()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 647
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v4, "com.sonyericsson.album.intent.extra.ALLOWED_ONLY"

    .line 648
    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 649
    iget-object v4, p0, Lcom/arcsoft/camera/CameraActivity;->mMediaUriManager:Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    invoke-virtual {v4}, Lcom/arcsoft/camera/systemmgr/MediaUriManager;->getUris()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    const-string v5, "com.sonyericsson.album.intent.extra.ALLOWED_LIST"

    invoke-virtual {v0, v5, v4}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 650
    invoke-virtual {v2, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 651
    iput-boolean v1, p0, Lcom/arcsoft/camera/CameraActivity;->mIsGotoGallery:Z

    .line 656
    :cond_4
    :try_start_0
    iput-boolean v1, p0, Lcom/arcsoft/camera/CameraActivity;->mIsGotoGallery:Z

    .line 657
    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/CameraActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 660
    :catch_0
    :try_start_1
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 661
    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/CameraActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 663
    invoke-virtual {v0}, Landroid/content/ActivityNotFoundException;->printStackTrace()V

    .line 664
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    if-eqz v0, :cond_5

    .line 665
    invoke-interface {v0}, Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;->onThumbnailError()V

    .line 668
    :cond_5
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity;->mAppController:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->refreshGalleryThumbnail(Landroid/graphics/Bitmap;)V

    :goto_2
    return-void
.end method

.method public setAppModeCallback(Lcom/arcsoft/camera/CameraActivity$CameraAppModeCallback;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mCameraAppModeCallback:Lcom/arcsoft/camera/CameraActivity$CameraAppModeCallback;

    return-void
.end method

.method public setBatterChangeCallback(Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    return-void
.end method

.method public setGEOCallback(Lcom/arcsoft/camera/CameraActivity$GEOCallback;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity;->mGEOCallback:Lcom/arcsoft/camera/CameraActivity$GEOCallback;

    return-void
.end method

.method public updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V
    .locals 2

    .line 1035
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageUpdateThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    if-nez v0, :cond_0

    .line 1036
    new-instance v0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    invoke-direct {v0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageUpdateThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    .line 1037
    invoke-virtual {v0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->start()V

    .line 1040
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity;->mStorageUpdateThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    new-instance v1, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;-><init>(Lcom/arcsoft/camera/CameraActivity;Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    const/4 p0, 0x1

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->addTask(Lcom/arcsoft/camera/systemmgr/MyRunable;Z)Z

    return-void
.end method
