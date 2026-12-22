.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$9;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->startPreview()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    .line 414
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$9;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 417
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$9;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object p0

    const/16 v0, 0x66

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
