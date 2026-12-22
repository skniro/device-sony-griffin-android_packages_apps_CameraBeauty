.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$16;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->stopFaceDetection()V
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

    .line 602
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$16;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 605
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$16;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object p0

    const/16 v0, 0x1d0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
