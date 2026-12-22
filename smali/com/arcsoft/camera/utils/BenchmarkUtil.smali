.class public Lcom/arcsoft/camera/utils/BenchmarkUtil;
.super Ljava/lang/Object;
.source "BenchmarkUtil.java"


# static fields
.field private static DEBUG:Z = false

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final TOP_METHOD_LEVEL:I = 0x1

.field private static mStartTimeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "BenchmarkUtil"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/utils/BenchmarkUtil;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 13
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/arcsoft/camera/utils/BenchmarkUtil;->mStartTimeMap:Ljava/util/Map;

    const/4 v0, 0x0

    .line 14
    sput-boolean v0, Lcom/arcsoft/camera/utils/BenchmarkUtil;->DEBUG:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static printLog(Ljava/lang/String;J)V
    .locals 2

    .line 132
    sget-boolean v0, Lcom/arcsoft/camera/utils/BenchmarkUtil;->DEBUG:Z

    if-nez v0, :cond_0

    return-void

    .line 135
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "->cost_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "_ms"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 136
    sget-object p1, Lcom/arcsoft/camera/utils/BenchmarkUtil;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 137
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDumpKpiLog()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 138
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera/debug/LogUtil;->dumpToFile(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private static printLog(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 2

    .line 121
    sget-boolean v0, Lcom/arcsoft/camera/utils/BenchmarkUtil;->DEBUG:Z

    if-nez v0, :cond_0

    return-void

    .line 124
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "->cost_"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "_ms"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 125
    sget-object p1, Lcom/arcsoft/camera/utils/BenchmarkUtil;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 126
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDumpKpiLog()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 127
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera/debug/LogUtil;->dumpToFile(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static reset()V
    .locals 1

    .line 112
    sget-boolean v0, Lcom/arcsoft/camera/utils/BenchmarkUtil;->DEBUG:Z

    if-nez v0, :cond_0

    return-void

    .line 115
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/utils/BenchmarkUtil;->mStartTimeMap:Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 116
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_1
    return-void
.end method

.method public static setDebugMode(Z)V
    .locals 0

    .line 22
    sput-boolean p0, Lcom/arcsoft/camera/utils/BenchmarkUtil;->DEBUG:Z

    return-void
.end method

.method public static declared-synchronized start()V
    .locals 5

    const-class v0, Lcom/arcsoft/camera/utils/BenchmarkUtil;

    monitor-enter v0

    .line 29
    :try_start_0
    sget-boolean v1, Lcom/arcsoft/camera/utils/BenchmarkUtil;->DEBUG:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 30
    monitor-exit v0

    return-void

    .line 32
    :cond_0
    :try_start_1
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 33
    array-length v2, v1

    if-lez v2, :cond_1

    const/4 v2, 0x1

    .line 34
    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v3

    .line 35
    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v1

    .line 36
    sget-object v2, Lcom/arcsoft/camera/utils/BenchmarkUtil;->mStartTimeMap:Ljava/util/Map;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized start(Ljava/lang/String;)V
    .locals 4

    const-class v0, Lcom/arcsoft/camera/utils/BenchmarkUtil;

    monitor-enter v0

    .line 44
    :try_start_0
    sget-boolean v1, Lcom/arcsoft/camera/utils/BenchmarkUtil;->DEBUG:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 45
    monitor-exit v0

    return-void

    :cond_0
    if-nez p0, :cond_1

    .line 48
    :try_start_1
    sget-object p0, Lcom/arcsoft/camera/utils/BenchmarkUtil;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "label cannot be NULL"

    invoke-static {p0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 49
    monitor-exit v0

    return-void

    .line 51
    :cond_1
    :try_start_2
    sget-object v1, Lcom/arcsoft/camera/utils/BenchmarkUtil;->mStartTimeMap:Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 52
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stop(Ljava/lang/String;)J
    .locals 9

    const-class v0, Lcom/arcsoft/camera/utils/BenchmarkUtil;

    monitor-enter v0

    .line 81
    :try_start_0
    sget-boolean v1, Lcom/arcsoft/camera/utils/BenchmarkUtil;->DEBUG:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    if-nez v1, :cond_0

    .line 82
    monitor-exit v0

    return-wide v2

    :cond_0
    if-nez p0, :cond_1

    .line 85
    :try_start_1
    sget-object p0, Lcom/arcsoft/camera/utils/BenchmarkUtil;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "label cannot be NULL"

    invoke-static {p0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    monitor-exit v0

    return-wide v2

    .line 88
    :cond_1
    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 89
    sget-object v1, Lcom/arcsoft/camera/utils/BenchmarkUtil;->mStartTimeMap:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    if-eqz v1, :cond_4

    const-string v2, ""

    .line 92
    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 93
    array-length v6, v3

    if-lez v6, :cond_3

    const/4 v2, 0x1

    .line 95
    aget-object v6, v3, v2

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v6

    move v7, v2

    .line 96
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    add-int/2addr v7, v2

    .line 97
    aget-object v6, v3, v7

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_2
    move-object v2, v6

    .line 100
    :cond_3
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long/2addr v4, v6

    .line 101
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4, v5}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->printLog(Ljava/lang/String;J)V

    .line 102
    sget-object v1, Lcom/arcsoft/camera/utils/BenchmarkUtil;->mStartTimeMap:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 103
    monitor-exit v0

    return-wide v4

    .line 105
    :cond_4
    :try_start_3
    sget-object p0, Lcom/arcsoft/camera/utils/BenchmarkUtil;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "There is no match class and method, do you forgot to call start(label) ?"

    invoke-static {p0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 108
    monitor-exit v0

    return-wide v2

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stop()V
    .locals 8

    const-class v0, Lcom/arcsoft/camera/utils/BenchmarkUtil;

    monitor-enter v0

    .line 58
    :try_start_0
    sget-boolean v1, Lcom/arcsoft/camera/utils/BenchmarkUtil;->DEBUG:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 59
    monitor-exit v0

    return-void

    .line 61
    :cond_0
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 62
    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 63
    array-length v4, v3

    if-lez v4, :cond_2

    const/4 v4, 0x1

    .line 64
    aget-object v5, v3, v4

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    .line 65
    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    .line 66
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 67
    sget-object v6, Lcom/arcsoft/camera/utils/BenchmarkUtil;->mStartTimeMap:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    if-eqz v6, :cond_1

    .line 69
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long/2addr v1, v6

    invoke-static {v5, v3, v1, v2}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->printLog(Ljava/lang/String;Ljava/lang/String;J)V

    .line 70
    sget-object v1, Lcom/arcsoft/camera/utils/BenchmarkUtil;->mStartTimeMap:Ljava/util/Map;

    invoke-interface {v1, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 72
    :cond_1
    sget-object v1, Lcom/arcsoft/camera/utils/BenchmarkUtil;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "There is no match class and method, do you forgot to call start() ?"

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 75
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
