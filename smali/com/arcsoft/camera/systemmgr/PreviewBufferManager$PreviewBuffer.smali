.class public Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;
.super Ljava/lang/Object;
.source "PreviewBufferManager.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PreviewBuffer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;",
        ">;"
    }
.end annotation


# instance fields
.field private volatile mData:[B

.field private volatile mDataReady:Z

.field private volatile mIndex:I

.field private volatile mLocked:Z

.field private volatile mTimestamp:J

.field private volatile mbUsing:Z


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 343
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 344
    iput-object v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mData:[B

    const/4 v0, -0x1

    .line 345
    iput v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mIndex:I

    const-wide/16 v0, 0x0

    .line 346
    iput-wide v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mTimestamp:J

    const/4 v0, 0x0

    .line 347
    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mbUsing:Z

    .line 348
    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mLocked:Z

    .line 349
    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mDataReady:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$1;)V
    .locals 0

    .line 334
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;-><init>()V

    return-void
.end method

.method static synthetic access$1300(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)Z
    .locals 0

    .line 334
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->isUsing()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)Z
    .locals 0

    .line 334
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->isLocked()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Z)V
    .locals 0

    .line 334
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->setLocked(Z)V

    return-void
.end method

.method static synthetic access$1600(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Z)V
    .locals 0

    .line 334
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->setDataReady(Z)V

    return-void
.end method

.method static synthetic access$1700(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Landroid/media/Image;I)V
    .locals 0

    .line 334
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->setData(Landroid/media/Image;I)V

    return-void
.end method

.method static synthetic access$1800(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)J
    .locals 2

    .line 334
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->getmTimestamp()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$1900(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)Z
    .locals 0

    .line 334
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->isDataReady()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2000(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;Z)V
    .locals 0

    .line 334
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->setUsing(Z)V

    return-void
.end method

.method static synthetic access$2100(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)I
    .locals 0

    .line 334
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->getIndex()I

    move-result p0

    return p0
.end method

.method static synthetic access$2200(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)[B
    .locals 0

    .line 334
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->getData()[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)V
    .locals 0

    .line 334
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->release()V

    return-void
.end method

.method private getData()[B
    .locals 1

    .line 431
    monitor-enter p0

    .line 432
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mData:[B

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 433
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private getIndex()I
    .locals 0

    .line 377
    iget p0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mIndex:I

    return p0
.end method

.method private getmTimestamp()J
    .locals 2

    .line 381
    iget-wide v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mTimestamp:J

    return-wide v0
.end method

.method private isDataReady()Z
    .locals 0

    .line 369
    iget-boolean p0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mDataReady:Z

    return p0
.end method

.method private isLocked()Z
    .locals 0

    .line 361
    iget-boolean p0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mLocked:Z

    return p0
.end method

.method private isUsing()Z
    .locals 0

    .line 353
    iget-boolean p0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mbUsing:Z

    return p0
.end method

.method private release()V
    .locals 1

    const/4 v0, 0x0

    .line 437
    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mbUsing:Z

    .line 438
    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mLocked:Z

    .line 439
    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mDataReady:Z

    return-void
.end method

.method private setData(Landroid/media/Image;I)V
    .locals 8

    .line 386
    invoke-static {}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->access$2400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", PreviewBuffer.setData bufferIndex = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 389
    iget v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mIndex:I

    .line 390
    iput p2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mIndex:I

    .line 393
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mTimestamp:J

    .line 396
    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result p2

    .line 397
    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v1

    mul-int/2addr p2, v1

    .line 399
    div-int/lit8 v1, p2, 0x2

    add-int v2, p2, v1

    .line 401
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 402
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v5

    const/4 v6, 0x1

    aget-object v5, v5, v6

    invoke-virtual {v5}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 403
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    const/4 v7, 0x2

    aget-object p1, p1, v7

    invoke-virtual {p1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 405
    monitor-enter p0

    .line 406
    :try_start_0
    iget-object v7, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mData:[B

    if-eqz v7, :cond_0

    iget-object v7, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mData:[B

    array-length v7, v7

    if-eq v7, v2, :cond_1

    .line 407
    :cond_0
    new-array v2, v2, [B

    iput-object v2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mData:[B

    .line 415
    :cond_1
    iget-object v2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mData:[B

    invoke-virtual {v3, v2, v4, p2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 416
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 417
    iget-object p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mData:[B

    invoke-virtual {v5, p1, p2, v1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    goto :goto_0

    .line 418
    :cond_2
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    if-le v1, v2, :cond_3

    .line 419
    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mData:[B

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {v5, v1, p2, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 420
    iget-object p2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mData:[B

    iget-object v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mData:[B

    array-length v1, v1

    sub-int/2addr v1, v6

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    sub-int/2addr v2, v6

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    aput-byte p1, p2, v1

    .line 425
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 427
    invoke-static {}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->access$2400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ", PreviewBuffer.setData oldIndex = "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ", newIndex= "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mIndex:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ", cost= "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mTimestamp:J

    sub-long/2addr v0, v2

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 422
    :cond_3
    :try_start_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "buffer size error!"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 425
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private setDataReady(Z)V
    .locals 0

    .line 373
    iput-boolean p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mDataReady:Z

    return-void
.end method

.method private setLocked(Z)V
    .locals 0

    .line 365
    iput-boolean p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mLocked:Z

    return-void
.end method

.method private setUsing(Z)V
    .locals 0

    .line 357
    iput-boolean p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mbUsing:Z

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)I
    .locals 5

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 452
    :cond_0
    iget-wide v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mTimestamp:J

    iget-wide v3, p1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mTimestamp:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_1

    const/4 p0, -0x1

    return p0

    .line 454
    :cond_1
    iget-wide v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mTimestamp:J

    iget-wide p0, p1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mTimestamp:J

    cmp-long p0, v1, p0

    if-lez p0, :cond_2

    return v0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 334
    check-cast p1, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->compareTo(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 444
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", PreviewBuffer: Index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", TimeStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Using="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mbUsing:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", DataReady="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mDataReady:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Locked="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean p0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$PreviewBuffer;->mLocked:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
