.class Lcom/arcsoft/camera/exif/ExifParser;
.super Ljava/lang/Object;
.source "ExifParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;,
        Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;,
        Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;
    }
.end annotation


# static fields
.field protected static final BIG_ENDIAN_TAG:S = 0x4d4ds

.field protected static final DEFAULT_IFD0_OFFSET:I = 0x8

.field public static final EVENT_COMPRESSED_IMAGE:I = 0x3

.field public static final EVENT_END:I = 0x5

.field public static final EVENT_NEW_TAG:I = 0x1

.field public static final EVENT_START_OF_IFD:I = 0x0

.field public static final EVENT_UNCOMPRESSED_STRIP:I = 0x4

.field public static final EVENT_VALUE_OF_REGISTERED_TAG:I = 0x2

.field protected static final EXIF_HEADER:I = 0x45786966

.field protected static final EXIF_HEADER_TAIL:S = 0x0s

.field protected static final LITTLE_ENDIAN_TAG:S = 0x4949s

.field protected static final OFFSET_SIZE:I = 0x2

.field public static final OPTION_IFD_0:I = 0x1

.field public static final OPTION_IFD_1:I = 0x2

.field public static final OPTION_IFD_EXIF:I = 0x4

.field public static final OPTION_IFD_GPS:I = 0x8

.field public static final OPTION_IFD_INTEROPERABILITY:I = 0x10

.field public static final OPTION_THUMBNAIL:I = 0x20

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final TAG_EXIF_IFD:S

.field private static final TAG_GPS_IFD:S

.field private static final TAG_INTEROPERABILITY_IFD:S

.field static final TAG_JPEG_INTERCHANGE_FORMAT:S

.field private static final TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:S

.field protected static final TAG_SIZE:I = 0xc

.field private static final TAG_STRIP_BYTE_COUNTS:S

.field private static final TAG_STRIP_OFFSETS:S

.field protected static final TIFF_HEADER_TAIL:S = 0x2as

.field private static final US_ASCII:Ljava/nio/charset/Charset;


# instance fields
.field private mApp1End:I

.field private mContainExifData:Z

