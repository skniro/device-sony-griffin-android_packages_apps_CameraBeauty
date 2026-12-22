.class public Lcom/arcsoft/camera/systemmgr/MediaManager;
.super Ljava/lang/Object;
.source "MediaManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/systemmgr/MediaManager$FileColumns;,
        Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;
    }
.end annotation


# static fields
.field public static final BUCKET_ID_COLUMN_INDEX:I = 0x5

.field public static final DATE_COLUMN_INDEX:I = 0x3

.field public static final DURATION_COLUMN_INDEX:I = 0xe

.field public static final EXTERNAL_BUCKET_NAME:Ljava/lang/String;

.field public static final EXTERNAL_CONTENT_URI:Landroid/net/Uri;

.field private static final EXTERNAL_FILES_COLUMNS:[Ljava/lang/String;

.field private static final EXTERNAL_FILES_COLUMNS_Q:[Ljava/lang/String;

.field public static final FULLPATH_COLUMN_INDEX:I = 0x1

.field public static final HEIGHT_COLUMN_INDEX:I = 0xc

.field public static final ID_COLUMN_INDEX:I = 0x0

.field private static final MAX_FILES_COLUMNS:[Ljava/lang/String;

.field private static final MAX_FILES_COLUMNS_Q:[Ljava/lang/String;

.field public static final MEDIA_TYPE_COLUMN_INDEX:I = 0x8

.field public static final MIME_TYPE_COLUMN_INDEX:I = 0x6

.field public static final MODIFIED_DATE_COLUMN_INDEX:I = 0x7

.field public static final ORIENTATION_COLUMN_INDEX:I = 0xd

.field public static final RESOLUTION_COLUMN_INDEX:I = 0x9

.field public static final SIZE_COLUMN_INDEX:I = 0x2

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field public static final TAGS_COLUMN_INDEX:I = 0xa

.field public static final TYPE_IMAGE:I = 0x1

.field public static final TYPE_VIDEO:I = 0x3

.field public static final URI_COLUMN_INDEX:I = 0x4

.field public static final WIDTH_COLUMN_INDEX:I = 0xb

.field private static sMediaManager:Lcom/arcsoft/camera/systemmgr/MediaManager; = null

.field private static final strOrderByASC:Ljava/lang/String; = "_id ASC"

.field private static final strOrderByDESC:Ljava/lang/String; = "_id DESC"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mMediaResolver:Landroid/content/ContentResolver;


# direct methods
.method static constructor <clinit>()V
    .locals 39

    .line 54
    sget-object v0, Lcom/arcsoft/camera/Storage;->DIRECTORY:Ljava/lang/String;

    invoke-static {v0}, Lcom/arcsoft/camera/systemmgr/MediaManager;->getBucketID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/systemmgr/MediaManager;->EXTERNAL_BUCKET_NAME:Ljava/lang/String;

    const-string v0, "external"

    .line 120
    invoke-static {v0}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/systemmgr/MediaManager;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/16 v0, 0xf

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "_id"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "_data"

    aput-object v4, v1, v2

    const/4 v5, 0x2

    const-string v6, "_size"

    aput-object v6, v1, v5

    const/4 v7, 0x3

    const-string v8, "datetaken"

    aput-object v8, v1, v7

    .line 123
    sget-object v9, Lcom/arcsoft/camera/systemmgr/MediaManager$FileColumns;->URI:Ljava/lang/String;

    const/4 v10, 0x4

    aput-object v9, v1, v10

    const/4 v9, 0x5

    const-string v11, "bucket_id"

    aput-object v11, v1, v9

    const/4 v12, 0x6

    const-string v13, "mime_type"

    aput-object v13, v1, v12

    const/4 v14, 0x7

    const-string v15, "date_modified"

    aput-object v15, v1, v14

    const/16 v16, 0x8

    const-string v17, "media_type"

    aput-object v17, v1, v16

    const/16 v18, 0x9

    const-string v19, "resolution"

    aput-object v19, v1, v18

    const/16 v20, 0xa

    const-string v21, "tags"

    aput-object v21, v1, v20

    const-string/jumbo v22, "width"

    const/16 v23, 0xb

    aput-object v22, v1, v23

    const/16 v22, 0xc

    const-string v24, "height"

    aput-object v24, v1, v22

    const/16 v22, 0xd

    const-string v24, "orientation"

    aput-object v24, v1, v22

    const/16 v22, 0xe

    const-string v24, "duration"

    aput-object v24, v1, v22

    sput-object v1, Lcom/arcsoft/camera/systemmgr/MediaManager;->EXTERNAL_FILES_COLUMNS:[Ljava/lang/String;

    const-string v25, "_id"

    const-string v26, "_data"

    const-string v27, "_size"

    const-string v28, "datetaken"

    const-string v29, "bucket_id"

    const-string v30, "mime_type"

    const-string v31, "date_modified"

    const-string v32, "media_type"

    const-string v33, "resolution"

    const-string v34, "tags"

    const-string/jumbo v35, "width"

    const-string v36, "height"

    const-string v37, "orientation"

    const-string v38, "duration"

    .line 128
    filled-new-array/range {v25 .. v38}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/arcsoft/camera/systemmgr/MediaManager;->EXTERNAL_FILES_COLUMNS_Q:[Ljava/lang/String;

    .line 187
    new-instance v1, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v14, "MediaManager "

    invoke-direct {v1, v14}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/arcsoft/camera/systemmgr/MediaManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v1, 0x0

    .line 189
    sput-object v1, Lcom/arcsoft/camera/systemmgr/MediaManager;->sMediaManager:Lcom/arcsoft/camera/systemmgr/MediaManager;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "max(_id)"

    aput-object v1, v0, v3

    aput-object v4, v0, v2

    aput-object v6, v0, v5

    aput-object v8, v0, v7

    .line 191
    sget-object v1, Lcom/arcsoft/camera/systemmgr/MediaManager$FileColumns;->URI:Ljava/lang/String;

    aput-object v1, v0, v10

    aput-object v11, v0, v9

    aput-object v13, v0, v12

    const/4 v1, 0x7

    aput-object v15, v0, v1

    aput-object v17, v0, v16

    aput-object v19, v0, v18

    aput-object v21, v0, v20

    const-string/jumbo v1, "width"

    aput-object v1, v0, v23

    const/16 v1, 0xc

    const-string v2, "height"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "orientation"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "duration"

    aput-object v2, v0, v1

    sput-object v0, Lcom/arcsoft/camera/systemmgr/MediaManager;->MAX_FILES_COLUMNS:[Ljava/lang/String;

    const-string v3, "max(_id)"

    const-string v4, "_data"

    const-string v5, "_size"

    const-string v6, "datetaken"

    const-string v7, "bucket_id"

    const-string v8, "mime_type"

    const-string v9, "date_modified"

    const-string v10, "media_type"

    const-string v11, "resolution"

    const-string v12, "tags"

    const-string/jumbo v13, "width"

    const-string v14, "height"

    const-string v15, "orientation"

    const-string v16, "duration"

    .line 196
    filled-new-array/range {v3 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/systemmgr/MediaManager;->MAX_FILES_COLUMNS_Q:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager;->mMediaResolver:Landroid/content/ContentResolver;

    .line 202
    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager;->mContext:Landroid/content/Context;

    .line 203
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager;->mMediaResolver:Landroid/content/ContentResolver;

    return-void
.end method

.method private static getBucketID(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "/"

    .line 231
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 232
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 233
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 236
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/arcsoft/camera/systemmgr/MediaManager;
    .locals 1

    .line 272
    sget-object v0, Lcom/arcsoft/camera/systemmgr/MediaManager;->sMediaManager:Lcom/arcsoft/camera/systemmgr/MediaManager;

    if-nez v0, :cond_0

    .line 273
    new-instance v0, Lcom/arcsoft/camera/systemmgr/MediaManager;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/systemmgr/MediaManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/arcsoft/camera/systemmgr/MediaManager;->sMediaManager:Lcom/arcsoft/camera/systemmgr/MediaManager;

    .line 275
    :cond_0
    sget-object p0, Lcom/arcsoft/camera/systemmgr/MediaManager;->sMediaManager:Lcom/arcsoft/camera/systemmgr/MediaManager;

    return-object p0
.end method

.method public static declared-synchronized getLastestThumbnail(Landroid/content/ContentResolver;IIZJLcom/arcsoft/camera/systemmgr/MediaUriManager;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 9

    move-object v0, p0

    const-class v1, Lcom/arcsoft/camera/systemmgr/MediaManager;

    monitor-enter v1

    .line 379
    :try_start_0
    invoke-static {}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->start()V

    const/4 v2, 0x0

    if-eqz v0, :cond_9

    if-lez p1, :cond_9

    if-gtz p2, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v3, 0x1

    .line 386
    invoke-static {p0, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager;->getMedias(Landroid/content/ContentResolver;Z)Landroid/database/Cursor;

    move-result-object v0

    const/4 v3, 0x0

    .line 388
    invoke-static {v0, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager;->getMediaFileInfo(Landroid/database/Cursor;I)Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;

    move-result-object v4

    .line 389
    invoke-virtual {p6}, Lcom/arcsoft/camera/systemmgr/MediaUriManager;->getUris()Ljava/util/List;

    move-result-object v5

    .line 391
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1d

    if-le v6, v7, :cond_4

    if-eqz v5, :cond_3

    .line 392
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 395
    :cond_1
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    move-object/from16 v3, p7

    invoke-static {v3, v0, v2, v2}, Lcom/arcsoft/camera/utils/JUtils;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 396
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 397
    monitor-exit v1

    return-object v2

    :cond_2
    const/4 v4, 0x0

    const/4 v5, 0x0

    move v6, p1

    move v7, p2

    move v8, p3

    .line 400
    :try_start_1
    invoke-static/range {v3 .. v8}, Lcom/arcsoft/camera/utils/BitmapUtil;->getThumbnail(Ljava/lang/String;ZIIIZ)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 401
    monitor-exit v1

    return-object v0

    .line 393
    :cond_3
    :goto_0
    monitor-exit v1

    return-object v2

    :cond_4
    if-eqz v5, :cond_8

    .line 403
    :try_start_2
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_8

    if-eqz v4, :cond_8

    invoke-static {v4}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1200(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-static {v4}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1200(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Landroid/net/Uri;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_2

    :cond_5
    if-eqz v4, :cond_6

    .line 405
    invoke-static {v4}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$400(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)J

    move-result-wide v5

    cmp-long v3, v5, p4

    if-lez v3, :cond_6

    .line 406
    invoke-static {v4}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$100(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1300(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Z

    move-result v2

    invoke-static {v4}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1600(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)I

    move-result v5

    move v4, v2

    move v6, p1

    move v7, p2

    move v8, p3

    invoke-static/range {v3 .. v8}, Lcom/arcsoft/camera/utils/BitmapUtil;->getThumbnail(Ljava/lang/String;ZIIIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_1

    .line 408
    :cond_6
    sget-object v3, Lcom/arcsoft/camera/systemmgr/MediaManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v4, "  getThumbnailEx fail"

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :goto_1
    if-eqz v0, :cond_7

    .line 412
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 415
    :cond_7
    invoke-static {}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->stop()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 416
    monitor-exit v1

    return-object v2

    .line 404
    :cond_8
    :goto_2
    monitor-exit v1

    return-object v2

    .line 383
    :cond_9
    :goto_3
    :try_start_3
    sget-object v3, Lcom/arcsoft/camera/systemmgr/MediaManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " getThumbnailEx invalid param:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 384
    monitor-exit v1

    return-object v2

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized getLastestUri(Landroid/content/ContentResolver;)Landroid/net/Uri;
    .locals 3

    const-class v0, Lcom/arcsoft/camera/systemmgr/MediaManager;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 344
    monitor-exit v0

    return-object v1

    :cond_0
    const/4 v2, 0x1

    .line 346
    :try_start_0
    invoke-static {p0, v2}, Lcom/arcsoft/camera/systemmgr/MediaManager;->getMedias(Landroid/content/ContentResolver;Z)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_3

    const/4 v2, 0x0

    .line 349
    invoke-static {p0, v2}, Lcom/arcsoft/camera/systemmgr/MediaManager;->getMediaFileInfo(Landroid/database/Cursor;I)Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;

    move-result-object v2

    if-eqz p0, :cond_1

    .line 352
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_1
    if-eqz v2, :cond_2

    .line 356
    invoke-static {v2}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1200(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Landroid/net/Uri;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit v0

    return-object v1

    .line 359
    :cond_3
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getLatestDateModified(Landroid/content/ContentResolver;)J
    .locals 4

    const-class v0, Lcom/arcsoft/camera/systemmgr/MediaManager;

    monitor-enter v0

    const-wide/16 v1, 0x0

    if-nez p0, :cond_0

    .line 364
    monitor-exit v0

    return-wide v1

    :cond_0
    const/4 v3, 0x1

    .line 366
    :try_start_0
    invoke-static {p0, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager;->getMedias(Landroid/content/ContentResolver;Z)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_3

    const/4 v3, 0x0

    .line 368
    invoke-static {p0, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager;->getMediaFileInfo(Landroid/database/Cursor;I)Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;

    move-result-object v3

    if-eqz p0, :cond_1

    .line 370
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_1
    if-eqz v3, :cond_2

    .line 373
    invoke-static {v3}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$400(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit v0

    return-wide v1

    .line 375
    :cond_3
    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getMediaCount(Landroid/content/ContentResolver;)I
    .locals 2

    const-class v0, Lcom/arcsoft/camera/systemmgr/MediaManager;

    monitor-enter v0

    const/4 v1, 0x0

    .line 331
    :try_start_0
    invoke-static {p0, v1}, Lcom/arcsoft/camera/systemmgr/MediaManager;->getMedias(Landroid/content/ContentResolver;Z)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 334
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v1

    .line 335
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 338
    :cond_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getMediaFileInfo(Landroid/database/Cursor;I)Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;
    .locals 7

    const/4 v0, 0x0

    if-ltz p1, :cond_7

    if-nez p0, :cond_0

    goto/16 :goto_1

    .line 283
    :cond_0
    invoke-interface {p0, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result p1

    if-nez p1, :cond_1

    return-object v0

    .line 286
    :cond_1
    new-instance p1, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;

    invoke-direct {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;-><init>()V

    const/4 v1, 0x0

    .line 287
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-static {p1, v2, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$002(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;J)J

    const/4 v2, 0x1

    .line 288
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$102(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Ljava/lang/String;)Ljava/lang/String;

    .line 290
    invoke-static {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$100(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    return-object v0

    :cond_2
    const/4 v0, 0x2

    .line 294
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-static {p1, v3, v4}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$202(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;J)J

    .line 295
    invoke-static {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$200(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_3

    .line 296
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$100(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 297
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {p1, v3, v4}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$202(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;J)J

    :cond_3
    const/4 v0, 0x3

    .line 299
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-static {p1, v3, v4}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$302(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;J)J

    const/4 v3, 0x7

    .line 300
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-static {p1, v3, v4}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$402(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;J)J

    .line 301
    invoke-static {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$100(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$100(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$502(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Ljava/lang/String;)Ljava/lang/String;

    .line 302
    invoke-static {p1, v2}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$602(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Z)Z

    const/16 v3, 0x8

    .line 303
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {p1, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$702(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;I)I

    const/16 v3, 0x9

    .line 304
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$802(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Ljava/lang/String;)Ljava/lang/String;

    const/16 v3, 0xb

    .line 305
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {p1, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$902(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;I)I

    const/16 v3, 0xc

    .line 306
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {p1, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1002(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;I)I

    const/4 v3, 0x6

    .line 307
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1102(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Ljava/lang/String;)Ljava/lang/String;

    .line 308
    invoke-static {p0}, Lcom/arcsoft/camera/systemmgr/MediaManager;->getUriFromCursor(Landroid/database/Cursor;)Landroid/net/Uri;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1202(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Landroid/net/Uri;)Landroid/net/Uri;

    .line 310
    invoke-static {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$900(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)I

    move-result v3

    invoke-static {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1000(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)I

    move-result v4

    mul-int/2addr v3, v4

    if-nez v3, :cond_4

    invoke-static {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$800(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 311
    invoke-static {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$800(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 313
    aget-object v4, v3, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {p1, v4}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$902(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;I)I

    .line 314
    aget-object v3, v3, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {p1, v3}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1002(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;I)I

    .line 318
    :cond_4
    invoke-static {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$700(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)I

    move-result v3

    if-ne v3, v0, :cond_5

    move v1, v2

    :cond_5
    invoke-static {p1, v1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1302(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Z)Z

    .line 319
    invoke-static {p1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1300(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 v0, 0xe

    .line 320
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1402(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;J)J

    const/16 v0, 0xa

    .line 321
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1502(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    :cond_6
    const/16 v0, 0xd

    .line 323
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->access$1602(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;I)I

    :goto_0
    return-object p1

    :cond_7
    :goto_1
    return-object v0
.end method

.method public static getMedias(Landroid/content/ContentResolver;Z)Landroid/database/Cursor;
    .locals 11

    .line 244
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1c

    if-le v0, v4, :cond_1

    new-array v9, v1, [Ljava/lang/String;

    .line 247
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v9, v2

    .line 249
    sget-object v0, Lcom/arcsoft/camera/systemmgr/MediaManager;->EXTERNAL_BUCKET_NAME:Ljava/lang/String;

    aput-object v0, v9, v3

    .line 251
    sget-object v6, Lcom/arcsoft/camera/systemmgr/MediaManager;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    if-eqz p1, :cond_0

    sget-object p1, Lcom/arcsoft/camera/systemmgr/MediaManager;->MAX_FILES_COLUMNS_Q:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/arcsoft/camera/systemmgr/MediaManager;->EXTERNAL_FILES_COLUMNS_Q:[Ljava/lang/String;

    :goto_0
    move-object v7, p1

    const-string v8, "media_type=?  and bucket_id=? "

    const-string v10, "_id DESC"

    move-object v5, p0

    invoke-static/range {v5 .. v10}, Lcom/arcsoft/camera/systemmgr/MediaManager;->query(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    goto :goto_2

    :cond_1
    const/4 v0, 0x3

    new-array v8, v0, [Ljava/lang/String;

    .line 255
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v8, v2

    .line 256
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v8, v3

    .line 257
    sget-object v0, Lcom/arcsoft/camera/systemmgr/MediaManager;->EXTERNAL_BUCKET_NAME:Ljava/lang/String;

    aput-object v0, v8, v1

    .line 259
    sget-object v5, Lcom/arcsoft/camera/systemmgr/MediaManager;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    if-eqz p1, :cond_2

    sget-object p1, Lcom/arcsoft/camera/systemmgr/MediaManager;->MAX_FILES_COLUMNS:[Ljava/lang/String;

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/arcsoft/camera/systemmgr/MediaManager;->EXTERNAL_FILES_COLUMNS:[Ljava/lang/String;

    :goto_1
    move-object v6, p1

    const-string v7, "(media_type=? or media_type=?) and bucket_id=? "

    const-string v9, "_id DESC"

    move-object v4, p0

    invoke-static/range {v4 .. v9}, Lcom/arcsoft/camera/systemmgr/MediaManager;->query(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    :goto_2
    return-object p0
.end method

.method private static getUriFromCursor(Landroid/database/Cursor;)Landroid/net/Uri;
    .locals 3

    .line 221
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x1c

    if-le v0, v2, :cond_0

    const-string v0, "content://media/external_primary/file"

    .line 222
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 224
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static query(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 211
    :cond_0
    :try_start_0
    sget-object v1, Lcom/arcsoft/camera/systemmgr/MediaManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "Cursor open"

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 212
    invoke-virtual/range {p0 .. p5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 214
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method


# virtual methods
.method public saveImage(Landroid/net/Uri;[B)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_4

    :cond_0
    const/4 v1, 0x0

    .line 475
    :try_start_0
    iget-object v2, p0, Lcom/arcsoft/camera/systemmgr/MediaManager;->mMediaResolver:Landroid/content/ContentResolver;

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1

    .line 476
    monitor-enter p0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 477
    :try_start_1
    new-instance v2, Lcom/arcsoft/camera/utils/ThreadSafeOutputStream;

    invoke-direct {v2, p1}, Lcom/arcsoft/camera/utils/ThreadSafeOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 478
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 479
    :try_start_3
    invoke-virtual {v2, p2}, Lcom/arcsoft/camera/utils/ThreadSafeOutputStream;->write([B)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 486
    invoke-virtual {v2}, Lcom/arcsoft/camera/utils/ThreadSafeOutputStream;->close()V

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    move-object v1, v2

    goto :goto_1

    :catch_0
    move-object v1, v2

    goto :goto_2

    :catch_1
    move-object v1, v2

    goto :goto_3

    :catchall_1
    move-exception p1

    move-object v1, v2

    goto :goto_0

    :catchall_2
    move-exception p1

    .line 478
    :goto_0
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    throw p1
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception p0

    :goto_1
    if-eqz v1, :cond_1

    .line 486
    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/ThreadSafeOutputStream;->close()V

    .line 488
    :cond_1
    throw p0

    :catch_2
    :goto_2
    if-eqz v1, :cond_2

    .line 486
    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/ThreadSafeOutputStream;->close()V

    :cond_2
    return v0

    :catch_3
    :goto_3
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/ThreadSafeOutputStream;->close()V

    :cond_3
    :goto_4
    return v0
.end method

.method public saveImage(Ljava/lang/String;[B)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, 0x0

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    .line 434
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move v1, p0

    .line 435
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    add-int/2addr v1, v2

    .line 437
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 438
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 442
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 443
    :try_start_1
    invoke-virtual {v1, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 451
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    move p0, v2

    goto :goto_4

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_5

    :catch_0
    move-exception p1

    move-object v0, v1

    goto :goto_1

    :catch_1
    move-exception p1

    move-object v0, v1

    goto :goto_2

    :catchall_1
    move-exception p0

    goto :goto_5

    :catch_2
    move-exception p1

    .line 448
    :goto_1
    :try_start_2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    if-eqz v0, :cond_1

    goto :goto_3

    :catch_3
    move-exception p1

    .line 446
    :goto_2
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_1

    .line 451
    :goto_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    :cond_1
    :goto_4
    return p0

    :goto_5
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 453
    :cond_2
    throw p0

    :cond_3
    return p0
.end method
