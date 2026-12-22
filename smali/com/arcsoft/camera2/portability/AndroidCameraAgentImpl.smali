.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.super Lcom/arcsoft/camera2/portability/CameraAgent;
.source "AndroidCameraAgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;,
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;,
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;,
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;,
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;,
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;,
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraStateHolder;,
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;,
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;,
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;,
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraDeviceInfo;
    }
.end annotation


# static fields
.field private static final AE_BRACKET_STRING:Ljava/lang/String; = "AE-Bracket"

.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mArcCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

.field private mArcCameraCharacteristics:Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

.field private final mArcCameraDispatchThread:Lcom/arcsoft/camera2/portability/DispatchThread;

.field private final mArcCameraHandler:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;

.field private final mArcCameraHandlerThread:Landroid/os/HandlerThread;

.field private mCameraExceptionCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

.field private mExceptionCallbackHandler:Landroid/os/Handler;

.field private mSoundmaker:Landroid/media/MediaActionSound;

.field private final mState:Lcom/arcsoft/camera2/portability/CameraStateHolder;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 40
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "AndroidCameraAgentImpl"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method constructor <init>()V
    .locals 3

    .line 57
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/CameraAgent;-><init>()V

    .line 49
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$1;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mCameraExceptionCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

    .line 58
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraStateHolder;

    invoke-direct {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraStateHolder;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mState:Lcom/arcsoft/camera2/portability/CameraStateHolder;

    .line 59
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "Camera Handler Thread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraHandlerThread:Landroid/os/HandlerThread;

    .line 60
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 61
    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraHandler:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;

    .line 62
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mExceptionCallbackHandler:Landroid/os/Handler;

    .line 63
    new-instance v2, Lcom/arcsoft/camera2/portability/DispatchThread;

    invoke-direct {v2, v1, v0}, Lcom/arcsoft/camera2/portability/DispatchThread;-><init>(Landroid/os/Handler;Landroid/os/HandlerThread;)V

    iput-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraDispatchThread:Lcom/arcsoft/camera2/portability/DispatchThread;

    .line 64
    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/DispatchThread;->start()V

    .line 65
    new-instance v0, Landroid/media/MediaActionSound;

    invoke-direct {v0}, Landroid/media/MediaActionSound;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mSoundmaker:Landroid/media/MediaActionSound;

    const/4 v1, 0x0

    .line 66
    invoke-virtual {v0, v1}, Landroid/media/MediaActionSound;->load(I)V

    .line 67
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mSoundmaker:Landroid/media/MediaActionSound;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/media/MediaActionSound;->load(I)V

    return-void
.end method

.method static synthetic access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 39
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    return-object p0
.end method

.method static synthetic access$102(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    return-object p1
.end method

.method static synthetic access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mState:Lcom/arcsoft/camera2/portability/CameraStateHolder;

    return-object p0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraCharacteristics:Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    return-object p0
.end method

.method static synthetic access$302(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraCharacteristics:Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    return-object p1
.end method

.method static synthetic access$500(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mCameraExceptionCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

    return-object p0
.end method

.method static synthetic access$600(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Landroid/os/Handler;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mExceptionCallbackHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$700(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraHandler:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;

    return-object p0
.end method

.method static synthetic access$800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraDispatchThread:Lcom/arcsoft/camera2/portability/DispatchThread;

    return-object p0
.end method

.method static synthetic access$900(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Landroid/media/MediaActionSound;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mSoundmaker:Landroid/media/MediaActionSound;

    return-object p0
.end method


# virtual methods
.method public getCameraDeviceInfo()Lcom/arcsoft/camera2/portability/CameraDeviceInfo;
    .locals 0

    .line 80
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraDeviceInfo;->create()Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraDeviceInfo;

    move-result-object p0

    return-object p0
.end method

.method protected getCameraHandler()Landroid/os/Handler;
    .locals 0

    .line 100
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraHandler:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;

    return-object p0
.end method

.method protected getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraDispatchThread:Lcom/arcsoft/camera2/portability/DispatchThread;

    return-object p0
.end method

.method public recycle()V
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mSoundmaker:Landroid/media/MediaActionSound;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 86
    invoke-virtual {v0}, Landroid/media/MediaActionSound;->release()V

    .line 87
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mSoundmaker:Landroid/media/MediaActionSound;

    :cond_0
    const/4 v0, 0x1

    .line 89
    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->closeCamera(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Z)V

    .line 90
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mArcCameraDispatchThread:Lcom/arcsoft/camera2/portability/DispatchThread;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/DispatchThread;->end()V

    return-void
.end method

.method public setCameraDefaultExceptionCallback(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;Landroid/os/Handler;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mCameraExceptionCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

    monitor-enter v0

    .line 73
    :try_start_0
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mCameraExceptionCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

    .line 74
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->mExceptionCallbackHandler:Landroid/os/Handler;

    .line 75
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
