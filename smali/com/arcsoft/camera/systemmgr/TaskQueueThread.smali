.class public Lcom/arcsoft/camera/systemmgr/TaskQueueThread;
.super Ljava/lang/Thread;
.source "TaskQueueThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;
    }
.end annotation


# instance fields
.field private final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private final mListener:Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;

.field private final mLock:[B

.field private final mTaskQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/arcsoft/camera/systemmgr/MyRunable;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mbPaused:Z

.field private volatile mbRunning:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;-><init>(Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;)V

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;)V
    .locals 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 10
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "TaskQueueThread"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 39
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mTaskQueue:Ljava/util/Queue;

    const/4 v0, 0x0

    new-array v1, v0, [B

    .line 40
    iput-object v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    .line 42
    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbRunning:Z

    .line 43
    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbPaused:Z

    .line 45
    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mListener:Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;

    return-void
.end method

.method private safeOnPause()V
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mListener:Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;

    if-eqz p0, :cond_0

    .line 213
    invoke-interface {p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;->onPause()V

    :cond_0
    return-void
.end method

.method private safeOnResume()V
    .locals 0

    .line 207
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mListener:Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;

    if-eqz p0, :cond_0

    .line 208
    invoke-interface {p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;->onResume()V

    :cond_0
    return-void
.end method

.method private safeOnStart()V
    .locals 0

    .line 197
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mListener:Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;

    if-eqz p0, :cond_0

    .line 198
    invoke-interface {p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;->onStart()V

    :cond_0
    return-void
.end method

.method private safeOnStop()V
    .locals 0

    .line 202
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mListener:Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;

    if-eqz p0, :cond_0

    .line 203
    invoke-interface {p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;->onStop()V

    :cond_0
    return-void
.end method

.method private safeOnWaitNewTask()V
    .locals 0

    .line 217
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mListener:Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;

    if-eqz p0, :cond_0

    .line 218
    invoke-interface {p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;->onWaitNewTask()V

    :cond_0
    return-void
.end method

.method private waitDone()V
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "waitDone   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 137
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    monitor-enter v0

    .line 138
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mTaskQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 140
    :try_start_1
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 142
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 145
    :cond_0
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 147
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "waitDone   --->"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 145
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method


# virtual methods
.method public addTask(Lcom/arcsoft/camera/systemmgr/MyRunable;)Z
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->addTask(Lcom/arcsoft/camera/systemmgr/MyRunable;Z)Z

    move-result p0

    return p0
.end method

.method public addTask(Lcom/arcsoft/camera/systemmgr/MyRunable;Z)Z
    .locals 3

    .line 53
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "addTask   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 54
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addTask   removePreviousTask: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 59
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "addTask   task is null"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 63
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    monitor-enter v0

    if-eqz p2, :cond_1

    .line 65
    :try_start_0
    iget-object p2, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mTaskQueue:Ljava/util/Queue;

    invoke-interface {p2}, Ljava/util/Queue;->clear()V

    .line 67
    :cond_1
    iget-object p2, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mTaskQueue:Ljava/util/Queue;

    invoke-interface {p2, p1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    move-result p1

    .line 68
    iget-boolean p2, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbPaused:Z

    if-nez p2, :cond_2

    .line 69
    iget-object p2, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    .line 71
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    iget-object p2, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addTask   res = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 75
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "addTask   --->"

    invoke-static {p0, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return p1

    :catchall_0
    move-exception p0

    .line 71
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public pauseThread()V
    .locals 3

    .line 90
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "pauseThread   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 92
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    monitor-enter v0

    .line 93
    :try_start_0
    iget-boolean v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbPaused:Z

    const/4 v2, 0x1

    .line 94
    iput-boolean v2, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbPaused:Z

    if-nez v1, :cond_0

    .line 96
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 98
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "pauseThread   --->"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 98
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public resumeThread()V
    .locals 3

    .line 104
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "resumeThread   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    monitor-enter v0

    .line 107
    :try_start_0
    iget-boolean v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbPaused:Z

    const/4 v2, 0x0

    .line 108
    iput-boolean v2, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbPaused:Z

    if-eqz v1, :cond_0

    .line 110
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 112
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "resumeThread   --->"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 112
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public run()V
    .locals 2

    .line 152
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "run   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 153
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->safeOnStart()V

    .line 155
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbRunning:Z

    if-eqz v0, :cond_3

    .line 157
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    monitor-enter v0

    .line 158
    :try_start_0
    iget-boolean v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbPaused:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_1

    .line 160
    :try_start_1
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->safeOnPause()V

    .line 162
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 164
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->safeOnResume()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 167
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 169
    :goto_1
    iget-boolean v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbRunning:Z

    if-nez v1, :cond_1

    .line 170
    monitor-exit v0

    goto :goto_3

    .line 172
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mTaskQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/systemmgr/MyRunable;

    .line 173
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v1, :cond_2

    .line 175
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    monitor-enter v0

    .line 176
    :try_start_3
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 178
    :try_start_4
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->safeOnWaitNewTask()V

    .line 179
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :catch_1
    move-exception v1

    .line 181
    :try_start_5
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 183
    :goto_2
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0

    .line 185
    :cond_2
    invoke-interface {v1}, Lcom/arcsoft/camera/systemmgr/MyRunable;->run()V

    .line 186
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mListener:Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;

    if-eqz v0, :cond_0

    .line 187
    invoke-interface {v0, v1}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;->onTaskDone(Lcom/arcsoft/camera/systemmgr/MyRunable;)V

    goto :goto_0

    :catchall_1
    move-exception p0

    .line 173
    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p0

    .line 192
    :cond_3
    :goto_3
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->safeOnStop()V

    .line 194
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "run   --->"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized start()V
    .locals 2

    monitor-enter p0

    .line 81
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "start   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 83
    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbRunning:Z

    .line 84
    invoke-super {p0}, Ljava/lang/Thread;->start()V

    .line 86
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "start   --->"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public stop(Z)V
    .locals 3

    .line 118
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "stop   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 119
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stop   bWaitDone = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 122
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->waitDone()V

    .line 125
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    monitor-enter p1

    const/4 v0, 0x0

    .line 126
    :try_start_0
    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mbRunning:Z

    .line 127
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mTaskQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V

    .line 128
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->mLock:[B

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 129
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 131
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "stop   --->"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 129
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
