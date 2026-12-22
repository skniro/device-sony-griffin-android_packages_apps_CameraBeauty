.class Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$4;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->onDeviceOpenedAlready(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

.field final synthetic val$cameraId:I

.field final synthetic val$info:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;ILjava/lang/String;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$4;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    iput p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$4;->val$cameraId:I

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$4;->val$info:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$4;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->access$200(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    move-result-object v0

    iget v1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$4;->val$cameraId:I

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$4;->val$info:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onDeviceOpenedAlready(ILjava/lang/String;)V

    return-void
.end method
