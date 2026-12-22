.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$1;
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

    .line 1648
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$1;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1651
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$1;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;->val$cameraPictureCallbackRaw:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;

    if-eqz v0, :cond_0

    .line 1652
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$1;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;->val$cameraPictureCallbackRaw:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$1;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    iget-object v1, v1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;->onCaptureCompleted(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    .line 1654
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$1;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;->val$cameraPictureCallbackJPEG:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;

    if-eqz v0, :cond_1

    .line 1655
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$1;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;->val$cameraPictureCallbackJPEG:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx$1;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    invoke-interface {v0, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;->onCaptureCompleted(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    :cond_1
    return-void
.end method
