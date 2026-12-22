.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;
.super Lcom/arcsoft/camera2/portability/HistoryHandler;
.source "AndroidCamera2AgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Camera2Handler"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;,
        Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;,
        Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraStateCallback;
    }
.end annotation


# static fields
.field private static final MAX_COUNT_BURST_REPEATING_IMAGE:I = 0x3

.field private static final MAX_COUNT_CAPTURE_IMAGE:I = 0xa

.field private static final MAX_COUNT_PREVIEW_IMAGE:I = 0xa

.field private static final mBurstJPEGRepeatingType:I = 0x100

.field private static final mBurstYUVRepeatingType:I = 0x23


# instance fields
.field private mActiveArray:Landroid/graphics/Rect;

.field private mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

.field private mArcCameraId:Ljava/lang/String;

.field private mArcCameraIndex:I

.field private mArcCameraOneshotCaptureCallback:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

.field private mArcCameraProxy:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

.field private final mArcCameraResultStateCallback:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;

.field private mBurstJPEGRepeatingReader:Landroid/media/ImageReader;

.field private mBurstRepeatingModeOn:Z

.field private mBurstRepeatingReader:Landroid/media/ImageReader;

.field private mBurstYUVRepeatingReader:Landroid/media/ImageReader;

.field private final mCameraDeviceStateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

.field private mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

.field private final mCameraPreviewStateCallback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

.field private mCancelAfPending:I

.field private mCaptureJPEGReader:Landroid/media/ImageReader;

.field private mCaptureJPEGType:I

.field private mCaptureReader:Landroid/media/ImageReader;

.field private mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

.field private mCaptureType:I

.field private mCaptureYUVReader:Landroid/media/ImageReader;

.field private mCaptureYUVType:I

.field private mControlCurrentAeState:I

.field private mEnablePreviewCallback:Z

.field private mFaceDetectCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;

.field private mLegacyDevice:Z

.field private mMediaRecorder:Landroid/media/MediaRecorder;

.field private mOneshotAfCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

.field private mOneshotPreviewingCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

.field private mPassiveAfCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

.field private mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

.field private mPreviewAgain:Z

.field private mPreviewCallbackSize:Lcom/arcsoft/camera2/portability/Size;

.field private mPreviewDataReader:Landroid/media/ImageReader;

.field private mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

.field private mPreviewSurface:Landroid/view/Surface;

.field private mPreviewTexture:Landroid/graphics/SurfaceTexture;

.field private mPreviewType:I

.field private mSession:Landroid/hardware/camera2/CameraCaptureSession;

.field final synthetic this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;Landroid/os/Looper;)V
    .locals 1

    .line 265
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    .line 266
    invoke-direct {p0, p2}, Lcom/arcsoft/camera2/portability/HistoryHandler;-><init>(Landroid/os/Looper;)V

    const/4 p1, 0x0

    .line 230
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mEnablePreviewCallback:Z

    const/16 p2, 0x23

    .line 236
    iput p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewType:I

    const/16 v0, 0x100

    .line 237
    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureType:I

    .line 238
    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureJPEGType:I

    .line 239
    iput p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureYUVType:I

    .line 248
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingModeOn:Z

    const/4 p2, 0x0

    .line 255
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    .line 261
    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCancelAfPending:I

    .line 262
    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mControlCurrentAeState:I

    .line 263
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewAgain:Z

    .line 1210
    new-instance p1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraStateCallback;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraStateCallback;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraDeviceStateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 1211
    new-instance p1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$2;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraPreviewStateCallback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    .line 1434
    new-instance p1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallbackEx;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraResultStateCallback:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;

    return-void
.end method

.method static synthetic access$1100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraOneshotCaptureCallback:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    return-object p0
.end method

