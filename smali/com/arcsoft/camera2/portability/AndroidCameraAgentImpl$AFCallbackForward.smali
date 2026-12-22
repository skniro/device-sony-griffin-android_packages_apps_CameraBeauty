.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Landroid/hardware/Camera$AutoFocusCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AFCallbackForward"
.end annotation


# instance fields
.field private final mArcCameraAFCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

.field private final mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private final mBackgroundHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V
    .locals 0

    .line 1300
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1301
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;->mBackgroundHandler:Landroid/os/Handler;

    .line 1302
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 1303
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;->mArcCameraAFCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    return-void
.end method

.method static synthetic access$1000(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
    .locals 0

    .line 1295
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;
    .locals 0

    .line 1295
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;->mArcCameraAFCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    return-object p0
.end method

.method public static getNewInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 1308
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;

    invoke-direct {v0, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onAutoFocus(ZLandroid/hardware/Camera;)V
    .locals 1

    .line 1315
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;->mBackgroundHandler:Landroid/os/Handler;

    if-eqz p2, :cond_0

    .line 1316
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward$1;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFCallbackForward;Z)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
