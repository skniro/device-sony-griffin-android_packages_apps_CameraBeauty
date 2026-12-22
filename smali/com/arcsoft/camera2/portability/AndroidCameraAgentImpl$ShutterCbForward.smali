.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Landroid/hardware/Camera$ShutterCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ShutterCbForward"
.end annotation


# instance fields
.field private final mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private final mCameraShutterCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;)V
    .locals 0

    .line 1394
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1395
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;->mHandler:Landroid/os/Handler;

    .line 1396
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 1397
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;->mCameraShutterCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;

    return-void
.end method

.method static synthetic access$1600(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
    .locals 0

    .line 1389
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;
    .locals 0

    .line 1389
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;->mCameraShutterCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;

    return-object p0
.end method

.method public static getNewInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;)Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 1402
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;

    invoke-direct {v0, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onShutter()V
    .locals 2

    .line 1409
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 1410
    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward$1;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
