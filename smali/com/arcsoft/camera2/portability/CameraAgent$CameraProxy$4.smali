.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$4;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field final synthetic val$texture:Landroid/graphics/SurfaceTexture;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 352
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$4;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$4;->val$texture:Landroid/graphics/SurfaceTexture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 355
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$4;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$4;->val$texture:Landroid/graphics/SurfaceTexture;

    const/16 v1, 0x65

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
