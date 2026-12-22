.class public Lcom/arcsoft/camera/utils/Size;
.super Ljava/lang/Object;
.source "Size.java"


# instance fields
.field private final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field public final height:I

.field public final width:I


# direct methods
.method public constructor <init>(II)V
    .locals 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Size"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/utils/Size;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 45
    iput p1, p0, Lcom/arcsoft/camera/utils/Size;->width:I

    .line 46
    iput p2, p0, Lcom/arcsoft/camera/utils/Size;->height:I

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Point;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Size"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/utils/Size;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 35
    iget v0, p1, Landroid/graphics/Point;->x:I

    iput v0, p0, Lcom/arcsoft/camera/utils/Size;->width:I

    .line 36
    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, p0, Lcom/arcsoft/camera/utils/Size;->height:I

    return-void
.end method

.method public constructor <init>(Landroid/util/Size;)V
    .locals 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Size"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/utils/Size;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 40
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/utils/Size;->width:I

    .line 41
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/utils/Size;->height:I

    return-void
.end method

.method public static convert(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/utils/Size;",
            ">;"
        }
    .end annotation

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 59
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera2/portability/Size;

    .line 60
    new-instance v2, Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v3

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    invoke-direct {v2, v3, v1}, Lcom/arcsoft/camera/utils/Size;-><init>(II)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static convert([Landroid/util/Size;)[Lcom/arcsoft/camera/utils/Size;
    .locals 5

    .line 50
    array-length v0, p0

    new-array v0, v0, [Lcom/arcsoft/camera/utils/Size;

    const/4 v1, 0x0

    .line 51
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 52
    new-instance v2, Lcom/arcsoft/camera/utils/Size;

    aget-object v3, p0, v1

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v3

    aget-object v4, p0, v1

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v4

    invoke-direct {v2, v3, v4}, Lcom/arcsoft/camera/utils/Size;-><init>(II)V

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 80
    instance-of v0, p1, Lcom/arcsoft/camera/utils/Size;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 84
    :cond_0
    check-cast p1, Lcom/arcsoft/camera/utils/Size;

    .line 85
    iget v0, p1, Lcom/arcsoft/camera/utils/Size;->width:I

    iget v2, p0, Lcom/arcsoft/camera/utils/Size;->width:I

    if-ne v0, v2, :cond_1

    iget p1, p1, Lcom/arcsoft/camera/utils/Size;->height:I

    iget p0, p0, Lcom/arcsoft/camera/utils/Size;->height:I

    if-ne p1, p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public getHeight()I
    .locals 0

    .line 70
    iget p0, p0, Lcom/arcsoft/camera/utils/Size;->height:I

    return p0
.end method

.method public getWidth()I
    .locals 0

    .line 66
    iget p0, p0, Lcom/arcsoft/camera/utils/Size;->width:I

    return p0
.end method

.method public hashCode()I
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/arcsoft/camera/utils/Size;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "hashCode"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 91
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/arcsoft/camera/utils/Size;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lcom/arcsoft/camera/utils/Size;->height:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
