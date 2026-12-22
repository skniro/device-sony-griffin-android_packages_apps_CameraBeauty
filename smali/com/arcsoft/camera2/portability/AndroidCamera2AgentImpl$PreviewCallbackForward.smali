.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;
.super Ljava/lang/Object;
.source "AndroidCamera2AgentImpl.java"

# interfaces
.implements Landroid/media/ImageReader$OnImageAvailableListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PreviewCallbackForward"
.end annotation


# instance fields
.field private final mCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;

.field private final mCamera:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private mDumpData:Z

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V
    .locals 1

    .line 2326
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2306
    iput-boolean v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;->mDumpData:Z

    .line 2327
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;->mHandler:Landroid/os/Handler;

    .line 2328
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;->mCamera:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 2329
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;->mCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;

    return-void
.end method

.method static synthetic access$4700(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
    .locals 0

    .line 2300
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;->mCamera:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    return-object p0
.end method

.method static synthetic access$4800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;
    .locals 0

    .line 2300
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;->mCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;

    return-object p0
.end method

.method public static getNewInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;
    .locals 1

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 2323
    :cond_0
    new-instance v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;

    invoke-direct {v0, p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V

    return-object v0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onImageAvailable(Landroid/media/ImageReader;)V
    .locals 3

    const-string v0, "preview_frame"

    .line 2334
    invoke-static {v0}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->start(Ljava/lang/String;)V

    .line 2336
    :try_start_0
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 2340
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$1400()Lcom/arcsoft/camera/utils/FpsStatistics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/FpsStatistics;->onFrameAvailable()V

    .line 2345
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$400()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$500()Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 2346
    invoke-static {p1, v0}, Lcom/arcsoft/camera/utils/YuvUtil;->getDataFromImage(Landroid/media/Image;I)[B

    move-result-object v0

    .line 2347
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$500()Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;->mCamera:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-interface {v1, v0, v2}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;->onAutoPreview([BLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    const/4 v0, 0x0

    .line 2348
    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$402(Z)Z

    const/4 v0, 0x0

    .line 2349
    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$502(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;

    .line 2352
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward$1;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;Landroid/media/Image;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 2359
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    return-void

    .line 2362
    :goto_1
    throw p0
.end method
