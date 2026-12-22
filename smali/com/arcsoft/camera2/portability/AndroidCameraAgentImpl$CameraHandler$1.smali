.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$1;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;

.field final synthetic val$e:Ljava/lang/RuntimeException;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;Ljava/lang/RuntimeException;)V
    .locals 0

    .line 688
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$1;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$1;->val$e:Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 691
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$1;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$500(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$1;->val$e:Ljava/lang/RuntimeException;

    invoke-interface {v0, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;->onCameraException(Ljava/lang/RuntimeException;)V

    return-void
.end method
