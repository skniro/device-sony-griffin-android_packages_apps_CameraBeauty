.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Landroid/hardware/Camera$PictureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PictureCbForward"
.end annotation


# instance fields
.field private final mCameraPictureCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;

.field private final mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V
    .locals 0

    .line 1425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1426
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;->mHandler:Landroid/os/Handler;

    .line 1427
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 1428
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;->mCameraPictureCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;

    return-void
.end method

.method static synthetic access$1800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
    .locals 0

    .line 1420
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;
    .locals 0

    .line 1420
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;->mCameraPictureCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;

    return-object p0
.end method

.method public static getNewInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 1433
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;

    invoke-direct {v0, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onPictureTaken([BLandroid/hardware/Camera;)V
    .locals 1

    .line 1440
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;->mHandler:Landroid/os/Handler;

    if-eqz p2, :cond_0

    .line 1441
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward$1;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;[B)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
