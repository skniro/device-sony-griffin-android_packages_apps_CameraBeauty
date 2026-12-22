.class Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;
.super Ljava/lang/Object;
.source "VideoModule.java"

# interfaces
.implements Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/VideoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StorageUpdateListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/VideoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 1351
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStorageUpdateDone(J)V
    .locals 2

    .line 1354
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-static {v0, p1, p2}, Lcom/arcsoft/camera/module/VideoModule;->access$400(Lcom/arcsoft/camera/module/VideoModule;J)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1355
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->onStartRecordFailed()V

    return-void

    .line 1359
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object p1

    invoke-interface {p1}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1360
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p1}, Lcom/arcsoft/camera/module/VideoModule;->initMediaRecorderByCamera()V

    .line 1362
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    if-nez p1, :cond_2

    .line 1363
    invoke-static {}, Lcom/arcsoft/camera/module/VideoModule;->access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string p2, "Fail to initialize media recorder"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1364
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->onStartRecordFailed()V

    return-void

    .line 1367
    :cond_2
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/VideoModule;->access$500(Lcom/arcsoft/camera/module/VideoModule;)V

    .line 1370
    :try_start_0
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p1}, Landroid/media/MediaRecorder;->start()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1381
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->refreshSettings()V

    .line 1383
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p2, p1, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object p2

    iput-object p2, p1, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 1385
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    .line 1386
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/arcsoft/camera/module/VideoModule;->mRecordingStartTime:J

    .line 1387
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera/app/CameraAppUI;->onRecording(Z)V

    .line 1388
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-static {v0}, Lcom/arcsoft/camera/module/VideoModule;->access$600(Lcom/arcsoft/camera/module/VideoModule;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/arcsoft/camera/VideoUI;->showRecordingUI(ZLjava/lang/String;)V

    .line 1390
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->setGalleryButtonEnabled(Z)V

    .line 1392
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p1}, Lcom/arcsoft/camera/module/VideoModule;->setFocusParam()V

    .line 1394
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/VideoModule;->access$700(Lcom/arcsoft/camera/module/VideoModule;)V

    .line 1395
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0, p2}, Lcom/arcsoft/camera/app/AppController;->enableKeepScreenOn(Z)V

    return-void

    :catch_0
    move-exception p1

    .line 1372
    invoke-static {}, Lcom/arcsoft/camera/module/VideoModule;->access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p2

    const-string v0, "Could not start media recorder. "

    invoke-static {p2, v0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1373
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p1}, Lcom/arcsoft/camera/module/VideoModule;->releaseMediaRecorder()V

    .line 1374
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->lock()V

    .line 1375
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p1}, Lcom/arcsoft/camera/module/VideoModule;->onStartRecordFailed()V

    .line 1376
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p1}, Lcom/arcsoft/camera/module/VideoModule;->doStopVideoRecording()V

    .line 1377
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->exitVideoMode()V

    return-void
.end method
