.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$17;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->updateCapabilities(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field final synthetic val$cb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

.field final synthetic val$handler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;)V
    .locals 0

    .line 640
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$17;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$17;->val$handler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$17;->val$cb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 643
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$17;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$17;->val$handler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$17;->val$cb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

    invoke-static {v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;->getNewInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;

    move-result-object p0

    const/16 v1, 0x25a

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
