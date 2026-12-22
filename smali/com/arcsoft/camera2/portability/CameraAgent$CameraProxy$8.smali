.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$8;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewTextureSync(Landroid/graphics/SurfaceTexture;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field final synthetic val$texture:Landroid/graphics/SurfaceTexture;

.field final synthetic val$waitDoneBundle:Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/graphics/SurfaceTexture;Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;)V
    .locals 0

    .line 402
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$8;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$8;->val$texture:Landroid/graphics/SurfaceTexture;

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$8;->val$waitDoneBundle:Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 405
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$8;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$8;->val$texture:Landroid/graphics/SurfaceTexture;

    const/16 v2, 0x65

    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 406
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$8;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$8;->val$waitDoneBundle:Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->mUnlockRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
