.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$14;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setJpegOrientation(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field final synthetic val$degrees:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;I)V
    .locals 0

    .line 528
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$14;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iput p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$14;->val$degrees:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 531
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$14;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$14;->val$degrees:I

    const/16 v1, 0x1f7

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
