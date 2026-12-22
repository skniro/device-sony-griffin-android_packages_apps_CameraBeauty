.class Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StorageUpdateListener"
.end annotation


# instance fields
.field bottomBar:Lcom/arcsoft/camera/ui/BottomBar;

.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 695
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 696
    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->bottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    return-void
.end method


# virtual methods
.method public onStorageUpdateDone(J)V
    .locals 3

    const-wide/32 v0, 0x2faf080

    cmp-long p1, p1, v0

    if-gtz p1, :cond_0

    .line 700
    invoke-static {}, Lcom/arcsoft/camera/module/PhotoModule;->access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, "Storage issue, ignore the start request"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 705
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getCurrentModuleIndex()I

    move-result p1

    .line 706
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p2, p2, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0a001c

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p2

    .line 707
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0009

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eq p1, p2, :cond_4

    .line 709
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    .line 710
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-virtual {v0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraFrontFacing()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "pref_video_quality_front_key"

    goto :goto_0

    :cond_1
    const-string v0, "pref_video_quality_back_key"

    :goto_0
    const-string v1, "default_scope"

    invoke-virtual {p1, v1, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    .line 714
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 716
    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 720
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v1, v1, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_video_record_timer_key"

    invoke-virtual {p1, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eqz p1, :cond_3

    add-int/lit16 v0, v0, 0x3e8

    .line 725
    :cond_3
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mCameraId:I

    invoke-static {p1, v0}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    .line 728
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0, p2}, Lcom/arcsoft/camera/app/AppController;->onModeSelected(I)V

    goto :goto_2

    .line 730
    :cond_4
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/AppController;->onModeSelected(I)V

    :goto_2
    return-void
.end method
