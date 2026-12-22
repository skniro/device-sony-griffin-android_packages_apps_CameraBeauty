.class Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;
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
    name = "TopBarClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 598
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private clickMirror(Landroid/view/View;)V
    .locals 2

    .line 663
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isMirrorListViewOpen()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 664
    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 665
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->closeMirrorListView(Z)V

    goto :goto_0

    .line 667
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->access$700(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    .line 668
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->access$2002(Lcom/arcsoft/camera/module/PhotoModule;Landroid/view/View;)Landroid/view/View;

    .line 669
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$2300(Lcom/arcsoft/camera/module/PhotoModule;)V

    :goto_0
    return-void
.end method

.method private clickResolution(Landroid/view/View;)V
    .locals 2

    .line 652
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isResolutonListViewOpen()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 653
    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 654
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->closeResolutionListView(Z)V

    goto :goto_0

    .line 656
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->access$700(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    .line 657
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->access$2002(Lcom/arcsoft/camera/module/PhotoModule;Landroid/view/View;)Landroid/view/View;

    .line 658
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$2200(Lcom/arcsoft/camera/module/PhotoModule;)V

    :goto_0
    return-void
.end method

.method private clickTimer(Landroid/view/View;)V
    .locals 2

    .line 641
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isTimerListViewOpen()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 642
    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 643
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->closeTimerListView(Z)V

    goto :goto_0

    .line 645
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->access$700(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    .line 646
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->access$2002(Lcom/arcsoft/camera/module/PhotoModule;Landroid/view/View;)Landroid/view/View;

    .line 647
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$2100(Lcom/arcsoft/camera/module/PhotoModule;)V

    :goto_0
    return-void
.end method

.method private clickTouchCapture(Landroid/view/View;)V
    .locals 2

    .line 674
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isTouchCaptureListViewOpen()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 675
    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 676
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->closeTouchCaptureListView(Z)V

    goto :goto_0

    .line 678
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->access$700(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    .line 679
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->access$2002(Lcom/arcsoft/camera/module/PhotoModule;Landroid/view/View;)Landroid/view/View;

    .line 680
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$2400(Lcom/arcsoft/camera/module/PhotoModule;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 601
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->waitingForCamera()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 605
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v0}, Lcom/arcsoft/camera/module/PhotoModule;->access$1800(Lcom/arcsoft/camera/module/PhotoModule;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 606
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->initExposure()V

    .line 607
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    invoke-virtual {v0}, Lcom/arcsoft/camera/OnScreenHint;->hide()V

    .line 608
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->hideSecondLevelIndicator()V

    .line 609
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    .line 610
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->access$1802(Lcom/arcsoft/camera/module/PhotoModule;Z)Z

    .line 611
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->clickUnlockAEAWB()V

    .line 614
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 633
    :sswitch_0
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->clickTouchCapture(Landroid/view/View;)V

    goto :goto_0

    .line 624
    :sswitch_1
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->clickTimer(Landroid/view/View;)V

    goto :goto_0

    .line 627
    :sswitch_2
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->clickResolution(Landroid/view/View;)V

    goto :goto_0

    .line 630
    :sswitch_3
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->clickMirror(Landroid/view/View;)V

    goto :goto_0

    .line 616
    :sswitch_4
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/arcsoft/camera/module/PhotoModule;->access$700(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    .line 618
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$1900(Lcom/arcsoft/camera/module/PhotoModule;)V

    :cond_2
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f09006b -> :sswitch_4
        0x7f090137 -> :sswitch_3
        0x7f09018d -> :sswitch_2
        0x7f09020d -> :sswitch_1
        0x7f090218 -> :sswitch_0
    .end sparse-switch
.end method
