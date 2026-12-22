.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->onPreviewFrame([BLandroid/hardware/Camera;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;

.field final synthetic val$camera:Landroid/hardware/Camera;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;[BLandroid/hardware/Camera;)V
    .locals 0

    .line 1472
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;->val$data:[B

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;->val$camera:Landroid/hardware/Camera;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1475
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->access$2000(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;->val$data:[B

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/nio/ByteBuffer;

    .line 1478
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v3, 0x0

    aput-object v0, v2, v3

    .line 1479
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->access$2100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDumpKpiLog()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1480
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;->val$camera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object v0

    iget v0, v0, Landroid/hardware/Camera$Size;->width:I

    .line 1481
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;->val$camera:Landroid/hardware/Camera;

    invoke-virtual {v4}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v4

    invoke-virtual {v4}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object v4

    iget v4, v4, Landroid/hardware/Camera$Size;->height:I

    .line 1483
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-string/jumbo v7, "yyyyMMddkkmmss"

    invoke-static {v7, v5, v6}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1484
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/arcsoft/camera/ArcGlobalDef;->HDR_YUV_DUMP_PATH:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v7, v1

    const/4 v0, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v7, v0

    const/4 v0, 0x3

    const-string v3, "NV21"

    aput-object v3, v7, v0

    const-string v0, "%s_%dx%d.%s"

    invoke-static {v0, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1485
    invoke-static {v0, v2}, Lcom/arcsoft/camera/utils/FileUtil;->saveByteArrayToFile(Ljava/lang/String;[Ljava/nio/ByteBuffer;)Z

    .line 1486
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;

    invoke-static {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->access$2102(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;Z)Z

    .line 1488
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->access$2000(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;->access$2200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$PreviewCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    move-result-object p0

    const/4 v1, 0x0

    invoke-interface {v0, v2, p0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;->onPreviewFrame([Ljava/nio/ByteBuffer;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)V

    :cond_2
    :goto_0
    return-void
.end method
