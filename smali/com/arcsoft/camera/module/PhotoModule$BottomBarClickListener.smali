.class Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BottomBarClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 448
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 451
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->waitingForCamera()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 462
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 476
    :sswitch_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$1300(Lcom/arcsoft/camera/module/PhotoModule;)V

    goto :goto_0

    .line 479
    :sswitch_1
    invoke-static {}, Lcom/arcsoft/camera/module/PhotoModule;->access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string v0, "shutter button clicked"

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 480
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object p1

    const-string v0, "CAPTURE_BUTTON"

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->setCaptureTrigger(Ljava/lang/String;)V

    .line 481
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onShutterButtonClick()V

    goto :goto_0

    .line 464
    :sswitch_2
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$1100(Lcom/arcsoft/camera/module/PhotoModule;)V

    goto :goto_0

    .line 470
    :sswitch_3
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->onBackPressed()Z

    move-result p1

    if-nez p1, :cond_1

    .line 471
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object p1

    const-string v0, "N/A(Empty)"

    const-string v1, "OTHER"

    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->launchSonyCameraAppModes(Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getActivity()Landroid/app/Activity;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 467
    :sswitch_4
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$1200(Lcom/arcsoft/camera/module/PhotoModule;)V

    :cond_1
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x8000001 -> :sswitch_4
        0x7f090058 -> :sswitch_3
        0x7f090189 -> :sswitch_2
        0x7f0901d1 -> :sswitch_1
        0x7f09020c -> :sswitch_0
    .end sparse-switch
.end method
