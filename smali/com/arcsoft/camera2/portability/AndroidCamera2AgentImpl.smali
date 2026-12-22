.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;
.super Lcom/arcsoft/camera2/portability/CameraAgent;
.source "AndroidCamera2AgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;,
        Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;,
        Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;,
        Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2StateHolder;,
        Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;,
        Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;
    }
.end annotation


# static fields
.field private static final HANDLER_STRING:Ljava/lang/String; = ",handler="

.field public static final HQ_MODE_AUTO:I = 0x1

.field public static final HQ_MODE_OFF:I = 0x0

.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final TWO_STREAM_IMAGEREADER:Z = false

.field private static mAutoPreviewCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback; = null

.field private static final mContinueCapture:Z = false

.field private static final mExceptionCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

.field private static final mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

.field private static final mOnFpsChangeListener:Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;

.field private static mbRequestAutoPreview:Z


# instance fields
.field private SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_KEY:Landroid/hardware/camera2/CameraCharacteristics$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CameraCharacteristics$Key<",
            "[B>;"
        }
    .end annotation
.end field

.field private SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_REQUEST_KEY:Landroid/hardware/camera2/CaptureRequest$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "[B>;"
        }
    .end annotation
.end field

.field private SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_RESULT_KEY:Landroid/hardware/camera2/CaptureResult$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureResult$Key<",
            "[B>;"
        }
    .end annotation
.end field

.field private final SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODE_OFF:Ljava/lang/Byte;

.field private final SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODE_ON:Ljava/lang/Byte;

.field private final SONY_HQ_MODE:Landroid/hardware/camera2/CaptureRequest$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mBackgroundCaptureHandler:Landroid/os/Handler;

.field private final mBackgroundCaptureThread:Landroid/os/HandlerThread;

.field private final mCamera2Handler:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

.field private final mCamera2HandlerThread:Landroid/os/HandlerThread;

.field private final mCameraDispatchThread:Lcom/arcsoft/camera2/portability/DispatchThread;

.field private final mCameraManager:Landroid/hardware/camera2/CameraManager;

.field private mCameraNum:I

.field private final mCameraState:Lcom/arcsoft/camera2/portability/CameraStateHolder;

.field private final mCameras:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mIsHighQualityCaptureEnabled:Z

.field private mSoundPlayer:Lcom/arcsoft/camera/utils/SoundPlayer;

.field private mSoundmaker:Landroid/media/MediaActionSound;