.method static synthetic access$1102(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraOneshotCaptureCallback:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Landroid/hardware/camera2/CameraDevice;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    return-object p0
.end method

.method static synthetic access$1502(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Ljava/lang/String;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)I
    .locals 0

    .line 214
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraIndex:I

    return p0
.end method

.method static synthetic access$1900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    return-object p0
.end method

.method static synthetic access$1902(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    return-object p1
.end method

.method static synthetic access$2002(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mActiveArray:Landroid/graphics/Rect;

    return-object p1
.end method

.method static synthetic access$2102(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Z)Z
    .locals 0

    .line 214
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mLegacyDevice:Z

    return p1
.end method

.method static synthetic access$2400(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;I)V
    .locals 0

    .line 214
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    return-void
.end method

.method static synthetic access$2500(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mOneshotPreviewingCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    return-object p0
.end method

.method static synthetic access$2502(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mOneshotPreviewingCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    return-object p1
.end method

.method static synthetic access$2600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Landroid/hardware/camera2/CameraCaptureSession;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p0
.end method

.method static synthetic access$2602(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p1
.end method

.method static synthetic access$2700(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Z
    .locals 0

    .line 214
    iget-boolean p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewAgain:Z

    return p0
.end method

.method static synthetic access$2702(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Z)Z
    .locals 0

    .line 214
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewAgain:Z

    return p1
.end method

.method static synthetic access$2800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Z
    .locals 0

    .line 214
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->startPreview()Z

    move-result p0

    return p0
.end method

.method static synthetic access$3000(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Landroid/hardware/camera2/CaptureResult;)V
    .locals 0

    .line 214
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->faceDetectionCallback(Landroid/hardware/camera2/CaptureResult;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPassiveAfCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    return-object p0
.end method

.method static synthetic access$3502(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;I)I
    .locals 0

    .line 214
    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mControlCurrentAeState:I

    return p1
.end method

.method static synthetic access$3700(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Landroid/media/ImageReader;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureReader:Landroid/media/ImageReader;

    return-object p0
.end method

.method static synthetic access$600(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    return-object p0
.end method

.method static synthetic access$602(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    return-object p1
.end method

.method static synthetic access$700(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mOneshotAfCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    return-object p0
.end method

.method static synthetic access$702(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mOneshotAfCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    return-object p1
.end method

.method static synthetic access$800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraResultStateCallback:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;

    return-object p0
.end method

.method private applyToRequest(Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;)V
    .locals 2

    .line 884
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->getRequestSettings(Lcom/arcsoft/camera2/portability/CameraCapabilities;)Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->union(Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)Z

    .line 885
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->getCurrentPreviewSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    .line 886
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    .line 887
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->getCurrentPreviewCallbackSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewCallbackSize:Lcom/arcsoft/camera2/portability/Size;

    .line 889
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->getCurrentPreviewFormat()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewType:I

    .line 890
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;->getCurrentPhotoFormat()I

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureType:I

    .line 892
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "applyToRequest captureSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 893
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result p1

    const/16 v0, 0x10

    if-lt p1, v0, :cond_1

    .line 894
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->startPreview()Z

    move-result p1

    if-nez p1, :cond_2

    :cond_0
    const/4 p1, 0x1

    .line 895
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewAgain:Z

    goto :goto_0

    .line 897
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result p1

    const/16 v0, 0x8

    if-ge p1, v0, :cond_2

    .line 898
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string v0, "applyToRequest CAMERA_CONFIGURED"

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p1, 0x4

    .line 899
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private changeCameraState(I)V
    .locals 1

    .line 1135
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 1136
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V

    const/16 v0, 0x10

    if-ge p1, v0, :cond_0

    const/4 p1, 0x0

    .line 1138
    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mControlCurrentAeState:I

    .line 1139
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraResultStateCallback:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;->resetCameraState()V

    :cond_0
    return-void
.end method

.method private checkException(Landroid/os/Message;)Z
    .locals 3

    .line 806
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_0

    .line 808
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string v0, "CameraDevice.close()"

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 809
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    const/4 p1, 0x0

    .line 810
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    goto :goto_1

    .line 811
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-nez v0, :cond_3

    .line 812
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 813
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    if-eqz p0, :cond_2

    const/16 p1, 0x11

    const-string v0, ""

    .line 814
    invoke-interface {p0, p1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onDeviceOpenFailure(ILjava/lang/String;)V

    goto :goto_0

    .line 817
    :cond_1
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot handle message "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", mCamera is null"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return v1

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method private closePreviewSession()V
    .locals 3

    .line 1050
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_0

    .line 1051
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "CameraCaptureSession.abortCaptures()"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1052
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->abortCaptures()V

    const/4 v0, 0x0

    .line 1053
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1060
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 1058
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception v0

    .line 1056
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    const-string v2, "Failed to close existing camera capture session"

    invoke-static {v1, v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    const/4 v0, 0x4

    .line 1062
    invoke-direct {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    return-void
.end method

.method private closePreviewTexture()V
    .locals 2

    const/4 v0, 0x0

    .line 1034
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewTexture:Landroid/graphics/SurfaceTexture;

    .line 1036
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    if-eqz v1, :cond_0

    .line 1037
    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 1038
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    .line 1041
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    if-eqz v1, :cond_1

    .line 1042
    invoke-virtual {v1}, Landroid/media/ImageReader;->close()V

    .line 1043
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    :cond_1
    return-void
.end method

.method private faceDetectionCallback(Landroid/hardware/camera2/CaptureResult;)V
    .locals 6

    .line 1246
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mFaceDetectCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;

    if-nez v0, :cond_0

    return-void

    .line 1249
    :cond_0
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->STATISTICS_FACE_DETECT_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_3

    .line 1250
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 1253
    :cond_1
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->STATISTICS_FACES:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/hardware/camera2/params/Face;

    .line 1255
    array-length v0, p1

    new-array v1, v0, [Landroid/hardware/Camera$Face;

    if-eqz p1, :cond_2

    .line 1257
    array-length v2, p1

    if-lez v2, :cond_2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 1259
    new-instance v3, Landroid/hardware/Camera$Face;

    invoke-direct {v3}, Landroid/hardware/Camera$Face;-><init>()V

    aput-object v3, v1, v2

    .line 1260
    aget-object v3, v1, v2

    new-instance v4, Landroid/graphics/Rect;

    aget-object v5, p1, v2

    invoke-virtual {v5}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v4, v3, Landroid/hardware/Camera$Face;->rect:Landroid/graphics/Rect;

    .line 1261
    aget-object v3, v1, v2

    aget-object v4, p1, v2

    invoke-virtual {v4}, Landroid/hardware/camera2/params/Face;->getScore()I

    move-result v4

    iput v4, v3, Landroid/hardware/Camera$Face;->score:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1264
    :cond_2
    invoke-direct {p0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->helpFaceDetectionCallback([Landroid/hardware/Camera$Face;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private helpFaceDetectionCallback([Landroid/hardware/Camera$Face;)V
    .locals 1

    .line 1267
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mFaceDetectCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 1268
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;->onFaceDetection([Landroid/hardware/Camera$Face;Landroid/hardware/Camera;)V

    :cond_0
    return-void
.end method

.method private releaseCameraResource()V
    .locals 3

    .line 1067
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1068
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->closePreviewSession()V

    .line 1069
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 1072
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_1

    .line 1073
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v2, "CameraDevice.close()"

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1074
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 1075
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    .line 1078
    :cond_1
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    .line 1079
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    .line 1080
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mActiveArray:Landroid/graphics/Rect;

    .line 1081
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    if-eqz v0, :cond_2

    .line 1082
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 1083
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    .line 1086
    :cond_2
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewTexture:Landroid/graphics/SurfaceTexture;

    .line 1109
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_3

    .line 1110
    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    .line 1111
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureReader:Landroid/media/ImageReader;

    .line 1114
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_4

    .line 1115
    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    .line 1116
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingReader:Landroid/media/ImageReader;

    .line 1120
    :cond_4
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_5

    .line 1121
    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    .line 1122
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    .line 1125
    :cond_5
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    .line 1126
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    .line 1127
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    const/4 v0, 0x0

    .line 1129
    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraIndex:I

    .line 1130
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraId:Ljava/lang/String;

    .line 1131
    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingModeOn:Z

    return-void
.end method

.method private setMediaRecorder(Landroid/media/MediaRecorder;)V
    .locals 0

    .line 904
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    return-void
.end method

.method private setPreviewTexture(Landroid/graphics/SurfaceTexture;)V
    .locals 5

    .line 908
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    .line 909
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, "Ignoring texture setting at inappropriate time"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 913
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewTexture:Landroid/graphics/SurfaceTexture;

    if-ne p1, v0, :cond_1

    .line 914
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, "Optimizing out redundant preview texture setting"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 918
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_2

    .line 919
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->closePreviewSession()V

    .line 922
    :cond_2
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewTexture:Landroid/graphics/SurfaceTexture;

    .line 923
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 925
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    if-eqz v0, :cond_3

    .line 926
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 929
    :cond_3
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    .line 958
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureReader:Landroid/media/ImageReader;

    if-eqz p1, :cond_4

    .line 959
    invoke-virtual {p1}, Landroid/media/ImageReader;->close()V

    .line 962
    :cond_4
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    iget v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureType:I

    const/16 v2, 0xa

    invoke-static {p1, v0, v1, v2}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureReader:Landroid/media/ImageReader;

    .line 964
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingReader:Landroid/media/ImageReader;

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 965
    invoke-virtual {p1}, Landroid/media/ImageReader;->close()V

    .line 966
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingReader:Landroid/media/ImageReader;

    .line 969
    :cond_5
    iget-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingModeOn:Z

    if-eqz p1, :cond_6

    .line 970
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    iget v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureType:I

    const/4 v4, 0x3

    invoke-static {p1, v1, v3, v4}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingReader:Landroid/media/ImageReader;

    .line 973
    :cond_6
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setPreviewTexture captureSize:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v3, "x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 975
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    if-eqz p1, :cond_7

    .line 976
    invoke-virtual {p1}, Landroid/media/ImageReader;->close()V

    .line 977
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    .line 980
    :cond_7
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewCallbackSize:Lcom/arcsoft/camera2/portability/Size;

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewCallbackSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p1

    if-eqz p1, :cond_8

    .line 981
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewCallbackSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewCallbackSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    iget v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewType:I

    invoke-static {p1, v0, v1, v2}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    goto :goto_0

    .line 983
    :cond_8
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    iget v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewType:I

    invoke-static {p1, v0, v1, v2}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    .line 985
    :goto_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPreviewTexture mPreviewSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPreviewType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 988
    :try_start_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string v0, "setPreviewTexture createCaptureSession"

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 989
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_b

    .line 995
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p1

    const/16 v3, 0x438

    if-gt p1, v3, :cond_a

    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    const/16 v3, 0x780

    if-le p1, v3, :cond_9

    goto :goto_1

    .line 1000
    :cond_9
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v0, v0, [Landroid/view/Surface;

    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v3}, Landroid/media/MediaRecorder;->getSurface()Landroid/view/Surface;

    move-result-object v3

    aput-object v3, v0, v2

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureReader:Landroid/media/ImageReader;

    invoke-virtual {v2}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraPreviewStateCallback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {p1, v0, v1, p0}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V

    goto/16 :goto_2

    .line 996
    :cond_a
    :goto_1
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string v0, "setPreviewTexture createCaptureSession 4K case workaround"

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 997
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v0, v1, [Landroid/view/Surface;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v1}, Landroid/media/MediaRecorder;->getSurface()Landroid/view/Surface;

    move-result-object v1

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraPreviewStateCallback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {p1, v0, v1, p0}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V

    goto :goto_2

    .line 1014
    :cond_b
    iget-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingModeOn:Z

    if-eqz p1, :cond_c

    .line 1015
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v0, v0, [Landroid/view/Surface;

    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    invoke-virtual {v3}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v3

    aput-object v3, v0, v2

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingReader:Landroid/media/ImageReader;

    invoke-virtual {v2}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraPreviewStateCallback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {p1, v0, v1, p0}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V

    goto :goto_2

    .line 1018
    :cond_c
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v0, v0, [Landroid/view/Surface;

    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    invoke-virtual {v3}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v3

    aput-object v3, v0, v2

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureReader:Landroid/media/ImageReader;

    invoke-virtual {v2}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraPreviewStateCallback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {p1, v0, v1, p0}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 1028
    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_2

    :catch_1
    move-exception p0

    .line 1026
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_2

    :catch_2
    move-exception p0

    .line 1024
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string v0, "Failed to create camera capture session"

    invoke-static {p1, v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_2
    return-void
.end method

.method private startPreview()Z
    .locals 10

    .line 845
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    invoke-static {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V

    const/16 v0, 0x10

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 847
    :try_start_0
    iget-boolean v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mEnablePreviewCallback:Z

    if-eqz v3, :cond_0

    .line 848
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v6, v2, [Landroid/view/Surface;

    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    invoke-virtual {v7}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v7

    aput-object v7, v6, v1

    invoke-virtual {v4, v5, v2, v6}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v4

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraResultStateCallback:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;

    invoke-virtual {v3, v4, v5, p0}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_0

    .line 852
    :cond_0
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    if-eqz v3, :cond_1

    .line 853
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    const/4 v7, 0x3

    const/4 v8, 0x2

    new-array v8, v8, [Landroid/view/Surface;

    iget-object v9, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    aput-object v9, v8, v1

    invoke-virtual {v3}, Landroid/media/MediaRecorder;->getSurface()Landroid/view/Surface;

    move-result-object v3

    aput-object v3, v8, v2

    invoke-virtual {v5, v6, v7, v8}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v3

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraResultStateCallback:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;

    invoke-virtual {v4, v3, v5, p0}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_0

    .line 857
    :cond_1
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v6, v2, [Landroid/view/Surface;

    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    invoke-virtual {v7}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v7

    aput-object v7, v6, v1

    invoke-virtual {v4, v5, v2, v6}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v4

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraResultStateCallback:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$CameraResultStateCallback;

    invoke-virtual {v3, v4, v5, p0}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    .line 864
    :goto_0
    invoke-direct {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    .line 865
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$1400()Lcom/arcsoft/camera/utils/FpsStatistics;

    move-result-object v3

    invoke-virtual {v3}, Lcom/arcsoft/camera/utils/FpsStatistics;->start()V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 876
    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception p0

    .line 874
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_1
    move v1, v2

    goto :goto_2

    .line 872
    :catch_2
    invoke-direct {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    goto :goto_2

    :catch_3
    move-exception v0

    .line 867
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v2

    const-string v3, "Unable to start preview"

    invoke-static {v2, v3, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/16 v0, 0x8

    .line 869
    invoke-direct {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    :goto_2
    return v1
.end method


# virtual methods
.method public buildSettings(Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;)Lcom/arcsoft/camera2/portability/CameraSettings;
    .locals 7

    const/4 p1, 0x0

    .line 827
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    if-eqz v0, :cond_0

    .line 828
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    const/4 v3, 0x3

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mActiveArray:Landroid/graphics/Rect;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;-><init>(Landroid/hardware/camera2/CameraDevice;ILandroid/graphics/Rect;Lcom/arcsoft/camera2/portability/Size;Lcom/arcsoft/camera2/portability/Size;)V

    return-object v0

    .line 830
    :cond_0
    new-instance v6, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mActiveArray:Landroid/graphics/Rect;

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSize:Lcom/arcsoft/camera2/portability/Size;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureSize:Lcom/arcsoft/camera2/portability/Size;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;-><init>(Landroid/hardware/camera2/CameraDevice;ILandroid/graphics/Rect;Lcom/arcsoft/camera2/portability/Size;Lcom/arcsoft/camera2/portability/Size;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v6

    :catch_0
    move-exception p0

    .line 838
    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    return-object p1

    :catch_1
    move-exception p0

    .line 835
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    return-object p1

    .line 832
    :catch_2
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string v0, "Unable to query camera device to build settings representation"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-object p1
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 11

    .line 272
    invoke-super {p0, p1}, Lcom/arcsoft/camera2/portability/HistoryHandler;->handleMessage(Landroid/os/Message;)V

    .line 273
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage - action = \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-static {v2}, Lcom/arcsoft/camera2/portability/CameraActions;->stringify(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 275
    :try_start_0
    iget v0, p1, Landroid/os/Message;->what:I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_c
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_20

    if-eq v0, v1, :cond_1e

    const/4 v4, 0x3

    if-eq v0, v4, :cond_20

    const/4 v5, 0x4

    if-eq v0, v5, :cond_23

    const/4 v6, 0x5

    if-eq v0, v6, :cond_23

    const/16 v7, 0x6a

    if-eq v0, v7, :cond_1d

    const/16 v7, 0x1cd

    if-eq v0, v7, :cond_1c

    const/16 v7, 0x1d3

    if-eq v0, v7, :cond_23

    const/16 v7, 0x6c

    if-eq v0, v7, :cond_23

    const/16 v7, 0x6d

    if-eq v0, v7, :cond_1b

    const/16 v7, 0x1cf

    if-eq v0, v7, :cond_23

    const/16 v7, 0x1d0

    if-eq v0, v7, :cond_23

    const-string v7, "CameraCaptureSession.stopRepeating()"

    const/16 v8, 0x8

    const/16 v9, 0x10

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    const/16 v7, 0x20

    const/4 v8, 0x0

    packed-switch v0, :pswitch_data_2

    packed-switch v0, :pswitch_data_3

    packed-switch v0, :pswitch_data_4

    .line 777
    :try_start_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unimplemented CameraProxy message="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 382
    :pswitch_0
    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$402(Z)Z

    .line 383
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$502(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;

    goto/16 :goto_7

    .line 724
    :pswitch_1
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CameraActions.SWITCH_BURST_REPEATING:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 725
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v3, :cond_0

    move v2, v3

    :cond_0
    iput-boolean v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingModeOn:Z

    goto/16 :goto_7

    .line 730
    :pswitch_2
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_23

    .line 731
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->stopRepeating()V

    goto/16 :goto_7

    .line 736
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    .line 742
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingReader:Landroid/media/ImageReader;

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$1000(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 744
    iget v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureType:I

    const/16 v2, 0x100

    if-ne v1, v2, :cond_1

    .line 745
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v1, v6}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v1

    goto :goto_0

    .line 747
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v1, v6}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v1

    .line 748
    :goto_0
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 749
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    invoke-virtual {v2}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 755
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mBurstRepeatingReader:Landroid/media/ImageReader;

    invoke-virtual {v2}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 756
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    invoke-virtual {v2, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->setupRequestBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 758
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v2}, Landroid/hardware/camera2/CameraCaptureSession;->stopRepeating()V

    .line 759
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$1000(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v2, v1, v0, v3}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto/16 :goto_7

    .line 765
    :pswitch_4
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    if-eqz v0, :cond_23

    .line 766
    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->access$1200(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;)Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;

    .line 768
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

    if-eqz v0, :cond_23

    .line 770
    invoke-interface {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;->onCapabilitiesChanged()V

    goto/16 :goto_7

    .line 569
    :pswitch_5
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "CameraActions.CAPTURE_PHOTO <--mCurrentAeState="

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v10, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mControlCurrentAeState:I

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 570
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v0

    if-ge v0, v9, :cond_2

    .line 571
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Photos may only be taken when a preview is active"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 574
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v0

    if-eq v0, v7, :cond_3

    .line 575
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v6, "Taking a (likely blurry) photo without the lens locked"

    invoke-static {v0, v6}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 578
    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;

    .line 579
    iget-boolean v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mLegacyDevice:Z

    if-nez v6, :cond_7

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    if-nez v6, :cond_7

    iget v6, p1, Landroid/os/Message;->arg1:I

    if-gt v6, v3, :cond_7

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v6, v7, v8}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->matches(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->matches(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    :cond_4
    iget v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mControlCurrentAeState:I

    if-ne v6, v1, :cond_5

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v6, v7, v4}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->matches(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v6, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->matches(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_2

    .line 653
    :cond_5
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    const-string v4, "Forcing Arc pre-capture autoexposure convergence"

    invoke-static {v1, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 693
    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;

    invoke-direct {v1, p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1CaptureCallbackSetter;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;)V

    .line 695
    new-instance v0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    invoke-direct {v0, v4}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;-><init>(Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V

    .line 696
    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 699
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v4, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_c
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 701
    :try_start_2
    iget-boolean v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mEnablePreviewCallback:Z

    if-eqz v4, :cond_6

    .line 702
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v6, v3, [Landroid/view/Surface;

    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    invoke-virtual {v7}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v7

    aput-object v7, v6, v2

    invoke-virtual {v0, v5, v3, v6}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    invoke-virtual {v4, v0, v1, p0}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_1

    .line 706
    :cond_6
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v6, v3, [Landroid/view/Surface;

    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    aput-object v7, v6, v2

    invoke-virtual {v0, v5, v3, v6}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    invoke-virtual {v4, v0, v1, p0}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_2
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_c
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 715
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v0

    .line 713
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_1

    :catch_2
    move-exception v0

    .line 711
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    const-string v2, "Unable to run autoexposure and perform capture"

    invoke-static {v1, v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 718
    :goto_1
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "CameraActions.CAPTURE_PHOTO -->"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 580
    :cond_7
    :goto_2
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v4

    const-string v6, "Skipping pre-capture autoexposure convergence"

    invoke-static {v4, v6}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 586
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureReader:Landroid/media/ImageReader;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v6}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$1000(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Landroid/os/Handler;

    move-result-object v6

    invoke-virtual {v4, v0, v6}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_c
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 589
    :try_start_4
    iget v4, p1, Landroid/os/Message;->arg1:I

    if-le v4, v3, :cond_b

    .line 590
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 592
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;->getExposures()[I

    move-result-object v4

    if-eqz v4, :cond_8

    .line 594
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v5, v1}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v1

    .line 596
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "HDR capture num = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    array-length v7, v4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_3

    .line 599
    :cond_8
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v5, v1}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v1

    .line 605
    :goto_3
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureReader:Landroid/media/ImageReader;

    invoke-virtual {v5}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 607
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    invoke-virtual {v5, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->setupRequestBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 609
    :goto_4
    iget v5, p1, Landroid/os/Message;->arg1:I

    if-ge v2, v5, :cond_a

    if-eqz v4, :cond_9

    .line 610
    array-length v5, v4

    iget v6, p1, Landroid/os/Message;->arg1:I

    if-ne v5, v6, :cond_9

    .line 611
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "HDR capture exposures["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "] = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v7, v4, v2

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 612
    sget-object v5, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    aget v6, v4, v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 614
    :cond_9
    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 616
    :cond_a
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$1000(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v1, v3, v0, v2}, Landroid/hardware/camera2/CameraCaptureSession;->captureBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto/16 :goto_7

    .line 618
    :cond_b
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    if-eqz v4, :cond_c

    .line 619
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    const-string v4, "CameraActions.CAPTURE_PHOTO Video Snapshot"

    invoke-static {v1, v4}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 625
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v3, v3, [Landroid/view/Surface;

    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureReader:Landroid/media/ImageReader;

    invoke-virtual {v7}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v7

    aput-object v7, v3, v2

    invoke-virtual {v4, v6, v5, v3}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    .line 626
    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$1000(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Landroid/os/Handler;

    move-result-object v3

    .line 625
    invoke-virtual {v1, v2, v0, v3}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto/16 :goto_7

    .line 630
    :cond_c
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v4

    const-string v5, "CameraActions.CAPTURE_PHOTO Normal Single Capture"

    invoke-static {v4, v5}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 637
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    invoke-static {v4, v5}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V

    .line 638
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v3, v3, [Landroid/view/Surface;

    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCaptureReader:Landroid/media/ImageReader;

    invoke-virtual {v7}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v7

    aput-object v7, v3, v2

    invoke-virtual {v5, v6, v1, v3}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    .line 640
    invoke-static {v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$1000(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Landroid/os/Handler;

    move-result-object v2

    .line 638
    invoke-virtual {v4, v1, v0, v2}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_4
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_4 .. :try_end_4} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_d
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_c
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_7

    :catch_3
    move-exception v0

    .line 649
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto/16 :goto_7

    :catch_4
    move-exception v0

    .line 647
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto/16 :goto_7

    :catch_5
    move-exception v0

    .line 645
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    const-string v2, "Unable to initiate immediate capture"

    invoke-static {v1, v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_7

    .line 564
    :pswitch_6
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->JPEG_ORIENTATION:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    goto/16 :goto_7

    .line 559
    :pswitch_7
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->JPEG_ORIENTATION:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v3, p1, Landroid/os/Message;->arg2:I

    if-lez v3, :cond_d

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->getCharacteristics()Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getJpegOrientation(I)I

    move-result v2

    :cond_d
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    goto/16 :goto_7

    .line 522
    :pswitch_8
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " CameraActions.CANCEL_AUTO_FOCUS_FINISH <-- mCancelAfPending="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCancelAfPending:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 523
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCancelAfPending:I

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCancelAfPending:I

    goto/16 :goto_7

    .line 528
    :pswitch_9
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, " CameraActions.SET_AUTO_FOCUS_MOVE_CALLBACK <-- "

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 529
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPassiveAfCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    goto/16 :goto_7

    .line 483
    :pswitch_a
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " CameraActions.CANCEL_AUTO_FOCUS <-- mCancelAfPending="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCancelAfPending:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 484
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCancelAfPending:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCancelAfPending:I

    .line 485
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v0

    if-ge v0, v9, :cond_e

    .line 486
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Ignoring attempt to release focus lock without preview"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 489
    :cond_e
    invoke-direct {p0, v9}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    .line 490
    new-instance v0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    invoke-direct {v0, v5}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;-><init>(Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V

    .line 491
    sget-object v5, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 494
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v1, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V

    .line 495
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    const-string v5, " CameraActions.CANCEL_AUTO_FOCUS  CaptureRequest CONTROL_AF_TRIGGER_CANCEL"

    invoke-static {v1, v5}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_d
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_c
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 497
    :try_start_6
    iget-boolean v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mEnablePreviewCallback:Z

    if-eqz v1, :cond_f

    .line 498
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v5, v3, [Landroid/view/Surface;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    invoke-virtual {v6}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-virtual {v0, v4, v3, v5}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    invoke-virtual {v1, v0, v8, p0}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_5

    .line 501
    :cond_f
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    if-eqz v1, :cond_10

    .line 502
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v3, v3, [Landroid/view/Surface;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    aput-object v6, v3, v2

    invoke-virtual {v0, v5, v4, v3}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    invoke-virtual {v1, v0, v8, p0}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_5

    .line 505
    :cond_10
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v5, v3, [Landroid/view/Surface;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    aput-object v6, v5, v2

    invoke-virtual {v0, v4, v3, v5}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    invoke-virtual {v1, v0, v8, p0}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_6
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_6 .. :try_end_6} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_7
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_c
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_5

    :catch_6
    move-exception v0

    .line 515
    :try_start_7
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_5

    :catch_7
    move-exception v0

    .line 513
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_5

    :catch_8
    move-exception v0

    .line 510
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    const-string v2, "Unable to cancel autofocus"

    invoke-static {v1, v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 511
    invoke-direct {p0, v7}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    .line 517
    :goto_5
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, " CameraActions.CANCEL_AUTO_FOCUS --> "

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 409
    :pswitch_b
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " CameraActions.ACTION_AUTO_FOCUS <-- mCancelAfPending="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCancelAfPending:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 410
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCancelAfPending:I

    if-lez v0, :cond_11

    .line 411
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage - Ignored AUTO_FOCUS because there was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCancelAfPending:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pending CANCEL_AUTO_FOCUS messages"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 415
    :cond_11
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " CameraActions.ACTION_AUTO_FOCUS mCameraState.getState()="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v5}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v5

    invoke-virtual {v5}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 416
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v0

    if-ge v0, v9, :cond_12

    .line 417
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Ignoring attempt to autofocus without preview"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 420
    :cond_12
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    .line 452
    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;

    invoke-direct {v1, p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1AutoFocusCallbackSetter;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V

    .line 453
    invoke-direct {p0, v7}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    .line 454
    new-instance v0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPersistentSettings:Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;

    invoke-direct {v0, v5}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;-><init>(Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V

    .line 455
    sget-object v5, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z

    .line 456
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v5, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$900(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V

    .line 457
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v5

    const-string v6, " CameraActions.ACTION_AUTO_FOCUS  CaptureRequest CONTROL_AF_TRIGGER_START"

    invoke-static {v5, v6}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_d
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_c
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 459
    :try_start_8
    iget-boolean v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mEnablePreviewCallback:Z

    if-eqz v5, :cond_13

    .line 460
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v6, v3, [Landroid/view/Surface;

    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    invoke-virtual {v7}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v7

    aput-object v7, v6, v2

    invoke-virtual {v0, v5, v3, v6}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    invoke-virtual {v4, v0, v1, p0}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_6

    .line 463
    :cond_13
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mMediaRecorder:Landroid/media/MediaRecorder;

    if-eqz v5, :cond_14

    .line 464
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v3, v3, [Landroid/view/Surface;

    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    aput-object v7, v3, v2

    invoke-virtual {v0, v6, v4, v3}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    invoke-virtual {v5, v0, v1, p0}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_6

    .line 466
    :cond_14
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraDevice:Landroid/hardware/camera2/CameraDevice;

    new-array v6, v3, [Landroid/view/Surface;

    iget-object v7, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewSurface:Landroid/view/Surface;

    aput-object v7, v6, v2

    invoke-virtual {v0, v5, v3, v6}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    invoke-virtual {v4, v0, v1, p0}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_8
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_8 .. :try_end_8} :catch_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_8} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_8} :catch_9
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_c
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_6

    :catch_9
    move-exception v0

    .line 476
    :try_start_9
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_6

    :catch_a
    move-exception v0

    .line 474
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_6

    :catch_b
    move-exception v0

    .line 471
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    const-string v2, "Unable to lock autofocus"

    invoke-static {v1, v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 472
    invoke-direct {p0, v9}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    .line 478
    :goto_6
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, " CameraActions.AUTO_FOCUS --> "

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 403
    :pswitch_c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;

    .line 404
    invoke-direct {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->applyToRequest(Lcom/arcsoft/camera2/portability/AndroidCamera2Settings;)V

    goto/16 :goto_7

    :pswitch_d
    if-eqz p1, :cond_15

    .line 360
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_15

    move v2, v3

    .line 361
    :cond_15
    iget-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mEnablePreviewCallback:Z

    if-ne v0, v2, :cond_16

    goto/16 :goto_7

    .line 365
    :cond_16
    iput-boolean v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mEnablePreviewCallback:Z

    .line 367
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    invoke-static {v0, v7}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 371
    invoke-direct {p0, v8}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    .line 373
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mPreviewDataReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_17

    .line 374
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/media/ImageReader$OnImageAvailableListener;

    invoke-virtual {v0, v1, p0}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 378
    :cond_17
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->startPreview()Z

    goto/16 :goto_7

    .line 346
    :pswitch_e
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v0

    if-ge v0, v9, :cond_18

    .line 347
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Refusing to stop preview at inappropriate time"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 351
    :cond_18
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_19

    .line 352
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    invoke-static {v0, v7}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 353
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->stopRepeating()V

    .line 355
    :cond_19
    invoke-direct {p0, v8}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    goto/16 :goto_7

    .line 333
    :pswitch_f
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v0

    if-eq v0, v8, :cond_1a

    .line 335
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Refusing to start preview at inappropriate time"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 338
    :cond_1a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mOneshotPreviewingCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    .line 339
    invoke-direct {p0, v9}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    .line 340
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->startPreview()Z

    move-result v0

    if-nez v0, :cond_23

    .line 341
    invoke-direct {p0, v8}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    goto/16 :goto_7

    .line 319
    :pswitch_10
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/SurfaceTexture;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    goto/16 :goto_7

    .line 323
    :cond_1b
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->closePreviewTexture()V

    goto/16 :goto_7

    .line 538
    :cond_1c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mFaceDetectCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$FaceDetectionCbForward;

    goto/16 :goto_7

    .line 328
    :cond_1d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/media/MediaRecorder;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->setMediaRecorder(Landroid/media/MediaRecorder;)V

    goto/16 :goto_7

    .line 302
    :cond_1e
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v0

    if-ne v0, v3, :cond_1f

    .line 303
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Ignoring release at inappropriate time"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 307
    :cond_1f
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->releaseCameraResource()V

    .line 308
    invoke-direct {p0, v3}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->changeCameraState(I)V

    goto/16 :goto_7

    .line 279
    :cond_20
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    .line 280
    iget v4, p1, Landroid/os/Message;->arg1:I

    .line 282
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v5}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v5

    invoke-virtual {v5}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v5

    if-le v5, v3, :cond_21

    .line 283
    invoke-virtual {p0, v4}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->generateHistoryString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v4, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onDeviceOpenedAlready(ILjava/lang/String;)V

    goto :goto_7

    .line 287
    :cond_21
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    .line 288
    iput v4, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraIndex:I

    .line 289
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Ljava/util/List;

    move-result-object v0

    iget v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraIndex:I

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraId:Ljava/lang/String;

    .line 290
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v5, "Opening camera index %d (id %s) with camera2 API"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraId:Ljava/lang/String;

    aput-object v2, v1, v3

    invoke-static {v5, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 292
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraId:Ljava/lang/String;

    if-nez v0, :cond_22

    .line 293
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-interface {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onCameraDisabled(I)V

    goto :goto_7

    .line 296
    :cond_22
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CameraManager.openCamera(cameraId, cb, handler) cameraId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",cb="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraDeviceStateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",handler="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 297
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$300(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;)Landroid/hardware/camera2/CameraManager;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mArcCameraId:Ljava/lang/String;

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->mCameraDeviceStateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    invoke-virtual {v0, v1, v2, p0}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_c
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 800
    :cond_23
    :goto_7
    :pswitch_11
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->unblockSyncWaiters(Landroid/os/Message;)V

    goto :goto_8

    :catchall_0
    move-exception p0

    goto :goto_9

    .line 795
    :catch_c
    :try_start_a
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->checkException(Landroid/os/Message;)Z

    move-result p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    if-eqz p0, :cond_23

    .line 800
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->unblockSyncWaiters(Landroid/os/Message;)V

    return-void

    :catch_d
    move-exception v0

    .line 783
    :try_start_b
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->checkException(Landroid/os/Message;)Z

    move-result v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    if-eqz v1, :cond_24

    .line 800
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->unblockSyncWaiters(Landroid/os/Message;)V

    return-void

    .line 787
    :cond_24
    :try_start_c
    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1;

    invoke-direct {v1, p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Ljava/lang/RuntimeException;)V

    invoke-virtual {p0, v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    goto :goto_7

    :goto_8
    return-void

    .line 800
    :goto_9
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->unblockSyncWaiters(Landroid/os/Message;)V

    .line 801
    throw p0

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xc9
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_c
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x12d
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_11
        :pswitch_8
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1f5
        :pswitch_11
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x259
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
