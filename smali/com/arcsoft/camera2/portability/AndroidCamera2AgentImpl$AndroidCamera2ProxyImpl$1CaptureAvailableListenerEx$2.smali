.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$2;
.super Ljava/lang/Object;
.source "AndroidCamera2AgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;->onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;)V
    .locals 0

    .line 1661
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$2;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1665
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$2;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->access$4100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1667
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$2;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$4200(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera/utils/SoundPlayer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/utils/SoundPlayer;->play(I)V

    .line 1669
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$2;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;->val$cameraShutterCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$2;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    invoke-interface {v0, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;->onShutter(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    return-void
.end method
