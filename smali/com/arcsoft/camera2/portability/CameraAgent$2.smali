.class Lcom/arcsoft/camera2/portability/CameraAgent$2;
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


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent;)V
    .locals 0

    .line 202
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$2;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$2;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 206
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$2;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent;->getCameraHandler()Landroid/os/Handler;

    move-result-object p0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
