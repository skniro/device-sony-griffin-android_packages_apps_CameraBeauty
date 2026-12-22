.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;
.super Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
.source "AndroidCamera2AgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AndroidCamera2ProxyImpl"
.end annotation


# instance fields
.field private final mArcCameraIndex:I

.field private final mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

.field private final mCameraCharacteristics:Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

.field private final mCameraDevice:Landroid/hardware/camera2/CameraDevice;

.field private mCameraLastSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

.field private volatile mCaptureExposureTime:J

.field private volatile mCaptureIso:I

.field private volatile mFocusDistance:F

.field private mIsShutterSoundEnabled:Z

.field private volatile mPreviewExposureTime:J

.field private volatile mPreviewIso:I

.field private final mProperties:Landroid/hardware/camera2/CameraCharacteristics;

.field private volatile mStartBurstRepeating:Z

.field private volatile mWhiteBalance:I

.field final synthetic this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;ILandroid/hardware/camera2/CameraDevice;Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 0

    .line 1453
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;-><init>()V

    const/4 p1, 0x0

    .line 1451
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mStartBurstRepeating:Z

    .line 1454
    iput p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mArcCameraIndex:I

    .line 1455
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 1456
    iput-object p4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraCharacteristics:Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    .line 1457
    iput-object p5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mProperties:Landroid/hardware/camera2/CameraCharacteristics;

    .line 1458
    new-instance p1, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    invoke-direct {p1, p5}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;-><init>(Landroid/hardware/camera2/CameraCharacteristics;)V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    const/4 p1, 0x0

    .line 1459
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraLastSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    const/4 p1, 0x1

    .line 1460
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mIsShutterSoundEnabled:Z

    return-void
.end method

.method static synthetic access$1200(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;)Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;
    .locals 0

    .line 1437
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->updateCapabilities()Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3102(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;I)I
    .locals 0

    .line 1437
    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mPreviewIso:I

    return p1
.end method

.method static synthetic access$3202(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;J)J
    .locals 0

    .line 1437
    iput-wide p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mPreviewExposureTime:J

    return-wide p1
.end method

.method static synthetic access$3302(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;F)F
    .locals 0

    .line 1437
    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mFocusDistance:F

    return p1
.end method

.method static synthetic access$4100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;)Z
    .locals 0

    .line 1437
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mIsShutterSoundEnabled:Z

    return p0
.end method

.method static synthetic access$4300(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;)I
    .locals 0

    .line 1437
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCaptureIso:I

    return p0
.end method

.method static synthetic access$4302(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;I)I
    .locals 0

    .line 1437
    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCaptureIso:I

    return p1
.end method

.method static synthetic access$4400(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;)J
    .locals 2

    .line 1437
    iget-wide v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCaptureExposureTime:J

    return-wide v0
.end method

.method static synthetic access$4402(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;J)J
    .locals 0

    .line 1437
    iput-wide p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCaptureExposureTime:J

    return-wide p1
.end method

.method static synthetic access$4600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;)Z
    .locals 0

    .line 1437
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mStartBurstRepeating:Z

    return p0
.end method

