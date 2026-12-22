.class public abstract Lcom/arcsoft/camera2/portability/CameraStateHolder;
.super Ljava/lang/Object;
.source "CameraStateHolder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/CameraStateHolder$ShotingConditionChecker;
    }
.end annotation


# static fields
.field private static final dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mDummyState:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "CamStateHolder"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/CameraStateHolder;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V

    return-void
.end method

.method private waitForShotingCondition(Lcom/arcsoft/camera2/portability/CameraStateHolder$ShotingConditionChecker;J)Z
    .locals 3

    .line 61
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    .line 62
    monitor-enter p0

    .line 63
    :goto_0
    :try_start_0
    invoke-interface {p1}, Lcom/arcsoft/camera2/portability/CameraStateHolder$ShotingConditionChecker;->onSuccess()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_1

    .line 65
    :try_start_1
    invoke-virtual {p0, p2, p3}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 67
    :catch_0
    :try_start_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    cmp-long p1, p1, v0

    if-lez p1, :cond_0

    .line 69
    sget-object p1, Lcom/arcsoft/camera2/portability/CameraStateHolder;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "Timeout waiting."

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    .line 71
    monitor-exit p0

    return p1

    .line 74
    :cond_1
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method


# virtual methods
.method public declared-synchronized getCameraState()I
    .locals 1

    monitor-enter p0

    .line 41
    :try_start_0
    iget v0, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder;->mDummyState:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setCameraState(I)V
    .locals 3

    monitor-enter p0

    .line 33
    :try_start_0
    iget v0, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder;->mDummyState:I

    if-eq v0, p1, :cond_0

    .line 34
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraStateHolder;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setState - state = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 36
    :cond_0
    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder;->mDummyState:I

    .line 37
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public waitForCameraStates(I)Z
    .locals 3

    .line 86
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraStateHolder;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "waitForStates - states = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 87
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraStateHolder$1;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera2/portability/CameraStateHolder$1;-><init>(Lcom/arcsoft/camera2/portability/CameraStateHolder;I)V

    const-wide/16 v1, 0xbb8

    invoke-direct {p0, v0, v1, v2}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->waitForShotingCondition(Lcom/arcsoft/camera2/portability/CameraStateHolder$ShotingConditionChecker;J)Z

    move-result p0

    return p0
.end method

.method public waitToAvoidStates(I)Z
    .locals 3

    .line 103
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraStateHolder;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "waitToAvoidStates - states = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 104
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraStateHolder$2;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera2/portability/CameraStateHolder$2;-><init>(Lcom/arcsoft/camera2/portability/CameraStateHolder;I)V

    const-wide/16 v1, 0xbb8

    invoke-direct {p0, v0, v1, v2}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->waitForShotingCondition(Lcom/arcsoft/camera2/portability/CameraStateHolder$ShotingConditionChecker;J)Z

    move-result p0

    return p0
.end method
