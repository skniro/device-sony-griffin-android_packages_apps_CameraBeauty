.class Lcom/arcsoft/camera/module/PhotoModule$6;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;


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

    .line 380
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$6;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Ljava/lang/Object;I)V
    .locals 3

    .line 384
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$6;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/arcsoft/camera/module/PhotoModule;->access$700(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    .line 385
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$6;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p2, p2, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p2

    .line 386
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$6;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->isFrontCamera()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "pref_camera_picturesize_front_key"

    goto :goto_0

    :cond_0
    const-string v0, "pref_camera_picturesize_back_key"

    .line 387
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule$6;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v1, v1, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 388
    check-cast p1, Ljava/lang/String;

    const-string v2, "default_scope"

    invoke-virtual {p2, v2, v0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 389
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 390
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$6;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->isFaceDetectionSupported()Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 391
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$6;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/PhotoUI;->onStopFaceDetection()V

    .line 392
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$6;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptor:Lcom/arcsoft/camera/facial/FacialAdaptor;

    invoke-virtual {p1}, Lcom/arcsoft/camera/facial/FacialAdaptor;->stopFaceDetection()V

    .line 393
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$6;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iput-boolean p2, p1, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    .line 395
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$6;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->blackPreviewWhenResolutionChange()V

    .line 396
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$6;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iput-boolean p2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsDrawscreen:Z

    :cond_2
    return-void
.end method
