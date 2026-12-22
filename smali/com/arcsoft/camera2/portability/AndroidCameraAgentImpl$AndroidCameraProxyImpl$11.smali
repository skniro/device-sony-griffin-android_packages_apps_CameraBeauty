.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$11;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->setErrorCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

.field final synthetic val$backgroundHandler:Landroid/os/Handler;

.field final synthetic val$callback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V
    .locals 0

    .line 1146
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$11;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$11;->val$backgroundHandler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$11;->val$callback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1149
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$11;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$700(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$11;->val$backgroundHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$11;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$11;->val$callback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;

    invoke-static {v1, v2, p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;->getNewInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ErrorCallbackForward;

    move-result-object p0

    const/16 v1, 0x1d3

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
