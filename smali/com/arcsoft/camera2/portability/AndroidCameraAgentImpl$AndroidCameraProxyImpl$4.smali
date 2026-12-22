.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Landroid/hardware/Camera$AutoFocusCallback;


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

.field final synthetic val$backgroundHandler:Landroid/os/Handler;

.field final synthetic val$callback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V
    .locals 0

    .line 1054
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4;->val$backgroundHandler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4;->val$callback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAutoFocus(ZLandroid/hardware/Camera;)V
    .locals 1

    .line 1057
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

    iget-object p2, p2, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result p2

    const/16 v0, 0x10

    if-eq p2, v0, :cond_0

    .line 1058
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p2

    const-string v0, "onAutoFocus callback returning when not focusing"

    invoke-static {p2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 1060
    :cond_0
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

    iget-object p2, p2, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object p2

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V

    .line 1062
    :goto_0
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4;->val$backgroundHandler:Landroid/os/Handler;

    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4$1;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4;Z)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
