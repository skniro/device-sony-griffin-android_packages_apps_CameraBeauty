.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$5;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->autoFocus(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

.field final synthetic val$autoFocusCallback:Landroid/hardware/Camera$AutoFocusCallback;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/hardware/Camera$AutoFocusCallback;)V
    .locals 0

    .line 1071
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$5;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$5;->val$autoFocusCallback:Landroid/hardware/Camera$AutoFocusCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1074
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$5;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->waitForCameraStates(I)Z

    .line 1075
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$5;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$700(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$5;->val$autoFocusCallback:Landroid/hardware/Camera$AutoFocusCallback;

    const/16 v1, 0x12d

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
