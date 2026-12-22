.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward$1;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;->onFaceDetection([Landroid/hardware/Camera$Face;Landroid/hardware/Camera;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;

.field final synthetic val$faces:[Landroid/hardware/Camera$Face;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;[Landroid/hardware/Camera$Face;)V
    .locals 0

    .line 566
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward$1;->val$faces:[Landroid/hardware/Camera$Face;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 569
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;->access$400(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward$1;->val$faces:[Landroid/hardware/Camera$Face;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;->access$300(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;->onFaceDetection([Landroid/hardware/Camera$Face;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    return-void
.end method
