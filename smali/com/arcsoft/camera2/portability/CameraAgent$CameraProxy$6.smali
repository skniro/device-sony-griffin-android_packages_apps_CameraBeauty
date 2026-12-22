.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$6;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setBurstRepeating(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field final synthetic val$burstRepeatingOn:Z


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Z)V
    .locals 0

    .line 370
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$6;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iput-boolean p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$6;->val$burstRepeatingOn:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 373
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$6;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$6;->val$burstRepeatingOn:Z

    const/4 v1, 0x0

    const/16 v2, 0x25d

    invoke-virtual {v0, v2, p0, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
