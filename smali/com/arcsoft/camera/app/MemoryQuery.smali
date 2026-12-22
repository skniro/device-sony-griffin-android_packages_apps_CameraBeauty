.class public Lcom/arcsoft/camera/app/MemoryQuery;
.super Ljava/lang/Object;
.source "MemoryQuery.java"


# static fields
.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final PARAM_BYTES_IN_KILOBYTE:J = 0x400L

.field private static final PARAM_BYTES_IN_MEGABYTE:J = 0x100000L

.field public static final PARAM_KEY_DALVIK_PSS:Ljava/lang/String; = "dalvikPSS"

.field public static final PARAM_KEY_LARGE_MEMORY_CLASS:Ljava/lang/String; = "largeMemoryClass"

.field public static final PARAM_KEY_LAST_TRIM_LEVEL:Ljava/lang/String; = "lastTrimLevel"

.field public static final PARAM_KEY_LOW_MEMORY:Ljava/lang/String; = "lowMemory"

.field public static final PARAM_KEY_MEMORY_AVAILABLE:Ljava/lang/String; = "availMem"

.field public static final PARAM_KEY_MEMORY_CLASS:Ljava/lang/String; = "memoryClass"

.field public static final PARAM_KEY_NATIVE_PSS:Ljava/lang/String; = "nativePSS"

.field public static final PARAM_KEY_OTHER_PSS:Ljava/lang/String; = "otherPSS"

.field public static final PARAM_KEY_THRESHOLD:Ljava/lang/String; = "threshold"

.field public static final PARAM_KEY_TIMESTAMP:Ljava/lang/String; = "timestamp"

.field public static final PARAM_KEY_TOTAL_MEMORY:Ljava/lang/String; = "totalMem"

.field public static final PARAM_KEY_TOTAL_PRIVATE_DIRTY:Ljava/lang/String; = "totalPrivateDirty"

.field public static final PARAM_KEY_TOTAL_PSS:Ljava/lang/String; = "totalPSS"

.field public static final PARAM_KEY_TOTAL_SHARED_DIRTY:Ljava/lang/String; = "totalSharedDirty"

.field public static final PARAM_REPORT_LABEL_LAUNCH:Ljava/lang/String; = "launch"


# instance fields
.field private final mActivityManager:Landroid/app/ActivityManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "MemoryQuery"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/app/MemoryQuery;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/app/ActivityManager;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/arcsoft/camera/app/MemoryQuery;->mActivityManager:Landroid/app/ActivityManager;

    return-void
.end method


