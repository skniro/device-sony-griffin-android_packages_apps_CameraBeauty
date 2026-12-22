.class Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$5;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->onCameraDisabled(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

.field final synthetic val$cameraId:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;I)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$5;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    iput p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$5;->val$cameraId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$5;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->access$200(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    move-result-object v0

    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$5;->val$cameraId:I

    invoke-interface {v0, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onCameraDisabled(I)V

    return-void
.end method
