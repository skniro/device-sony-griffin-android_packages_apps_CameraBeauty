.class Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;
.super Ljava/lang/Object;
.source "MediaSaverImpl.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/MediaSaverImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SaveImgTask2"
.end annotation


# instance fields
.field private final mBuffer:[B

.field private final mDate:J

.field private final mExif:Lcom/arcsoft/camera/exif/ExifInterface;

.field private mH:I

.field private final mListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

.field private final mLoc:Landroid/location/Location;

.field private final mOrient:I

.field private final mResolver:Landroid/content/ContentResolver;

.field private final mTitle:Ljava/lang/String;

.field private mW:I

.field final synthetic this$0:Lcom/arcsoft/camera/MediaSaverImpl;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/MediaSaverImpl;[BLjava/lang/String;JLandroid/location/Location;IIILcom/arcsoft/camera/exif/ExifInterface;Landroid/content/ContentResolver;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->this$0:Lcom/arcsoft/camera/MediaSaverImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    iput-object p2, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mBuffer:[B

    .line 138
    iput-object p3, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mTitle:Ljava/lang/String;

    .line 139
    iput-object p6, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mLoc:Landroid/location/Location;

    .line 140
    iput p9, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mOrient:I

    .line 141
    iput-object p10, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mExif:Lcom/arcsoft/camera/exif/ExifInterface;

    .line 142
    iput-object p11, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mResolver:Landroid/content/ContentResolver;

    .line 143
    iput-wide p4, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mDate:J

    .line 144
    iput-object p12, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

    .line 145
    iput p7, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mW:I

    .line 146
    iput p8, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mH:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 151
    iget v0, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mW:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mH:I

    if-nez v0, :cond_1

    .line 153
    :cond_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 154
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 155
    iget-object v1, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mBuffer:[B

    const/4 v2, 0x0

    array-length v3, v1

    invoke-static {v1, v2, v3, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 156
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iput v2, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mW:I

    .line 157
    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iput v0, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mH:I

    if-eqz v1, :cond_1

    .line 160
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 161
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 167
    :cond_1
    iget-object v2, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mResolver:Landroid/content/ContentResolver;

    iget-object v3, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mTitle:Ljava/lang/String;

    iget-wide v4, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mDate:J

    iget-object v6, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mLoc:Landroid/location/Location;

    iget v7, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mOrient:I

    iget-object v8, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mExif:Lcom/arcsoft/camera/exif/ExifInterface;

    iget-object v9, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mBuffer:[B

    iget v10, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mW:I

    iget v11, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mH:I

    invoke-static/range {v2 .. v11}, Lcom/arcsoft/camera/Storage;->addImage(Landroid/content/ContentResolver;Ljava/lang/String;JLandroid/location/Location;ILcom/arcsoft/camera/exif/ExifInterface;[BII)Landroid/net/Uri;

    move-result-object v0

    .line 170
    iget-object v1, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    .line 171
    invoke-interface {v1, v0}, Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;->onMediaSaved(Landroid/net/Uri;)V

    .line 173
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->this$0:Lcom/arcsoft/camera/MediaSaverImpl;

    invoke-virtual {v0}, Lcom/arcsoft/camera/MediaSaverImpl;->isQueueFull()Z

    move-result v0

    .line 174
    iget-object v1, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->this$0:Lcom/arcsoft/camera/MediaSaverImpl;

    iget-object v2, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mBuffer:[B

    array-length v2, v2

    int-to-long v2, v2

    invoke-static {v1, v2, v3}, Lcom/arcsoft/camera/MediaSaverImpl;->access$022(Lcom/arcsoft/camera/MediaSaverImpl;J)J

    .line 175
    invoke-static {}, Lcom/arcsoft/camera/MediaSaverImpl;->access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onPictureTaken onPostExecute mTitle="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->mTitle:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ";mMemoryUsed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->this$0:Lcom/arcsoft/camera/MediaSaverImpl;

    invoke-static {v3}, Lcom/arcsoft/camera/MediaSaverImpl;->access$000(Lcom/arcsoft/camera/MediaSaverImpl;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 176
    iget-object v1, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->this$0:Lcom/arcsoft/camera/MediaSaverImpl;

    invoke-virtual {v1}, Lcom/arcsoft/camera/MediaSaverImpl;->isQueueFull()Z

    move-result v1

    if-eq v1, v0, :cond_3

    .line 177
    iget-object p0, p0, Lcom/arcsoft/camera/MediaSaverImpl$SaveImgTask2;->this$0:Lcom/arcsoft/camera/MediaSaverImpl;

    invoke-static {p0}, Lcom/arcsoft/camera/MediaSaverImpl;->access$200(Lcom/arcsoft/camera/MediaSaverImpl;)V

    :cond_3
    return-void
.end method
