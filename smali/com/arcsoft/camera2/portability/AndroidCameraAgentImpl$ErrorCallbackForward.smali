.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Landroid/hardware/Camera$ErrorCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ErrorCallbackForward"
.end annotation


# instance fields
.field private final mArcCameraErrorCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;

.field private final mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private final mBackgroundHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V
    .locals 0

    .line 1331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1332
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;->mBackgroundHandler:Landroid/os/Handler;

    .line 1333
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 1334
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;->mArcCameraErrorCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;

    return-void
.end method

.method static synthetic access$1200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
    .locals 0

    .line 1326
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;
    .locals 0

    .line 1326
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;->mArcCameraErrorCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;

    return-object p0
.end method

.method public static getNewInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 1339
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;

    invoke-direct {v0, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onError(ILandroid/hardware/Camera;)V
    .locals 1

    .line 1346
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;->mBackgroundHandler:Landroid/os/Handler;

    if-eqz p2, :cond_0

    .line 1347
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward$1;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