# virtual methods
.method public queryMemory()Ljava/util/Map;
    .locals 36

    move-object/from16 v0, p0

    .line 53
    iget-object v1, v0, Lcom/arcsoft/camera/app/MemoryQuery;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {v1}, Landroid/app/ActivityManager;->getMemoryClass()I

    move-result v1

    .line 54
    iget-object v2, v0, Lcom/arcsoft/camera/app/MemoryQuery;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {v2}, Landroid/app/ActivityManager;->getLargeMemoryClass()I

    move-result v2

    .line 55
    new-instance v3, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v3}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 56
    iget-object v4, v0, Lcom/arcsoft/camera/app/MemoryQuery;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {v4, v3}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 57
    iget-wide v4, v3, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/32 v6, 0x100000

    div-long/2addr v4, v6

    .line 58
    iget-wide v8, v3, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    div-long/2addr v8, v6

    .line 59
    iget-wide v10, v3, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    div-long/2addr v10, v6

    .line 60
    iget-boolean v3, v3, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    .line 63
    new-instance v6, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-direct {v6}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    .line 64
    invoke-static {v6}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    .line 67
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v7

    .line 70
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    const/4 v14, 0x1

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    if-eqz v7, :cond_0

    new-array v15, v14, [I

    aput v7, v15, v17

    .line 81
    iget-object v0, v0, Lcom/arcsoft/camera/app/MemoryQuery;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {v0, v15}, Landroid/app/ActivityManager;->getProcessMemoryInfo([I)[Landroid/os/Debug$MemoryInfo;

    move-result-object v0

    .line 82
    aget-object v7, v0, v17

    invoke-virtual {v7}, Landroid/os/Debug$MemoryInfo;->getTotalPrivateDirty()I

    move-result v7

    int-to-long v14, v7

    const-wide/16 v18, 0x400

    div-long v15, v14, v18

    .line 83
    aget-object v7, v0, v17

    invoke-virtual {v7}, Landroid/os/Debug$MemoryInfo;->getTotalSharedDirty()I

    move-result v7

    move-wide/from16 v20, v15

    int-to-long v14, v7

    div-long v15, v14, v18

    .line 84
    aget-object v7, v0, v17

    invoke-virtual {v7}, Landroid/os/Debug$MemoryInfo;->getTotalPss()I

    move-result v7

    move-wide/from16 v22, v15

    int-to-long v14, v7

    div-long v15, v14, v18

    .line 85
    aget-object v7, v0, v17

    iget v7, v7, Landroid/os/Debug$MemoryInfo;->nativePss:I

    move-wide/from16 v24, v15

    int-to-long v14, v7

    div-long v15, v14, v18

    .line 86
    aget-object v7, v0, v17

    iget v7, v7, Landroid/os/Debug$MemoryInfo;->dalvikPss:I

    move-wide/from16 v26, v15

    int-to-long v14, v7

    div-long v15, v14, v18

    .line 87
    aget-object v0, v0, v17

    iget v0, v0, Landroid/os/Debug$MemoryInfo;->otherPss:I

    move-wide/from16 v28, v15

    int-to-long v14, v0

    div-long v15, v14, v18

    move v0, v2

    move-wide/from16 v18, v10

    move-wide/from16 v34, v15

    move-wide/from16 v10, v20

    move-wide/from16 v14, v24

    move-wide/from16 v30, v26

    move-wide/from16 v32, v28

    move/from16 v16, v3

    move-wide/from16 v2, v22

    goto :goto_0

    :cond_0
    move v0, v2

    move-wide/from16 v18, v10

    move-wide v10, v15

    move-wide/from16 v30, v10

    move-wide/from16 v32, v30

    move-wide/from16 v34, v32

    move/from16 v16, v3

    move-wide/from16 v2, v34

    move-wide v14, v2

    .line 90
    :goto_0
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    move/from16 v20, v0

    .line 91
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, v12, v13}, Ljava/lang/Long;-><init>(J)V

    move-wide/from16 v21, v12

    const-string v12, "timestamp"

    invoke-interface {v7, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, v4, v5}, Ljava/lang/Long;-><init>(J)V

    const-string v12, "availMem"

    invoke-interface {v7, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, v8, v9}, Ljava/lang/Long;-><init>(J)V

    const-string v12, "totalMem"

    invoke-interface {v7, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, v14, v15}, Ljava/lang/Long;-><init>(J)V

    const-string v12, "totalPSS"

    invoke-interface {v7, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    new-instance v0, Ljava/lang/Integer;

    iget v12, v6, Landroid/app/ActivityManager$RunningAppProcessInfo;->lastTrimLevel:I

    invoke-direct {v0, v12}, Ljava/lang/Integer;-><init>(I)V

    const-string v12, "lastTrimLevel"

    invoke-interface {v7, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, v10, v11}, Ljava/lang/Long;-><init>(J)V

    const-string v10, "totalPrivateDirty"

    invoke-interface {v7, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, v2, v3}, Ljava/lang/Long;-><init>(J)V

    const-string v2, "totalSharedDirty"

    invoke-interface {v7, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    new-instance v0, Ljava/lang/Long;

    int-to-long v1, v1

    invoke-direct {v0, v1, v2}, Ljava/lang/Long;-><init>(J)V

    const-string v1, "memoryClass"

    invoke-interface {v7, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    new-instance v0, Ljava/lang/Long;

    move/from16 v1, v20

    int-to-long v2, v1

    invoke-direct {v0, v2, v3}, Ljava/lang/Long;-><init>(J)V

    const-string v2, "largeMemoryClass"

    invoke-interface {v7, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    new-instance v0, Ljava/lang/Long;

    move-wide/from16 v2, v30

    invoke-direct {v0, v2, v3}, Ljava/lang/Long;-><init>(J)V

    const-string v10, "nativePSS"

    invoke-interface {v7, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    new-instance v0, Ljava/lang/Long;

    move-wide/from16 v10, v32

    invoke-direct {v0, v10, v11}, Ljava/lang/Long;-><init>(J)V

    const-string v12, "dalvikPSS"

    invoke-interface {v7, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    new-instance v0, Ljava/lang/Long;

    move-wide/from16 v12, v34

    invoke-direct {v0, v12, v13}, Ljava/lang/Long;-><init>(J)V

    move-wide/from16 v23, v12

    const-string v12, "otherPSS"

    invoke-interface {v7, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    new-instance v0, Ljava/lang/Long;

    move-wide/from16 v12, v18

    invoke-direct {v0, v12, v13}, Ljava/lang/Long;-><init>(J)V

    const-string v12, "threshold"

    invoke-interface {v7, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    new-instance v0, Ljava/lang/Boolean;

    move/from16 v12, v16

    invoke-direct {v0, v12}, Ljava/lang/Boolean;-><init>(Z)V

    const-string v13, "lowMemory"

    invoke-interface {v7, v13, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sget-object v0, Lcom/arcsoft/camera/app/MemoryQuery;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/16 v13, 0xb

    new-array v13, v13, [Ljava/lang/Object;

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    aput-object v16, v13, v17

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v13, v5

    const/4 v4, 0x2

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v13, v4

    const/4 v4, 0x3

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v13, v4

    const/4 v4, 0x4

    iget v5, v6, Landroid/app/ActivityManager$RunningAppProcessInfo;->lastTrimLevel:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v13, v4

    const/4 v4, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v13, v4

    const/4 v1, 0x6

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v13, v1

    const/4 v1, 0x7

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v13, v1

    const/16 v1, 0x8

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v13, v1

    const/16 v1, 0x9

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v13, v1

    const/16 v1, 0xa

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v13, v1

    const-string v1, "timestamp=%d, availMem=%d, totalMem=%d, totalPSS=%d, lastTrimLevel=%d, largeMemoryClass=%d, nativePSS=%d, dalvikPSS=%d, otherPSS=%d,threshold=%d, lowMemory=%s"

    invoke-static {v1, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-object v7
.end method
