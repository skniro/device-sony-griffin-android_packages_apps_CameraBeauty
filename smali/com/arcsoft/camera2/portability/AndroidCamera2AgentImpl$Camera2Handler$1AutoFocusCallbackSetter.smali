.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "AndroidCamera2AgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "AutoFocusCallbackSetter"
.end annotation


# instance fields
.field private mIsAlreadyDispatched:Z

.field final synthetic this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

.field final synthetic val$cameraAFCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 421
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->val$cameraAFCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    const/4 p1, 0x0

    .line 422
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->mIsAlreadyDispatched:Z

    return-void
.end method

.method private checkAfState(Landroid/hardware/camera2/CaptureResult;)V
    .locals 2

    .line 444
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, " CameraActions.ACTION_AUTO_FOCUS deferredCallbackSetter checkAfState()"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 445
    iget-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->mIsAlreadyDispatched:Z

    if-nez v0, :cond_0

    sget-object v0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 446
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->val$cameraAFCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    invoke-static {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$702(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    const/4 v0, 0x1

    .line 447
    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->mIsAlreadyDispatched:Z

    .line 448
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;->monitorControlStates(Landroid/hardware/camera2/CaptureResult;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    .line 426
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string p2, " CameraActions.ACTION_AUTO_FOCUS deferredCallbackSetter onCaptureCompleted()"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 427
    invoke-direct {p0, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->checkAfState(Landroid/hardware/camera2/CaptureResult;)V

    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 1

    .line 438
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Focusing failed with reason "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p3}, Landroid/hardware/camera2/CaptureFailure;->getReason()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 439
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " CameraActions.ACTION_AUTO_FOCUS deferredCallbackSetter onCaptureFailed() :"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p3}, Landroid/hardware/camera2/CaptureFailure;->getReason()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 440
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->val$cameraAFCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    move-result-object p0

    const/4 p2, 0x0

    invoke-interface {p1, p2, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;->onAutoFocus(ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    return-void
.end method

.method public onCaptureProgressed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureResult;)V
    .locals 0

    .line 432
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string p2, " CameraActions.ACTION_AUTO_FOCUS deferredCallbackSetter onCaptureProgressed()"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 433
    invoke-direct {p0, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;->checkAfState(Landroid/hardware/camera2/CaptureResult;)V

    return-void
.end method
