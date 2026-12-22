.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$1;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->reconnect(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field final synthetic val$cameraOpenCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

.field final synthetic val$threadHandler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V
    .locals 0

    .line 299
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$1;->val$threadHandler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$1;->val$cameraOpenCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 302
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraId()I

    move-result v1

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$1;->val$threadHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$1;->val$cameraOpenCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    invoke-static {v2, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->getInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    move-result-object p0

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3, p0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
