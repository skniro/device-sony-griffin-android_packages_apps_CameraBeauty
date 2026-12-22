.class public abstract Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
.super Ljava/lang/Object;
.source "CameraAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "CameraProxy"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;,
        Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 266
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract abortBurstRepeating(Landroid/os/Handler;)V
.end method

.method public abstract addCallbackBuffer([B)V
.end method

.method public abstract applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z
.end method

.method protected applySettingsHelper(Lcom/arcsoft/camera2/portability/CameraSettings;I)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 691
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent;->access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, "null argument in applySettings()"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v0

    .line 694
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 695
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent;->access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, "Unsupported settings in applySettings()"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v0

    .line 699
    :cond_1
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->copy()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object p1

    .line 700
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$18;

    invoke-direct {v1, p0, p2, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$18;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;ILcom/arcsoft/camera2/portability/CameraSettings;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    const/4 p0, 0x1

    return p0
.end method

.method public abstract autoFocus(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V
.end method

.method public cancelAutoFocus()V
    .locals 2

    .line 490
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 492
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraHandler()Landroid/os/Handler;

    move-result-object p0

    const/16 v1, 0x12e

    invoke-virtual {p0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    const/16 p0, 0x131

    .line 493
    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method public closePreviewTexture()V
    .locals 2

    .line 379
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$7;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$7;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public abstract dumpDeviceSettings()Ljava/lang/String;
.end method

.method public enableShutterSound(Z)V
    .locals 2

    .line 750
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$20;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$20;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Z)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public abstract getCamera()Landroid/hardware/Camera;
.end method

.method public abstract getCameraHandler()Landroid/os/Handler;
.end method

.method public abstract getCameraId()I
.end method

.method public abstract getCameraState()Lcom/arcsoft/camera2/portability/CameraStateHolder;
.end method

.method public abstract getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;
.end method

.method public abstract getCaptureExposureTime()J
.end method

.method public abstract getCaptureIso()I
.end method

.method public abstract getCharacteristics()Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;
.end method

.method public abstract getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;
.end method

.method public abstract getFocusDistance()F
.end method

.method public abstract getParameters()Landroid/hardware/Camera$Parameters;
.end method

.method public abstract getPreviewExposureTime()J
.end method

.method public abstract getPreviewIso()I
.end method

.method public abstract getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;
.end method

.method public abstract getWhiteBalance()I
.end method

.method public lock()V
    .locals 2

    .line 329
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$3;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$3;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public printParameters()V
    .locals 2

    .line 724
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->dumpDeviceSettings()Ljava/lang/String;

    move-result-object p0

    .line 725
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent;->access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "-------------------- Parameters --------------------"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    .line 727
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent;->access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public reconnect(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V
    .locals 2

    .line 299
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$1;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public refreshSettings()V
    .locals 2

    .line 735
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$19;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$19;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public requestAutoPreviewData(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;)V
    .locals 2

    .line 436
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent;->access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "requestAutoPreviewData   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 437
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$11;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$11;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public abstract setAutoFocusMoveCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;)V
.end method

.method public setBurstRepeating(Z)V
    .locals 2

    .line 370
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$6;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$6;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Z)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setDisplayOrientation(I)V
    .locals 1

    const/4 v0, 0x1

    .line 504
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setDisplayOrientation(IZ)V

    return-void
.end method

.method public setDisplayOrientation(IZ)V
    .locals 2

    .line 519
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$13;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$13;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;IZ)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public abstract setErrorCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V
.end method

.method public abstract setFaceDetectionCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;)V
.end method

.method public setJpegOrientation(I)V
    .locals 2

    .line 528
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$14;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$14;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;I)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setMediaRecorder(Landroid/media/MediaRecorder;)V
    .locals 2

    .line 361
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$5;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$5;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/MediaRecorder;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public abstract setOneShotPreviewCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V
.end method

.method public abstract setParameters(Landroid/hardware/Camera$Parameters;)V
.end method

.method public abstract setPreviewDataCallbackWithBuffer(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V
.end method

.method public setPreviewTexture(Landroid/graphics/SurfaceTexture;)V
    .locals 2

    .line 352
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$4;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$4;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setPreviewTextureSync(Landroid/graphics/SurfaceTexture;)V
    .locals 7

    .line 401
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->NewInstance()Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    move-result-object v0

    .line 402
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v1

    new-instance v2, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$8;

    invoke-direct {v2, p0, p1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$8;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/graphics/SurfaceTexture;Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;)V

    iget-object v3, v0, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->mWaitLock:Ljava/lang/Object;

    const-wide/16 v4, 0xbb8

    const-string v6, "set preview texture"

    invoke-virtual/range {v1 .. v6}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJobSync(Lcom/arcsoft/camera/systemmgr/MyRunable;Ljava/lang/Object;JLjava/lang/String;)V

    return-void
.end method

.method public abstract setZoomChangeListener(Landroid/hardware/Camera$OnZoomChangeListener;)V
.end method

.method public startFaceDetection()V
    .locals 2

    .line 590
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$15;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$15;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public startPreview()V
    .locals 2

    .line 414
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$9;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$9;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public startPreviewWithCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)V
    .locals 2

    .line 426
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$10;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$10;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public stopFaceDetection()V
    .locals 2

    .line 602
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$16;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$16;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public stopPreview()V
    .locals 7

    .line 449
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent;->access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "stopPreview   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 450
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->NewInstance()Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    move-result-object v0

    .line 451
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v1

    new-instance v2, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$12;

    invoke-direct {v2, p0, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$12;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;)V

    iget-object v3, v0, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->mWaitLock:Ljava/lang/Object;

    const-wide/16 v4, 0xbb8

    const-string v6, "stop preview"

    invoke-virtual/range {v1 .. v6}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJobSync(Lcom/arcsoft/camera/systemmgr/MyRunable;Ljava/lang/Object;JLjava/lang/String;)V

    return-void
.end method

.method public abstract takeAEBracktingPicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;[I)V
.end method

.method public abstract takeBurstPicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I)V
.end method

.method public abstract takeBurstRepeating(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I)V
.end method

.method public abstract takePicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V
.end method

.method public unlock()V
    .locals 7

    .line 313
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->NewInstance()Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    move-result-object v0

    .line 314
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v1

    new-instance v2, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$2;

    invoke-direct {v2, p0, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$2;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;)V

    iget-object v3, v0, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->mWaitLock:Ljava/lang/Object;

    const-wide/16 v4, 0xbb8

    const-string v6, "camera unlock"

    invoke-virtual/range {v1 .. v6}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJobSync(Lcom/arcsoft/camera/systemmgr/MyRunable;Ljava/lang/Object;JLjava/lang/String;)V

    return-void
.end method

.method public updateCapabilities(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;)V
    .locals 2

    .line 640
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$17;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$17;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method
