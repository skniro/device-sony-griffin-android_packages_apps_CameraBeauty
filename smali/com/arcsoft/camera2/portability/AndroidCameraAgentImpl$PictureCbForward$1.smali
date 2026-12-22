.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward$1;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;->onPictureTaken([BLandroid/hardware/Camera;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;[B)V
    .locals 0

    .line 1441
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward$1;->val$data:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1444
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;->access$1900(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward$1;->val$data:[B

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;->access$1800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PictureCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    move-result-object p0

    const/4 v2, 0x0

    invoke-interface {v0, v1, p0, v2}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;->onPictureTaken([BLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)V

    return-void
.end method
