.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$18;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettingsHelper(Lcom/arcsoft/camera2/portability/CameraSettings;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field final synthetic val$settingsCopy:Lcom/arcsoft/camera2/portability/CameraSettings;

.field final synthetic val$statesToAwait:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;ILcom/arcsoft/camera2/portability/CameraSettings;)V
    .locals 0

    .line 700
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$18;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iput p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$18;->val$statesToAwait:I

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$18;->val$settingsCopy:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 703
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$18;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraState()Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    iget v1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$18;->val$statesToAwait:I

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->waitForCameraStates(I)Z

    .line 704
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$18;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$18;->val$settingsCopy:Lcom/arcsoft/camera2/portability/CameraSettings;

    const/16 v1, 0xcc

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
