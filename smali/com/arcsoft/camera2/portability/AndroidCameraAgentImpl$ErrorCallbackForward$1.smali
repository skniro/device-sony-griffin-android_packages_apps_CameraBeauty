.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward$1;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;->onError(ILandroid/hardware/Camera;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;

.field final synthetic val$error:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;I)V
    .locals 0

    .line 1347
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;

    iput p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward$1;->val$error:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1350
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;->access$1300(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;

    move-result-object v0

    iget v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward$1;->val$error:I

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;->access$1200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;->onError(ILcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    return-void
.end method
