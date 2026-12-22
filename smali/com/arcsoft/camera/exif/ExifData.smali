.class Lcom/arcsoft/camera/exif/ExifData;
.super Ljava/lang/Object;
.source "ExifData.java"


# static fields
.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final USER_COMMENT_ASCII:[B

.field private static final USER_COMMENT_JIS:[B

.field private static final USER_COMMENT_UNICODE:[B


# instance fields
.field private final mByteOrder:Ljava/nio/ByteOrder;

.field private final mDatas:[Lcom/arcsoft/camera/exif/IfdData;

.field private final mStripBytes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field private mThumb:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 12
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "ExifData"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/exif/ExifData;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/16 v0, 0x8

    new-array v1, v0, [B

    .line 13
    fill-array-data v1, :array_0

    sput-object v1, Lcom/arcsoft/camera/exif/ExifData;->USER_COMMENT_UNICODE:[B

    new-array v1, v0, [B

    .line 14
    fill-array-data v1, :array_1

    sput-object v1, Lcom/arcsoft/camera/exif/ExifData;->USER_COMMENT_JIS:[B

    new-array v0, v0, [B

    .line 15
    fill-array-data v0, :array_2

    sput-object v0, Lcom/arcsoft/camera/exif/ExifData;->USER_COMMENT_ASCII:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x55t
        0x4et
        0x49t
        0x43t
        0x4ft
        0x44t
        0x45t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x4at
        0x49t
        0x53t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_2
    .array-data 1
        0x41t
        0x53t
        0x43t
        0x49t
        0x49t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method constructor <init>(Ljava/nio/ByteOrder;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/arcsoft/camera/exif/IfdData;

    .line 19
    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    .line 23
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifData;->mByteOrder:Ljava/nio/ByteOrder;

    return-void
.end method

.method private checkEqual(Lcom/arcsoft/camera/exif/ExifData;)Z
    .locals 4

    .line 210
    iget-object v0, p1, Lcom/arcsoft/camera/exif/ExifData;->mByteOrder:Ljava/nio/ByteOrder;

    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifData;->mByteOrder:Ljava/nio/ByteOrder;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3

    iget-object v0, p1, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_3

    iget-object v0, p1, Lcom/arcsoft/camera/exif/ExifData;->mThumb:[B

    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifData;->mThumb:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    move v0, v2

    .line 213
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 214
    iget-object v1, p1, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iget-object v3, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_1
    return v2
.end method

.method private checkIFD12(Lcom/arcsoft/camera/exif/IfdData;Lcom/arcsoft/camera/exif/IfdData;)Z
    .locals 0

    if-eq p1, p2, :cond_0

    if-eqz p1, :cond_0

    .line 245
    invoke-virtual {p1, p2}, Lcom/arcsoft/camera/exif/IfdData;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private getUserCommentResult([B[B)Ljava/lang/String;
    .locals 2

    .line 143
    :try_start_0
    sget-object p0, Lcom/arcsoft/camera/exif/ExifData;->USER_COMMENT_JIS:[B

    invoke-static {p1, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    const/16 v0, 0x8

    if-eqz p0, :cond_0

    .line 144
    new-instance p0, Ljava/lang/String;

    array-length p1, p2

    sub-int/2addr p1, v0

    const-string v1, "EUC-JP"

    invoke-direct {p0, p2, v0, p1, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object p0

    .line 145
    :cond_0
    sget-object p0, Lcom/arcsoft/camera/exif/ExifData;->USER_COMMENT_ASCII:[B

    invoke-static {p1, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 146
    new-instance p0, Ljava/lang/String;

    array-length p1, p2

    sub-int/2addr p1, v0

    const-string v1, "US-ASCII"

    invoke-direct {p0, p2, v0, p1, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object p0

    .line 147
    :cond_1
    sget-object p0, Lcom/arcsoft/camera/exif/ExifData;->USER_COMMENT_UNICODE:[B

    invoke-static {p1, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 148
    new-instance p0, Ljava/lang/String;

    array-length p1, p2

    sub-int/2addr p1, v0

    const-string v1, "UTF-16"

    invoke-direct {p0, p2, v0, p1, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 151
    invoke-virtual {p0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method protected addIfdData(Lcom/arcsoft/camera/exif/IfdData;)V
    .locals 1

    .line 73
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/IfdData;->getId()I

    move-result v0

    aput-object p1, p0, v0

    return-void
.end method

.method protected addTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;
    .locals 1

    if-eqz p1, :cond_0

    .line 92
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getIfd()I

    move-result v0

    .line 93
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifData;->addTag(Lcom/arcsoft/camera/exif/ExifTag;I)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected addTag(Lcom/arcsoft/camera/exif/ExifTag;I)Lcom/arcsoft/camera/exif/ExifTag;
    .locals 1

    if-eqz p1, :cond_0

    .line 99
    invoke-static {p2}, Lcom/arcsoft/camera/exif/ExifTag;->isValidIfd(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/exif/ExifData;->getOrCreateIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object p0

    .line 101
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/IfdData;->setExifTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected clearThumbAndStrips()V
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 108
    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifData;->mThumb:[B

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p0, p1, :cond_1

    return v1

    .line 228
    :cond_1
    instance-of v2, p1, Lcom/arcsoft/camera/exif/ExifData;

    if-eqz v2, :cond_5

    .line 229
    check-cast p1, Lcom/arcsoft/camera/exif/ExifData;

    .line 230
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifData;->checkEqual(Lcom/arcsoft/camera/exif/ExifData;)Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    :cond_2
    move v2, v0

    :goto_0
    const/4 v3, 0x5

    if-ge v2, v3, :cond_4

    .line 234
    invoke-virtual {p1, v2}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v3

    .line 235
    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/exif/ExifData;->getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;

    move-result-object v4

    .line 236
    invoke-direct {p0, v3, v4}, Lcom/arcsoft/camera/exif/ExifData;->checkIFD12(Lcom/arcsoft/camera/exif/IfdData;Lcom/arcsoft/camera/exif/IfdData;)Z

    move-result v3

    if-eqz v3, :cond_3

    return v0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return v1

    :cond_5
    return v0
.end method

.method protected getAllTags()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;"
        }
    .end annotation

    .line 161
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 162
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, p0, v3

    if-nez v4, :cond_0

    goto :goto_2

    .line 165
    :cond_0
    invoke-virtual {v4}, Lcom/arcsoft/camera/exif/IfdData;->getAllTags()[Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_2

    .line 168
    :cond_1
    array-length v5, v4

    move v6, v2

    :goto_1
    if-ge v6, v5, :cond_2

    aget-object v7, v4, v6

    .line 169
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method protected getAllTagsForIfd(I)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;"
        }
    .end annotation

    .line 176
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    aget-object p0, p0, p1

    const/4 p1, 0x0

    if-nez p0, :cond_0

    .line 178
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    return-object p0

    .line 180
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/IfdData;->getAllTags()[Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    if-nez p0, :cond_1

    .line 182
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    return-object p0

    .line 184
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 185
    array-length v1, p0

    move v2, p1

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 186
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 188
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 189
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    return-object p0

    :cond_3
    return-object v0
.end method

.method protected getAllTagsForTagId(S)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(S)",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;"
        }
    .end annotation

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 196
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    if-eqz v4, :cond_0

    .line 198
    invoke-virtual {v4, p1}, Lcom/arcsoft/camera/exif/IfdData;->getExifTag(S)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 200
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 204
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 205
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v2}, Ljava/util/ArrayList;-><init>(I)V

    return-object p0

    :cond_2
    return-object v0
.end method

.method protected getByteOrder()Ljava/nio/ByteOrder;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mByteOrder:Ljava/nio/ByteOrder;

    return-object p0
.end method

.method protected getCompressedThumbnail()[B
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mThumb:[B

    return-object p0
.end method

.method protected getIfdData(I)Lcom/arcsoft/camera/exif/IfdData;
    .locals 1

    .line 66
    invoke-static {p1}, Lcom/arcsoft/camera/exif/ExifTag;->isValidIfd(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 67
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    aget-object p0, p0, p1

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected getOrCreateIfdData(I)Lcom/arcsoft/camera/exif/IfdData;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Lcom/arcsoft/camera/exif/IfdData;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera/exif/IfdData;-><init>(I)V

    .line 85
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    aput-object v0, p0, p1

    :cond_0
    return-object v0
.end method

.method protected getStrip(I)[B
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method protected getStripCount()I
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method protected getTag(SI)Lcom/arcsoft/camera/exif/ExifTag;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    aget-object p0, p0, p2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/IfdData;->getExifTag(S)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method protected getUserComment()Ljava/lang/String;
    .locals 5

    .line 120
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return-object v2

    .line 123
    :cond_0
    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_USER_COMMENT:I

    invoke-static {v3}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v3

    .line 124
    invoke-virtual {v0, v3}, Lcom/arcsoft/camera/exif/IfdData;->getExifTag(S)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v2

    .line 127
    :cond_1
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result v3

    const/16 v4, 0x8

    if-ge v3, v4, :cond_2

    return-object v2

    .line 131
    :cond_2
    new-array v2, v3, [B

    .line 132
    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/exif/ExifTag;->getBytes([B)V

    new-array v0, v4, [B

    .line 135
    invoke-static {v2, v1, v0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 137
    invoke-direct {p0, v0, v2}, Lcom/arcsoft/camera/exif/ExifData;->getUserCommentResult([B[B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected hasCompressedThumbnail()Z
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mThumb:[B

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method protected hasUncompressedStrip()Z
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public hashCode()I
    .locals 2

    .line 250
    sget-object v0, Lcom/arcsoft/camera/exif/ExifData;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "hashCode"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 251
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method protected removeTag(SI)V
    .locals 0

    .line 112
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    aget-object p0, p0, p2

    if-nez p0, :cond_0

    return-void

    .line 116
    :cond_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/IfdData;->removeExifTag(S)V

    return-void
.end method

.method protected removeThumbnailData()V
    .locals 3

    .line 156
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifData;->mDatas:[Lcom/arcsoft/camera/exif/IfdData;

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput-object v2, v0, v1

    .line 157
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->clearThumbAndStrips()V

    return-void
.end method

.method protected setCompressedThumbnail([B)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifData;->mThumb:[B

    return-void
.end method

.method protected setStripBytes(I[B)V
    .locals 3

    .line 35
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 36
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {p0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 38
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    if-ge v0, p1, :cond_1

    .line 39
    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 41
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifData;->mStripBytes:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    return-void
.end method
