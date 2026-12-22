.class public Lcom/arcsoft/camera/engine/def/MSize;
.super Ljava/lang/Object;
.source "MSize.java"


# instance fields
.field public height:I

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput p1, p0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    .line 46
    iput p2, p0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    return-void
.end method


# virtual methods
.method public copy(Lcom/arcsoft/camera/engine/def/MSize;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 59
    iget v0, p1, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    iput v0, p0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    .line 60
    iget p1, p1, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    iput p1, p0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    :cond_0
    return-void
.end method

.method public isEquals(II)Z
    .locals 1

    .line 50
    iget v0, p0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    if-ne v0, p1, :cond_0

    iget p0, p0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    if-ne p0, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isEquals(Lcom/arcsoft/camera/engine/def/MSize;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 54
    iget v0, p1, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    iget p1, p1, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    invoke-virtual {p0, v0, p1}, Lcom/arcsoft/camera/engine/def/MSize;->isEquals(II)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 65
    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MSize: width = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " height= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget p0, p0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
