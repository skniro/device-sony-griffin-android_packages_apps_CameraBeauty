.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Landroid/hardware/Camera$AutoFocusMoveCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AFMoveCbForward"
.end annotation


# instance fields
.field private final mCameraAFMoveCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

.field private final mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;)V
    .locals 0

    .line 1363
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1364
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;->mHandler:Landroid/os/Handler;

    .line 1365
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 1366
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;->mCameraAFMoveCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    return-void
.end method

.method static synthetic access$1400(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
    .locals 0

    .line 1358
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;
    .locals 0

    .line 1358
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;->mCameraAFMoveCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    return-object p0
.end method

.method public static getNewInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;)Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 1371
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;

    invoke-direct {v0, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onAutoFocusMoving(ZLandroid/hardware/Camera;)V
    .locals 1

    .line 1378
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;->mHandler:Landroid/os/Handler;

    if-eqz p2, :cond_0

    .line 1379
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward$1;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;Z)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
