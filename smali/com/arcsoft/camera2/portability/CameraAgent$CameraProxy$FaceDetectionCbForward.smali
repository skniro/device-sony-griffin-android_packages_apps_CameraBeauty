.class public Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Landroid/hardware/Camera$FaceDetectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FaceDetectionCbForward"
.end annotation


# instance fields
.field private final mCameraFaceDetectionCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;

.field private final mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;)V
    .locals 0

    .line 550
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 551
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;->mHandler:Landroid/os/Handler;

    .line 552
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 553
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;->mCameraFaceDetectionCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;

    return-void
.end method

.method static synthetic access$300(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
    .locals 0

    .line 545
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;->mCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    return-object p0
.end method

.method static synthetic access$400(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;
    .locals 0

    .line 545
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;->mCameraFaceDetectionCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;

    return-object p0
.end method

.method public static getNewInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 558
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;

    invoke-direct {v0, p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onFaceDetection([Landroid/hardware/Camera$Face;Landroid/hardware/Camera;)V
    .locals 1

    .line 565
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;->mHandler:Landroid/os/Handler;

    if-eqz p2, :cond_0

    .line 566
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward$1;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward$1;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;[Landroid/hardware/Camera$Face;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
