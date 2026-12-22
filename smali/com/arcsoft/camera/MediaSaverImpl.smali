.class public Lcom/arcsoft/camera/MediaSaverImpl;
.super Ljava/lang/Object;
.source "MediaSaverImpl.java"

# interfaces
.implements Lcom/arcsoft/camera/app/MediaSaver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;,
        Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;
    }
.end annotation


# static fields
.field private static final SAVE_MEMORY_LIMIT:I = 0x28000000

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final VIDEO_BASE_URI:Ljava/lang/String; = "content://media/external/video/media"


# instance fields
.field private volatile mMemoryUsed:J

.field private mQueueListener:Lcom/arcsoft/camera/app/MediaSaver$QueueListener;

.field mSaveImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "MediaSaverImpl"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/MediaSaverImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mSaveImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mMemoryUsed:J

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/MediaSaverImpl;)J
    .locals 2

    .line 22
    iget-wide v0, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mMemoryUsed:J

    return-wide v0
.end method

.method static synthetic access$022(Lcom/arcsoft/camera/MediaSaverImpl;J)J
    .locals 2

    .line 22
    iget-wide v0, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mMemoryUsed:J

    sub-long/2addr v0, p1

    iput-wide v0, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mMemoryUsed:J

    return-wide v0
.end method

.method static synthetic access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 22
    sget-object v0, Lcom/arcsoft/camera/MediaSaverImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/MediaSaverImpl;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/arcsoft/camera/MediaSaverImpl;->onQueueAvailable()V

    return-void
.end method

.method private onQueueAvailable()V
    .locals 1

    .line 118
    iget-object p0, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mQueueListener:Lcom/arcsoft/camera/app/MediaSaver$QueueListener;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 120
    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/MediaSaver$QueueListener;->onQueueStatus(Z)V

    return-void
.end method

.method private onQueueFull()V
    .locals 1

    .line 112
    iget-object p0, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mQueueListener:Lcom/arcsoft/camera/app/MediaSaver$QueueListener;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 114
    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/MediaSaver$QueueListener;->onQueueStatus(Z)V

    return-void
.end method


# virtual methods
.method public addImageFile([BLjava/lang/String;JLandroid/location/Location;IIILcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V
    .locals 15

    move-object v13, p0

    move-object/from16 v0, p5

    .line 47
    invoke-virtual {p0}, Lcom/arcsoft/camera/MediaSaverImpl;->isQueueFull()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 48
    sget-object v0, Lcom/arcsoft/camera/MediaSaverImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Cannot add image when the queue is full"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 51
    :cond_0
    iget-object v1, v13, Lcom/arcsoft/camera/MediaSaverImpl;->mSaveImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 52
    new-instance v1, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;-><init>(Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;)V

    iput-object v1, v13, Lcom/arcsoft/camera/MediaSaverImpl;->mSaveImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    .line 53
    invoke-virtual {v1}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->start()V

    .line 55
    :cond_1
    new-instance v14, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;

    if-nez v0, :cond_2

    move-object v6, v2

    goto :goto_0

    :cond_2
    new-instance v1, Landroid/location/Location;

    invoke-direct {v1, v0}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    move-object v6, v1

    :goto_0
    move-object v0, v14

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v4, p3

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p11

    move-object/from16 v12, p10

    invoke-direct/range {v0 .. v12}, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;-><init>(Lcom/arcsoft/camera/MediaSaverImpl;[BLjava/lang/String;JLandroid/location/Location;IIILcom/arcsoft/camera/exif/ExifInterface;Landroid/content/ContentResolver;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;)V

    .line 57
    iget-wide v0, v13, Lcom/arcsoft/camera/MediaSaverImpl;->mMemoryUsed:J

    array-length v2, v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, v13, Lcom/arcsoft/camera/MediaSaverImpl;->mMemoryUsed:J

    .line 58
    invoke-virtual {p0}, Lcom/arcsoft/camera/MediaSaverImpl;->isQueueFull()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 59
    invoke-direct {p0}, Lcom/arcsoft/camera/MediaSaverImpl;->onQueueFull()V

    .line 63
    :cond_3
    iget-object v0, v13, Lcom/arcsoft/camera/MediaSaverImpl;->mSaveImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    if-eqz v0, :cond_4

    .line 64
    invoke-virtual {v0, v14}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->addTask(Lcom/arcsoft/camera/systemmgr/MyRunable;)Z

    :cond_4
    return-void
.end method

.method public addImageFile([BLjava/lang/String;JLandroid/location/Location;ILcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V
    .locals 12

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object/from16 v5, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    .line 108
    invoke-virtual/range {v0 .. v11}, Lcom/arcsoft/camera/MediaSaverImpl;->addImageFile([BLjava/lang/String;JLandroid/location/Location;IIILcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V

    return-void
.end method

.method public addImageFile([BLjava/lang/String;Landroid/location/Location;IIILcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V
    .locals 12

    .line 93
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    invoke-virtual/range {v0 .. v11}, Lcom/arcsoft/camera/MediaSaverImpl;->addImageFile([BLjava/lang/String;JLandroid/location/Location;IIILcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V

    return-void
.end method

.method public addQueueListener(Lcom/arcsoft/camera/app/MediaSaver$QueueListener;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mQueueListener:Lcom/arcsoft/camera/app/MediaSaver$QueueListener;

    if-nez p1, :cond_0

    return-void

    .line 102
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/MediaSaverImpl;->isQueueFull()Z

    move-result p0

    invoke-interface {p1, p0}, Lcom/arcsoft/camera/app/MediaSaver$QueueListener;->onQueueStatus(Z)V

    return-void
.end method

.method public addVideoFile(Ljava/lang/String;Landroid/content/ContentValues;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V
    .locals 8

    .line 70
    invoke-virtual {p0}, Lcom/arcsoft/camera/MediaSaverImpl;->isQueueFull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    sget-object p0, Lcom/arcsoft/camera/MediaSaverImpl;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Cannot add video when the queue is full"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 75
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mSaveImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    if-nez v0, :cond_1

    .line 76
    new-instance v0, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;-><init>(Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;)V

    iput-object v0, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mSaveImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    .line 77
    invoke-virtual {v0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->start()V

    .line 80
    :cond_1
    new-instance v0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;

    move-object v2, v0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;-><init>(Lcom/arcsoft/camera/MediaSaverImpl;Ljava/lang/String;Landroid/content/ContentValues;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V

    .line 82
    invoke-virtual {p0}, Lcom/arcsoft/camera/MediaSaverImpl;->isQueueFull()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 83
    invoke-direct {p0}, Lcom/arcsoft/camera/MediaSaverImpl;->onQueueFull()V

    .line 86
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mSaveImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    if-eqz p0, :cond_3

    .line 87
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->addTask(Lcom/arcsoft/camera/systemmgr/MyRunable;)Z

    :cond_3
    return-void
.end method

.method public isQueueFull()Z
    .locals 4

    .line 42
    iget-wide v0, p0, Lcom/arcsoft/camera/MediaSaverImpl;->mMemoryUsed:J

    const-wide/32 v2, 0x28000000

    cmp-long p0, v0, v2

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