.method private captureBurstPicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I[I)V
    .locals 8

    .line 1613
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "captureBurstPicture <--"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1614
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "captureBurstPicture jpeg = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", raw = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", post = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {v0, p4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1802
    new-instance p4, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;

    move-object v1, p4

    move-object v2, p0

    move-object v3, p7

    move-object v4, p1

    move-object v5, p3

    move-object v6, p5

    move-object v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1CaptureAvailableListenerEx;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;[ILandroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;)V

    .line 1804
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object p1

    new-instance p2, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$2;

    invoke-direct {p2, p0, p6, p4}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$2;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;ILcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;)V

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method private captureBurstRepeating(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I)V
    .locals 8

    .line 1819
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "takeBurstRepeating <--"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 1820
    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mStartBurstRepeating:Z

    .line 1961
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$2CaptureAvailableListenerEx;

    move-object v1, v0

    move-object v2, p0

    move v3, p5

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v1 .. v7}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$2CaptureAvailableListenerEx;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;ILandroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V

    .line 1962
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object p1

    new-instance p2, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$3;

    invoke-direct {p2, p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$3;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;)V

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    .line 1971
    invoke-static {}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->getInstance()Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;

    move-result-object p1

    new-instance p2, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$4;

    invoke-direct {p2, p0, p3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$4;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V

    const/4 p0, 0x3

    invoke-virtual {p1, p0, p2}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->init(ILcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;)V

    return-void
.end method

.method private updateCapabilities()Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;
    .locals 2

    .line 2106
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mProperties:Landroid/hardware/camera2/CameraCharacteristics;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    if-nez v1, :cond_0

    goto :goto_0

    .line 2109
    :cond_0
    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildFocusModes(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 2110
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mProperties:Landroid/hardware/camera2/CameraCharacteristics;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildFlashModes(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 2111
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mProperties:Landroid/hardware/camera2/CameraCharacteristics;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildWhiteBalances(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 2112
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mProperties:Landroid/hardware/camera2/CameraCharacteristics;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildAntibandings(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 2113
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    return-object p0

    .line 2107
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    return-object p0
.end method


# virtual methods
.method public abortBurstRepeating(Landroid/os/Handler;)V
    .locals 1

    .line 2002
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    move-result-object p1

    const/16 v0, 0x25c

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 2004
    iget-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mStartBurstRepeating:Z

    if-eqz p1, :cond_0

    .line 2005
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    move-result-object p1

    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$5;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$5;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;)V

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    const/4 p1, 0x0

    .line 2013
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mStartBurstRepeating:Z

    return-void
.end method

.method public addCallbackBuffer([B)V
    .locals 0

    return-void
.end method

.method public applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 2063
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, "null parameters in applySettings()"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v0

    .line 2066
    :cond_0
    instance-of v1, p1, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;

    if-nez v1, :cond_1

    .line 2067
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, "Provided settings not compatible with the backing framework API"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v0

    :cond_1
    const/4 v1, -0x2

    .line 2071
    invoke-virtual {p0, p1, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->applySettingsHelper(Lcom/arcsoft/camera2/portability/CameraSettings;I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2072
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraLastSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 2073
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->resetFlag()V

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public autoFocus(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V
    .locals 2

    .line 1558
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, " autoFocus <--"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1582
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback;

    invoke-direct {v1, p0, p2, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;Landroid/os/Handler;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    .line 1583
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, " autoFocus -->"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public dumpDeviceSettings()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public enableShutterSound(Z)V
    .locals 0

    .line 2100
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mIsShutterSoundEnabled:Z

    return-void
.end method

.method public getCamera()Landroid/hardware/Camera;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getCameraHandler()Landroid/os/Handler;
    .locals 0

    .line 2090
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->getCameraHandler()Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method public getCameraId()I
    .locals 0

    .line 1470
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mArcCameraIndex:I

    return p0
.end method

.method public getCameraState()Lcom/arcsoft/camera2/portability/CameraStateHolder;
    .locals 0

    .line 2081
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object p0

    return-object p0
.end method

.method public getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;
    .locals 0

    .line 1510
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    return-object p0
.end method

.method public getCaptureExposureTime()J
    .locals 2

    .line 1490
    iget-wide v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCaptureExposureTime:J

    return-wide v0
.end method

.method public getCaptureIso()I
    .locals 0

    .line 1485
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCaptureIso:I

    return p0
.end method

.method public getCharacteristics()Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;
    .locals 0

    .line 1505
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraCharacteristics:Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    return-object p0
.end method

.method public getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;
    .locals 0

    .line 2086
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->getDispatchThread()Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object p0

    return-object p0
.end method

.method public getFocusDistance()F
    .locals 0

    .line 1495
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mFocusDistance:F

    return p0
.end method

.method public getParameters()Landroid/hardware/Camera$Parameters;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getPreviewExposureTime()J
    .locals 2

    .line 1480
    iget-wide v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mPreviewExposureTime:J

    return-wide v0
.end method

.method public getPreviewIso()I
    .locals 0

    .line 1475
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mPreviewIso:I

    return p0
.end method

.method public getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;
    .locals 2

    .line 2054
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraLastSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-nez v0, :cond_0

    .line 2055
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->buildSettings(Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;)Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraLastSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 2057
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mCameraLastSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    return-object p0
.end method

.method public getWhiteBalance()I
    .locals 0

    .line 1500
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->mWhiteBalance:I

    return p0
.end method

.method public setAutoFocusMoveCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;)V
    .locals 2

    .line 1609
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback;

    invoke-direct {v1, p0, p2, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusMoveCallback;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;Landroid/os/Handler;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setErrorCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V
    .locals 0

    return-void
.end method

.method public setFaceDetectionCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;)V
    .locals 2

    .line 2022
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$6;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$6;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setOneShotPreviewCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V
    .locals 0

    return-void
.end method

.method public setParameters(Landroid/hardware/Camera$Parameters;)V
    .locals 0

    return-void
.end method

.method public setPreviewDataCallbackWithBuffer(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V
    .locals 2

    .line 1539
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$3900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/DispatchThread;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    return-void
.end method

.method public setPreviewTexture(Landroid/graphics/SurfaceTexture;)V
    .locals 2

    .line 1515
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setSizesLocked(Z)V

    .line 1516
    invoke-super {p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method

.method public setPreviewTextureSync(Landroid/graphics/SurfaceTexture;)V
    .locals 2

    .line 1521
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setSizesLocked(Z)V

    .line 1522
    invoke-super {p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method

.method public setZoomChangeListener(Landroid/hardware/Camera$OnZoomChangeListener;)V
    .locals 0

    return-void
.end method

.method public startFaceDetection()V
    .locals 0

    return-void
.end method

.method public stopFaceDetection()V
    .locals 0

    return-void
.end method

.method public stopPreview()V
    .locals 2

    .line 1532
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setSizesLocked(Z)V

    .line 1533
    invoke-super {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->stopPreview()V

    .line 1534
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$1400()Lcom/arcsoft/camera/utils/FpsStatistics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/FpsStatistics;->stop()V

    return-void
.end method

.method public takeAEBracktingPicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;[I)V
    .locals 8

    .line 1982
    array-length v6, p6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->captureBurstPicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I[I)V

    return-void
.end method

.method public takeBurstPicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I)V
    .locals 8

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    .line 1992
    invoke-direct/range {v0 .. v7}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->captureBurstPicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I[I)V

    return-void
.end method

.method public takeBurstRepeating(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I)V
    .locals 0

    .line 1997
    invoke-direct/range {p0 .. p5}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->captureBurstRepeating(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I)V

    return-void
.end method

.method public takePicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V
    .locals 8

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 1987
    invoke-direct/range {v0 .. v7}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->captureBurstPicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;I[I)V

    return-void
.end method
