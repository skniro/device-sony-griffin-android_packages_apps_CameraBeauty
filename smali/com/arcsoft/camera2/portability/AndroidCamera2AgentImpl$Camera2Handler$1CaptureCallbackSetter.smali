.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "AndroidCamera2AgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CaptureCallbackSetter"
.end annotation


# instance fields
.field private mIsAlreadyDispatched:Z

.field final synthetic this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

.field final synthetic val$captureAvailableListener:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 655
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;->val$captureAvailableListener:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    const/4 p1, 0x0

    .line 656
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;->mIsAlreadyDispatched:Z

    return-void
.end method

.method private checkCameraAeState(Landroid/hardware/camera2/CaptureResult;)V
    .locals 2

    .line 659
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, " CameraActions.CAPTURE_PHOTO checkAeState"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 660
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;->mIsAlreadyDispatched:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 663
    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;->mIsAlreadyDispatched:Z

    .line 664
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;->val$captureAvailableListener:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    invoke-static {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$1102(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    .line 665
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->access$800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;->monitorControlStates(Landroid/hardware/camera2/CaptureResult;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    .line 682
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string p2, " CameraActions.CAPTURE_PHOTO onCaptureCompleted"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 684
    invoke-direct {p0, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;->checkCameraAeState(Landroid/hardware/camera2/CaptureResult;)V

    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 0

    .line 689
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "CameraActions.CAPTURE_PHOTO onCaptureFailed:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Landroid/hardware/camera2/CaptureFailure;->getReason()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 690
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Auto exposure and capture failed with reason "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Landroid/hardware/camera2/CaptureFailure;->getReason()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onCaptureProgressed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureResult;)V
    .locals 0

    .line 676
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string p2, " CameraActions.CAPTURE_PHOTO onCaptureProgressed"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 677
    invoke-direct {p0, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;->checkCameraAeState(Landroid/hardware/camera2/CaptureResult;)V

    return-void
.end method

.method public onCaptureStarted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V
    .locals 0

    .line 671
    invoke-super/range {p0 .. p6}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureStarted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V

    return-void
.end method
