.class final Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;
.super Ljava/lang/Object;
.source "IntentCaptureModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/IntentCaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "IntentJpegPictureCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/IntentCaptureModule;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    return-void
.end method

.method public onPictureTaken([BLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)V
    .locals 2

    .line 56
    invoke-static {}, Lcom/arcsoft/camera/module/IntentCaptureModule;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p3

    const-string v0, "onPictureTaken"

    invoke-static {p3, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 58
    invoke-static {p1}, Lcom/arcsoft/camera/Exif;->getExif([B)Lcom/arcsoft/camera/exif/ExifInterface;

    move-result-object p3

    .line 59
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    .line 60
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->onCapturing(Z)V

    .line 61
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mPaused:Z

    if-eqz v0, :cond_0

    return-void

    .line 64
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    invoke-virtual {v0}, Lcom/arcsoft/camera/module/IntentCaptureModule;->stopPreview()V

    .line 65
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiUpdate()V

    .line 66
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mNamedImages:Lcom/arcsoft/camera/utils/NamedImages;

    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/NamedImages;->getNextNameEntity()Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;

    move-result-object v0

    .line 67
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    invoke-virtual {p0, p1, v0, p3, p2}, Lcom/arcsoft/camera/module/IntentCaptureModule;->saveIntentPhoto([BLcom/arcsoft/camera/utils/NamedImages$NamedEntity;Lcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    return-void
.end method
