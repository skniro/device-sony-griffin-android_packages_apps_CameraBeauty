.class public Lcom/arcsoft/camera/engine/def/MAreaMatrix;
.super Ljava/lang/Object;
.source "MAreaMatrix.java"


# static fields
.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mChanged:Z

.field private mHeight:I

.field private mMatrix:Landroid/graphics/Matrix;

.field private mMirror:Z

.field private mOrientation:I

.field private mRevertMatrix:Landroid/graphics/Matrix;

.field private mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 14
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "MAreaMatrix"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMatrix:Landroid/graphics/Matrix;

    .line 19
    iput-object v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mRevertMatrix:Landroid/graphics/Matrix;

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mWidth:I

    .line 21
    iput v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mHeight:I

    .line 22
    iput v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mOrientation:I

    .line 23
    iput-boolean v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMirror:Z

    .line 24
    iput-boolean v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mChanged:Z

    .line 27
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMatrix:Landroid/graphics/Matrix;

    .line 28
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mRevertMatrix:Landroid/graphics/Matrix;

    return-void
.end method

.method public static changeRectFToRect(Landroid/graphics/RectF;Landroid/graphics/Rect;)V
    .locals 1

    .line 135
    iget v0, p0, Landroid/graphics/RectF;->left:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 136
    iget v0, p0, Landroid/graphics/RectF;->top:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->top:I

    .line 137
    iget v0, p0, Landroid/graphics/RectF;->right:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 138
    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    iput p0, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method public static compare(III)I
    .locals 0

    if-le p0, p2, :cond_0

    return p2

    :cond_0
    if-ge p0, p1, :cond_1

    return p1

    :cond_1
    return p0
.end method

.method public static printRect(Ljava/lang/String;Landroid/graphics/RectF;)V
    .locals 3

    .line 131
    sget-object v0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "=("

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, p1, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v2, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v2, p1, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method private update()Z
    .locals 7

    .line 106
    iget v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mWidth:I

    const/4 v1, 0x0

    if-lez v0, :cond_2

    iget v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mHeight:I

    if-gtz v0, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mChanged:Z

    const/4 v2, 0x1

    if-nez v0, :cond_1

    return v2

    .line 112
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 113
    iget-object v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mRevertMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 115
    iget-boolean v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMirror:Z

    iget v3, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mWidth:I

    iget v4, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mHeight:I

    iget v5, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mOrientation:I

    iget-object v6, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMatrix:Landroid/graphics/Matrix;

    invoke-static {v0, v3, v4, v5, v6}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->updateMatrix(ZIIILandroid/graphics/Matrix;)V

    .line 116
    iget-object v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMatrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mRevertMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v3}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    .line 117
    iput-boolean v1, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mChanged:Z

    return v2

    :cond_2
    :goto_0
    return v1
.end method

