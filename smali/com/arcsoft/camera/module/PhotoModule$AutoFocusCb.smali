.class final Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AutoFocusCb"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 1307
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;Lcom/arcsoft/camera/module/PhotoModule$1;)V
    .locals 0

    .line 1307
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    return-void
.end method


# virtual methods
.method public onAutoFocus(ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 4

    .line 1310
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-boolean p2, p2, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    if-nez p2, :cond_1

    .line 1311
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-wide v2, v2, Lcom/arcsoft/camera/module/PhotoModule;->mFocusStartTime:J

    sub-long/2addr v0, v2

    iput-wide v0, p2, Lcom/arcsoft/camera/module/PhotoModule;->mAutoFocusTime:J

    .line 1312
    invoke-static {}, Lcom/arcsoft/camera/module/PhotoModule;->access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mAutoFocusTime = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-wide v1, v1, Lcom/arcsoft/camera/module/PhotoModule;->mAutoFocusTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms, focused = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1313
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraState(I)V

    .line 1314
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-boolean p2, p2, Lcom/arcsoft/camera/module/PhotoModule;->mbLock3A:Z

    if-eqz p2, :cond_0

    .line 1315
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iput-boolean p1, p2, Lcom/arcsoft/camera/module/PhotoModule;->mbLock3A:Z

    .line 1316
    :cond_0
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p2, p2, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mbLock3A:Z

    const/4 v1, 0x0

    invoke-virtual {p2, p1, v0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->onAutoFocus(ZZZ)V

    .line 1317
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->autoFocusFinished()V

    :cond_1
    return-void
.end method
