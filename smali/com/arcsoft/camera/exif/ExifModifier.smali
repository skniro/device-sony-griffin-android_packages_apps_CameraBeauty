.class Lcom/arcsoft/camera/exif/ExifModifier;
.super Ljava/lang/Object;
.source "ExifModifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/exif/ExifModifier$ExifTagOffSet;
    }
.end annotation


# static fields
.field public static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private final mBuffer:Ljava/nio/ByteBuffer;

.field private final mExif:Lcom/arcsoft/camera/exif/ExifInterface;

.field private final mExifTagOffSets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/exif/ExifModifier$ExifTagOffSet;",
            ">;"
        }
    .end annotation
.end field

.field private mOffSet:I

.field private final mTagToChanged:Lcom/arcsoft/camera/exif/ExifData;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 13
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "ExifModifier"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/exif/ExifModifier;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method protected constructor <init>(Ljava/nio/ByteBuffer;Lcom/arcsoft/camera/exif/ExifInterface;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/arcsoft/camera/exif/ExifInvalidFormatException;
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mExifTagOffSets:Ljava/util/List;

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mOffSet:I

    .line 22
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mOffSet:I

    .line 23
    iput-object p2, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mExif:Lcom/arcsoft/camera/exif/ExifInterface;

    .line 24
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    .line 28
    :try_start_0
    new-instance v2, Lcom/arcsoft/camera/exif/ByteBufferInputStream;

    invoke-direct {v2, p1}, Lcom/arcsoft/camera/exif/ByteBufferInputStream;-><init>(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 30
    :try_start_1
    invoke-static {v2, p2}, Lcom/arcsoft/camera/exif/ExifParser;->parse(Ljava/io/InputStream;Lcom/arcsoft/camera/exif/ExifInterface;)Lcom/arcsoft/camera/exif/ExifParser;

    move-result-object p2

    .line 31
    new-instance v1, Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p2}, Lcom/arcsoft/camera/exif/ExifParser;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/arcsoft/camera/exif/ExifData;-><init>(Ljava/nio/ByteOrder;)V

    iput-object v1, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mTagToChanged:Lcom/arcsoft/camera/exif/ExifData;

    .line 32
    invoke-virtual {p2}, Lcom/arcsoft/camera/exif/ExifParser;->getTiffStartPosition()I

    move-result p2

    .line 33
    iget v1, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mOffSet:I

    add-int/2addr v1, p2

    iput v1, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mOffSet:I

    .line 34
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    invoke-static {v2}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception p0

    move-object v1, v2

    goto :goto_0

    :catchall_1
    move-exception p0

    :goto_0
    invoke-static {v1}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 37
    throw p0
.end method

.method private modify()V
    .locals 3

    .line 45
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifModifier;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 46
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mExifTagOffSets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/exif/ExifModifier$ExifTagOffSet;

    .line 47
    iget-object v2, v1, Lcom/arcsoft/camera/exif/ExifModifier$ExifTagOffSet;->mTag:Lcom/arcsoft/camera/exif/ExifTag;

    iget v1, v1, Lcom/arcsoft/camera/exif/ExifModifier$ExifTagOffSet;->mOffset:I

    invoke-direct {p0, v2, v1}, Lcom/arcsoft/camera/exif/ExifModifier;->writeExifTagVal(Lcom/arcsoft/camera/exif/ExifTag;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private putAscii(Lcom/arcsoft/camera/exif/ExifTag;I)V
    .locals 2

    .line 188
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getStringByte()[B

    move-result-object p1

    .line 189
    array-length v0, p1

    const/4 v1, 0x0

    if-ne v0, p2, :cond_0

    .line 190
    array-length p2, p1

    add-int/lit8 p2, p2, -0x1

    aput-byte v1, p1, p2

    .line 191
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    goto :goto_0

    .line 193
    :cond_0
    iget-object p2, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 194
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    :goto_0
    return-void
.end method

.method private putByte(Lcom/arcsoft/camera/exif/ExifTag;I)V
    .locals 0

    if-lez p2, :cond_0

    .line 199
    new-array p2, p2, [B

    .line 200
    invoke-virtual {p1, p2}, Lcom/arcsoft/camera/exif/ExifTag;->getBytes([B)V

    .line 201
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    :cond_0
    return-void
.end method

.method private putLong(Lcom/arcsoft/camera/exif/ExifTag;I)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 179
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private putRational(Lcom/arcsoft/camera/exif/ExifTag;I)V
    .locals 5

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_1

    .line 170
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->getRational(I)Lcom/arcsoft/camera/exif/Rational;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 172
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/Rational;->getNumerator()J

    move-result-wide v3

    long-to-int v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 173
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Lcom/arcsoft/camera/exif/Rational;->getDenominator()J

    move-result-wide v3

    long-to-int v1, v3

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private putShort(Lcom/arcsoft/camera/exif/ExifTag;I)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 184
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueAt(I)J

    move-result-wide v2

    long-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeExifTagVal(Lcom/arcsoft/camera/exif/ExifTag;I)V
    .locals 1

    .line 140
    iget v0, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mOffSet:I

    add-int/2addr p2, v0

    .line 141
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 142
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getDataType()S

    move-result p2

    .line 143
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result v0

    packed-switch p2, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 148
    :pswitch_1
    invoke-direct {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifModifier;->putRational(Lcom/arcsoft/camera/exif/ExifTag;I)V

    goto :goto_0

    .line 152
    :pswitch_2
    invoke-direct {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifModifier;->putLong(Lcom/arcsoft/camera/exif/ExifTag;I)V

    goto :goto_0

    .line 155
    :pswitch_3
    invoke-direct {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifModifier;->putShort(Lcom/arcsoft/camera/exif/ExifTag;I)V

    goto :goto_0

    .line 158
    :pswitch_4
    invoke-direct {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifModifier;->putAscii(Lcom/arcsoft/camera/exif/ExifTag;I)V

    goto :goto_0

    .line 162
    :pswitch_5
    invoke-direct {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifModifier;->putByte(Lcom/arcsoft/camera/exif/ExifTag;I)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_5
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method protected commit()Z
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/arcsoft/camera/exif/ExifInvalidFormatException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 64
    :try_start_0
    new-instance v1, Lcom/arcsoft/camera/exif/ByteBufferInputStream;

    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/exif/ByteBufferInputStream;-><init>(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 66
    :try_start_1
    iget-object v2, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mTagToChanged:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v2

    .line 67
    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mTagToChanged:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v4

    .line 68
    iget-object v6, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mTagToChanged:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v7, 0x2

    invoke-virtual {v6, v7}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v6

    .line 69
    iget-object v8, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mTagToChanged:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v9, 0x3

    invoke-virtual {v8, v9}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v8

    .line 70
    iget-object v10, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mTagToChanged:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v11, 0x4

    invoke-virtual {v10, v11}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v10

    const/4 v12, 0x5

    new-array v13, v12, [Lcom/arcsoft/camera/exif/IfdData;

    aput-object v2, v13, v3

    aput-object v4, v13, v5

    aput-object v6, v13, v7

    aput-object v8, v13, v9

    aput-object v10, v13, v11

    if-eqz v2, :cond_0

    move v2, v5

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    if-eqz v10, :cond_1

    or-int/lit8 v2, v2, 0x8

    :cond_1
    if-eqz v8, :cond_2

    or-int/lit8 v2, v2, 0x10

    :cond_2
    if-eqz v6, :cond_3

    or-int/lit8 v2, v2, 0x4

    :cond_3
    if-eqz v4, :cond_4

    or-int/lit8 v2, v2, 0x2

    .line 90
    :cond_4
    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mExif:Lcom/arcsoft/camera/exif/ExifInterface;

    invoke-static {v1, v2, v4}, Lcom/arcsoft/camera/exif/ExifParser;->parse(Ljava/io/InputStream;ILcom/arcsoft/camera/exif/ExifInterface;)Lcom/arcsoft/camera/exif/ExifParser;

    move-result-object v2

    .line 91
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifParser;->doNext()I

    move-result v4

    :goto_1
    if-eq v4, v12, :cond_a

    if-eq v4, v5, :cond_5

    if-eqz v4, :cond_5

    goto :goto_3

    :cond_5
    if-ne v4, v5, :cond_8

    .line 97
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifParser;->getTag()Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v4

    .line 98
    invoke-virtual {v4}, Lcom/arcsoft/camera/exif/ExifTag;->getTagId()S

    move-result v6

    .line 99
    invoke-virtual {v0, v6}, Lcom/arcsoft/camera/exif/IfdData;->getExifTag(S)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v7

    if-eqz v7, :cond_9

    .line 101
    invoke-virtual {v7}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result v8

    .line 102
    invoke-virtual {v4}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result v9

    .line 103
    invoke-virtual {v7}, Lcom/arcsoft/camera/exif/ExifTag;->getDataType()S

    move-result v10

    .line 104
    invoke-virtual {v4}, Lcom/arcsoft/camera/exif/ExifTag;->getDataType()S

    move-result v11

    if-ne v8, v9, :cond_7

    if-eq v10, v11, :cond_6

    goto :goto_2

    .line 108
    :cond_6
    invoke-virtual {v4}, Lcom/arcsoft/camera/exif/ExifTag;->getOffset()I

    move-result v4

    .line 109
    iget-object v8, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mExifTagOffSets:Ljava/util/List;

    new-instance v9, Lcom/arcsoft/camera/exif/ExifModifier$ExifTagOffSet;

    invoke-direct {v9, v7, v4}, Lcom/arcsoft/camera/exif/ExifModifier$ExifTagOffSet;-><init>(Lcom/arcsoft/camera/exif/ExifTag;I)V

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    invoke-virtual {v0, v6}, Lcom/arcsoft/camera/exif/IfdData;->removeExifTag(S)V

    .line 111
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/IfdData;->getTagCount()I

    move-result v4

    if-nez v4, :cond_9

    .line 113
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifParser;->skipRemainTagsInCurIfd()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 134
    :cond_7
    :goto_2
    invoke-static {v1}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    return v3

    .line 118
    :cond_8
    :try_start_2
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifParser;->getCurrentIfd()I

    move-result v0

    aget-object v0, v13, v0

    if-nez v0, :cond_9

    .line 120
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifParser;->skipRemainTagsInCurIfd()V

    .line 93
    :cond_9
    :goto_3
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/ExifParser;->doNext()I

    move-result v4

    goto :goto_1

    :cond_a
    move v0, v3

    :goto_4
    if-ge v0, v12, :cond_c

    .line 127
    aget-object v2, v13, v0

    if-eqz v2, :cond_b

    .line 128
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/IfdData;->getTagCount()I

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-lez v2, :cond_b

    .line 134
    invoke-static {v1}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    return v3

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 132
    :cond_c
    :try_start_3
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifModifier;->modify()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 134
    invoke-static {v1}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    return v5

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_5

    :catchall_1
    move-exception p0

    :goto_5
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 135
    throw p0
.end method

.method protected getByteOrder()Ljava/nio/ByteOrder;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mTagToChanged:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->getByteOrder()Ljava/nio/ByteOrder;

    move-result-object p0

    return-object p0
.end method

.method public modifyTag(Lcom/arcsoft/camera/exif/ExifTag;)V
    .locals 0

    .line 205
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifModifier;->mTagToChanged:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifData;->addTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    return-void
.end method
