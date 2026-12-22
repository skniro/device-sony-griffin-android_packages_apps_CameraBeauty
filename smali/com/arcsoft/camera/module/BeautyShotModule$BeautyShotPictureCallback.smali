.class final Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;
.super Ljava/lang/Object;
.source "BeautyShotModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/BeautyShotModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "BeautyShotPictureCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/BeautyShotModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/BeautyShotModule;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    return-void
.end method

.method public onPictureTaken([BLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)V
    .locals 1

    .line 170
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/arcsoft/camera/module/BeautyShotModule;->mIsCapturing:Z

    .line 171
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/BeautyShotModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz p1, :cond_0

    .line 172
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/BeautyShotModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {p1}, Lcom/arcsoft/camera/FocusOverlayManager;->cancelAutoFocus()V

    .line 175
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$1000(Lcom/arcsoft/camera/module/BeautyShotModule;)Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 176
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$1000(Lcom/arcsoft/camera/module/BeautyShotModule;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {v0}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$1100(Lcom/arcsoft/camera/module/BeautyShotModule;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 179
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/PhotoUI;->setProcessBarVisibility(I)V

    .line 180
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-boolean p1, p1, Lcom/arcsoft/camera/module/BeautyShotModule;->mPaused:Z

    if-eqz p1, :cond_2

    .line 181
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {p0, p2}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$1200(Lcom/arcsoft/camera/module/BeautyShotModule;Z)V

    return-void

    .line 185
    :cond_2
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$1300(Lcom/arcsoft/camera/module/BeautyShotModule;)V

    .line 228
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$1400(Lcom/arcsoft/camera/module/BeautyShotModule;)Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;

    move-result-object p1

    if-nez p1, :cond_3

    .line 229
    iget-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$1500(Lcom/arcsoft/camera/module/BeautyShotModule;)V

    .line 232
    :cond_3
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$BeautyShotPictureCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$1400(Lcom/arcsoft/camera/module/BeautyShotModule;)Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    .line 237
    invoke-static {}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, "onPictureTaken ---->"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method
