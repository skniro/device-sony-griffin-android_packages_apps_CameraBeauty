.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Landroid/hardware/Camera$PreviewCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PreviewCbForward"
.end annotation


# instance fields
.field private final mCameraPreviewDataCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;

.field private final mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private mDumpData:Z

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V
    .locals 1

    .line 1456
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1455
    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->mDumpData:Z

    .line 1457
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->mHandler:Landroid/os/Handler;

    .line 1458
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 1459
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->mCameraPreviewDataCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;

    return-void
.end method

.method static synthetic access$2000(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;
    .locals 0

    .line 1451
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->mCameraPreviewDataCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;)Z
    .locals 0

    .line 1451
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->mDumpData:Z

    return p0
.end method

.method static synthetic access$2102(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;Z)Z
    .locals 0

    .line 1451
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->mDumpData:Z

    return p1
.end method

.method static synthetic access$2200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
    .locals 0

    .line 1451
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    return-object p0
.end method

.method public static getNewInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;
    .locals 1

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 1466
    :cond_0
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;

    invoke-direct {v0, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V

    return-object v0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onPreviewFrame([BLandroid/hardware/Camera;)V
    .locals 2

    .line 1471
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 1472
    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;[BLandroid/hardware/Camera;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
