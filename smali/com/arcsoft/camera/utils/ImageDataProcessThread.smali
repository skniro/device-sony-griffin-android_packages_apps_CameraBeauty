.class public Lcom/arcsoft/camera/utils/ImageDataProcessThread;
.super Ljava/lang/Thread;
.source "ImageDataProcessThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageDataItem;,
        Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageProcessListener;
    }
.end annotation


# static fields
.field private static final CLASS_NAME_STRING:Ljava/lang/String; = "ImageDataProcessThread"

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final mLock:Ljava/lang/Object;


# instance fields
.field private final mImageDataItemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageDataItem;",
            ">;"
        }
    .end annotation
.end field

.field private mProcessNum:I

.field private mProcessTotalNum:I

.field private mbStop:Z

.field private mlistener:Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageProcessListener;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 12
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "ImageDataProcessThread"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 19
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageProcessListener;I)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mProcessNum:I

    .line 15
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mbStop:Z

    .line 16
    iput v0, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mProcessTotalNum:I

    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mlistener:Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageProcessListener;

    .line 18
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mImageDataItemList:Ljava/util/List;

    .line 28
    iput p2, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mProcessTotalNum:I

    .line 29
    iput-object p1, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mlistener:Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageProcessListener;

    return-void
.end method


# virtual methods
.method public addItem(Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageDataItem;)V
    .locals 1

    .line 56
    monitor-enter p0

    .line 57
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mImageDataItemList:Ljava/util/List;

    check-cast v0, Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 58
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public destroy()V
    .locals 1

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mbStop:Z

    .line 68
    iget-object p0, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mImageDataItemList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public run()V
    .locals 4

    .line 34
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 36
    sget-object v0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 37
    :cond_0
    :goto_0
    :try_start_0
    iget v1, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mProcessNum:I

    iget v2, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mProcessTotalNum:I

    if-ge v1, v2, :cond_2

    iget-boolean v1, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mbStop:Z

    if-nez v1, :cond_2

    .line 38
    iget-object v1, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mImageDataItemList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 39
    iget-object v1, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mImageDataItemList:Ljava/util/List;

    check-cast v1, Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageDataItem;

    .line 40
    iget-object v2, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mImageDataItemList:Ljava/util/List;

    check-cast v2, Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 41
    iget-object v2, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mlistener:Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageProcessListener;

    if-eqz v2, :cond_1

    .line 42
    iget v3, v1, Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageDataItem;->mIndex:I

    iget-object v1, v1, Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageDataItem;->mData:[B

    invoke-interface {v2, v3, v1}, Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageProcessListener;->ImageDataPreProcess(I[B)V

    .line 43
    :cond_1
    iget v1, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mProcessNum:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mProcessNum:I

    goto :goto_0

    .line 47
    :cond_2
    iget-boolean v1, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mbStop:Z

    if-nez v1, :cond_3

    .line 48
    iget-object p0, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mlistener:Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageProcessListener;

    invoke-interface {p0}, Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageProcessListener;->ImageDataDoProcess()V

    .line 50
    :cond_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->quit()V

    return-void

    :catchall_0
    move-exception p0

    .line 50
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public setFlag(Z)V
    .locals 0

    .line 62
    iput-boolean p1, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread;->mbStop:Z

    return-void
.end method
