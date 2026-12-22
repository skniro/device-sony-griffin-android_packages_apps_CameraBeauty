.class public Lcom/arcsoft/camera/app/MemoryManagerImpl;
.super Ljava/lang/Object;
.source "MemoryManagerImpl.java"

# interfaces
.implements Lcom/arcsoft/camera/app/MemoryManager;
.implements Lcom/arcsoft/camera/app/MediaSaver$QueueListener;
.implements Landroid/content/ComponentCallbacks2;


# static fields
.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final MAX_MEM_ALLOWED:F = 0.7f

.field private static final sCriticalStates:[I


# instance fields
.field private final mMaxAllowedNativeMemory:I

.field private final mMemoryListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mMemoryQuery:Lcom/arcsoft/camera/app/MemoryQuery;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "MemoryManagerImpl"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 27
    fill-array-data v0, :array_0

    sput-object v0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->sCriticalStates:[I

    return-void

    :array_0
    .array-data 4
        0x50
        0xf
    .end array-data
.end method

.method private constructor <init>(ILcom/arcsoft/camera/app/MemoryQuery;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryListeners:Ljava/util/List;

    .line 45
    iput p1, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMaxAllowedNativeMemory:I

    .line 46
    iput-object p2, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryQuery:Lcom/arcsoft/camera/app/MemoryQuery;

    .line 47
    sget-object p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Max native memory: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " MB"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public static create(Landroid/content/Context;Lcom/arcsoft/camera/app/MediaSaver;)Lcom/arcsoft/camera/app/MemoryManagerImpl;
    .locals 3

    const-string v0, "activity"

    .line 61
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 62
    invoke-static {p0}, Lcom/arcsoft/camera/app/MemoryManagerImpl;->getMaxAllowedNativeMemory(Landroid/content/Context;)I

    move-result v1

    .line 63
    new-instance v2, Lcom/arcsoft/camera/app/MemoryQuery;

    invoke-direct {v2, v0}, Lcom/arcsoft/camera/app/MemoryQuery;-><init>(Landroid/app/ActivityManager;)V

    .line 64
    new-instance v0, Lcom/arcsoft/camera/app/MemoryManagerImpl;

    invoke-direct {v0, v1, v2}, Lcom/arcsoft/camera/app/MemoryManagerImpl;-><init>(ILcom/arcsoft/camera/app/MemoryQuery;)V

    .line 65
    invoke-virtual {p0, v0}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 66
    invoke-interface {p1, v0}, Lcom/arcsoft/camera/app/MediaSaver;->addQueueListener(Lcom/arcsoft/camera/app/MediaSaver$QueueListener;)V

    return-object v0
.end method

.method private static getMaxAllowedNativeMemory(Landroid/content/Context;)I
    .locals 3

    .line 129
    invoke-static {}, Lcom/arcsoft/camera/utils/GservicesHelper;->getMaxAllowedNativeMemoryMb()I

    move-result v0

    if-lez v0, :cond_0

    .line 131
    sget-object p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Max native memory overridden: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v0

    :cond_0
    const-string v0, "activity"

    .line 134
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 135
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getMemoryClass()I

    move-result v0

    invoke-virtual {p0}, Landroid/app/ActivityManager;->getLargeMemoryClass()I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-float p0, p0

    const v0, 0x3f333333    # 0.7f

    mul-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private notifyCaptureStateUpdate(I)V
    .locals 2

    .line 148
    iget-object v0, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryListeners:Ljava/util/List;

    monitor-enter v0

    .line 149
    :try_start_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;

    .line 150
    invoke-interface {v1, p1}, Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;->onMemoryStateChanged(I)V

    goto :goto_0

    .line 152
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private notifyLowMemory()V
    .locals 2

    .line 140
    iget-object v0, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryListeners:Ljava/util/List;

    monitor-enter v0

    .line 141
    :try_start_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;

    .line 142
    invoke-interface {v1}, Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;->onLowMemory()V

    goto :goto_0

    .line 144
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public addListener(Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;)V
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryListeners:Ljava/util/List;

    monitor-enter v0

    .line 74
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 75
    iget-object p0, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 77
    :cond_0
    sget-object p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Listener already added."

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 79
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public getMaxAllowedNativeMemoryAllocation()I
    .locals 0

    .line 119
    iget p0, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMaxAllowedNativeMemory:I

    return p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    .line 99
    invoke-direct {p0}, Lcom/arcsoft/camera/app/MemoryManagerImpl;->notifyLowMemory()V

    return-void
.end method

.method public onQueueStatus(Z)V
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/app/MemoryManagerImpl;->notifyCaptureStateUpdate(I)V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 3

    const/4 v0, 0x0

    .line 104
    :goto_0
    sget-object v1, Lcom/arcsoft/camera/app/MemoryManagerImpl;->sCriticalStates:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 105
    aget v1, v1, v0

    if-ne p1, v1, :cond_0

    .line 106
    invoke-direct {p0}, Lcom/arcsoft/camera/app/MemoryManagerImpl;->notifyLowMemory()V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public queryMemory()Ljava/util/Map;
    .locals 0

    .line 124
    iget-object p0, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryQuery:Lcom/arcsoft/camera/app/MemoryQuery;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/MemoryQuery;->queryMemory()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public removeListener(Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;)V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryListeners:Ljava/util/List;

    monitor-enter v0

    .line 85
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 86
    iget-object p0, p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->mMemoryListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 88
    :cond_0
    sget-object p0, Lcom/arcsoft/camera/app/MemoryManagerImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Cannot remove listener that was never added."

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 90
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
