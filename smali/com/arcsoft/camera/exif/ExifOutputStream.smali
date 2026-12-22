.class Lcom/arcsoft/camera/exif/ExifOutputStream;
.super Ljava/io/FilterOutputStream;
.source "ExifOutputStream.java"


# static fields
.field private static final EXIF_HEADER:I = 0x45786966

.field private static final MAX_EXIF_SIZE:I = 0xffff

.field private static final STATE_FRAME_HEADER:I = 0x1

.field private static final STATE_JPEG_DATA:I = 0x2

.field private static final STATE_SOI:I = 0x0

.field private static final STREAMBUFFER_SIZE:I = 0x10000

.field private static final TAG_SIZE:S = 0xcs

.field private static final TIFF_BIG_ENDIAN:S = 0x4d4ds

.field private static final TIFF_HEADER:S = 0x2as

.field private static final TIFF_HEADER_SIZE:S = 0x8s

.field private static final TIFF_LITTLE_ENDIAN:S = 0x4949s


# instance fields
.field private mByte2Copy:I

.field private mByte2Skip:I

.field private final mByteArray:[B

.field private final mByteBuffer:Ljava/nio/ByteBuffer;

.field private mExifData:Lcom/arcsoft/camera/exif/ExifData;

.field private final mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

.field private mState:I


# direct methods
.method protected constructor <init>(Ljava/io/OutputStream;Lcom/arcsoft/camera/exif/ExifInterface;)V
    .locals 2

    .line 21
    new-instance v0, Ljava/io/BufferedOutputStream;

    const/high16 v1, 0x10000

    invoke-direct {v0, p1, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {p0, v0}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/4 p1, 0x0

    .line 32
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 p1, 0x4

    .line 33
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    const/4 p1, 0x1

    new-array p1, p1, [B

    .line 35
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteArray:[B

    const/4 p1, 0x0

    .line 37
    iput p1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mState:I

    .line 38
    iput p1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByte2Copy:I

    .line 39
    iput p1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByte2Skip:I

    .line 22
    iput-object p2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    return-void
.end method

.method private computeAllOffSet()I
    .locals 7

    .line 368
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v0

    const/16 v2, 0x8

    .line 369
    invoke-direct {p0, v0, v2}, Lcom/arcsoft/camera/exif/ExifOutputStream;->computeIfdOffset(Lcom/arcsoft/camera/exif/IfdData;I)I

    move-result v2

    .line 370
    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXIF_IFD:I

    invoke-static {v3}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v3

    .line 371
    invoke-virtual {v0, v3}, Lcom/arcsoft/camera/exif/IfdData;->getExifTag(S)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(I)Z

    .line 374
    iget-object v3, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v3

    .line 375
    invoke-direct {p0, v3, v2}, Lcom/arcsoft/camera/exif/ExifOutputStream;->computeIfdOffset(Lcom/arcsoft/camera/exif/IfdData;I)I

    move-result v2

    .line 378
    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 380
    sget v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_INTEROPERABILITY_IFD:I

    invoke-static {v5}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v5

    .line 381
    invoke-virtual {v3, v5}, Lcom/arcsoft/camera/exif/IfdData;->getExifTag(S)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(I)Z

    .line 382
    invoke-direct {p0, v4, v2}, Lcom/arcsoft/camera/exif/ExifOutputStream;->computeIfdOffset(Lcom/arcsoft/camera/exif/IfdData;I)I

    move-result v2

    :cond_0
    const/4 v3, 0x4

    .line 386
    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v4, v3}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 388
    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IFD:I

    invoke-static {v4}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v4

    .line 389
    invoke-virtual {v0, v4}, Lcom/arcsoft/camera/exif/IfdData;->getExifTag(S)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(I)Z

    .line 390
    invoke-direct {p0, v3, v2}, Lcom/arcsoft/camera/exif/ExifOutputStream;->computeIfdOffset(Lcom/arcsoft/camera/exif/IfdData;I)I

    move-result v2

    .line 394
    :cond_1
    iget-object v3, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 396
    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/exif/IfdData;->setOffsetToNextIfd(I)V

    .line 397
    invoke-direct {p0, v3, v2}, Lcom/arcsoft/camera/exif/ExifOutputStream;->computeIfdOffset(Lcom/arcsoft/camera/exif/IfdData;I)I

    move-result v2

    .line 401
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifData;->hasCompressedThumbnail()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 403
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT:I

    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v0

    .line 404
    invoke-virtual {v3, v0}, Lcom/arcsoft/camera/exif/IfdData;->getExifTag(S)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(I)Z

    .line 405
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->getCompressedThumbnail()[B

    move-result-object p0

    array-length p0, p0

    if-eqz p0, :cond_6

    add-int/2addr v2, p0

    goto :goto_1

    .line 410
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifData;->hasUncompressedStrip()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 412
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifData;->getStripCount()I

    move-result v0

    if-lez v0, :cond_6

    .line 414
    new-array v4, v0, [J

    :goto_0
    if-ge v1, v0, :cond_5

    int-to-long v5, v2

    .line 416
    aput-wide v5, v4, v1

    .line 417
    iget-object v5, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v5, v1}, Lcom/arcsoft/camera/exif/ExifData;->getStrip(I)[B

    move-result-object v5

    array-length v5, v5

    if-eqz v5, :cond_4

    add-int/2addr v2, v5

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 422
    :cond_5
    sget p0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_OFFSETS:I

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result p0

    .line 423
    invoke-virtual {v3, p0}, Lcom/arcsoft/camera/exif/IfdData;->getExifTag(S)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    invoke-virtual {p0, v4}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([J)Z

    :cond_6
    :goto_1
    return v2
.end method

.method private computeIfdOffset(Lcom/arcsoft/camera/exif/IfdData;I)I
    .locals 3

    .line 350
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/IfdData;->getTagCount()I

    move-result p0

    mul-int/lit8 p0, p0, 0xc

    add-int/lit8 p0, p0, 0x2

    const/4 v0, 0x4

    add-int/2addr p0, v0

    add-int/2addr p2, p0

    .line 353
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/IfdData;->getAllTags()[Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    const/4 p1, 0x0

    .line 354
    :goto_0
    array-length v1, p0

    if-ge p1, v1, :cond_1

    .line 355
    aget-object v1, p0, p1

    .line 356
    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/ExifTag;->getDataSize()I

    move-result v2

    if-gt v2, v0, :cond_0

    goto :goto_1

    .line 358
    :cond_0
    invoke-virtual {v1, p2}, Lcom/arcsoft/camera/exif/ExifTag;->setOffset(I)V

    .line 359
    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/ExifTag;->getDataSize()I

    move-result v1

    add-int/2addr p2, v1

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return p2
.end method

.method private createIfdAndTag()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 227
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v0

    if-nez v0, :cond_0

    .line 230
    new-instance v0, Lcom/arcsoft/camera/exif/IfdData;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/exif/IfdData;-><init>(I)V

    .line 231
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v2, v0}, Lcom/arcsoft/camera/exif/ExifData;->addIfdData(Lcom/arcsoft/camera/exif/IfdData;)V

    .line 233
    :cond_0
    sget v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXIF_IFD:I

    .line 234
    iget-object v3, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    invoke-virtual {v3, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v3

    if-eqz v3, :cond_10

    .line 238
    invoke-virtual {v0, v3}, Lcom/arcsoft/camera/exif/IfdData;->setExifTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 240
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v2

    if-nez v2, :cond_1

    .line 243
    new-instance v2, Lcom/arcsoft/camera/exif/IfdData;

    invoke-direct {v2, v3}, Lcom/arcsoft/camera/exif/IfdData;-><init>(I)V

    .line 244
    iget-object v3, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v3, v2}, Lcom/arcsoft/camera/exif/ExifData;->addIfdData(Lcom/arcsoft/camera/exif/IfdData;)V

    .line 248
    :cond_1
    iget-object v3, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 250
    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IFD:I

    .line 251
    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    invoke-virtual {v4, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 255
    invoke-virtual {v0, v4}, Lcom/arcsoft/camera/exif/IfdData;->setExifTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    goto :goto_0

    .line 253
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No definition for crucial exif tag: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 259
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 261
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_INTEROPERABILITY_IFD:I

    .line 262
    iget-object v3, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    invoke-virtual {v3, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 264
    invoke-virtual {v2, v3}, Lcom/arcsoft/camera/exif/IfdData;->setExifTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    goto :goto_1

    .line 266
    :cond_4
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "no define of crucial exif mExifTag: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 270
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v0

    .line 273
    iget-object v3, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v3}, Lcom/arcsoft/camera/exif/ExifData;->hasUncompressedStrip()Z

    move-result v3

    .line 274
    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v4}, Lcom/arcsoft/camera/exif/ExifData;->hasCompressedThumbnail()Z

    move-result v4

    const-string v5, "no define of crucial exif tag: "

    if-eqz v4, :cond_9

    if-nez v0, :cond_6

    .line 277
    new-instance v0, Lcom/arcsoft/camera/exif/IfdData;

    invoke-direct {v0, v2}, Lcom/arcsoft/camera/exif/IfdData;-><init>(I)V

    .line 278
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/exif/ExifData;->addIfdData(Lcom/arcsoft/camera/exif/IfdData;)V

    .line 281
    :cond_6
    sget v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT:I

    .line 282
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    invoke-virtual {v2, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 287
    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/exif/IfdData;->setExifTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 288
    sget v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:I

    .line 289
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    invoke-virtual {v2, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 293
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->getCompressedThumbnail()[B

    move-result-object p0

    array-length p0, p0

    .line 294
    invoke-virtual {v2, p0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(I)Z

    .line 295
    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/exif/IfdData;->setExifTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 298
    sget p0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_OFFSETS:I

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result p0

    .line 299
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/exif/IfdData;->removeExifTag(S)V

    .line 300
    sget p0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_BYTE_COUNTS:I

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result p0

    .line 301
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/exif/IfdData;->removeExifTag(S)V

    goto/16 :goto_3

    .line 291
    :cond_7
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 284
    :cond_8
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    if-eqz v3, :cond_e

    if-nez v0, :cond_a

    .line 304
    new-instance v0, Lcom/arcsoft/camera/exif/IfdData;

    invoke-direct {v0, v2}, Lcom/arcsoft/camera/exif/IfdData;-><init>(I)V

    .line 305
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v2, v0}, Lcom/arcsoft/camera/exif/ExifData;->addIfdData(Lcom/arcsoft/camera/exif/IfdData;)V

    .line 307
    :cond_a
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifData;->getStripCount()I

    move-result v2

    .line 308
    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_OFFSETS:I

    .line 309
    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    invoke-virtual {v4, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v4

    if-eqz v4, :cond_d

    .line 314
    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_BYTE_COUNTS:I

    .line 315
    iget-object v6, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    invoke-virtual {v6, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->buildUninitializedTag(I)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v6

    if-eqz v6, :cond_c

    .line 320
    new-array v2, v2, [J

    .line 321
    iget-object v3, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v3}, Lcom/arcsoft/camera/exif/ExifData;->getStripCount()I

    move-result v3

    :goto_2
    if-ge v1, v3, :cond_b

    .line 323
    iget-object v5, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v5, v1}, Lcom/arcsoft/camera/exif/ExifData;->getStrip(I)[B

    move-result-object v5

    array-length v5, v5

    int-to-long v7, v5

    aput-wide v7, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 325
    :cond_b
    invoke-virtual {v6, v2}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([J)Z

    .line 326
    invoke-virtual {v0, v4}, Lcom/arcsoft/camera/exif/IfdData;->setExifTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 327
    invoke-virtual {v0, v6}, Lcom/arcsoft/camera/exif/IfdData;->setExifTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 330
    sget p0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT:I

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result p0

    .line 331
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/exif/IfdData;->removeExifTag(S)V

    .line 332
    sget p0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:I

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result p0

    .line 333
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/exif/IfdData;->removeExifTag(S)V

    goto :goto_3

    .line 317
    :cond_c
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 311
    :cond_d
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e
    if-eqz v0, :cond_f

    .line 336
    sget p0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_OFFSETS:I

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result p0

    .line 337
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/exif/IfdData;->removeExifTag(S)V

    .line 338
    sget p0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_BYTE_COUNTS:I

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result p0

    .line 339
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/exif/IfdData;->removeExifTag(S)V

    .line 340
    sget p0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT:I

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result p0

    .line 341
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/exif/IfdData;->removeExifTag(S)V

    .line 342
    sget p0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:I

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result p0

    .line 343
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/exif/IfdData;->removeExifTag(S)V

    :cond_f
    :goto_3
    return-void

    .line 236
    :cond_10
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "crucial exif tag no definition: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static isByteType(S)Z
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x7

    if-eq p0, v1, :cond_1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method private static isLongType(S)Z
    .locals 1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static isRationalType(S)Z
    .locals 1

    const/16 v0, 0xa

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private requestByteToBuffer(I[BII)I
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    sub-int/2addr p1, v0

    .line 51
    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 52
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p2, p3, p1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    return p1
.end method

.method private stripNullValueTags(Lcom/arcsoft/camera/exif/ExifData;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/arcsoft/camera/exif/ExifData;",
            ")",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;"
        }
    .end annotation

    .line 163
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 164
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifData;->getAllTags()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/exif/ExifTag;

    .line 165
    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/ExifTag;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/ExifTag;->getTagId()S

    move-result v2

    invoke-static {v2}, Lcom/arcsoft/camera/exif/ExifInterface;->isOffsetTag(S)Z

    move-result v2

    if-nez v2, :cond_0

    .line 166
    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/ExifTag;->getTagId()S

    move-result v2

    .line 167
    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/ExifTag;->getIfd()I

    move-result v3

    invoke-virtual {p1, v2, v3}, Lcom/arcsoft/camera/exif/ExifData;->removeTag(SI)V

    .line 168
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method private writeAllTags(Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/arcsoft/camera/exif/ExifOutputStream;->writeIfd(Lcom/arcsoft/camera/exif/IfdData;Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V

    .line 205
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/arcsoft/camera/exif/ExifOutputStream;->writeIfd(Lcom/arcsoft/camera/exif/IfdData;Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V

    .line 206
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 208
    invoke-direct {p0, v0, p1}, Lcom/arcsoft/camera/exif/ExifOutputStream;->writeIfd(Lcom/arcsoft/camera/exif/IfdData;Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V

    .line 210
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 212
    invoke-direct {p0, v0, p1}, Lcom/arcsoft/camera/exif/ExifOutputStream;->writeIfd(Lcom/arcsoft/camera/exif/IfdData;Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V

    .line 214
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 216
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/arcsoft/camera/exif/ExifOutputStream;->writeIfd(Lcom/arcsoft/camera/exif/IfdData;Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V

    :cond_2
    return-void
.end method

.method private writeExifData()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    if-eqz v0, :cond_2

    .line 134
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifOutputStream;->stripNullValueTags(Lcom/arcsoft/camera/exif/ExifData;)Ljava/util/List;

    move-result-object v0

    .line 135
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifOutputStream;->createIfdAndTag()V

    .line 136
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifOutputStream;->computeAllOffSet()I

    move-result v1

    const/16 v2, 0x8

    add-int/2addr v1, v2

    const v3, 0xffff

    if-gt v1, v3, :cond_1

    .line 140
    new-instance v3, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->out:Ljava/io/OutputStream;

    invoke-direct {v3, v4}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 141
    sget-object v4, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->setByteOrder(Ljava/nio/ByteOrder;)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    const/16 v4, -0x1f

    .line 142
    invoke-virtual {v3, v4}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    int-to-short v1, v1

    .line 143
    invoke-virtual {v3, v1}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    const v1, 0x45786966

    .line 144
    invoke-virtual {v3, v1}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    const/4 v1, 0x0

    .line 145
    invoke-virtual {v3, v1}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    .line 146
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/ExifData;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    sget-object v4, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v1, v4, :cond_0

    const/16 v1, 0x4d4d

    .line 147
    invoke-virtual {v3, v1}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    goto :goto_0

    :cond_0
    const/16 v1, 0x4949

    .line 149
    invoke-virtual {v3, v1}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    .line 151
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/ExifData;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->setByteOrder(Ljava/nio/ByteOrder;)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    const/16 v1, 0x2a

    .line 152
    invoke-virtual {v3, v1}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    .line 153
    invoke-virtual {v3, v2}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    .line 154
    invoke-direct {p0, v3}, Lcom/arcsoft/camera/exif/ExifOutputStream;->writeAllTags(Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V

    .line 155
    invoke-direct {p0, v3}, Lcom/arcsoft/camera/exif/ExifOutputStream;->writeThumb(Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V

    .line 156
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/exif/ExifTag;

    .line 157
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v2, v1}, Lcom/arcsoft/camera/exif/ExifData;->addTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    goto :goto_1

    .line 138
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Exif header is too large (>64Kb)"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    return-void
.end method

.method private writeIfd(Lcom/arcsoft/camera/exif/IfdData;Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/IfdData;->getAllTags()[Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    .line 176
    array-length v0, p0

    int-to-short v0, v0

    invoke-virtual {p2, v0}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    const/4 v0, 0x0

    move v1, v0

    .line 177
    :goto_0
    array-length v2, p0

    const/4 v3, 0x4

    if-ge v1, v2, :cond_2

    .line 178
    aget-object v2, p0, v1

    .line 179
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifTag;->getTagId()S

    move-result v4

    invoke-virtual {p2, v4}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    .line 180
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifTag;->getDataType()S

    move-result v4

    invoke-virtual {p2, v4}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    .line 181
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result v4

    .line 182
    invoke-virtual {p2, v4}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    .line 183
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifTag;->getDataSize()I

    move-result v4

    if-le v4, v3, :cond_0

    .line 185
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifTag;->getOffset()I

    move-result v2

    invoke-virtual {p2, v2}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    goto :goto_2

    .line 187
    :cond_0
    invoke-static {v2, p2}, Lcom/arcsoft/camera/exif/ExifOutputStream;->writeTagVal(Lcom/arcsoft/camera/exif/ExifTag;Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V

    .line 188
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifTag;->getDataSize()I

    move-result v2

    sub-int/2addr v3, v2

    move v2, v0

    :goto_1
    if-ge v2, v3, :cond_1

    .line 190
    invoke-virtual {p2, v0}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->write(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 194
    :cond_2
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/IfdData;->getOffsetToNextIfd()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    .line 195
    :goto_3
    array-length p1, p0

    if-ge v0, p1, :cond_4

    .line 196
    aget-object p1, p0, v0

    .line 197
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getDataSize()I

    move-result v1

    if-le v1, v3, :cond_3

    .line 198
    invoke-static {p1, p2}, Lcom/arcsoft/camera/exif/ExifOutputStream;->writeTagVal(Lcom/arcsoft/camera/exif/ExifTag;Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method

.method static writeTagVal(Lcom/arcsoft/camera/exif/ExifTag;Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 452
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getDataType()S

    move-result v0

    .line 453
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result v1

    .line 454
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifOutputStream;->isLongType(S)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    :goto_0
    if-ge v3, v1, :cond_5

    .line 456
    invoke-virtual {p0, v3}, Lcom/arcsoft/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v4

    long-to-int v0, v4

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeInt(I)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 459
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getStringByte()[B

    move-result-object p0

    .line 460
    array-length v0, p0

    if-ne v0, v1, :cond_1

    .line 461
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aput-byte v3, p0, v0

    .line 462
    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->write([B)V

    goto :goto_3

    .line 464
    :cond_1
    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->write([B)V

    .line 465
    invoke-virtual {p1, v3}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->write(I)V

    goto :goto_3

    .line 467
    :cond_2
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifOutputStream;->isByteType(S)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 468
    new-array v0, v1, [B

    .line 469
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifTag;->getBytes([B)V

    .line 470
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->write([B)V

    goto :goto_3

    .line 471
    :cond_3
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifOutputStream;->isRationalType(S)Z

    move-result v2

    if-eqz v2, :cond_4

    :goto_1
    if-ge v3, v1, :cond_5

    .line 473
    invoke-virtual {p0, v3}, Lcom/arcsoft/camera/exif/ExifTag;->getRational(I)Lcom/arcsoft/camera/exif/Rational;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeRational(Lcom/arcsoft/camera/exif/Rational;)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    const/4 v2, 0x3

    if-ne v0, v2, :cond_5

    :goto_2
    if-ge v3, v1, :cond_5

    .line 477
    invoke-virtual {p0, v3}, Lcom/arcsoft/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v4

    long-to-int v0, v4

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->writeShort(S)Lcom/arcsoft/camera/exif/OrderedDataOutputStream;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    :goto_3
    return-void
.end method

.method private writeThumb(Lcom/arcsoft/camera/exif/OrderedDataOutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 431
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifData;->hasCompressedThumbnail()Z

    move-result v0

    .line 432
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/ExifData;->hasUncompressedStrip()Z

    move-result v1

    if-eqz v0, :cond_0

    .line 434
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->getCompressedThumbnail()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->write([B)V

    goto :goto_1

    :cond_0
    if-eqz v1, :cond_1

    .line 436
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifData;->getStripCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 438
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v2, v1}, Lcom/arcsoft/camera/exif/ExifData;->getStrip(I)[B

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/arcsoft/camera/exif/OrderedDataOutputStream;->write([B)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method protected getExifData()Lcom/arcsoft/camera/exif/ExifData;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    return-object p0
.end method

.method protected setExifData(Lcom/arcsoft/camera/exif/ExifData;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mExifData:Lcom/arcsoft/camera/exif/ExifData;

    return-void
.end method

.method public write(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteArray:[B

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    .line 223
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifOutputStream;->write([B)V

    return-void
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lcom/arcsoft/camera/exif/ExifOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    :cond_0
    :goto_0
    iget v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByte2Skip:I

    const/4 v1, 0x2

    if-gtz v0, :cond_1

    iget v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByte2Copy:I

    if-gtz v2, :cond_1

    iget v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mState:I

    if-eq v2, v1, :cond_e

    :cond_1
    if-lez p3, :cond_e

    if-lez v0, :cond_3

    if-le p3, v0, :cond_2

    move v2, v0

    goto :goto_1

    :cond_2
    move v2, p3

    :goto_1
    sub-int/2addr p3, v2

    sub-int/2addr v0, v2

    .line 65
    iput v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByte2Skip:I

    add-int/2addr p2, v2

    .line 68
    :cond_3
    iget v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByte2Copy:I

    if-lez v0, :cond_5

    if-le p3, v0, :cond_4

    goto :goto_2

    :cond_4
    move v0, p3

    .line 70
    :goto_2
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v2, p1, p2, v0}, Ljava/io/OutputStream;->write([BII)V

    sub-int/2addr p3, v0

    .line 72
    iget v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByte2Copy:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByte2Copy:I

    add-int/2addr p2, v0

    :cond_5
    if-nez p3, :cond_6

    return-void

    .line 78
    :cond_6
    iget v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mState:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_9

    .line 79
    invoke-direct {p0, v1, p1, p2, p3}, Lcom/arcsoft/camera/exif/ExifOutputStream;->requestByteToBuffer(I[BII)I

    move-result v0

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    .line 82
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    if-ge v0, v1, :cond_7

    return-void

    .line 84
    :cond_7
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 85
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const/16 v4, -0x28

    if-ne v0, v4, :cond_8

    .line 88
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->out:Ljava/io/OutputStream;

    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v0, v4, v3, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 89
    iput v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mState:I

    .line 90
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 91
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifOutputStream;->writeExifData()V

    goto :goto_0

    .line 86
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Not a valid jpeg image, cannot write exif"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    if-ne v0, v2, :cond_0

    const/4 v0, 0x4

    .line 93
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/arcsoft/camera/exif/ExifOutputStream;->requestByteToBuffer(I[BII)I

    move-result v2

    add-int/2addr p2, v2

    sub-int/2addr p3, v2

    .line 96
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    if-ne v2, v1, :cond_a

    .line 97
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const/16 v4, -0x27

    if-ne v2, v4, :cond_a

    .line 99
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->out:Ljava/io/OutputStream;

    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v2, v4, v3, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 100
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 103
    :cond_a
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    if-ge v2, v0, :cond_b

    return-void

    .line 106
    :cond_b
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 107
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const/16 v4, -0x1f

    const v5, 0xffff

    if-ne v2, v4, :cond_c

    .line 109
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int/2addr v0, v5

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByte2Skip:I

    .line 110
    iput v1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mState:I

    goto :goto_3

    .line 111
    :cond_c
    invoke-static {v2}, Lcom/arcsoft/camera/exif/JpegHeader;->isSofMarker(S)Z

    move-result v2

    if-nez v2, :cond_d

    .line 112
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->out:Ljava/io/OutputStream;

    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v2, v4, v3, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 113
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int/2addr v0, v5

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByte2Copy:I

    goto :goto_3

    .line 115
    :cond_d
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->out:Ljava/io/OutputStream;

    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v2, v4, v3, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 116
    iput v1, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mState:I

    .line 118
    :goto_3
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    goto/16 :goto_0

    :cond_e
    if-lez p3, :cond_f

    .line 122
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    :cond_f
    return-void
.end method