.method public static updateMatrix(ZIIILandroid/graphics/Matrix;)V
    .locals 1

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    int-to-float p0, p0

    int-to-float v0, v0

    .line 144
    invoke-virtual {p4, p0, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    int-to-float p0, p3

    .line 145
    invoke-virtual {p4, p0}, Landroid/graphics/Matrix;->postRotate(F)Z

    int-to-float p0, p1

    const/high16 p1, 0x44fa0000    # 2000.0f

    div-float p3, p0, p1

    int-to-float p2, p2

    div-float p1, p2, p1

    .line 146
    invoke-virtual {p4, p3, p1}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p0, p1

    div-float/2addr p2, p1

    .line 147
    invoke-virtual {p4, p0, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method


# virtual methods
.method public getMirror()Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMirror:Z

    return p0
.end method

.method public getOrientation()I
    .locals 0

    .line 55
    iget p0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mOrientation:I

    return p0
.end method

.method public map2DriverRect(Landroid/graphics/Rect;F)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 67
    invoke-direct {p0}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->update()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 70
    :cond_0
    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget v2, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    .line 71
    iget v2, p1, Landroid/graphics/Rect;->top:I

    iget v3, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    .line 72
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    float-to-int v3, v3

    .line 73
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, p2

    float-to-int p2, v4

    .line 74
    iget v4, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mWidth:I

    if-le v3, v4, :cond_1

    move v3, v4

    .line 75
    :cond_1
    iget v5, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mHeight:I

    if-le p2, v5, :cond_2

    move p2, v5

    .line 77
    :cond_2
    div-int/lit8 v5, v3, 0x2

    sub-int/2addr v1, v5

    sub-int/2addr v4, v3

    invoke-static {v1, v0, v4}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->compare(III)I

    move-result v1

    .line 78
    div-int/lit8 v4, p2, 0x2

    sub-int/2addr v2, v4

    iget v4, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mHeight:I

    sub-int/2addr v4, p2

    invoke-static {v2, v0, v4}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->compare(III)I

    move-result v0

    .line 79
    new-instance v2, Landroid/graphics/RectF;

    int-to-float v4, v1

    int-to-float v5, v0

    add-int/2addr v1, v3

    int-to-float v1, v1

    add-int/2addr v0, p2

    int-to-float p2, v0

    invoke-direct {v2, v4, v5, v1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 80
    iget-object p0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mRevertMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 81
    invoke-static {v2, p1}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->changeRectFToRect(Landroid/graphics/RectF;Landroid/graphics/Rect;)V

    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method public map2UIRect(Landroid/graphics/Rect;)Z
    .locals 7

    if-eqz p1, :cond_3

    .line 87
    invoke-direct {p0}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->update()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 90
    :cond_0
    iget v0, p1, Landroid/graphics/Rect;->left:I

    iget v1, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 91
    iget v1, p1, Landroid/graphics/Rect;->top:I

    iget v2, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    .line 92
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    .line 93
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    const/16 v4, 0x3e8

    if-le v2, v4, :cond_1

    move v2, v4

    :cond_1
    if-le v3, v4, :cond_2

    move v3, v4

    .line 97
    :cond_2
    div-int/lit8 v4, v2, 0x2

    sub-int/2addr v0, v4

    rsub-int v4, v2, 0x7d0

    const/16 v5, -0x3e8

    invoke-static {v0, v5, v4}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->compare(III)I

    move-result v0

    .line 98
    div-int/lit8 v4, v3, 0x2

    sub-int/2addr v1, v4

    rsub-int v4, v3, 0x7d0

    invoke-static {v1, v5, v4}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->compare(III)I

    move-result v1

    .line 99
    new-instance v4, Landroid/graphics/RectF;

    int-to-float v5, v0

    int-to-float v6, v1

    add-int/2addr v0, v2

    int-to-float v0, v0

    add-int/2addr v1, v3

    int-to-float v1, v1

    invoke-direct {v4, v5, v6, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 100
    iget-object p0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, v4}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 101
    invoke-static {v4, p1}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->changeRectFToRect(Landroid/graphics/RectF;Landroid/graphics/Rect;)V

    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public setMirror(Z)V
    .locals 1

    .line 37
    iget-boolean v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMirror:Z

    if-eq v0, p1, :cond_0

    .line 38
    iput-boolean p1, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMirror:Z

    const/4 p1, 0x1

    .line 39
    iput-boolean p1, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mChanged:Z

    :cond_0
    return-void
.end method

.method public setOrientation(I)V
    .locals 1

    .line 48
    iget v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mOrientation:I

    if-eq v0, p1, :cond_0

    .line 49
    iput p1, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mOrientation:I

    const/4 p1, 0x1

    .line 50
    iput-boolean p1, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mChanged:Z

    :cond_0
    return-void
.end method

.method public setSize(II)V
    .locals 1

    .line 59
    iget v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mWidth:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mHeight:I

    if-eq v0, p2, :cond_1

    .line 60
    :cond_0
    iput p1, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mWidth:I

    .line 61
    iput p2, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mHeight:I

    const/4 p1, 0x1

    .line 62
    iput-boolean p1, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mChanged:Z

    :cond_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 33
    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MAreaMatrix:  w= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " h= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ori= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mOrientation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mirror= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean p0, p0, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->mMirror:Z

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
