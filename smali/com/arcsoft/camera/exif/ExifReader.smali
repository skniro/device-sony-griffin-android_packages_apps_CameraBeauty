.class Lcom/arcsoft/camera/exif/ExifReader;
.super Ljava/lang/Object;
.source "ExifReader.java"


# static fields
.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private final mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 9
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "ExifReader"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/exif/ExifReader;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method constructor <init>(Lcom/arcsoft/camera/exif/ExifInterface;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifReader;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    return-void
.end method


# virtual methods
.method protected read(Ljava/io/InputStream;)Lcom/arcsoft/camera/exif/ExifData;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcsoft/camera/exif/ExifInvalidFormatException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifReader;->mExifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    invoke-static {p1, p0}, Lcom/arcsoft/camera/exif/ExifParser;->parse(Ljava/io/InputStream;Lcom/arcsoft/camera/exif/ExifInterface;)Lcom/arcsoft/camera/exif/ExifParser;

    move-result-object p0

    .line 15
    new-instance p1, Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/arcsoft/camera/exif/ExifData;-><init>(Ljava/nio/ByteOrder;)V

    .line 18
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->doNext()I

    move-result v0

    :goto_0
    const/4 v1, 0x5

    if-eq v0, v1, :cond_9

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 21
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->getTag()Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 22
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifTag;->hasValue()Z

    move-result v1

    if-nez v1, :cond_0

    .line 23
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifParser;->registerTagValue(Lcom/arcsoft/camera/exif/ExifTag;)V

    goto/16 :goto_1

    .line 25
    :cond_0
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifTag;->getIfd()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/exif/IfdData;->setExifTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    goto :goto_1

    :cond_1
    if-nez v0, :cond_2

    .line 28
    new-instance v0, Lcom/arcsoft/camera/exif/IfdData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->getCurrentIfd()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/exif/IfdData;-><init>(I)V

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifData;->addIfdData(Lcom/arcsoft/camera/exif/IfdData;)V

    goto :goto_1

    :cond_2
    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    .line 30
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->getImageSizeCompressed()I

    move-result v0

    .line 31
    new-array v1, v0, [B

    .line 32
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifParser;->read([B)I

    move-result v2

    if-ne v0, v2, :cond_3

    .line 33
    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/exif/ExifData;->setCompressedThumbnail([B)V

    goto :goto_1

    .line 35
    :cond_3
    sget-object v0, Lcom/arcsoft/camera/exif/ExifReader;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Failed to read the compressed thumbnail"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    const/4 v1, 0x2

    if-ne v0, v1, :cond_6

    .line 38
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->getTag()Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 39
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifTag;->getDataType()S

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_5

    .line 40
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifParser;->readFullTagVal(Lcom/arcsoft/camera/exif/ExifTag;)V

    .line 42
    :cond_5
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifTag;->getIfd()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/exif/IfdData;->setExifTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    goto :goto_1

    :cond_6
    const/4 v1, 0x4

    if-ne v0, v1, :cond_8

    .line 44
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->getStripSize()I

    move-result v0

    .line 45
    new-array v1, v0, [B

    .line 46
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifParser;->read([B)I

    move-result v2

    if-ne v0, v2, :cond_7

    .line 47
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->getStripIndex()I

    move-result v0

    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/exif/ExifData;->setStripBytes(I[B)V

    goto :goto_1

    .line 49
    :cond_7
    sget-object v0, Lcom/arcsoft/camera/exif/ExifReader;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Failed to read the strip bytes"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 52
    :cond_8
    :goto_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifParser;->doNext()I

    move-result v0

    goto/16 :goto_0

    :cond_9
    return-object p1
.end method
