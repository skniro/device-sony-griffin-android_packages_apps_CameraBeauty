.class public Lcom/arcsoft/camera/utils/ImageDataSaveThread;
.super Ljava/lang/Thread;
.source "ImageDataSaveThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;,
        Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageDataSaveListener;
    }
.end annotation


# static fields
.field private static final CLASS_NAME_STRING:Ljava/lang/String; = "ImageDataSaveThread"

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final mLock:Ljava/lang/Object;


# instance fields
.field private final mImageDataItemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;",
            ">;"
        }
    .end annotation
.end field

.field private mListener:Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageDataSaveListener;

.field private mSaveTotalNum:I

.field private mSavedNum:I

.field private mbStop:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 12
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "ImageDataSaveThread"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 18
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageDataSaveListener;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mSavedNum:I

    .line 15
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mbStop:Z

    .line 16
    iput v0, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mSaveTotalNum:I

    .line 17
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mImageDataItemList:Ljava/util/List;

    .line 26
    iput-object p1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mListener:Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageDataSaveListener;

    return-void
.end method


# virtual methods
.method public addItem(Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;)V
    .locals 4

    .line 62
    sget-object v0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 63
    :try_start_0
    sget-object v1, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "addItem :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;->mIndex:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mImageDataItemList:Ljava/util/List;

    check-cast p0, Ljava/util/LinkedList;

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 65
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public clearItemList()V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mImageDataItemList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 80
    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_0
    const/4 v0, 0x0

    .line 82
    iput v0, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mSavedNum:I

    return-void
.end method

.method public destroy()V
    .locals 2

    .line 70
    sget-object v0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "destroy <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 71
    iput-boolean v1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mbStop:Z

    .line 72
    iget-object v1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mImageDataItemList:Ljava/util/List;

    if-eqz v1, :cond_0

    .line 73
    invoke-interface {v1}, Ljava/util/List;->clear()V

    :cond_0
    const/4 v1, 0x0

    .line 74
    iput v1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mSavedNum:I

    const-string p0, "destroy --->"

    .line 75
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public run()V
    .locals 4

    .line 31
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 32
    :goto_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mbStop:Z

    if-nez v0, :cond_3

    iget v0, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mSaveTotalNum:I

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mSavedNum:I

    if-ge v1, v0, :cond_3

    .line 33
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 34
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mImageDataItemList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 35
    iget-object v1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mImageDataItemList:Ljava/util/List;

    check-cast v1, Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;

    .line 36
    iget-object v2, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mImageDataItemList:Ljava/util/List;

    check-cast v2, Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 37
    iget-object v2, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mListener:Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageDataSaveListener;

    if-eqz v2, :cond_1

    .line 38
    invoke-interface {v2, v1}, Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageDataSaveListener;->saveImageData(Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;)V

    .line 39
    iget v1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mSavedNum:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mSavedNum:I

    .line 40
    sget-object v1, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ImageDataSaveThread run : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mSavedNum:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_1

    .line 42
    :cond_1
    sget-object p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "ImageDataSaveThread run break"

    invoke-static {p0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 43
    monitor-exit v0

    goto :goto_2

    .line 46
    :cond_2
    :goto_1
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 49
    :cond_3
    :goto_2
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->quit()V

    return-void
.end method

.method public setFlag(Z)V
    .locals 0

    .line 58
    iput-boolean p1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mbStop:Z

    return-void
.end method

.method public setTotalNum(I)V
    .locals 3

    .line 53
    sget-object v0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setTotalNum: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 54
    iput p1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread;->mSaveTotalNum:I

    return-void
.end method
