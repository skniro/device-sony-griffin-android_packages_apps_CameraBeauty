.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$13;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setDisplayOrientation(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field final synthetic val$capture:Z

.field final synthetic val$degrees:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;IZ)V
    .locals 0

    .line 519
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$13;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iput p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$13;->val$degrees:I

    iput-boolean p3, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$13;->val$capture:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 522
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$13;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget v1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$13;->val$degrees:I

    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$13;->val$capture:Z

    const/16 v2, 0x1f6

    invoke-virtual {v0, v2, v1, p0}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
