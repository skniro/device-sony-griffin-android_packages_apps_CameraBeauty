.class Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;
.super Ljava/lang/Object;
.source "ThermalReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LowTempBurnTimeoutTimer"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;
    }
.end annotation


# static fields
.field static final INVALID_TIMER_TIME:J = -0x1L


# instance fields
.field private mTimer:Ljava/util/Timer;

.field private mTimerToBeExpiredTimeMillis:J

.field final synthetic this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;


# direct methods
.method private constructor <init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;)V
    .locals 2

    .line 261
    iput-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 262
    iput-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->mTimer:Ljava/util/Timer;

    const-wide/16 v0, -0x1

    .line 267
    iput-wide v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->mTimerToBeExpiredTimeMillis:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$1;)V
    .locals 0

    .line 261
    invoke-direct {p0, p1}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;-><init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;)V

    return-void
.end method

.method private getRemainedTimeMillis()J
    .locals 6

    .line 270
    iget-wide v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->mTimerToBeExpiredTimeMillis:J

    const-wide/16 v2, -0x1

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    return-wide v2

    .line 274
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x0

    cmp-long p0, v0, v4

    if-gtz p0, :cond_1

    return-wide v2

    :cond_1
    return-wide v0
.end method


# virtual methods
.method public final declared-synchronized cancel()V
    .locals 2

    monitor-enter p0

    .line 306
    :try_start_0
    iget-object v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->mTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 307
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 308
    iget-object v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->mTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    const/4 v0, 0x0

    .line 309
    iput-object v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->mTimer:Ljava/util/Timer;

    const-wide/16 v0, -0x1

    .line 310
    iput-wide v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->mTimerToBeExpiredTimeMillis:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 312
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized requestTimeMillis(J)V
    .locals 4

    monitor-enter p0

    .line 289
    :try_start_0
    invoke-direct {p0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->getRemainedTimeMillis()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    cmp-long v0, v0, p1

    if-gez v0, :cond_0

    .line 292
    monitor-exit p0

    return-void

    .line 296
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->cancel()V

    .line 297
    new-instance v0, Ljava/util/Timer;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/Timer;-><init>(Z)V

    iput-object v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->mTimer:Ljava/util/Timer;

    .line 298
    new-instance v1, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;-><init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$1;)V

    invoke-virtual {v0, v1, p1, p2}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 299
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->mTimerToBeExpiredTimeMillis:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 300
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
