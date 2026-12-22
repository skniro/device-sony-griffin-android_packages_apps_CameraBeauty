.class Lcom/arcsoft/camera/module/BeautyShotModule$3;
.super Ljava/lang/Object;
.source "BeautyShotModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/BeautyShotModule;->updateCaptureUI(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

.field final synthetic val$bCapturing:Z


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/BeautyShotModule;Z)V
    .locals 0

    .line 705
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iput-boolean p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->val$bCapturing:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 708
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->val$bCapturing:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 709
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0, v2}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    .line 710
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->onCapturing(Z)V

    .line 711
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/PhotoUI;->showSecondIndicators(Z)V

    .line 712
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    .line 713
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/PhotoUI;->hideOrShowFaceView(Z)V

    goto :goto_0

    .line 715
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    .line 716
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/app/CameraAppUI;->onCapturing(Z)V

    .line 717
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->showBottomBar()V

    .line 718
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->showTopBar()V

    .line 719
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    .line 720
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$3;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/PhotoUI;->hideOrShowFaceView(Z)V

    :goto_0
    return-void
.end method
