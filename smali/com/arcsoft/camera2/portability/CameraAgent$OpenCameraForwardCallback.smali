.class public Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OpenCameraForwardCallback"
.end annotation


# instance fields
.field private final mCallbackHandler:Landroid/os/Handler;

.field private final mCameraOpenCB:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;


# direct methods
.method private constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V
    .locals 3

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgent;->access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CameraOpenCallbackForward: h ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 58
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->mCallbackHandler:Landroid/os/Handler;

    .line 59
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->mCameraOpenCB:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    return-void
.end method

.method static synthetic access$200(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->mCameraOpenCB:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    return-object p0
.end method

.method public static getInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;
    .locals 1

    if-eqz p1, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    .line 66
    :cond_0
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V

    return-object v0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onCameraDisabled(I)V
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->mCallbackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$5;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$5;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onCameraOpened(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->mCallbackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$2;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$2;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDeviceOpenFailure(ILjava/lang/String;)V
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->mCallbackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$3;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDeviceOpenedAlready(ILjava/lang/String;)V
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->mCallbackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$4;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onReconnectionFailure(Lcom/arcsoft/camera2/portability/CameraAgent;Ljava/lang/String;)V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->mCallbackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$1;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;Lcom/arcsoft/camera2/portability/CameraAgent;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
