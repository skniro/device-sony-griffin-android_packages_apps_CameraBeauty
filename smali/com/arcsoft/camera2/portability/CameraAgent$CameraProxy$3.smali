.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$3;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->lock()V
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

    .line 329
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$3;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 332
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$3;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object p0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