.field private nWaitFrame:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 61
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "AndroidCamera2AgentImpl"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v0, 0x0

    .line 79
    sput-boolean v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mbRequestAutoPreview:Z

    const/4 v0, 0x0

    .line 80
    sput-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mAutoPreviewCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;

    .line 99
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$1;

    invoke-direct {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$1;-><init>()V

    sput-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mExceptionCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

    .line 2290
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$2;

    invoke-direct {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$2;-><init>()V

    sput-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mOnFpsChangeListener:Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;

    .line 2297
    new-instance v1, Lcom/arcsoft/camera/utils/FpsStatistics;

    invoke-direct {v1, v0}, Lcom/arcsoft/camera/utils/FpsStatistics;-><init>(Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;)V

    sput-object v1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 107
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/CameraAgent;-><init>()V

    .line 84
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v2, "com.sonymobile.control.highQualitySnapshotMode"

    invoke-direct {v0, v2, v1}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONY_HQ_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x0

    .line 87
    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mIsHighQualityCaptureEnabled:Z

    const/4 v1, 0x0

    .line 88
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_KEY:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 90
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_REQUEST_KEY:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 92
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_RESULT_KEY:Landroid/hardware/camera2/CaptureResult$Key;

    .line 94
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODE_OFF:Ljava/lang/Byte;

    const/4 v1, 0x1

    .line 95
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODE_ON:Ljava/lang/Byte;

    .line 96
    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->nWaitFrame:I

    .line 108
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "Background Handler Thread for capture"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mBackgroundCaptureThread:Landroid/os/HandlerThread;

    .line 109
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 110
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mBackgroundCaptureHandler:Landroid/os/Handler;

    .line 112
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "Camera Handler Thread"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCamera2HandlerThread:Landroid/os/HandlerThread;

    .line 113
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 114
    new-instance v2, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCamera2Handler:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    .line 117
    new-instance v3, Lcom/arcsoft/camera2/portability/DispatchThread;

    invoke-direct {v3, v2, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;-><init>(Landroid/os/Handler;Landroid/os/HandlerThread;)V

    iput-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraDispatchThread:Lcom/arcsoft/camera2/portability/DispatchThread;

    .line 118
    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/DispatchThread;->start()V

    const-string v1, "camera"

    .line 120
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/CameraManager;

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    .line 121
    new-instance p1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2StateHolder;

    invoke-direct {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2StateHolder;-><init>()V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraState:Lcom/arcsoft/camera2/portability/CameraStateHolder;

    .line 123
    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraNum:I

    .line 124
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameras:Ljava/util/List;

    .line 125
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->updateCameras()Z

    .line 127
    new-instance p1, Landroid/media/MediaActionSound;

    invoke-direct {p1}, Landroid/media/MediaActionSound;-><init>()V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mSoundmaker:Landroid/media/MediaActionSound;

    .line 128
    invoke-virtual {p1, v0}, Landroid/media/MediaActionSound;->load(I)V

    .line 129
    invoke-static {}, Lcom/arcsoft/camera/utils/SoundPlayer;->getInstance()Lcom/arcsoft/camera/utils/SoundPlayer;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mSoundPlayer:Lcom/arcsoft/camera/utils/SoundPlayer;

    return-void
.end method

.method static synthetic access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 60
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraState:Lcom/arcsoft/camera2/portability/CameraStateHolder;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Landroid/os/Handler;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mBackgroundCaptureHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1300()Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;
    .locals 1

    .line 60
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mExceptionCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

    return-object v0
.end method

.method static synthetic access$1400()Lcom/arcsoft/camera/utils/FpsStatistics;
    .locals 1

    .line 60
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    return-object v0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Ljava/util/List;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameras:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2202(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;Z)Z
    .locals 0

    .line 60
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mIsHighQualityCaptureEnabled:Z

    return p1
.end method

.method static synthetic access$2300(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;Landroid/hardware/camera2/CameraCharacteristics;)Z
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->setupSomcVendorTag(Landroid/hardware/camera2/CameraCharacteristics;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Landroid/hardware/camera2/CameraManager;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    return-object p0
.end method

.method static synthetic access$3600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)I
    .locals 0

    .line 60
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->nWaitFrame:I

    return p0
.end method

.method static synthetic access$3602(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;I)I
    .locals 0

    .line 60
    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->nWaitFrame:I

    return p1
.end method

.method static synthetic access$3608(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)I
    .locals 2

    .line 60
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->nWaitFrame:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->nWaitFrame:I

    return v0
.end method

.method static synthetic access$3800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCamera2Handler:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    return-object p0
.end method

.method static synthetic access$3900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraDispatchThread:Lcom/arcsoft/camera2/portability/DispatchThread;

    return-object p0
.end method

.method static synthetic access$400()Z
    .locals 1

    .line 60
    sget-boolean v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mbRequestAutoPreview:Z

    return v0
.end method

.method static synthetic access$402(Z)Z
    .locals 0

    .line 60
    sput-boolean p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mbRequestAutoPreview:Z

    return p0
.end method

.method static synthetic access$4200(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera/utils/SoundPlayer;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mSoundPlayer:Lcom/arcsoft/camera/utils/SoundPlayer;

    return-object p0
.end method

.method static synthetic access$4500(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Landroid/media/MediaActionSound;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mSoundmaker:Landroid/media/MediaActionSound;

    return-object p0
.end method

.method static synthetic access$500()Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;
    .locals 1

    .line 60
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mAutoPreviewCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;

    return-object v0
.end method

.method static synthetic access$502(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;
    .locals 0

    .line 60
    sput-object p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mAutoPreviewCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;

    return-object p0
.end method

.method static synthetic access$900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->setHighQualityCapture(Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V

    return-void
.end method

.method private setHighQualityCapture(Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V
    .locals 3

    .line 2401
    iget-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mIsHighQualityCaptureEnabled:Z

    if-eqz v0, :cond_0

    .line 2402
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_REQUEST_KEY:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x1

    new-array v1, v1, [B

    const/4 v2, 0x0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODE_ON:Ljava/lang/Byte;

    .line 2403
    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    aput-byte p0, v1, v2

    .line 2402
    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private setupSomcVendorTag(Landroid/hardware/camera2/CameraCharacteristics;)Z
    .locals 5

    .line 2367
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCharacteristics;->getKeys()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 2368
    invoke-virtual {v1}, Landroid/hardware/camera2/CameraCharacteristics$Key;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.sonymobile.control.availableHighQualitySnapshotModes"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2369
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_KEY:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 2374
    :cond_1
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCharacteristics;->getAvailableCaptureRequestKeys()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "com.sonymobile.control.highQualitySnapshotMode"

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CaptureRequest$Key;

    .line 2375
    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Key;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2376
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_REQUEST_KEY:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 2381
    :cond_3
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCharacteristics;->getAvailableCaptureResultKeys()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CaptureResult$Key;

    .line 2382
    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureResult$Key;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 2383
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_RESULT_KEY:Landroid/hardware/camera2/CaptureResult$Key;

    .line 2387
    :cond_5
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_KEY:Landroid/hardware/camera2/CameraCharacteristics$Key;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_REQUEST_KEY:Landroid/hardware/camera2/CaptureRequest$Key;

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES_RESULT_KEY:Landroid/hardware/camera2/CaptureResult$Key;

    if-eqz v2, :cond_7

    .line 2390
    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 2391
    array-length v0, p1

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_7

    aget-byte v3, p1, v2

    .line 2392
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODE_ON:Ljava/lang/Byte;

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    if-ne v3, v4, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_7
    return v1
.end method

.method private updateCameras()Z
    .locals 8

    const/4 v0, 0x0

    .line 136
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v1

    .line 137
    new-instance v2, Ljava/util/HashSet;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 139
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameras:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    move v4, v0

    :goto_0
    const/4 v5, 0x1

    if-ge v4, v3, :cond_1

    .line 141
    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameras:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 142
    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameras:Ljava/util/List;

    const/4 v7, 0x0

    invoke-interface {v6, v4, v7}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 143
    iget v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraNum:I

    sub-int/2addr v6, v5

    iput v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraNum:I

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 147
    :cond_1
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameras:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 149
    array-length v3, v1

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_3

    aget-object v6, v1, v4

    .line 150
    invoke-interface {v2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 151
    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameras:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    iget v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraNum:I

    add-int/2addr v6, v5

    iput v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraNum:I
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    return v5

    :catch_0
    move-exception p0

    .line 164
    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    return v0

    :catch_1
    move-exception p0

    .line 161
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    return v0

    :catch_2
    move-exception p0

    .line 158
    sget-object v1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "Could not get device listing from camera subsystem"

    invoke-static {v1, v2, p0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method


# virtual methods
.method public getCameraDeviceInfo()Lcom/arcsoft/camera2/portability/CameraDeviceInfo;
    .locals 4

    .line 200
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->updateCameras()Z

    .line 201
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameras:Ljava/util/List;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraNum:I

    invoke-direct {v0, v1, v2, p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;-><init>(Landroid/hardware/camera2/CameraManager;[Ljava/lang/String;I)V

    return-object v0
.end method

.method protected getCameraHandler()Landroid/os/Handler;
    .locals 0

    .line 206
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCamera2Handler:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    return-object p0
.end method

.method protected getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraDispatchThread:Lcom/arcsoft/camera2/portability/DispatchThread;

    return-object p0
.end method

.method public recycle()V
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mCameraDispatchThread:Lcom/arcsoft/camera2/portability/DispatchThread;

    if-eqz v0, :cond_0

    .line 178
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/DispatchThread;->end()V

    .line 180
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mSoundmaker:Landroid/media/MediaActionSound;

    if-eqz v0, :cond_1

    .line 181
    invoke-virtual {v0}, Landroid/media/MediaActionSound;->release()V

    const/4 v0, 0x0

    .line 182
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mSoundmaker:Landroid/media/MediaActionSound;

    .line 185
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mSoundPlayer:Lcom/arcsoft/camera/utils/SoundPlayer;

    if-eqz p0, :cond_2

    .line 186
    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/SoundPlayer;->release()V

    :cond_2
    return-void
.end method

.method public setCameraDefaultExceptionCallback(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;Landroid/os/Handler;)V
    .locals 0

    return-void
.end method

.method public test()V
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mSoundmaker:Landroid/media/MediaActionSound;

    if-eqz v0, :cond_0

    .line 192
    invoke-virtual {v0}, Landroid/media/MediaActionSound;->release()V

    const/4 v0, 0x0

    .line 193
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->mSoundmaker:Landroid/media/MediaActionSound;

    :cond_0
    return-void
.end method
