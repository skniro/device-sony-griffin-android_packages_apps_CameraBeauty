.class public Lcom/arcsoft/camera/utils/ReferenceClock;
.super Ljava/lang/Object;
.source "ReferenceClock.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;,
        Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;
    }
.end annotation


# instance fields
.field private mElapsedTimeOffsetMillis:J

.field private mInitialUptimeMillis:J

.field private mIsMeasuring:Z

.field private mTickCallback:Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;

.field private mTickEvent:Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;

.field private mTickHandler:Landroid/os/Handler;

.field private mTickInterval:J


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 8
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mElapsedTimeOffsetMillis:J

    .line 9
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mInitialUptimeMillis:J

    const/4 v2, 0x0

    .line 10
    iput-boolean v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mIsMeasuring:Z

    const/4 v2, 0x0

    .line 11
    iput-object v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickCallback:Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;

    .line 12
    new-instance v3, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;

    invoke-direct {v3, p0, v2}, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;-><init>(Lcom/arcsoft/camera/utils/ReferenceClock;Lcom/arcsoft/camera/utils/ReferenceClock$1;)V

    iput-object v3, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickEvent:Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;

    .line 13
    iput-object v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickHandler:Landroid/os/Handler;

    .line 14
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickInterval:J

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;J)V
    .locals 4

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 8
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mElapsedTimeOffsetMillis:J

    .line 9
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mInitialUptimeMillis:J

    const/4 v2, 0x0

    .line 10
    iput-boolean v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mIsMeasuring:Z

    const/4 v2, 0x0

    .line 11
    iput-object v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickCallback:Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;

    .line 12
    new-instance v3, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;

    invoke-direct {v3, p0, v2}, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;-><init>(Lcom/arcsoft/camera/utils/ReferenceClock;Lcom/arcsoft/camera/utils/ReferenceClock$1;)V

    iput-object v3, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickEvent:Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;

    .line 23
    iput-object p1, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickHandler:Landroid/os/Handler;

    .line 24
    iput-object p2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickCallback:Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;

    .line 25
    iput-wide p3, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickInterval:J

    cmp-long p0, p3, v0

    if-lez p0, :cond_0

    return-void

    .line 28
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "tickIntervalMillis must be lager that 0."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/utils/ReferenceClock;)Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;
    .locals 0

    .line 6
    iget-object p0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickCallback:Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;

    return-object p0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/utils/ReferenceClock;)J
    .locals 2

    .line 6
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/ReferenceClock;->now()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/utils/ReferenceClock;J)V
    .locals 0

    .line 6
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/utils/ReferenceClock;->scheduleNextTickEvent(J)V

    return-void
.end method

