.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;
.super Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;
.source "AndroidCamera2AgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CameraResultStateCallbackEx"
.end annotation


# instance fields
.field private mCameraLastAfFrameNumber:J

.field private mCameraLastAfState:I

.field private mLastAeFrameNumber:J

.field final synthetic this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)V
    .locals 2

    .line 1278
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$1;)V

    const-wide/16 v0, -0x1

    .line 1279
    iput-wide v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mLastAeFrameNumber:J

    .line 1280
    iput-wide v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mCameraLastAfFrameNumber:J

    const/4 p1, -0x1

    .line 1281
    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mCameraLastAfState:I

    return-void
.end method


# virtual methods
.method public monitorControlStates(Landroid/hardware/camera2/CaptureResult;)V
    .locals 11

    .line 1297
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$3000(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Landroid/hardware/camera2/CaptureResult;)V

    .line 1298
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 1299
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1300
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->access$3102(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;I)I

    .line 1303
    :cond_0
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 1304
    sget-object v2, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v2}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-eqz v2, :cond_1

    .line 1305
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1306
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->access$3202(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;J)J

    .line 1309
    :cond_1
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "monitorControlStates iso = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " exposureTime = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "-->"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1311
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-eqz v0, :cond_2

    .line 1312
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 1313
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v2, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->access$3302(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;F)F

    :cond_2
    const/4 v0, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_7

    .line 1322
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1323
    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureResult;->getFrameNumber()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mCameraLastAfFrameNumber:J

    cmp-long v6, v6, v8

    if-lez v6, :cond_7

    .line 1324
    iget v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mCameraLastAfState:I

    if-eq v1, v6, :cond_3

    move v6, v5

    goto :goto_0

    :cond_3
    move v6, v3

    .line 1325
    :goto_0
    iput v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mCameraLastAfState:I

    .line 1326
    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureResult;->getFrameNumber()J

    move-result-wide v7

    iput-wide v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mCameraLastAfFrameNumber:J

    if-eq v1, v5, :cond_5

    if-eq v1, v2, :cond_5

    if-eq v1, v0, :cond_4

    const/4 v7, 0x5

    if-eq v1, v7, :cond_4

    const/4 v7, 0x6

    if-eq v1, v7, :cond_5

    goto :goto_2

    .line 1340
    :cond_4
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$700(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 1341
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$700(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    move-result-object v1

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v6}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    move-result-object v6

    invoke-interface {v1, v5, v6}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;->onAutoFocus(ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    .line 1342
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v1, v4}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$702(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    goto :goto_2

    :cond_5
    if-eqz v6, :cond_7

    .line 1332
    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v6}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$3400(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    move-result-object v6

    if-eqz v6, :cond_7

    .line 1333
    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v6}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$3400(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    move-result-object v6

    if-ne v1, v5, :cond_6

    move v1, v5

    goto :goto_1

    :cond_6
    move v1, v3

    :goto_1
    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v7}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    move-result-object v7

    invoke-interface {v6, v1, v7}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;->onAutoFocusMoving(ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    .line 1352
    :cond_7
    :goto_2
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_a

    .line 1355
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 1356
    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureResult;->getFrameNumber()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mLastAeFrameNumber:J

    cmp-long v7, v7, v9

    if-lez v7, :cond_a

    .line 1357
    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v7, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$3502(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;I)I

    .line 1358
    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureResult;->getFrameNumber()J

    move-result-wide v7

    iput-wide v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mLastAeFrameNumber:J

    .line 1359
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    iget-object p1, p1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)I

    move-result p1

    const/16 v1, 0x1e

    if-le p1, v1, :cond_8

    move v6, v2

    :cond_8
    if-eq v6, v2, :cond_9

    const/4 p1, 0x3

    if-eq v6, p1, :cond_9

    if-eq v6, v0, :cond_9

    .line 1400
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$1100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 1401
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3608(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)I

    goto/16 :goto_5

    .line 1367
    :cond_9
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$1100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 1368
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    iget-object p1, p1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {p1, v3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3602(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;I)I

    .line 1374
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$3700(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Landroid/media/ImageReader;

    move-result-object p1

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$1100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-virtual {p1, v0, v1}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 1381
    :try_start_0
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$1900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$1500(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v1

    new-array v5, v5, [Landroid/view/Surface;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {v6}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$3700(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Landroid/media/ImageReader;

    move-result-object v6

    invoke-virtual {v6}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-virtual {v0, v1, v2, v5}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    .line 1382
    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$1100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    .line 1381
    invoke-virtual {p1, v0, v1, v2}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    .line 1386
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    const/16 v0, 0x10

    invoke-static {p1, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$2400(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;I)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_0
    move-exception p1

    .line 1392
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_3

    :catch_1
    move-exception p1

    .line 1390
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1394
    :goto_3
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p0, v4}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$1102(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    goto :goto_5

    :catch_2
    move-exception p1

    .line 1388
    :try_start_2
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Unable to initiate capture"

    invoke-static {v0, v1, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    .line 1394
    :goto_4
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p0, v4}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$1102(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    .line 1395
    throw p1

    :cond_a
    :goto_5
    return-void
.end method

.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    .line 1290
    invoke-virtual {p0, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->monitorControlStates(Landroid/hardware/camera2/CaptureResult;)V

    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 1

    .line 1419
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Capture attempt failed with reason "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Landroid/hardware/camera2/CaptureFailure;->getReason()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1421
    invoke-virtual {p3}, Landroid/hardware/camera2/CaptureFailure;->getReason()I

    move-result p0

    if-eqz p0, :cond_1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const-string p0, "CaptureFailure.REASON_FLUSHED"

    goto :goto_0

    :cond_1
    const-string p0, "CaptureFailure.REASON_ERROR"

    .line 1431
    :goto_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "hehe onCaptureFailed[wasImageCaptured-"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p3}, Landroid/hardware/camera2/CaptureFailure;->wasImageCaptured()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "]: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onCaptureProgressed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureResult;)V
    .locals 0

    .line 1285
    invoke-virtual {p0, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->monitorControlStates(Landroid/hardware/camera2/CaptureResult;)V

    return-void
.end method

.method public resetCameraState()V
    .locals 2

    const/4 v0, -0x1

    .line 1411
    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mCameraLastAfState:I

    const-wide/16 v0, -0x1

    .line 1412
    iput-wide v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mCameraLastAfFrameNumber:J

    .line 1413
    iput-wide v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;->mLastAeFrameNumber:J

    return-void
.end method
