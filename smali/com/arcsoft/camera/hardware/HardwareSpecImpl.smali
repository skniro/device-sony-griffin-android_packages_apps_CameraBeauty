.class public Lcom/arcsoft/camera/hardware/HardwareSpecImpl;
.super Ljava/lang/Object;
.source "HardwareSpecImpl.java"

# interfaces
.implements Lcom/arcsoft/camera/hardware/HardwareSpec;


# instance fields
.field private final mIsFlashModeSupported:Z

.field private final mIsFrontCameraModeSupported:Z

.field private final mIsHdrModeSupported:Z


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/app/CameraProvider;Lcom/arcsoft/camera2/portability/CameraCapabilities;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    invoke-interface {p1}, Lcom/arcsoft/camera/app/CameraProvider;->getFirstFrontCameraId()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;->mIsFrontCameraModeSupported:Z

    .line 39
    sget-object p1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->HDR:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-virtual {p2, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;->mIsHdrModeSupported:Z

    .line 42
    invoke-direct {p0, p2}, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;->isFlashSupported(Lcom/arcsoft/camera2/portability/CameraCapabilities;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;->mIsFlashModeSupported:Z

    return-void
.end method

.method private isFlashSupported(Lcom/arcsoft/camera2/portability/CameraCapabilities;)Z
    .locals 0

    .line 64
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getCameraSupportedFlashModes()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    const/4 p1, 0x1

    if-le p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public isFlashSupported()Z
    .locals 0

    .line 57
    iget-boolean p0, p0, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;->mIsFlashModeSupported:Z

    return p0
.end method

.method public isFrontCameraSupported()Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;->mIsFrontCameraModeSupported:Z

    return p0
.end method

.method public isHdrSupported()Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;->mIsHdrModeSupported:Z

    return p0
.end method