.method private cancelTickEvent()V
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 36
    iget-object p0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickEvent:Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private computeElapsedTime(J)J
    .locals 2

    .line 42
    monitor-enter p0

    .line 44
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/utils/ReferenceClock;->computeElapsedTimeSinceInitialTime(J)J

    move-result-wide p1

    .line 45
    iget-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mElapsedTimeOffsetMillis:J

    add-long/2addr v0, p1

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception p1

    .line 46
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private computeElapsedTimeSinceInitialTime(J)J
    .locals 2

    .line 51
    monitor-enter p0

    .line 53
    :try_start_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mIsMeasuring:Z

    if-eqz v0, :cond_0

    .line 55
    iget-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mInitialUptimeMillis:J

    sub-long/2addr p1, v0

    .line 57
    monitor-exit p0

    return-wide p1

    :cond_0
    const-wide/16 p1, 0x0

    .line 59
    monitor-exit p0

    return-wide p1

    :catchall_0
    move-exception p1

    .line 60
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private now()J
    .locals 2

    .line 65
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private scheduleNextTickEvent(J)V
    .locals 6

    .line 70
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 72
    monitor-enter p0

    .line 74
    :try_start_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mIsMeasuring:Z

    if-eqz v0, :cond_0

    .line 76
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/utils/ReferenceClock;->computeElapsedTime(J)J

    move-result-wide p1

    iget-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickInterval:J

    div-long/2addr p1, v0

    .line 77
    iget-object v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickEvent:Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;

    const-wide/16 v3, 0x1

    add-long/2addr p1, v3

    mul-long/2addr p1, v0

    invoke-static {v2, p1, p2}, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;->access$102(Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;J)J

    .line 78
    iget-object p1, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickEvent:Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;

    invoke-static {p1}, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;->access$100(Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;)J

    move-result-wide p1

    .line 79
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickEvent:Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;

    iget-wide v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mInitialUptimeMillis:J

    iget-wide v4, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mElapsedTimeOffsetMillis:J

    sub-long/2addr p1, v4

    add-long/2addr v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 81
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public elapsedTimeMillis()J
    .locals 2

    .line 87
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/ReferenceClock;->now()J

    move-result-wide v0

    .line 88
    monitor-enter p0

    .line 90
    :try_start_0
    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera/utils/ReferenceClock;->computeElapsedTime(J)J

    move-result-wide v0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    .line 91
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public isMeasuring()Z
    .locals 1

    .line 96
    monitor-enter p0

    .line 98
    :try_start_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mIsMeasuring:Z

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    .line 99
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public reset(J)V
    .locals 2

    .line 104
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/ReferenceClock;->now()J

    move-result-wide v0

    .line 105
    monitor-enter p0

    .line 107
    :try_start_0
    iput-wide p1, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mElapsedTimeOffsetMillis:J

    .line 108
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mInitialUptimeMillis:J

    .line 109
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public resume()V
    .locals 6

    .line 114
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/ReferenceClock;->now()J

    move-result-wide v0

    .line 115
    monitor-enter p0

    .line 117
    :try_start_0
    iget-boolean v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mIsMeasuring:Z

    if-nez v2, :cond_1

    .line 119
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mInitialUptimeMillis:J

    .line 120
    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera/utils/ReferenceClock;->computeElapsedTime(J)J

    move-result-wide v2

    iget-object v4, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickEvent:Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;

    invoke-static {v4}, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;->access$100(Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 122
    iget-object v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickCallback:Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;

    iget-object v3, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mTickEvent:Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;

    invoke-static {v3}, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;->access$100(Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;)J

    move-result-wide v3

    invoke-interface {v2, v3, v4}, Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;->onTick(J)V

    :cond_0
    const/4 v2, 0x1

    .line 125
    iput-boolean v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mIsMeasuring:Z

    .line 126
    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera/utils/ReferenceClock;->scheduleNextTickEvent(J)V

    .line 128
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public start()V
    .locals 4

    .line 133
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/ReferenceClock;->now()J

    move-result-wide v0

    .line 134
    monitor-enter p0

    const-wide/16 v2, 0x0

    .line 136
    :try_start_0
    iput-wide v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mElapsedTimeOffsetMillis:J

    .line 137
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mInitialUptimeMillis:J

    const/4 v2, 0x1

    .line 138
    iput-boolean v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mIsMeasuring:Z

    .line 139
    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera/utils/ReferenceClock;->scheduleNextTickEvent(J)V

    .line 140
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public stop()V
    .locals 4

    .line 145
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/ReferenceClock;->now()J

    move-result-wide v0

    .line 146
    monitor-enter p0

    .line 148
    :try_start_0
    iget-boolean v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mIsMeasuring:Z

    if-eqz v2, :cond_0

    .line 150
    iget-wide v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mElapsedTimeOffsetMillis:J

    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera/utils/ReferenceClock;->computeElapsedTimeSinceInitialTime(J)J

    move-result-wide v0

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mElapsedTimeOffsetMillis:J

    const-wide/16 v0, 0x0

    .line 151
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mInitialUptimeMillis:J

    const/4 v0, 0x0

    .line 152
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock;->mIsMeasuring:Z

    .line 153
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/ReferenceClock;->cancelTickEvent()V

    .line 155
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
