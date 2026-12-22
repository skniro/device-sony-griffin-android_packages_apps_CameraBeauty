.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;
.super Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
.source "AndroidCameraAgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AndroidCameraProxyImpl"
.end annotation


# instance fields
.field private final mArcCamera:Landroid/hardware/Camera;

.field private final mArcCameraId:I

.field private final mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

.field private final mCharacteristics:Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

.field final synthetic this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;ILandroid/hardware/Camera;Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;)V
    .locals 0

    .line 991
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;-><init>()V

    .line 992
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->mArcCamera:Landroid/hardware/Camera;

    .line 993
    iput p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->mArcCameraId:I

    .line 994
    iput-object p4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->mCharacteristics:Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    .line 995
    iput-object p5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;ILandroid/hardware/Camera;Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$1;)V
    .locals 0

    .line 985
    invoke-direct/range {p0 .. p5}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;ILandroid/hardware/Camera;Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;)V

    return-void
.end method


# virtual methods
.method public abortBurstRepeating(Landroid/os/Handler;)V
    .locals 0

    return-void
.end method

.method public addCallbackBuffer([B)V
    .locals 2

    .line 1044
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$3;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$3;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;[B)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z
    .locals 1

    const/4 v0, 0x6

    .line 1186
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->applySettingsHelper(Lcom/arcsoft/camera2/portability/CameraSettings;I)Z

    move-result p0

    .line 1188
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->resetFlag()V

    return p0
.end method

.method public autoFocus(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V
    .locals 1

    .line 1054
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4;

    invoke-direct {v0, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$4;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V

    .line 1071
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object p1

    new-instance p2, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$5;

    invoke-direct {p2, p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$5;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/hardware/Camera$AutoFocusCallback;)V

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public dumpDeviceSettings()Ljava/lang/String;
    .locals 3

    .line 1200
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "-------------------- Parameters --------------------"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1201
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1203
    invoke-virtual {p0}, Landroid/hardware/Camera$Parameters;->flatten()Ljava/lang/String;

    move-result-object p0

    .line 1204
    new-instance v0, Ljava/util/StringTokenizer;

    const-string v1, ";"

    invoke-direct {v0, p0, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1205
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1206
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1207
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1209
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "[no parameters retrieved]"

    return-object p0
.end method

.method public getCamera()Landroid/hardware/Camera;
    .locals 0

    .line 1010
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->mArcCamera:Landroid/hardware/Camera;

    return-object p0
.end method

.method public getCameraHandler()Landroid/os/Handler;
    .locals 0

    .line 1217
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->getCameraHandler()Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method public getCameraId()I
    .locals 0

    .line 1005
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->mArcCameraId:I

    return p0
.end method

.method public getCameraState()Lcom/arcsoft/camera2/portability/CameraStateHolder;
    .locals 0

    .line 1227
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object p0

    return-object p0
.end method

.method public getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;
    .locals 0

    .line 1025
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    return-object p0
.end method

.method public getCaptureExposureTime()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getCaptureIso()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getCharacteristics()Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;
    .locals 0

    .line 1000
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->mCharacteristics:Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    return-object p0
.end method

.method public getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;
    .locals 0

    .line 1222
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object p0

    return-object p0
.end method

.method public getFocusDistance()F
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getParameters()Landroid/hardware/Camera$Parameters;
    .locals 9

    .line 1172
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->NewInstance()Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/hardware/Camera$Parameters;

    .line 1174
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v3

    new-instance v4, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$13;

    invoke-direct {v4, p0, v1, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$13;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;[Landroid/hardware/Camera$Parameters;Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;)V

    iget-object v5, v0, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->mWaitLock:Ljava/lang/Object;

    const-wide/16 v6, 0xbb8

    const-string v8, "get parameters"

    invoke-virtual/range {v3 .. v8}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJobSync(Lcom/arcsoft/camera/systemmgr/MyRunable;Ljava/lang/Object;JLjava/lang/String;)V

    const/4 p0, 0x0

    aget-object p0, v1, p0

    return-object p0
.end method

.method public getPreviewExposureTime()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getPreviewIso()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;
    .locals 2

    .line 1195
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/arcsoft/camera2/portability/AndroidCameraSettings;-><init>(Lcom/arcsoft/camera2/portability/CameraCapabilities;Landroid/hardware/Camera$Parameters;)V

    return-object v0
.end method

.method public getWhiteBalance()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public setAutoFocusMoveCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;)V
    .locals 2

    .line 1083
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$6;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$6;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setErrorCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V
    .locals 2

    .line 1146
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$11;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$11;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setFaceDetectionCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;)V
    .locals 2

    .line 1126
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$9;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$9;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setOneShotPreviewCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V
    .locals 2

    .line 1015
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setParameters(Landroid/hardware/Camera$Parameters;)V
    .locals 2

    if-nez p1, :cond_0

    .line 1157
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, "null parameters in setParameters()"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 1160
    :cond_0
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->flatten()Ljava/lang/String;

    move-result-object p1

    .line 1161
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$12;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$12;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setPreviewDataCallbackWithBuffer(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V
    .locals 2

    .line 1030
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$2;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setZoomChangeListener(Landroid/hardware/Camera$OnZoomChangeListener;)V
    .locals 2

    .line 1136
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$10;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$10;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/hardware/Camera$OnZoomChangeListener;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public takeAEBracktingPicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;[I)V
    .locals 0

    return-void
.end method

.method public takeBurstPicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I)V
    .locals 0

    return-void
.end method

.method public takeBurstRepeating(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I)V
    .locals 0

    return-void
.end method

.method public takePicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V
    .locals 8

    .line 1098
    new-instance v6, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$7;

    invoke-direct {v6, p0, p1, p5}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$7;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V

    .line 1115
    iget-object p5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {p5}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$800(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object p5

    new-instance v7, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$8;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl$8;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Landroid/hardware/Camera$PictureCallback;)V

    invoke-virtual {p5, v7}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method
