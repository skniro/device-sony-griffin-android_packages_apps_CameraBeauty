.class Lcom/arcsoft/camera/module/PhotoModule$9;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 430
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$9;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapabilitiesChanged()V
    .locals 2

    .line 434
    invoke-static {}, Lcom/arcsoft/camera/module/PhotoModule;->access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "onCapabilitiesChanged"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 435
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$9;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v1, v0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-static {v0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->access$800(Lcom/arcsoft/camera/module/PhotoModule;Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    .line 436
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$9;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$9;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mIsNeedApplyMoreTimeForScene:Z

    if-eqz v0, :cond_0

    .line 437
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$9;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v0}, Lcom/arcsoft/camera/module/PhotoModule;->access$900(Lcom/arcsoft/camera/module/PhotoModule;)V

    .line 438
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$9;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v0}, Lcom/arcsoft/camera/module/PhotoModule;->access$1000(Lcom/arcsoft/camera/module/PhotoModule;)V

    .line 439
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$9;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-virtual {v0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFocusMode()V

    .line 440
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$9;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-virtual {v0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFlashMode()V

    .line 441
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$9;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule$9;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v1, v1, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    .line 442
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$9;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsNeedApplyMoreTimeForScene:Z

    :cond_0
    return-void
.end method
