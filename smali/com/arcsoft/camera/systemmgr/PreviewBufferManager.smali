.class public Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;
.super Ljava/lang/Object;
.source "PreviewBufferManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;,
        Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;,
        Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$Factory;,
        Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;,
        Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;
    }
.end annotation


# static fields
.field private static final DEBUG_INFO_FILE_PATH:Ljava/lang/String;

.field private static final MAX_FRAME_COUNT:I = 0x7d0

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private final DUMP_DEBUG_INFO:Z

.field private volatile mBufferIndex:I

.field private mBufferList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mConsumeThread:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;

.field private mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

.field private mLastFrameIndex:I

.field private final mListLock:Ljava/lang/Object;

.field private volatile mOnBufferAvailableListener:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;

.field private mSdkProcessTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "PreviewBufferManager"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/.arcsoft/pmk_debug_info/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->DEBUG_INFO_FILE_PATH:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferIndex:I

    const/4 v1, 0x0

    .line 28
    iput-object v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    .line 29
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mListLock:Ljava/lang/Object;

    .line 30
    iput-object v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mConsumeThread:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;

    .line 31
    iput-object v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mOnBufferAvailableListener:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;

    const-wide/16 v2, 0x0

    .line 51
    iput-wide v2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mSdkProcessTime:J

    .line 52
    iput v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mLastFrameIndex:I

    .line 53
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDumpKpiLog()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->DUMP_DEBUG_INFO:Z

    .line 55
    iput-object v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$1;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->consume()V

    return-void
.end method

