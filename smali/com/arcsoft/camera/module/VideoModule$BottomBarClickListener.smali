.class Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;
.super Ljava/lang/Object;
.source "VideoModule.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/VideoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BottomBarClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/VideoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private clickRecord()V
    .locals 4

    .line 270
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    .line 272
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {v0}, Lcom/arcsoft/camera/module/VideoModule;->closePage()V

    .line 274
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCurrentModuleIndex()I

    move-result v0

    .line 275
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object v1, v1, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a001c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 276
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object v2, v2, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a0009

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    if-eq v0, v1, :cond_0

    .line 279
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0, v1}, Lcom/arcsoft/camera/app/AppController;->onModeSelected(I)V

    goto :goto_0

    .line 281
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0, v2}, Lcom/arcsoft/camera/app/AppController;->onModeSelected(I)V

    :goto_0
    return-void
.end method

.method private switchCamera()V
    .locals 2

    .line 261
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-nez v0, :cond_0

    const-string v0, "switch camera"

    .line 262
    invoke-static {v0}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->start(Ljava/lang/String;)V

    .line 263
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->freezeScreenUntilPreviewReady()V

    .line 264
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->backupZoomValue(F)V

    .line 265
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->switchCamera()V

    :cond_0
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 233
    invoke-static {}, Lcom/arcsoft/camera/module/VideoModule;->access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " normal click  111"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 234
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->waitingForCamera()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 237
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 238
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-wide v2, v2, Lcom/arcsoft/camera/module/VideoModule;->mClickedTime:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    .line 239
    invoke-static {}, Lcom/arcsoft/camera/module/VideoModule;->access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " click too quick"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 242
    :cond_1
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iput-wide v0, v2, Lcom/arcsoft/camera/module/VideoModule;->mClickedTime:J

    .line 243
    invoke-static {}, Lcom/arcsoft/camera/module/VideoModule;->access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " normal click"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 245
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09006b

    if-eq p1, v0, :cond_3

    const v0, 0x7f090189

    if-eq p1, v0, :cond_2

    goto :goto_0

    .line 247
    :cond_2
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->clickRecord()V

    goto :goto_0

    .line 250
    :cond_3
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p1}, Lcom/arcsoft/camera/module/VideoModule;->closePage()V

    .line 252
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;->switchCamera()V

    :cond_4
    :goto_0
    return-void
.end method
