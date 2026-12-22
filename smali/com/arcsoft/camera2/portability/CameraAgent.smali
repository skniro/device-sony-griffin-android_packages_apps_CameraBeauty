.class public abstract Lcom/arcsoft/camera2/portability/CameraAgent;
.super Ljava/lang/Object;
.source "CameraAgent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;,
        Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;,
        Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;,
        Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;,
        Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;,
        Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;,
        Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;,
        Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;,
        Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallbackEx;,
        Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;,
        Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;,
        Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;,
        Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;,
        Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;,
        Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;,
        Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;,
        Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;
    }
.end annotation


# static fields
.field public static final CAMERA_OPERATION_TIMEOUT_MS:J = 0xbb8L

.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "CamAgnt"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/CameraAgent;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 20
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraAgent;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method


# virtual methods
.method public closeCamera(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Z)V
    .locals 6

    .line 191
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraAgent;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "closeCamera: camera="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 193
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->NewInstance()Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    move-result-object p1

    .line 194
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$1;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$1;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent;Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;)V

    iget-object v2, p1, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->mWaitLock:Ljava/lang/Object;

    const-wide/16 v3, 0xbb8

    const-string v5, "camera release"

    invoke-virtual/range {v0 .. v5}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJobSync(Lcom/arcsoft/camera/systemmgr/MyRunable;Ljava/lang/Object;JLjava/lang/String;)V

    goto :goto_0

    .line 202
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object p1

    new-instance p2, Lcom/arcsoft/camera2/portability/CameraAgent$2;

    invoke-direct {p2, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$2;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent;)V

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    :goto_0
    return-void
.end method

.method public abstract getCameraDeviceInfo()Lcom/arcsoft/camera2/portability/CameraDeviceInfo;
.end method

.method protected abstract getCameraHandler()Landroid/os/Handler;
.end method

.method protected abstract getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;
.end method

.method public openCamera(Landroid/os/Handler;ILcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V
    .locals 2

    .line 230
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$3;

    invoke-direct {v1, p0, p2, p1, p3}, Lcom/arcsoft/camera2/portability/CameraAgent$3;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent;ILandroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public abstract recycle()V
.end method

.method public abstract setCameraDefaultExceptionCallback(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;Landroid/os/Handler;)V
.end method
