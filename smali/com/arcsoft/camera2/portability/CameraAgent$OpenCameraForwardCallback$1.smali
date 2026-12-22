.class Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$1;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->onReconnectionFailure(Lcom/arcsoft/camera2/portability/CameraAgent;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

.field final synthetic val$info:Ljava/lang/String;

.field final synthetic val$mgr:Lcom/arcsoft/camera2/portability/CameraAgent;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;Lcom/arcsoft/camera2/portability/CameraAgent;Ljava/lang/String;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$1;->val$mgr:Lcom/arcsoft/camera2/portability/CameraAgent;

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$1;->val$info:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->access$200(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$1;->val$mgr:Lcom/arcsoft/camera2/portability/CameraAgent;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$1;->val$info:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onReconnectionFailure(Lcom/arcsoft/camera2/portability/CameraAgent;Ljava/lang/String;)V

    return-void
.end method
