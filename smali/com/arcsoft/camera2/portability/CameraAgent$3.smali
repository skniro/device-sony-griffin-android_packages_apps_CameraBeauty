.class Lcom/arcsoft/camera2/portability/CameraAgent$3;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent;->openCamera(Landroid/os/Handler;ILcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent;

.field final synthetic val$camId:I

.field final synthetic val$cameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

.field final synthetic val$threadHandler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent;ILandroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$3;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent;

    iput p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$3;->val$camId:I

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/CameraAgent$3;->val$threadHandler:Landroid/os/Handler;

    iput-object p4, p0, Lcom/arcsoft/camera2/portability/CameraAgent$3;->val$cameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 233
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$3;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget v1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$3;->val$camId:I

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$3;->val$threadHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$3;->val$cameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    invoke-static {v2, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->getInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    move-result-object p0

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3, p0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