.field private final mCorrespondingEvent:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mDataAboveIfd0:[B

.field private final mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

.field private mExifTag:Lcom/arcsoft/camera/exif/ExifTag;

.field private mIfd0Pos:I

.field private mIfdStartOffset:I

.field private mIfdType:I

.field private mImgEvent:Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;

.field private mJpegSizeTag:Lcom/arcsoft/camera/exif/ExifTag;

.field private mNeedToParseOffsetsInCurrentIfd:Z

.field private mNumOfTagInIfd:I

.field private mOffsetToApp1EndFromSOF:I

.field private final mOptions:I

.field private mStripCount:I

.field private mStripSizeTag:Lcom/arcsoft/camera/exif/ExifTag;

.field private mTiffStartPos:I

.field private final mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 14
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "ExifParser"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 51
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_OFFSETS:I

    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v0

    sput-short v0, Lcom/arcsoft/camera/exif/ExifParser;->TAG_STRIP_OFFSETS:S

    .line 52
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_BYTE_COUNTS:I

    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v0

    sput-short v0, Lcom/arcsoft/camera/exif/ExifParser;->TAG_STRIP_BYTE_COUNTS:S

    .line 53
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXIF_IFD:I

    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v0

    sput-short v0, Lcom/arcsoft/camera/exif/ExifParser;->TAG_EXIF_IFD:S

    .line 57
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT:I

    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v0

    sput-short v0, Lcom/arcsoft/camera/exif/ExifParser;->TAG_JPEG_INTERCHANGE_FORMAT:S

    .line 58
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:I

    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v0

    sput-short v0, Lcom/arcsoft/camera/exif/ExifParser;->TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:S

    const-string v0, "US-ASCII"

    .line 68
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/exif/ExifParser;->US_ASCII:Ljava/nio/charset/Charset;

    .line 71
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IFD:I

    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v0

    sput-short v0, Lcom/arcsoft/camera/exif/ExifParser;->TAG_GPS_IFD:S

    .line 72
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_INTEROPERABILITY_IFD:I

    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v0

    sput-short v0, Lcom/arcsoft/camera/exif/ExifParser;->TAG_INTEROPERABILITY_IFD:S

    return-void
.end method

.method private constructor <init>(Ljava/io/InputStream;ILcom/arcsoft/camera/exif/ExifInterface;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/arcsoft/camera/exif/ExifInvalidFormatException;
        }
    .end annotation

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mContainExifData:Z

    .line 45
    iput v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mOffsetToApp1EndFromSOF:I

    .line 55
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    .line 74
    iput v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdStartOffset:I

    .line 76
    iput v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mNumOfTagInIfd:I

    if-eqz p1, :cond_3

    .line 86
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifParser;->seekTiffData(Ljava/io/InputStream;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mContainExifData:Z

    .line 87
    iput-object p3, p0, Lcom/arcsoft/camera/exif/ExifParser;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    .line 88
    new-instance p3, Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-direct {p3, p1}, Lcom/arcsoft/camera/exif/CountedDataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object p3, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    .line 89
    iput p2, p0, Lcom/arcsoft/camera/exif/ExifParser;->mOptions:I

    .line 90
    iget-boolean p1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mContainExifData:Z

    if-eqz p1, :cond_2

    .line 91
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->parseTiffHeader()V

    .line 92
    invoke-virtual {p3}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readUnsignedInt()J

    move-result-wide p1

    const-wide/32 v1, 0x7fffffff

    cmp-long v1, v1, p1

    if-ltz v1, :cond_1

    long-to-int p3, p1

    .line 94
    iput p3, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfd0Pos:I

    .line 95
    iput v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdType:I

    .line 96
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 97
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->needParseOffsetsInCurIfd()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 98
    :cond_0
    invoke-direct {p0, v0, p1, p2}, Lcom/arcsoft/camera/exif/ExifParser;->registerIfd(IJ)V

    const-wide/16 v0, 0x8

    cmp-long p1, p1, v0

    if-eqz p1, :cond_2

    add-int/lit8 p3, p3, -0x8

    .line 100
    new-array p1, p3, [B

    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mDataAboveIfd0:[B

    .line 101
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifParser;->read([B)I

    goto :goto_0

    .line 105
    :cond_1
    invoke-virtual {p3}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->close()V

    .line 106
    new-instance p0, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid offset "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    return-void

    .line 110
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "invalid parameter null inputStream"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private checkIfAllowed(II)Z
    .locals 0

    .line 323
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    if-eqz p0, :cond_0

    .line 325
    invoke-static {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->isIfdAllowed(II)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private checkImageOffSetOrTag(Lcom/arcsoft/camera/exif/ExifTag;)V
    .locals 7

    .line 240
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    if-eqz v0, :cond_9

    .line 242
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getTagId()S

    move-result v0

    .line 243
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getIfd()I

    move-result v1

    .line 244
    sget v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXIF_IFD:I

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera/exif/ExifParser;->checkIfAllowed(II)Z

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    sget-short v2, Lcom/arcsoft/camera/exif/ExifParser;->TAG_EXIF_IFD:S

    if-ne v0, v2, :cond_1

    const/4 v0, 0x2

    .line 245
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v1

    .line 246
    invoke-direct {p0, v3}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v2

    if-nez v1, :cond_0

    if-eqz v2, :cond_9

    .line 248
    :cond_0
    invoke-virtual {p1, v4}, Lcom/arcsoft/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v1

    .line 249
    invoke-direct {p0, v0, v1, v2}, Lcom/arcsoft/camera/exif/ExifParser;->registerIfd(IJ)V

    goto/16 :goto_2

    .line 251
    :cond_1
    sget v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IFD:I

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera/exif/ExifParser;->checkIfAllowed(II)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-short v2, Lcom/arcsoft/camera/exif/ExifParser;->TAG_GPS_IFD:S

    if-ne v0, v2, :cond_2

    const/4 v0, 0x4

    .line 252
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 254
    invoke-virtual {p1, v4}, Lcom/arcsoft/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v1

    .line 255
    invoke-direct {p0, v0, v1, v2}, Lcom/arcsoft/camera/exif/ExifParser;->registerIfd(IJ)V

    goto/16 :goto_2

    .line 257
    :cond_2
    sget v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_INTEROPERABILITY_IFD:I

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera/exif/ExifParser;->checkIfAllowed(II)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-short v2, Lcom/arcsoft/camera/exif/ExifParser;->TAG_INTEROPERABILITY_IFD:S

    if-ne v0, v2, :cond_3

    .line 258
    invoke-direct {p0, v3}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 260
    invoke-virtual {p1, v4}, Lcom/arcsoft/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v0

    .line 261
    invoke-direct {p0, v3, v0, v1}, Lcom/arcsoft/camera/exif/ExifParser;->registerIfd(IJ)V

    goto/16 :goto_2

    .line 263
    :cond_3
    sget v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT:I

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera/exif/ExifParser;->checkIfAllowed(II)Z

    move-result v2

    if-eqz v2, :cond_4

    sget-short v2, Lcom/arcsoft/camera/exif/ExifParser;->TAG_JPEG_INTERCHANGE_FORMAT:S

    if-ne v0, v2, :cond_4

    .line 264
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->isThumbRequested()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 266
    invoke-virtual {p1, v4}, Lcom/arcsoft/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v0

    .line 267
    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera/exif/ExifParser;->registerImageCompressed(J)V

    goto/16 :goto_2

    .line 269
    :cond_4
    sget v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:I

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera/exif/ExifParser;->checkIfAllowed(II)Z

    move-result v2

    if-eqz v2, :cond_5

    sget-short v2, Lcom/arcsoft/camera/exif/ExifParser;->TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:S

    if-ne v0, v2, :cond_5

    .line 270
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->isThumbRequested()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 272
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mJpegSizeTag:Lcom/arcsoft/camera/exif/ExifTag;

    goto :goto_2

    .line 274
    :cond_5
    sget-short v2, Lcom/arcsoft/camera/exif/ExifParser;->TAG_STRIP_OFFSETS:S

    if-ne v0, v2, :cond_8

    sget v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_OFFSETS:I

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera/exif/ExifParser;->checkIfAllowed(II)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 275
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->isThumbRequested()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 277
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->hasValue()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 279
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    :goto_0
    if-ge v4, v0, :cond_9

    .line 281
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getDataType()S

    move-result v1

    .line 282
    invoke-virtual {p1, v4}, Lcom/arcsoft/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v5

    if-ne v3, v1, :cond_6

    .line 284
    invoke-direct {p0, v4, v5, v6}, Lcom/arcsoft/camera/exif/ExifParser;->registerStripUncompressed(IJ)V

    goto :goto_1

    .line 286
    :cond_6
    invoke-direct {p0, v4, v5, v6}, Lcom/arcsoft/camera/exif/ExifParser;->registerStripUncompressed(IJ)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 290
    :cond_7
    new-instance v0, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;

    invoke-direct {v0, p1, v4}, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;-><init>(Lcom/arcsoft/camera/exif/ExifTag;Z)V

    .line 291
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getOffset()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 294
    :cond_8
    sget-short v2, Lcom/arcsoft/camera/exif/ExifParser;->TAG_STRIP_BYTE_COUNTS:S

    if-ne v0, v2, :cond_9

    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_BYTE_COUNTS:I

    invoke-direct {p0, v1, v0}, Lcom/arcsoft/camera/exif/ExifParser;->checkIfAllowed(II)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->isThumbRequested()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->hasValue()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 295
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mStripSizeTag:Lcom/arcsoft/camera/exif/ExifTag;

    :cond_9
    :goto_2
    return-void
.end method

.method private isIfdRequested(I)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_1

    .line 116
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mOptions:I

    and-int/2addr p0, v1

    if-eqz p0, :cond_0

    move v0, v1

    :cond_0
    return v0

    :cond_1
    const/4 v2, 0x2

    if-ne p1, v1, :cond_3

    .line 118
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mOptions:I

    and-int/2addr p0, v2

    if-eqz p0, :cond_2

    move v0, v1

    :cond_2
    return v0

    :cond_3
    const/4 v3, 0x4

    if-ne p1, v2, :cond_5

    .line 120
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mOptions:I

    and-int/2addr p0, v3

    if-eqz p0, :cond_4

    move v0, v1

    :cond_4
    return v0

    :cond_5
    if-ne p1, v3, :cond_7

    .line 122
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mOptions:I

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_6

    move v0, v1

    :cond_6
    return v0

    :cond_7
    const/4 v2, 0x3

    if-ne p1, v2, :cond_8

    .line 124
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mOptions:I

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_8

    move v0, v1

    :cond_8
    return v0
.end method

.method private isThumbRequested()Z
    .locals 0

    .line 141
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mOptions:I

    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private needParseOffsetsInCurIfd()Z
    .locals 5

    .line 146
    iget v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdType:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v0, :cond_1

    .line 147
    invoke-direct {p0, v2}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, v4}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_0
    move v3, v4

    goto :goto_0

    :cond_1
    if-ne v0, v4, :cond_2

    .line 149
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->isThumbRequested()Z

    move-result v3

    goto :goto_0

    :cond_2
    if-ne v0, v2, :cond_3

    .line 151
    invoke-direct {p0, v1}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v3

    :cond_3
    :goto_0
    return v3
.end method

.method protected static parse(Ljava/io/InputStream;ILcom/arcsoft/camera/exif/ExifInterface;)Lcom/arcsoft/camera/exif/ExifParser;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/arcsoft/camera/exif/ExifInvalidFormatException;
        }
    .end annotation

    .line 166
    new-instance v0, Lcom/arcsoft/camera/exif/ExifParser;

    invoke-direct {v0, p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifParser;-><init>(Ljava/io/InputStream;ILcom/arcsoft/camera/exif/ExifInterface;)V

    return-object v0
.end method

.method protected static parse(Ljava/io/InputStream;Lcom/arcsoft/camera/exif/ExifInterface;)Lcom/arcsoft/camera/exif/ExifParser;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/arcsoft/camera/exif/ExifInvalidFormatException;
        }
    .end annotation

    .line 157
    new-instance v0, Lcom/arcsoft/camera/exif/ExifParser;

    const/16 v1, 0x3f

    invoke-direct {v0, p0, v1, p1}, Lcom/arcsoft/camera/exif/ExifParser;-><init>(Ljava/io/InputStream;ILcom/arcsoft/camera/exif/ExifInterface;)V

    return-object v0
.end method

.method private parseTiffHeader()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/arcsoft/camera/exif/ExifInvalidFormatException;
        }
    .end annotation

    .line 331
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readShort()S

    move-result v0

    const-string v1, "Invalid TIFF header"

    const/16 v2, 0x4949

    if-ne v2, v0, :cond_0

    .line 333
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->setByteOrder(Ljava/nio/ByteOrder;)V

    goto :goto_0

    :cond_0
    const/16 v2, 0x4d4d

    if-ne v2, v0, :cond_2

    .line 335
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->setByteOrder(Ljava/nio/ByteOrder;)V

    .line 340
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readShort()S

    move-result p0

    const/16 v0, 0x2a

    if-ne p0, v0, :cond_1

    return-void

    .line 341
    :cond_1
    new-instance p0, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 337
    :cond_2
    new-instance p0, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private readExifTag()Lcom/arcsoft/camera/exif/ExifTag;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/arcsoft/camera/exif/ExifInvalidFormatException;
        }
    .end annotation

    .line 191
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readShort()S

    move-result v2

    .line 192
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readShort()S

    move-result v0

    .line 193
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readUnsignedInt()J

    move-result-wide v3

    const-wide/32 v7, 0x7fffffff

    cmp-long v1, v7, v3

    if-ltz v1, :cond_5

    .line 198
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifTag;->isValidType(S)Z

    move-result v1

    const/4 v5, 0x1

    const/4 v9, 0x0

    if-eqz v1, :cond_4

    long-to-int v10, v3

    if-eqz v10, :cond_0

    move v6, v5

    goto :goto_0

    :cond_0
    move v6, v9

    .line 201
    :goto_0
    new-instance v11, Lcom/arcsoft/camera/exif/ExifTag;

    iget v5, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdType:I

    move-object v1, v11

    move v3, v0

    move v4, v10

    invoke-direct/range {v1 .. v6}, Lcom/arcsoft/camera/exif/ExifTag;-><init>(SSIIZ)V

    .line 202
    invoke-virtual {v11}, Lcom/arcsoft/camera/exif/ExifTag;->getDataSize()I

    move-result v1

    const/4 v2, 0x4

    if-le v1, v2, :cond_3

    .line 204
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readUnsignedInt()J

    move-result-wide v1

    cmp-long v3, v7, v1

    if-ltz v3, :cond_2

    .line 206
    iget v3, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfd0Pos:I

    int-to-long v3, v3

    cmp-long v3, v3, v1

    if-lez v3, :cond_1

    const/4 v3, 0x7

    if-ne v0, v3, :cond_1

    .line 207
    new-array v0, v10, [B

    .line 208
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mDataAboveIfd0:[B

    long-to-int v1, v1

    add-int/lit8 v1, v1, -0x8

    invoke-static {p0, v1, v0, v9, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 209
    invoke-virtual {v11, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([B)Z

    goto :goto_1

    :cond_1
    long-to-int p0, v1

    .line 211
    invoke-virtual {v11, p0}, Lcom/arcsoft/camera/exif/ExifTag;->setOffset(I)V

    goto :goto_1

    .line 214
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->close()V

    .line 215
    new-instance p0, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;

    const-string v0, "offset is larger than MAX_VALUE"

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 218
    :cond_3
    invoke-virtual {v11}, Lcom/arcsoft/camera/exif/ExifTag;->hasDefinedCount()Z

    move-result v0

    .line 219
    invoke-virtual {v11, v9}, Lcom/arcsoft/camera/exif/ExifTag;->setHasDefinedCount(Z)V

    .line 220
    invoke-virtual {p0, v11}, Lcom/arcsoft/camera/exif/ExifParser;->readFullTagVal(Lcom/arcsoft/camera/exif/ExifTag;)V

    .line 221
    invoke-virtual {v11, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setHasDefinedCount(Z)V

    .line 222
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    rsub-int/lit8 v1, v1, 0x4

    int-to-long v3, v1

    invoke-virtual {v0, v3, v4}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->skip(J)J

    .line 223
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->getReadByteCount()I

    move-result p0

    sub-int/2addr p0, v2

    .line 224
    invoke-virtual {v11, p0}, Lcom/arcsoft/camera/exif/ExifTag;->setOffset(I)V

    :goto_1
    return-object v11

    .line 228
    :cond_4
    sget-object v1, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    aput-object v2, v3, v9

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    aput-object v0, v3, v5

    const-string v0, "Tag %04x: Invalid type %d"

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 229
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    const-wide/16 v0, 0x4

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->skip(J)J

    const/4 p0, 0x0

    return-object p0

    .line 195
    :cond_5
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->close()V

    .line 196
    new-instance p0, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;

    const-string v0, "count of component is larger than MAX_VALUE"

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private registerIfd(IJ)V
    .locals 2

    .line 177
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v0

    .line 178
    new-instance v1, Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;

    invoke-direct {v1, p1, v0}, Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;-><init>(IZ)V

    .line 179
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    long-to-int p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private registerImageCompressed(J)V
    .locals 2

    .line 235
    new-instance v0, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;-><init>(I)V

    .line 236
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private registerStripUncompressed(IJ)V
    .locals 2

    .line 317
    new-instance v0, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p1}, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;-><init>(II)V

    .line 318
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    long-to-int p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private seekTiffData(Ljava/io/InputStream;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/arcsoft/camera/exif/ExifInvalidFormatException;
        }
    .end annotation

    .line 438
    new-instance v0, Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera/exif/CountedDataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 439
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readShort()S

    move-result p1

    const-string v1, "invalid jpg format"

    const/16 v2, -0x28

    if-ne v2, p1, :cond_4

    .line 444
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readShort()S

    move-result p1

    const/4 v2, 0x0

    .line 446
    :goto_0
    invoke-static {p1}, Lcom/arcsoft/camera/exif/JpegHeader;->isSofMarker(S)Z

    move-result v3

    if-nez v3, :cond_3

    const/16 v3, -0x27

    if-eq v3, p1, :cond_3

    .line 447
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readUnsignedShort()I

    move-result v3

    const/16 v4, -0x1f

    if-ne p1, v4, :cond_0

    const/16 p1, 0x8

    if-gt p1, v3, :cond_0

    .line 452
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readInt()I

    move-result p1

    .line 453
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readShort()S

    move-result v4

    add-int/lit8 v3, v3, -0x6

    if-nez v4, :cond_0

    const v4, 0x45786966

    if-ne p1, v4, :cond_0

    .line 456
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->getReadByteCount()I

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStartPos:I

    .line 457
    iput v3, p0, Lcom/arcsoft/camera/exif/ExifParser;->mApp1End:I

    add-int/2addr p1, v3

    .line 458
    iput p1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mOffsetToApp1EndFromSOF:I

    const/4 v2, 0x1

    goto :goto_2

    :cond_0
    const/4 p1, 0x2

    if-lt v3, p1, :cond_2

    add-int/lit8 v3, v3, -0x2

    int-to-long v3, v3

    .line 464
    invoke-virtual {v0, v3, v4}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->skip(J)J

    move-result-wide v5

    cmp-long p1, v3, v5

    if-eqz p1, :cond_1

    goto :goto_1

    .line 468
    :cond_1
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readShort()S

    move-result p1

    goto :goto_0

    .line 465
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-static {p0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 470
    :cond_3
    :goto_2
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->close()V

    return v2

    .line 440
    :cond_4
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->close()V

    .line 441
    new-instance p0, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private skipTo(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->skipTo(J)V

    .line 135
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    check-cast v0, Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->firstKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge v0, p1, :cond_0

    .line 136
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    check-cast v0, Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->pollFirstEntry()Ljava/util/Map$Entry;

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method protected doNext()I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/arcsoft/camera/exif/ExifInvalidFormatException;
        }
    .end annotation

    .line 555
    iget-boolean v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mContainExifData:Z

    const/4 v1, 0x5

    if-nez v0, :cond_0

    return v1

    .line 558
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->getReadByteCount()I

    move-result v0

    .line 559
    iget v2, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdStartOffset:I

    const/4 v3, 0x2

    add-int/2addr v2, v3

    iget v4, p0, Lcom/arcsoft/camera/exif/ExifParser;->mNumOfTagInIfd:I

    mul-int/lit8 v4, v4, 0xc

    add-int/2addr v2, v4

    const/4 v4, 0x1

    if-ge v0, v2, :cond_3

    .line 561
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readExifTag()Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mExifTag:Lcom/arcsoft/camera/exif/ExifTag;

    if-nez v0, :cond_1

    .line 563
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->doNext()I

    move-result p0

    return p0

    .line 565
    :cond_1
    iget-boolean v1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mNeedToParseOffsetsInCurrentIfd:Z

    if-eqz v1, :cond_2

    .line 566
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifParser;->checkImageOffSetOrTag(Lcom/arcsoft/camera/exif/ExifTag;)V

    :cond_2
    return v4

    :cond_3
    if-ne v0, v2, :cond_8

    .line 571
    iget v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdType:I

    const-wide/16 v5, 0x0

    if-eqz v0, :cond_6

    .line 573
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v2, 0x4

    if-lez v0, :cond_4

    .line 574
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    check-cast v0, Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->firstEntry()Ljava/util/Map$Entry;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v7, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v7}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->getReadByteCount()I

    move-result v7

    sub-int/2addr v0, v7

    goto :goto_0

    :cond_4
    move v0, v2

    :goto_0
    if-ge v0, v2, :cond_5

    .line 577
    sget-object v2, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid size of link to next IFD: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_1

    .line 579
    :cond_5
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueUnsignedLong()J

    move-result-wide v7

    cmp-long v0, v7, v5

    if-eqz v0, :cond_8

    .line 581
    sget-object v0, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid link to next IFD: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_1

    .line 585
    :cond_6
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueUnsignedLong()J

    move-result-wide v7

    .line 586
    invoke-direct {p0, v4}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->isThumbRequested()Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_7
    cmp-long v0, v7, v5

    if-eqz v0, :cond_8

    .line 587
    invoke-direct {p0, v4, v7, v8}, Lcom/arcsoft/camera/exif/ExifParser;->registerIfd(IJ)V

    .line 592
    :cond_8
    :goto_1
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    :goto_2
    if-eqz v0, :cond_10

    .line 594
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    check-cast v0, Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->pollFirstEntry()Ljava/util/Map$Entry;

    move-result-object v0

    .line 595
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 597
    :try_start_0
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 598
    invoke-direct {p0, v5}, Lcom/arcsoft/camera/exif/ExifParser;->skipTo(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 605
    instance-of v5, v2, Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;

    if-eqz v5, :cond_c

    .line 606
    check-cast v2, Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;

    iget v5, v2, Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;->mIfd:I

    iput v5, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdType:I

    .line 607
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdStartOffset:I

    .line 608
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mNumOfTagInIfd:I

    .line 610
    iget v5, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdStartOffset:I

    mul-int/lit8 v0, v0, 0xc

    add-int/2addr v5, v0

    add-int/2addr v5, v3

    iget v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mApp1End:I

    const/4 v6, 0x0

    if-le v5, v0, :cond_9

    move v0, v4

    goto :goto_3

    :cond_9
    move v0, v6

    :goto_3
    if-eqz v0, :cond_a

    .line 612
    sget-object v0, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "invalid size of IFD "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdType:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1

    .line 616
    :cond_a
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->needParseOffsetsInCurIfd()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mNeedToParseOffsetsInCurrentIfd:Z

    .line 617
    iget-boolean v0, v2, Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;->mRequested:Z

    if-nez v0, :cond_b

    .line 618
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->skipRemainTagsInCurIfd()V

    goto :goto_4

    :cond_b
    return v6

    .line 622
    :cond_c
    instance-of v0, v2, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;

    if-eqz v0, :cond_d

    .line 623
    check-cast v2, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;

    iput-object v2, p0, Lcom/arcsoft/camera/exif/ExifParser;->mImgEvent:Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;

    .line 624
    iget p0, v2, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;->mType:I

    return p0

    .line 626
    :cond_d
    check-cast v2, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;

    .line 627
    iget-object v0, v2, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;->mExifTag:Lcom/arcsoft/camera/exif/ExifTag;

    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mExifTag:Lcom/arcsoft/camera/exif/ExifTag;

    .line 628
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifTag;->getDataType()S

    move-result v0

    const/4 v5, 0x7

    if-eq v0, v5, :cond_e

    .line 630
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mExifTag:Lcom/arcsoft/camera/exif/ExifTag;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifParser;->readFullTagVal(Lcom/arcsoft/camera/exif/ExifTag;)V

    .line 631
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mExifTag:Lcom/arcsoft/camera/exif/ExifTag;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifParser;->checkImageOffSetOrTag(Lcom/arcsoft/camera/exif/ExifTag;)V

    .line 633
    :cond_e
    iget-boolean v0, v2, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;->mRequested:Z

    if-eqz v0, :cond_f

    return v3

    .line 637
    :cond_f
    :goto_4
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    goto/16 :goto_2

    :catch_0
    move-exception v5

    .line 600
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    .line 601
    sget-object v5, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failed to skip to data at: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " for "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", the file may be broken."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 602
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    goto/16 :goto_2

    :cond_10
    return v1
.end method

.method protected getByteOrder()Ljava/nio/ByteOrder;
    .locals 0

    .line 667
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object p0

    return-object p0
.end method

.method protected getCurIfdTagCount()I
    .locals 0

    .line 313
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mNumOfTagInIfd:I

    return p0
.end method

.method protected getCurrentIfd()I
    .locals 0

    .line 130
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdType:I

    return p0
.end method

.method protected getImageSizeCompressed()I
    .locals 2

    .line 184
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mJpegSizeTag:Lcom/arcsoft/camera/exif/ExifTag;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 185
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v0

    long-to-int v0, v0

    :cond_0
    return v0
.end method

.method protected getOffsetToExifEndFromSOF()I
    .locals 0

    .line 434
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mOffsetToApp1EndFromSOF:I

    return p0
.end method

.method protected getStripCount()I
    .locals 0

    .line 163
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mStripCount:I

    return p0
.end method

.method protected getStripIndex()I
    .locals 0

    .line 160
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mImgEvent:Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;

    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;->mStripIndex:I

    return p0
.end method

.method protected getStripSize()I
    .locals 2

    .line 302
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mStripSizeTag:Lcom/arcsoft/camera/exif/ExifTag;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 303
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v0

    long-to-int v0, v0

    :cond_0
    return v0
.end method

.method protected getTag()Lcom/arcsoft/camera/exif/ExifTag;
    .locals 0

    .line 309
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mExifTag:Lcom/arcsoft/camera/exif/ExifTag;

    return-object p0
.end method

.method protected getTiffStartPosition()I
    .locals 0

    .line 491
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStartPos:I

    return p0
.end method

.method protected read([B)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 346
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->read([B)I

    move-result p0

    return p0
.end method

.method protected read([BII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 487
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->read([BII)I

    move-result p0

    return p0
.end method

.method protected readFullTagVal(Lcom/arcsoft/camera/exif/ExifTag;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getDataType()S

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    .line 352
    :cond_0
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    .line 353
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 354
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->getReadByteCount()I

    move-result v1

    add-int/2addr v1, v0

    .line 355
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    check-cast v0, Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->firstEntry()Ljava/util/Map$Entry;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge v0, v1, :cond_4

    .line 356
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    check-cast v0, Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->firstEntry()Ljava/util/Map$Entry;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 357
    instance-of v1, v0, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;

    if-eqz v1, :cond_1

    .line 358
    sget-object v0, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Thumbnail overlaps value for mExifTag: \n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 359
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    check-cast v1, Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->pollFirstEntry()Ljava/util/Map$Entry;

    move-result-object v1

    .line 360
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid thumbnail offset: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 362
    :cond_1
    instance-of v1, v0, Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;

    const-string v2, " overlaps value for mExifTag: \n"

    if-eqz v1, :cond_2

    .line 363
    sget-object v1, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Ifd "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    check-cast v0, Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;

    iget v0, v0, Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;->mIfd:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 364
    :cond_2
    instance-of v1, v0, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;

    if-eqz v1, :cond_3

    .line 365
    sget-object v1, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Tag value for mExifTag: \n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    check-cast v0, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;

    iget-object v0, v0, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;->mExifTag:Lcom/arcsoft/camera/exif/ExifTag;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifTag;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 367
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    check-cast v0, Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->firstEntry()Ljava/util/Map$Entry;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->getReadByteCount()I

    move-result v1

    sub-int/2addr v0, v1

    .line 368
    sget-object v1, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid size of mExifTag: \n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " setting count to: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 369
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->forceSetComptCount(I)V

    .line 374
    :cond_4
    :goto_1
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getDataType()S

    move-result v0

    .line 375
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result v1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_7

    .line 420
    :pswitch_1
    new-array v0, v1, [Lcom/arcsoft/camera/exif/Rational;

    :goto_2
    if-ge v2, v1, :cond_5

    .line 422
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueRational()Lcom/arcsoft/camera/exif/Rational;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 424
    :cond_5
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([Lcom/arcsoft/camera/exif/Rational;)Z

    goto :goto_7

    .line 412
    :pswitch_2
    new-array v0, v1, [I

    :goto_3
    if-ge v2, v1, :cond_6

    .line 414
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueLong()I

    move-result v3

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 416
    :cond_6
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([I)Z

    goto :goto_7

    .line 396
    :pswitch_3
    new-array v0, v1, [Lcom/arcsoft/camera/exif/Rational;

    :goto_4
    if-ge v2, v1, :cond_7

    .line 398
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueUnsignedRational()Lcom/arcsoft/camera/exif/Rational;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 400
    :cond_7
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([Lcom/arcsoft/camera/exif/Rational;)Z

    goto :goto_7

    .line 388
    :pswitch_4
    new-array v0, v1, [J

    :goto_5
    if-ge v2, v1, :cond_8

    .line 390
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueUnsignedLong()J

    move-result-wide v3

    aput-wide v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 392
    :cond_8
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([J)Z

    goto :goto_7

    .line 404
    :pswitch_5
    new-array v0, v1, [I

    :goto_6
    if-ge v2, v1, :cond_9

    .line 406
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueUnsignedShort()I

    move-result v3

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 408
    :cond_9
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([I)Z

    goto :goto_7

    .line 385
    :pswitch_6
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifParser;->readValueString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(Ljava/lang/String;)Z

    goto :goto_7

    .line 379
    :pswitch_7
    new-array v0, v1, [B

    .line 380
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifParser;->read([B)I

    .line 381
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([B)Z

    .line 430
    :goto_7
    sget-object p0, Lcom/arcsoft/camera/exif/ExifParser;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_7
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method protected readString(ILjava/nio/charset/Charset;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-lez p1, :cond_0

    .line 481
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readString(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method protected readValueLong()I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 532
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readInt()I

    move-result p0

    return p0
.end method

.method protected readValueRational()Lcom/arcsoft/camera/exif/Rational;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 526
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueLong()I

    move-result v0

    .line 527
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueLong()I

    move-result p0

    .line 528
    new-instance v1, Lcom/arcsoft/camera/exif/Rational;

    int-to-long v2, v0

    int-to-long v4, p0

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    return-object v1
.end method

.method protected readValueString(I)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 475
    sget-object v0, Lcom/arcsoft/camera/exif/ExifParser;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifParser;->readString(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected readValueUnsignedLong()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 643
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueLong()I

    move-result p0

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method protected readValueUnsignedRational()Lcom/arcsoft/camera/exif/Rational;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 520
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueUnsignedLong()J

    move-result-wide v0

    .line 521
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueUnsignedLong()J

    move-result-wide v2

    .line 522
    new-instance p0, Lcom/arcsoft/camera/exif/Rational;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    return-object p0
.end method

.method protected readValueUnsignedShort()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 551
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->readShort()S

    move-result p0

    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method protected registerTagValue(Lcom/arcsoft/camera/exif/ExifTag;)V
    .locals 2

    .line 169
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->getReadByteCount()I

    move-result v0

    .line 170
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getOffset()I

    move-result v1

    if-lt v1, v0, :cond_0

    .line 171
    new-instance v0, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;-><init>(Lcom/arcsoft/camera/exif/ExifTag;Z)V

    .line 172
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mCorrespondingEvent:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getOffset()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method protected skipRemainTagsInCurIfd()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/arcsoft/camera/exif/ExifInvalidFormatException;
        }
    .end annotation

    .line 495
    iget v0, p0, Lcom/arcsoft/camera/exif/ExifParser;->mNumOfTagInIfd:I

    mul-int/lit8 v0, v0, 0xc

    .line 496
    iget v1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdStartOffset:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x2

    .line 497
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifParser;->mTiffStream:Lcom/arcsoft/camera/exif/CountedDataInputStream;

    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/CountedDataInputStream;->getReadByteCount()I

    move-result v1

    if-gt v1, v0, :cond_4

    .line 499
    iget-boolean v2, p0, Lcom/arcsoft/camera/exif/ExifParser;->mNeedToParseOffsetsInCurrentIfd:Z

    if-eqz v2, :cond_1

    :goto_0
    if-ge v1, v0, :cond_2

    .line 501
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readExifTag()Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v2

    iput-object v2, p0, Lcom/arcsoft/camera/exif/ExifParser;->mExifTag:Lcom/arcsoft/camera/exif/ExifTag;

    add-int/lit8 v1, v1, 0xc

    if-nez v2, :cond_0

    goto :goto_0

    .line 506
    :cond_0
    invoke-direct {p0, v2}, Lcom/arcsoft/camera/exif/ExifParser;->checkImageOffSetOrTag(Lcom/arcsoft/camera/exif/ExifTag;)V

    goto :goto_0

    .line 509
    :cond_1
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifParser;->skipTo(I)V

    .line 511
    :cond_2
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->readValueUnsignedLong()J

    move-result-wide v0

    .line 512
    iget v2, p0, Lcom/arcsoft/camera/exif/ExifParser;->mIfdType:I

    if-nez v2, :cond_4

    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/arcsoft/camera/exif/ExifParser;->isIfdRequested(I)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifParser;->isThumbRequested()Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_3
    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-lez v3, :cond_4

    .line 514
    invoke-direct {p0, v2, v0, v1}, Lcom/arcsoft/camera/exif/ExifParser;->registerIfd(IJ)V

    :cond_4
    return-void
.end method
