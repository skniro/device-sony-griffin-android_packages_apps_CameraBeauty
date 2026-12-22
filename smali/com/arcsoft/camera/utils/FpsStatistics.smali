.class public Lcom/arcsoft/camera/utils/FpsStatistics;
.super Ljava/lang/Object;
.source "FpsStatistics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;
    }
.end annotation


# static fields
.field private static final TIME_INTERVAL:J = 0x3e8L


# instance fields
.field private mFrameCount:J

.field private mLastTimeStamp:J

.field private mListener:Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;

.field private mbStarted:Z


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mListener:Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;

    const/4 p1, 0x0

    .line 17
    iput-boolean p1, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mbStarted:Z

    return-void
.end method


# virtual methods
.method public declared-synchronized onFrameAvailable()V
    .locals 12

    monitor-enter p0

    .line 29
    :try_start_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mbStarted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 30
    monitor-exit p0

    return-void

    .line 33
    :cond_0
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 34
    iget-wide v2, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mFrameCount:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mFrameCount:J

    .line 35
    iget-wide v4, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mLastTimeStamp:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-nez v8, :cond_1

    .line 36
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mLastTimeStamp:J

    goto :goto_0

    :cond_1
    sub-long v8, v0, v4

    const-wide/16 v10, 0x3e8

    cmp-long v8, v8, v10

    if-lez v8, :cond_3

    sub-long v4, v0, v4

    const/high16 v8, 0x3f800000    # 1.0f

    long-to-float v2, v2

    mul-float/2addr v2, v8

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float/2addr v2, v3

    long-to-float v3, v4

    div-float/2addr v2, v3

    .line 40
    iget-object v3, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mListener:Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;

    if-eqz v3, :cond_2

    .line 41
    invoke-interface {v3, v2}, Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;->onFpsChanged(F)V

    .line 43
    :cond_2
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mLastTimeStamp:J

    .line 44
    iput-wide v6, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mFrameCount:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    :cond_3
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized start()V
    .locals 2

    monitor-enter p0

    .line 21
    :try_start_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mbStarted:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    .line 22
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mFrameCount:J

    .line 23
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mLastTimeStamp:J

    const/4 v0, 0x1

    .line 24
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mbStarted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stop()V
    .locals 2

    monitor-enter p0

    .line 49
    :try_start_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mbStarted:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mbStarted:Z

    const-wide/16 v0, 0x0

    .line 51
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mFrameCount:J

    .line 52
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/FpsStatistics;->mLastTimeStamp:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
