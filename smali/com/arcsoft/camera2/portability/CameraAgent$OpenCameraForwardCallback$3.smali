.class Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$3;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->onDeviceOpenFailure(ILjava/lang/String;)V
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

    .line 91
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$3;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    iput p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$3;->val$cameraId:I

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$3;->val$info:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$3;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->access$200(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    move-result-object v0

    iget v1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$3;->val$cameraId:I

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$3;->val$info:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onDeviceOpenFailure(ILjava/lang/String;)V

    return-void
.end method
