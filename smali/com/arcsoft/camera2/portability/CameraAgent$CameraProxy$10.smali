.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$10;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->startPreviewWithCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field final synthetic val$cb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

.field final synthetic val$threadHandler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)V
    .locals 0

    .line 426
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$10;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$10;->val$threadHandler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$10;->val$cb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 429
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$10;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$10;->val$threadHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$10;->val$cb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    invoke-static {v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;->getInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;

    move-result-object p0

    const/16 v1, 0x66

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
