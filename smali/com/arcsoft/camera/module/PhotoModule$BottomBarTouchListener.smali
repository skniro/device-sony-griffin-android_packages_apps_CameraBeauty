.class Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BottomBarTouchListener"
.end annotation


# instance fields
.field private bClickShutterCapture:Z

.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 490
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 492
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->bClickShutterCapture:Z

    return-void
.end method

.method private isTouchPointInView(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 586
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 587
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    if-ltz v0, :cond_2

    .line 588
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_2

    if-ltz p2, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    sub-int/2addr p1, v2

    if-le p2, p1, :cond_1

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    :goto_0
    return p0
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 496
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    const/4 v1, 0x0

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->waitingForCamera()Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mIsDrawscreen:Z

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 500
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v2, 0x7f0901d1

    if-eq v0, v2, :cond_1

    return v1

    .line 503
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v0, :cond_5

    .line 504
    iput-boolean v3, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->bClickShutterCapture:Z

    .line 506
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p2, p2, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p2

    const-string v0, "pref_camera_countdown_duration_key"

    invoke-virtual {p1, p2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eqz p1, :cond_2

    return v3

    .line 510
    :cond_2
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result p1

    if-eqz p1, :cond_3

    return v3

    .line 513
    :cond_3
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/PhotoModule;->access$1400(Lcom/arcsoft/camera/module/PhotoModule;)V

    .line 514
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    if-nez p1, :cond_4

    .line 515
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1, v3}, Lcom/arcsoft/camera/app/CameraAppUI;->enableFocusUI(Z)V

    .line 516
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p1, v1}, Lcom/arcsoft/camera/module/PhotoModule;->access$1502(Lcom/arcsoft/camera/module/PhotoModule;Z)Z

    .line 517
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/PhotoUI;->getPreviewRect()Landroid/graphics/Rect;

    move-result-object p1

    .line 518
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget p2, p1, Landroid/graphics/Rect;->left:I

    iget v0, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr p2, v0

    div-int/2addr p2, v2

    iget v0, p1, Landroid/graphics/Rect;->top:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, p1

    div-int/2addr v0, v2

    invoke-virtual {p0, p2, v0}, Lcom/arcsoft/camera/module/PhotoModule;->doFocus(II)V

    goto/16 :goto_0

    .line 521
    :cond_4
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0, v3}, Lcom/arcsoft/camera/module/PhotoModule;->access$1502(Lcom/arcsoft/camera/module/PhotoModule;Z)Z

    goto/16 :goto_0

    .line 524
    :cond_5
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->bClickShutterCapture:Z

    if-eqz v0, :cond_8

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v2, :cond_8

    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->isTouchPointInView(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 525
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/PhotoModule;->access$1600(Lcom/arcsoft/camera/module/PhotoModule;)V

    .line 526
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->bClickShutterCapture:Z

    .line 527
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz p1, :cond_6

    .line 528
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {p1}, Lcom/arcsoft/camera/FocusOverlayManager;->cancelAutoFocus()V

    .line 531
    :cond_6
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz p1, :cond_7

    .line 532
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->clearFocusUI()V

    .line 535
    :cond_7
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

    if-nez p1, :cond_b

    .line 536
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->startFaceDetection()V

    goto :goto_0

    .line 538
    :cond_8
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v3, :cond_b

    iget-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->bClickShutterCapture:Z

    if-eqz p1, :cond_b

    .line 539
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 540
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/PhotoModule;->access$1700(Lcom/arcsoft/camera/module/PhotoModule;)Z

    move-result p1

    if-nez p1, :cond_9

    .line 541
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p1, v3}, Lcom/arcsoft/camera/module/PhotoModule;->access$1702(Lcom/arcsoft/camera/module/PhotoModule;Z)Z

    .line 542
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0, v3}, Lcom/arcsoft/camera/module/PhotoModule;->access$700(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    :cond_9
    return v3

    :cond_a
    const-string p1, "capture_s2s"

    .line 547
    invoke-static {p1}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->start(Ljava/lang/String;)V

    .line 548
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/PhotoModule;->access$1600(Lcom/arcsoft/camera/module/PhotoModule;)V

    .line 549
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object p1

    const-string p2, "CAPTURE_BUTTON"

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->setCaptureTrigger(Ljava/lang/String;)V

    .line 550
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-virtual {p1}, Lcom/arcsoft/camera/module/PhotoModule;->onShutterButtonClick()V

    .line 551
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->bClickShutterCapture:Z

    .line 552
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

    if-nez p1, :cond_b

    .line 553
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->startFaceDetection()V

    :cond_b
    :goto_0
    return v3

    :cond_c
    :goto_1
    return v1
.end method
