.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward$1;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;->onAutoFocusMoving(ZLandroid/hardware/Camera;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;

.field final synthetic val$moving:Z


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;Z)V
    .locals 0

    .line 1379
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;

    iput-boolean p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward$1;->val$moving:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1382
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;->access$1500(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    move-result-object v0

    iget-boolean v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward$1;->val$moving:Z

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;->access$1400(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AFMoveCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;->onAutoFocusMoving(ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    return-void
.end method
