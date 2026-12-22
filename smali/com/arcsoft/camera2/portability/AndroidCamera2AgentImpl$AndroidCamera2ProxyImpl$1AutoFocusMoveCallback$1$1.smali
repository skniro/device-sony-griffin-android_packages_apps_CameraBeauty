.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1$1;
.super Ljava/lang/Object;
.source "AndroidCamera2AgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1;->onAutoFocusMoving(ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1;

.field final synthetic val$cameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field final synthetic val$isMoving:Z


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1;ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    .line 1597
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1$1;->this$3:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1;

    iput-boolean p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1$1;->val$isMoving:Z

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1$1;->val$cameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1600
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1$1;->this$3:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback;->val$cameraAFMoveCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    iget-boolean v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1$1;->val$isMoving:Z

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback$1$1;->val$cameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-interface {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;->onAutoFocusMoving(ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    return-void
.end method
