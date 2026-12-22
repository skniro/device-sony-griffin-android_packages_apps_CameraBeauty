.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ParametersCache"
.end annotation


# instance fields
.field private final mCameraDevice:Landroid/hardware/Camera;

.field private mCameraParameters:Landroid/hardware/Camera$Parameters;


# direct methods
.method public constructor <init>(Landroid/hardware/Camera;)V
    .locals 0

    .line 215
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 216
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->mCameraDevice:Landroid/hardware/Camera;

    return-void
.end method


# virtual methods
.method public declared-synchronized getBlocking()Landroid/hardware/Camera$Parameters;
    .locals 2

    monitor-enter p0

    .line 227
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->mCameraParameters:Landroid/hardware/Camera$Parameters;

    if-nez v0, :cond_1

    .line 228
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->mCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->mCameraParameters:Landroid/hardware/Camera$Parameters;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 230
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Camera object returned null parameters!"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 231
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "camera.getParameters returned null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 234
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->mCameraParameters:Landroid/hardware/Camera$Parameters;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized invalidate()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 220
    :try_start_0
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->mCameraParameters:Landroid/hardware/Camera$Parameters;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 221
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
