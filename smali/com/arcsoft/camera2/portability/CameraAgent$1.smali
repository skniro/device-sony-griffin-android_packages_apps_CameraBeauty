.class Lcom/arcsoft/camera2/portability/CameraAgent$1;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent;->closeCamera(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent;

.field final synthetic val$waitDoneBundle:Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent;Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;)V
    .locals 0

    .line 194
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$1;->val$waitDoneBundle:Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 197
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 198
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$1;->val$waitDoneBundle:Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->mUnlockRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
