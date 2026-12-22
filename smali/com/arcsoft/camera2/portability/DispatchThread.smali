.class public Lcom/arcsoft/camera2/portability/DispatchThread;
.super Ljava/lang/Thread;
.source "DispatchThread.java"


# static fields
.field private static final LENGTH_QUEUE_MESSAGE_MAX:J = 0x100L

.field private static final dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private final mDummyLock:[B

.field private mEndedIs:Ljava/lang/Boolean;

.field private final mHandlerCamera:Landroid/os/Handler;

.field private final mLockEndedIs:Ljava/lang/Object;

.field private final mQueueJob:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/arcsoft/camera/systemmgr/MyRunable;",
            ">;"
        }
    .end annotation
.end field

.field private final mThreadHandlerCamera:Landroid/os/HandlerThread;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 32
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "DispatchThread"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/DispatchThread;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/os/HandlerThread;)V
    .locals 2

    const-string v0, "Camera Job Dispatch Thread"

    .line 43
    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 39
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mLockEndedIs:Ljava/lang/Object;

    const/4 v0, 0x0

    new-array v1, v0, [B

    .line 40
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mDummyLock:[B

    .line 44
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mQueueJob:Ljava/util/Queue;

    .line 45
    new-instance v1, Ljava/lang/Boolean;

    invoke-direct {v1, v0}, Ljava/lang/Boolean;-><init>(Z)V

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mEndedIs:Ljava/lang/Boolean;

    .line 46
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mHandlerCamera:Landroid/os/Handler;

    .line 47
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mThreadHandlerCamera:Landroid/os/HandlerThread;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera2/portability/DispatchThread;)[B
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mDummyLock:[B

    return-object p0
.end method

.method private isEnded()Z
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mLockEndedIs:Ljava/lang/Object;

    monitor-enter v0

    .line 116
    :try_start_0
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mEndedIs:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 117
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public end()V
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mLockEndedIs:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 107
    :try_start_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mEndedIs:Ljava/lang/Boolean;

    .line 108
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 109
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mQueueJob:Ljava/util/Queue;

    monitor-enter v1

    .line 110
    :try_start_1
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mQueueJob:Ljava/util/Queue;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 111
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 108
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public run()V
    .locals 3

    .line 125
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mQueueJob:Ljava/util/Queue;

    monitor-enter v0

    .line 126
    :goto_1
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mQueueJob:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/DispatchThread;->isEnded()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_1

    .line 128
    :try_start_1
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mQueueJob:Ljava/util/Queue;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 130
    :catch_0
    :try_start_2
    sget-object v1, Lcom/arcsoft/camera2/portability/DispatchThread;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "Dispatcher thread wait() interrupted, exiting"

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 135
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mQueueJob:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/systemmgr/MyRunable;

    .line 136
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v1, :cond_3

    .line 141
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/DispatchThread;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 165
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-le v0, v1, :cond_2

    .line 166
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mThreadHandlerCamera:Landroid/os/HandlerThread;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->quitSafely()Z

    goto :goto_2

    .line 168
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mThreadHandlerCamera:Landroid/os/HandlerThread;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->quit()Z

    :goto_2
    return-void

    .line 147
    :cond_3
    invoke-interface {v1}, Lcom/arcsoft/camera/systemmgr/MyRunable;->run()V

    .line 149
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mDummyLock:[B

    monitor-enter v1

    .line 150
    :try_start_3
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mHandlerCamera:Landroid/os/Handler;

    new-instance v2, Lcom/arcsoft/camera2/portability/DispatchThread$1;

    invoke-direct {v2, p0}, Lcom/arcsoft/camera2/portability/DispatchThread$1;-><init>(Lcom/arcsoft/camera2/portability/DispatchThread;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 159
    :try_start_4
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mDummyLock:[B

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_3

    :catch_1
    move-exception v0

    .line 161
    :try_start_5
    sget-object v2, Lcom/arcsoft/camera2/portability/DispatchThread;->dummyTAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 163
    :goto_3
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 136
    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p0
.end method

.method public runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V
    .locals 5

    .line 57
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/DispatchThread;->isEnded()Z

    move-result v0

    if-nez v0, :cond_1

    .line 60
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mQueueJob:Ljava/util/Queue;

    monitor-enter v0

    .line 61
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mQueueJob:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->size()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x100

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    .line 65
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mQueueJob:Ljava/util/Queue;

    invoke-interface {v1, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 66
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/DispatchThread;->mQueueJob:Ljava/util/Queue;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 67
    monitor-exit v0

    return-void

    .line 62
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Camera master thread job queue full"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    .line 67
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 58
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Trying to run job on interrupted dispatcher thread"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public runJobSync(Lcom/arcsoft/camera/systemmgr/MyRunable;Ljava/lang/Object;JLjava/lang/String;)V
    .locals 2

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Timeout waiting "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    .line 83
    monitor-enter p2

    .line 84
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-long/2addr v0, p3

    .line 86
    :try_start_1
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/DispatchThread;->runJob(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    .line 88
    invoke-virtual {p2, p3, p4}, Ljava/lang/Object;->wait(J)V

    .line 91
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, p5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 95
    :catch_0
    :try_start_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    cmp-long p0, p0, v0

    if-gtz p0, :cond_1

    .line 99
    :goto_0
    monitor-exit p2

    return-void

    .line 96
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, p5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    .line 99
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method
