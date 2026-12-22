.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward$1;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;->onShutter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;)V
    .locals 0

    .line 1410
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1413
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;->access$1700(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;->access$1600(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ShutterCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;->onShutter(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    return-void
.end method