.method static synthetic access$2400()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 22
    sget-object v0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method private consume()V
    .locals 13

    .line 245
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 249
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferIndex:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1

    return-void

    .line 252
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mOnBufferAvailableListener:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;

    if-nez v0, :cond_2

    return-void

    .line 258
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v0, 0x0

    const/4 v4, -0x1

    .line 261
    iget-object v5, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mListLock:Ljava/lang/Object;

    monitor-enter v5

    .line 262
    :try_start_0
    iget-object v6, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    if-eqz v6, :cond_5

    .line 263
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;

    .line 264
    invoke-static {v7}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1300(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 265
    sget-object v6, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v7, "PreviewBufferManager.consume one buffer is in using."

    invoke-static {v6, v7}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 268
    :cond_4
    invoke-static {v7}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1900(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-static {v7}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1400(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 270
    invoke-static {v7, v1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$2000(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Z)V

    .line 271
    invoke-static {v7, v1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1500(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Z)V

    .line 272
    invoke-static {v7}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$2100(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)I

    move-result v4

    .line 273
    sget-object v0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "PreviewBufferManager.consume before: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v7}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    move-object v0, v7

    .line 278
    :cond_5
    :goto_0
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_c

    .line 281
    iget-object v5, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mOnBufferAvailableListener:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;

    const/4 v6, 0x0

    const/16 v7, 0x7d0

    if-eqz v5, :cond_8

    .line 282
    iget-boolean v5, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->DUMP_DEBUG_INFO:Z

    if-eqz v5, :cond_7

    if-ge v4, v7, :cond_7

    .line 284
    iget-object v5, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v5, v5, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {v5, v8, v9}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$902(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;J)J

    .line 285
    iget-object v5, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v8, v5, v4

    if-lez v4, :cond_6

    aget-object v5, v5, v4

    invoke-static {v5}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$900(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)J

    move-result-wide v9

    iget-wide v11, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mSdkProcessTime:J

    sub-long/2addr v9, v11

    long-to-int v5, v9

    goto :goto_1

    :cond_6
    move v5, v6

    :goto_1
    invoke-static {v8, v5}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$1202(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;I)I

    .line 288
    :cond_7
    iget-object v5, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mOnBufferAvailableListener:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;

    invoke-static {v0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$2200(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)[B

    move-result-object v8

    invoke-interface {v5, v8}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;->onBufferAvailable([B)V

    .line 289
    iget-boolean v5, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->DUMP_DEBUG_INFO:Z

    if-eqz v5, :cond_8

    .line 290
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iput-wide v8, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mSdkProcessTime:J

    .line 293
    :cond_8
    iget-boolean v5, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->DUMP_DEBUG_INFO:Z

    if-eqz v5, :cond_b

    .line 294
    iget v5, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mLastFrameIndex:I

    sub-int v5, v4, v5

    if-le v5, v1, :cond_9

    move v8, v1

    :goto_2
    if-ge v8, v5, :cond_9

    .line 297
    iget-object v9, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    iget v10, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mLastFrameIndex:I

    add-int/2addr v10, v8

    aget-object v9, v9, v10

    invoke-static {v9, v6}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$702(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;I)I

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_9
    if-ge v4, v7, :cond_a

    .line 301
    iget-object v5, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v5, v5, v4

    invoke-static {v5, v1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$702(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;I)I

    .line 303
    :cond_a
    iput v4, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mLastFrameIndex:I

    .line 305
    :cond_b
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mListLock:Ljava/lang/Object;

    monitor-enter v1

    .line 306
    :try_start_1
    sget-object v5, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "PreviewBufferManager.consume after: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 307
    invoke-static {v0, v6}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1500(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Z)V

    .line 308
    invoke-static {v0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$2300(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)V

    .line 309
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 310
    iget-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->DUMP_DEBUG_INFO:Z

    if-eqz v0, :cond_c

    if-ge v4, v7, :cond_c

    .line 312
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object p0, p0, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {p0, v0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$1102(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;I)I

    goto :goto_3

    :catchall_0
    move-exception p0

    .line 309
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_c
    :goto_3
    return-void

    :catchall_1
    move-exception p0

    .line 278
    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method public static final getInstance()Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;
    .locals 1

    .line 69
    invoke-static {}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$Factory;->access$100()Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;

    move-result-object v0

    return-object v0
.end method

.method private outputBufferList()V
    .locals 3

    .line 321
    sget-object v0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "PreviewBufferManager.outputBufferList   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 322
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    if-nez v1, :cond_0

    const-string p0, "PreviewBufferManager.outputBufferList Buffer List is null."

    .line 323
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 326
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mListLock:Ljava/lang/Object;

    monitor-enter v0

    .line 327
    :try_start_0
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;

    .line 328
    sget-object v2, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {v1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 330
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 331
    sget-object p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "PreviewBufferManager.outputBufferList   --->"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 330
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public init(ILcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;)V
    .locals 5

    .line 92
    sget-object v0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "PreviewBufferManager.Init   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v0, 0x2

    if-lt p1, v0, :cond_3

    const/4 v0, 0x0

    .line 96
    iput v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferIndex:I

    .line 97
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mListLock:Ljava/lang/Object;

    monitor-enter v1

    .line 98
    :try_start_0
    iget-object v2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    if-nez v2, :cond_0

    .line 99
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v2}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    .line 101
    :cond_0
    iget-object v2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    move v2, v0

    :goto_0
    const/4 v3, 0x0

    if-ge v2, p1, :cond_1

    .line 103
    new-instance v4, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;

    invoke-direct {v4, v3}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;-><init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$1;)V

    .line 104
    iget-object v3, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 106
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    iput-object p2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mOnBufferAvailableListener:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;

    .line 108
    new-instance p1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;

    invoke-direct {p1, p0, v3}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;-><init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$1;)V

    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mConsumeThread:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;

    .line 110
    invoke-virtual {p1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;->start()V

    .line 111
    iget-boolean p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->DUMP_DEBUG_INFO:Z

    if-eqz p1, :cond_2

    const/16 p1, 0x7d0

    new-array p1, p1, [Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    .line 112
    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    .line 113
    :goto_1
    iget-object p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    array-length p2, p1

    if-ge v0, p2, :cond_2

    .line 114
    new-instance p2, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    invoke-direct {p2, p0, v3}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;-><init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$1;)V

    aput-object p2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 117
    :cond_2
    sget-object p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "PreviewBufferManager.Init   --->"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 106
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 94
    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "PreviewBufferManager.Init Invalid arguments."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public produce(Landroid/media/Image;)V
    .locals 9

    .line 190
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    if-eqz v0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 194
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mOnBufferAvailableListener:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;

    if-nez v0, :cond_1

    return-void

    .line 201
    :cond_1
    monitor-enter p0

    .line 202
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 204
    iget-object v3, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mListLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 205
    :try_start_1
    iget-object v4, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_3

    .line 206
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;

    .line 207
    invoke-static {v7}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1300(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)Z

    move-result v8

    if-nez v8, :cond_2

    invoke-static {v7}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1400(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 209
    invoke-static {v7, v6}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1500(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Z)V

    .line 210
    invoke-static {v7, v5}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1600(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Z)V

    move-object v2, v7

    .line 215
    :cond_3
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v2, :cond_6

    .line 218
    :try_start_2
    iget v3, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferIndex:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferIndex:I

    .line 219
    invoke-static {v2, p1, v3}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1700(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Landroid/media/Image;I)V

    .line 220
    iget-object p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mListLock:Ljava/lang/Object;

    monitor-enter p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 221
    :try_start_3
    invoke-static {v2, v5}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1500(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Z)V

    .line 222
    invoke-static {v2, v6}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1600(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Z)V

    .line 223
    iget-boolean v4, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->DUMP_DEBUG_INFO:Z

    const/16 v5, 0x7d0

    if-eqz v4, :cond_4

    if-ge v3, v5, :cond_4

    .line 225
    iget-object v4, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v4, v4, v3

    invoke-static {v2}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->access$1800(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)J

    move-result-wide v6

    invoke-static {v4, v6, v7}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$802(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;J)J

    .line 228
    :cond_4
    sget-object v4, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PreviewBufferManager.produce: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v2}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 229
    iget-object v2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    if-eqz v2, :cond_5

    .line 230
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 232
    :cond_5
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 233
    :try_start_4
    iget-boolean p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->DUMP_DEBUG_INFO:Z

    if-eqz p1, :cond_7

    if-ge v3, v5, :cond_7

    .line 235
    iget-object p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object p1, p1, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-int v0, v2

    invoke-static {p1, v0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$1002(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;I)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 232
    :try_start_5
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0

    .line 239
    :cond_6
    sget-object p1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "PreviewBufferManager.produce: can not find buffer for produce"

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 241
    :cond_7
    :goto_0
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    return-void

    :catchall_1
    move-exception p1

    .line 215
    :try_start_7
    monitor-exit v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw p1

    :catchall_2
    move-exception p1

    .line 241
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw p1

    .line 191
    :cond_8
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "PreviewBufferManager.produce mBufferList is null."

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public unInit()V
    .locals 20

    move-object/from16 v1, p0

    .line 122
    sget-object v0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "PreviewBufferManager.UnInit   <---"

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 123
    iget-object v0, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mConsumeThread:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;

    if-nez v0, :cond_0

    return-void

    .line 125
    :cond_0
    monitor-enter p0

    const/4 v2, 0x0

    .line 127
    :try_start_0
    iget-object v0, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mConsumeThread:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;

    invoke-static {v0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;->access$600(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;)V

    .line 128
    iget-object v0, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mConsumeThread:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;

    invoke-virtual {v0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;->join()V

    .line 129
    iput-object v2, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mConsumeThread:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_7

    :catch_0
    move-exception v0

    .line 131
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 133
    :goto_0
    iput-object v2, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mOnBufferAvailableListener:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$OnBufferAvailableListener;

    .line 134
    iget-object v3, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mListLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 135
    :try_start_2
    iget-object v0, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 136
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 137
    iput-object v2, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferList:Ljava/util/List;

    .line 139
    :cond_1
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 140
    :try_start_3
    iget-boolean v0, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->DUMP_DEBUG_INFO:Z

    if-eqz v0, :cond_9

    .line 141
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v2, "yyyyMMddHHmmss"

    invoke-direct {v0, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 142
    new-instance v2, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    .line 143
    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 144
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->DEBUG_INFO_FILE_PATH:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "pmk_debug_info_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".txt"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 148
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "index\tused\tcopy_time\tproduce_fps\tconsume_fps\tsdk_index\tsdk_time\tsdk_interval\tproduceTime\tconsumeTime\r\n"

    .line 149
    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v3, -0x1

    const/4 v4, 0x0

    move v7, v3

    move v5, v4

    move v6, v5

    .line 150
    :goto_1
    iget-object v8, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    array-length v8, v8

    if-ge v5, v8, :cond_9

    .line 151
    iget v8, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mBufferIndex:I

    if-lt v5, v8, :cond_2

    .line 152
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/arcsoft/camera/utils/FileUtil;->writeTextFile(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 155
    :cond_2
    rem-int/lit16 v8, v5, 0x3e8

    if-nez v8, :cond_3

    .line 157
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/arcsoft/camera/utils/FileUtil;->writeTextFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 161
    :cond_3
    iget-object v8, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v8, v8, v5

    invoke-static {v8}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$700(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)I

    move-result v8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_5

    add-int/lit8 v6, v6, 0x1

    if-ne v7, v3, :cond_4

    move v8, v5

    goto :goto_2

    :cond_4
    move v8, v7

    :goto_2
    move v7, v6

    goto :goto_3

    :cond_5
    move v8, v7

    move v7, v6

    move v6, v4

    :goto_3
    const/4 v10, 0x0

    if-lez v5, :cond_7

    int-to-float v11, v5

    const/high16 v12, 0x447a0000    # 1000.0f

    mul-float/2addr v11, v12

    .line 170
    iget-object v13, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v13, v13, v5

    invoke-static {v13}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$800(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)J

    move-result-wide v13

    iget-object v15, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v15, v15, v4

    invoke-static {v15}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$800(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)J

    move-result-wide v15

    sub-long/2addr v13, v15

    long-to-float v13, v13

    div-float/2addr v11, v13

    if-ltz v8, :cond_6

    .line 171
    iget-object v13, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v13, v13, v5

    invoke-static {v13}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$700(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)I

    move-result v13

    if-ne v13, v9, :cond_6

    add-int/lit8 v10, v6, -0x1

    int-to-float v10, v10

    mul-float/2addr v10, v12

    .line 172
    iget-object v12, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v12, v12, v5

    invoke-static {v12}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$900(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)J

    move-result-wide v12

    iget-object v14, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v14, v14, v8

    invoke-static {v14}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$900(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)J

    move-result-wide v14

    sub-long/2addr v12, v14

    long-to-float v12, v12

    div-float/2addr v10, v12

    :cond_6
    move/from16 v19, v11

    move v11, v10

    move/from16 v10, v19

    goto :goto_4

    :cond_7
    move v11, v10

    .line 175
    :goto_4
    new-instance v12, Ljava/text/SimpleDateFormat;

    const-string v13, "HH:mm:ss:SSS"

    invoke-direct {v12, v13}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 176
    new-instance v13, Ljava/util/Date;

    iget-object v14, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v14, v14, v5

    invoke-static {v14}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$800(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)J

    move-result-wide v14

    invoke-direct {v13, v14, v15}, Ljava/util/Date;-><init>(J)V

    const-string v14, ""

    .line 178
    iget-object v15, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v15, v15, v5

    invoke-static {v15}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$900(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)J

    move-result-wide v15

    const-wide/16 v17, 0x0

    cmp-long v15, v15, v17

    if-lez v15, :cond_8

    .line 179
    new-instance v14, Ljava/util/Date;

    iget-object v15, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v15, v15, v5

    move/from16 v17, v10

    invoke-static {v15}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$900(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)J

    move-result-wide v9

    invoke-direct {v14, v9, v10}, Ljava/util/Date;-><init>(J)V

    .line 180
    invoke-virtual {v12, v14}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v14

    goto :goto_5

    :cond_8
    move/from16 v17, v10

    :goto_5
    const-string v9, "%4d\t%4d\t%4d\t%.1f\t%.1f\t%4d\t%4d\t%4d\t%s\t%s\r\n"

    const/16 v10, 0xa

    new-array v10, v10, [Ljava/lang/Object;

    .line 182
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v10, v4

    iget-object v15, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v15, v15, v5

    invoke-static {v15}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$700(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0x1

    aput-object v15, v10, v16

    const/4 v15, 0x2

    iget-object v3, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v3, v3, v5

    invoke-static {v3}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$1000(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v10, v15

    const/4 v3, 0x3

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    aput-object v15, v10, v3

    const/4 v3, 0x4

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    aput-object v11, v10, v3

    const/4 v3, 0x5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v10, v3

    const/4 v3, 0x6

    iget-object v6, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v6, v6, v5

    invoke-static {v6}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$1100(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v10, v3

    const/4 v3, 0x7

    iget-object v6, v1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->mDebugInfos:[Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;

    aget-object v6, v6, v5

    invoke-static {v6}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->access$1200(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v10, v3

    const/16 v3, 0x8

    invoke-virtual {v12, v13}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v10, v3

    const/16 v3, 0x9

    aput-object v14, v10, v3

    invoke-static {v9, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v5, v5, 0x1

    move v6, v7

    move v7, v8

    const/4 v3, -0x1

    goto/16 :goto_1

    .line 185
    :cond_9
    :goto_6
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 186
    sget-object v0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "PreviewBufferManager.UnInit   --->"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    :catchall_1
    move-exception v0

    .line 139
    :try_start_4
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v0

    .line 185
    :goto_7
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v0
.end method
