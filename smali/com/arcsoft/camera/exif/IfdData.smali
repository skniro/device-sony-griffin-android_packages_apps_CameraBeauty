.class Lcom/arcsoft/camera/exif/IfdData;
.super Ljava/lang/Object;
.source "IfdData.java"


# static fields
.field private static final sIfds:[I


# instance fields
.field private final mId:I

.field private mOffsetToNext:I

.field private final mTagsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Short;",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 11
    fill-array-data v0, :array_0

    sput-object v0, Lcom/arcsoft/camera/exif/IfdData;->sIfds:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
    .end array-data
.end method

.method constructor <init>(I)V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/exif/IfdData;->mTagsMap:Ljava/util/Map;

    const/4 v0, 0x0

    .line 10
    iput v0, p0, Lcom/arcsoft/camera/exif/IfdData;->mOffsetToNext:I

    .line 14
    iput p1, p0, Lcom/arcsoft/camera/exif/IfdData;->mId:I

    return-void
.end method

.method private equalIfdData(Lcom/arcsoft/camera/exif/IfdData;)Z
    .locals 6

    .line 74
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/IfdData;->getId()I

    move-result v0

    iget v1, p0, Lcom/arcsoft/camera/exif/IfdData;->mId:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3

    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/IfdData;->getTagCount()I

    move-result v0

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/IfdData;->getTagCount()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 75
    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/IfdData;->getAllTags()[Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p1

    .line 76
    array-length v0, p1

    move v1, v2

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v3, p1, v1

    .line 77
    invoke-virtual {v3}, Lcom/arcsoft/camera/exif/ExifTag;->getTagId()S

    move-result v4

    invoke-static {v4}, Lcom/arcsoft/camera/exif/ExifInterface;->isOffsetTag(S)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 80
    :cond_0
    iget-object v4, p0, Lcom/arcsoft/camera/exif/IfdData;->mTagsMap:Ljava/util/Map;

    invoke-virtual {v3}, Lcom/arcsoft/camera/exif/ExifTag;->getTagId()S

    move-result v5

    invoke-static {v5}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/arcsoft/camera/exif/ExifTag;

    .line 81
    invoke-virtual {v3, v4}, Lcom/arcsoft/camera/exif/ExifTag;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    return v2

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    return v2
.end method

.method protected static getIfds()[I
    .locals 1

    .line 22
    sget-object v0, Lcom/arcsoft/camera/exif/IfdData;->sIfds:[I

    return-object v0
.end method


# virtual methods
.method protected checkCollision(S)Z
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/arcsoft/camera/exif/IfdData;->mTagsMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    .line 66
    :cond_1
    instance-of v1, p1, Lcom/arcsoft/camera/exif/IfdData;

    if-eqz v1, :cond_2

    .line 67
    check-cast p1, Lcom/arcsoft/camera/exif/IfdData;

    .line 68
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/IfdData;->equalIfdData(Lcom/arcsoft/camera/exif/IfdData;)Z

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method protected getAllTags()[Lcom/arcsoft/camera/exif/ExifTag;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/arcsoft/camera/exif/IfdData;->mTagsMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera/exif/IfdData;->mTagsMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    new-array p0, p0, [Lcom/arcsoft/camera/exif/ExifTag;

    invoke-interface {v0, p0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/arcsoft/camera/exif/ExifTag;

    return-object p0
.end method

.method protected getExifTag(S)Lcom/arcsoft/camera/exif/ExifTag;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/arcsoft/camera/exif/IfdData;->mTagsMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera/exif/ExifTag;

    return-object p0
.end method

.method protected getId()I
    .locals 0

    .line 26
    iget p0, p0, Lcom/arcsoft/camera/exif/IfdData;->mId:I

    return p0
.end method

.method protected getOffsetToNextIfd()I
    .locals 0

    .line 51
    iget p0, p0, Lcom/arcsoft/camera/exif/IfdData;->mOffsetToNext:I

    return p0
.end method

.method protected getTagCount()I
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/arcsoft/camera/exif/IfdData;->mTagsMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 92
    iget p0, p0, Lcom/arcsoft/camera/exif/IfdData;->mId:I

    return p0
.end method

.method protected removeExifTag(S)V
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera/exif/IfdData;->mTagsMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected setExifTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;
    .locals 1

    .line 30
    iget v0, p0, Lcom/arcsoft/camera/exif/IfdData;->mId:I

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setIfd(I)V

    .line 31
    iget-object p0, p0, Lcom/arcsoft/camera/exif/IfdData;->mTagsMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/arcsoft/camera/exif/ExifTag;->getTagId()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera/exif/ExifTag;

    return-object p0
.end method

.method protected setOffsetToNextIfd(I)V
    .locals 0

    .line 55
    iput p1, p0, Lcom/arcsoft/camera/exif/IfdData;->mOffsetToNext:I

    return-void
.end method
