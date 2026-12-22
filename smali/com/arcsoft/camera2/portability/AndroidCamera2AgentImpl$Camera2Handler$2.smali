.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "AndroidCamera2AgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)V
    .locals 0

    .line 1212
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onActive(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 3

    .line 1215
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onActive session="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1216
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2500(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 1219
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2500(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;->onPreviewStarted()V

    .line 1220
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2502(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    return-void
.end method

.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 0

    .line 1224
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, "Failed to configure the camera for capture"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 3

    .line 1228
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConfigured session="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1229
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2602(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 1230
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->isReprocessable()Z

    move-result p1

    .line 1231
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera bSupportReprocessing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1233
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2700(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1234
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2702(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Z)Z

    .line 1235
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Z

    .line 1236
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    const/16 p1, 0x10

    invoke-static {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2400(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;I)V

    goto :goto_0

    .line 1238
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    const/16 p1, 0x8

    invoke-static {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2400(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;I)V

    :goto_0
    return-void
.end method
