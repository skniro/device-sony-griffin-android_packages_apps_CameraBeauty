.class public Lcom/arcsoft/camera/utils/MathUtils;
.super Ljava/lang/Object;
.source "MathUtils.java"


# static fields
.field public static final PRIORITY_BY_BOTH:I = 0x3

.field public static final PRIORITY_BY_RATIO:I = 0x1

.field public static final PRIORITY_BY_SIZE:I = 0x2


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static IntArrayToMSizeArray([I)[Lcom/arcsoft/camera/engine/def/MSize;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    new-array p0, v0, [Lcom/arcsoft/camera/engine/def/MSize;

    return-object p0

    .line 94
    :cond_0
    array-length v1, p0

    new-array v2, v1, [Lcom/arcsoft/camera/engine/def/MSize;

    :goto_0
    if-ge v0, v1, :cond_1

    .line 96
    aget v3, p0, v0

    invoke-static {v3}, Lcom/arcsoft/camera/utils/MathUtils;->IntToMSize(I)Lcom/arcsoft/camera/engine/def/MSize;

    move-result-object v3

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method public static IntToMSize(I)Lcom/arcsoft/camera/engine/def/MSize;
    .locals 2

    .line 109
    new-instance v0, Lcom/arcsoft/camera/engine/def/MSize;

    invoke-direct {v0}, Lcom/arcsoft/camera/engine/def/MSize;-><init>()V

    shr-int/lit8 v1, p0, 0x10

    .line 110
    iput v1, v0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    const v1, 0xffff

    and-int/2addr p0, v1

    .line 111
    iput p0, v0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    return-object v0
.end method

.method public static MSizeArrayToIntArray([Lcom/arcsoft/camera/engine/def/MSize;)[I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    new-array p0, v0, [I

    return-object p0

    .line 83
    :cond_0
    array-length v1, p0

    new-array v1, v1, [I

    .line 84
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 85
    aget-object v2, p0, v0

    invoke-static {v2}, Lcom/arcsoft/camera/utils/MathUtils;->MSizeToInt(Lcom/arcsoft/camera/engine/def/MSize;)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static MSizeToInt(Lcom/arcsoft/camera/engine/def/MSize;)I
    .locals 1

    if-eqz p0, :cond_0

    .line 103
    iget v0, p0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    shl-int/lit8 v0, v0, 0x10

    iget p0, p0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    or-int/2addr p0, v0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static calFitInSize(Lcom/arcsoft/camera/engine/def/MSize;Lcom/arcsoft/camera/engine/def/MSize;I)Lcom/arcsoft/camera/engine/def/MSize;
    .locals 3

    .line 129
    iget v0, p0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    iget v1, p1, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    mul-int/2addr v0, v1

    iget v1, p0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    iget v2, p1, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    mul-int/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    if-le v0, v1, :cond_0

    .line 130
    iget p1, p1, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    int-to-float p1, p1

    mul-float/2addr p1, v2

    iget v0, p0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    goto :goto_0

    .line 132
    :cond_0
    iget p1, p1, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    int-to-float p1, p1

    mul-float/2addr p1, v2

    iget v0, p0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    :goto_0
    int-to-float v0, v0

    div-float/2addr p1, v0

    .line 135
    new-instance v0, Lcom/arcsoft/camera/engine/def/MSize;

    invoke-direct {v0}, Lcom/arcsoft/camera/engine/def/MSize;-><init>()V

    .line 136
    iget v1, p0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    int-to-float v1, v1

    mul-float/2addr v1, p1

    float-to-int p1, v1

    iput p1, v0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    .line 137
    iget p1, v0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    iget v1, p0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    mul-int/2addr p1, v1

    iget p0, p0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    div-int/2addr p1, p0

    iput p1, v0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    if-lez p2, :cond_1

    add-int/lit8 p2, p2, -0x1

    .line 141
    iget p0, v0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    not-int p1, p2

    and-int/2addr p0, p1

    iput p0, v0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    .line 142
    iget p0, v0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    and-int/2addr p0, p1

    iput p0, v0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    :cond_1
    return-object v0
.end method

.method public static calFitOutSize(Lcom/arcsoft/camera/engine/def/MSize;Lcom/arcsoft/camera/engine/def/MSize;ZI)Lcom/arcsoft/camera/engine/def/MSize;
    .locals 2

    .line 149
    new-instance v0, Lcom/arcsoft/camera/engine/def/MSize;

    invoke-direct {v0}, Lcom/arcsoft/camera/engine/def/MSize;-><init>()V

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_0

    .line 150
    iget p1, p1, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    int-to-float p1, p1

    mul-float/2addr p1, v1

    iget p2, p0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    int-to-float p1, p1

    mul-float/2addr p1, v1

    iget p2, p0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    :goto_0
    int-to-float p2, p2

    div-float/2addr p1, p2

    cmpl-float p2, p1, v1

    if-lez p2, :cond_1

    goto :goto_1

    :cond_1
    move v1, p1

    .line 153
    :goto_1
    iget p1, p0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    int-to-float p1, p1

    mul-float/2addr p1, v1

    float-to-int p1, p1

    iput p1, v0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    .line 154
    iget p0, p0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    int-to-float p0, p0

    mul-float/2addr p0, v1

    float-to-int p0, p0

    iput p0, v0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    if-lez p3, :cond_2

    add-int/lit8 p3, p3, -0x1

    .line 158
    iget p0, v0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    not-int p1, p3

    and-int/2addr p0, p1

    iput p0, v0, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    .line 159
    iget p0, v0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    and-int/2addr p0, p1

    iput p0, v0, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    :cond_2
    return-object v0
.end method

.method public static clamp(III)I
    .locals 0

    if-le p0, p2, :cond_0

    return p2

    :cond_0
    if-ge p0, p1, :cond_1

    return p1

    :cond_1
    return p0
.end method

.method public static distance(FFFF)F
    .locals 0

    sub-float/2addr p0, p2

    sub-float/2addr p1, p3

    mul-float/2addr p0, p0

    mul-float/2addr p1, p1

    add-float/2addr p0, p1

    float-to-double p0, p0

    .line 24
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method public static getAngle(Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;)D
    .locals 4

    .line 249
    iget v0, p1, Landroid/graphics/Point;->x:I

    iget v1, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr v0, v1

    iget v1, p2, Landroid/graphics/Point;->x:I

    iget v2, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v2

    mul-int/2addr v0, v1

    iget v1, p1, Landroid/graphics/Point;->y:I

    iget v2, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v2

    iget v2, p2, Landroid/graphics/Point;->y:I

    iget v3, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr v2, v3

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    int-to-double v0, v0

    invoke-static {p0, p1}, Lcom/arcsoft/camera/utils/MathUtils;->getDistance(Landroid/graphics/Point;Landroid/graphics/Point;)D

    move-result-wide v2

    invoke-static {p0, p2}, Lcom/arcsoft/camera/utils/MathUtils;->getDistance(Landroid/graphics/Point;Landroid/graphics/Point;)D

    move-result-wide p0

    mul-double/2addr v2, p0

    div-double/2addr v0, v2

    .line 250
    invoke-static {v0, v1}, Ljava/lang/Math;->acos(D)D

    move-result-wide p0

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr p0, v0

    const-wide v0, 0x4066800000000000L    # 180.0

    div-double/2addr p0, v0

    return-wide p0
.end method

.method public static getCenterRect(Landroid/graphics/Rect;II)Landroid/graphics/Rect;
    .locals 3

    .line 116
    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    if-eqz p0, :cond_0

    .line 118
    iget v1, p0, Landroid/graphics/Rect;->left:I

    iget v2, p0, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v2, p1, 0x2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 119
    iget v1, p0, Landroid/graphics/Rect;->top:I

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, p0

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 p0, p2, 0x2

    sub-int/2addr v1, p0

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 120
    iget p0, v0, Landroid/graphics/Rect;->left:I

    add-int/2addr p0, p1

    iput p0, v0, Landroid/graphics/Rect;->right:I

    .line 121
    iget p0, v0, Landroid/graphics/Rect;->top:I

    add-int/2addr p0, p2

    iput p0, v0, Landroid/graphics/Rect;->bottom:I

    :cond_0
    return-object v0
.end method

.method public static getDistance(Landroid/graphics/Point;Landroid/graphics/Point;)D
    .locals 3

    .line 238
    iget v0, p0, Landroid/graphics/Point;->x:I

    iget v1, p1, Landroid/graphics/Point;->x:I

    sub-int/2addr v0, v1

    iget v1, p0, Landroid/graphics/Point;->x:I

    iget v2, p1, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v2

    mul-int/2addr v0, v1

    iget v1, p0, Landroid/graphics/Point;->y:I

    iget v2, p1, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v2

    iget p0, p0, Landroid/graphics/Point;->y:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    sub-int/2addr p0, p1

    mul-int/2addr v1, p0

    add-int/2addr v0, v1

    int-to-double p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    return-wide p0
.end method

.method public static getExternalRect(Landroid/graphics/Rect;I)Landroid/graphics/Rect;
    .locals 2

    .line 166
    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p1, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    if-eqz p0, :cond_0

    .line 168
    iget v1, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 169
    iget v1, p0, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 170
    iget v1, p0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 171
    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p0, p1

    iput p0, v0, Landroid/graphics/Rect;->bottom:I

    :cond_0
    return-object v0
.end method

.method public static getFarPoint(Landroid/graphics/Point;Landroid/graphics/Point;)Landroid/graphics/Point;
    .locals 2

    .line 243
    iget v0, p1, Landroid/graphics/Point;->x:I

    iget v1, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr v0, v1

    mul-int/lit16 v0, v0, 0x2800

    iget v1, p1, Landroid/graphics/Point;->x:I

    add-int/2addr v0, v1

    .line 244
    iget v1, p1, Landroid/graphics/Point;->y:I

    iget p0, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, p0

    mul-int/lit16 v1, v1, 0x2800

    iget p0, p1, Landroid/graphics/Point;->y:I

    add-int/2addr v1, p0

    .line 245
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v0, v1}, Landroid/graphics/Point;-><init>(II)V

    return-object p0
.end method

.method public static getNoteCirclePoint(Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;I)Landroid/graphics/Point;
    .locals 12

    .line 211
    iget v0, p1, Landroid/graphics/Point;->y:I

    iget v1, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr v0, v1

    if-nez v0, :cond_0

    .line 212
    iget v0, p2, Landroid/graphics/Point;->y:I

    int-to-double v0, v0

    .line 213
    iget v2, p2, Landroid/graphics/Point;->y:I

    int-to-double v2, v2

    .line 214
    iget v4, p2, Landroid/graphics/Point;->x:I

    add-int/2addr v4, p3

    int-to-double v4, v4

    .line 215
    iget v6, p2, Landroid/graphics/Point;->x:I

    sub-int/2addr v6, p3

    int-to-double v6, v6

    goto :goto_0

    .line 217
    :cond_0
    iget v0, p2, Landroid/graphics/Point;->y:I

    int-to-double v0, v0

    int-to-double v2, p3

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    iget p3, p1, Landroid/graphics/Point;->x:I

    iget v8, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr p3, v8

    iget v8, p1, Landroid/graphics/Point;->y:I

    iget v9, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr v8, v9

    div-int/2addr p3, v8

    int-to-double v8, p3

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v8

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    add-double/2addr v8, v10

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    add-double/2addr v0, v6

    .line 218
    iget p3, p2, Landroid/graphics/Point;->y:I

    int-to-double v6, p3

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    iget p3, p1, Landroid/graphics/Point;->x:I

    iget v8, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr p3, v8

    iget v8, p1, Landroid/graphics/Point;->y:I

    iget v9, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr v8, v9

    div-int/2addr p3, v8

    int-to-double v8, p3

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    add-double/2addr v4, v10

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    sub-double v2, v6, v2

    .line 219
    iget p3, p2, Landroid/graphics/Point;->x:I

    int-to-double v4, p3

    iget p3, p1, Landroid/graphics/Point;->x:I

    iget v6, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr p3, v6

    int-to-double v6, p3

    iget p3, p2, Landroid/graphics/Point;->y:I

    int-to-double v8, p3

    sub-double v8, v0, v8

    mul-double/2addr v6, v8

    iget p3, p1, Landroid/graphics/Point;->y:I

    iget v8, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr p3, v8

    int-to-double v8, p3

    div-double/2addr v6, v8

    add-double/2addr v4, v6

    .line 220
    iget p3, p2, Landroid/graphics/Point;->x:I

    int-to-double v6, p3

    iget p3, p1, Landroid/graphics/Point;->x:I

    iget v8, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr p3, v8

    int-to-double v8, p3

    iget p3, p2, Landroid/graphics/Point;->y:I

    int-to-double v10, p3

    sub-double v10, v2, v10

    mul-double/2addr v8, v10

    iget p3, p1, Landroid/graphics/Point;->y:I

    iget v10, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr p3, v10

    int-to-double v10, p3

    div-double/2addr v8, v10

    add-double/2addr v6, v8

    .line 223
    :goto_0
    new-instance p3, Landroid/graphics/Point;

    double-to-int v4, v4

    double-to-int v0, v0

    invoke-direct {p3, v4, v0}, Landroid/graphics/Point;-><init>(II)V

    .line 224
    new-instance v0, Landroid/graphics/Point;

    double-to-int v1, v6

    double-to-int v2, v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    .line 225
    invoke-static {p0, p1, p2, p3}, Lcom/arcsoft/camera/utils/MathUtils;->isValid(Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-object p3

    :cond_1
    return-object v0
.end method

.method public static isPointInRect(FFLandroid/graphics/Rect;F)Z
    .locals 7

    .line 37
    iget v0, p2, Landroid/graphics/Rect;->left:I

    iget v1, p2, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    .line 38
    iget v1, p2, Landroid/graphics/Rect;->top:I

    iget v2, p2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    .line 39
    iget v2, p2, Landroid/graphics/Rect;->right:I

    iget v3, p2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    .line 40
    iget v3, p2, Landroid/graphics/Rect;->bottom:I

    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, p2

    int-to-float p2, v3

    sub-float/2addr p0, v0

    sub-float/2addr p1, v1

    mul-float v0, p0, p0

    mul-float v1, p1, p1

    add-float/2addr v0, v1

    float-to-double v0, v0

    .line 43
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    float-to-double v3, p0

    const-wide/16 v5, 0x0

    sub-double/2addr v3, v5

    .line 47
    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    const-wide v5, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v3, v3, v5

    if-gez v3, :cond_1

    const/4 p0, 0x0

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    const-wide p0, 0x3ff921fb54442d18L    # 1.5707963267948966

    goto :goto_0

    :cond_0
    const-wide p0, -0x4006de04abbbd2e8L    # -1.5707963267948966

    goto :goto_0

    :cond_1
    div-float/2addr p1, p0

    float-to-double p0, p1

    .line 53
    invoke-static {p0, p1}, Ljava/lang/Math;->atan(D)D

    move-result-wide p0

    :goto_0
    float-to-double v3, p3

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v5

    const-wide v5, 0x4066800000000000L    # 180.0

    div-double/2addr v3, v5

    add-double/2addr p0, v3

    .line 55
    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    mul-double/2addr v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    .line 56
    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    mul-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr v2, p3

    float-to-double v0, v2

    cmpg-double v0, v3, v0

    if-gtz v0, :cond_2

    div-float/2addr p2, p3

    float-to-double p2, p2

    cmpg-double p0, p0, p2

    if-gtz p0, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public static isPointInRect(Landroid/graphics/Rect;II)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 193
    :cond_0
    iget v1, p0, Landroid/graphics/Rect;->left:I

    if-lt p1, v1, :cond_1

    iget v1, p0, Landroid/graphics/Rect;->right:I

    if-gt p1, v1, :cond_1

    iget p1, p0, Landroid/graphics/Rect;->top:I

    if-lt p2, p1, :cond_1

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    if-gt p2, p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public static isPowerOf2(I)Z
    .locals 1

    neg-int v0, p0

    and-int/2addr v0, p0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isRectsOverlaped(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_4

    .line 181
    :cond_0
    iget v1, p0, Landroid/graphics/Rect;->left:I

    iget v2, p1, Landroid/graphics/Rect;->left:I

    if-lt v1, v2, :cond_1

    iget v1, p0, Landroid/graphics/Rect;->left:I

    goto :goto_0

    :cond_1
    iget v1, p1, Landroid/graphics/Rect;->left:I

    .line 182
    :goto_0
    iget v2, p0, Landroid/graphics/Rect;->right:I

    iget v3, p1, Landroid/graphics/Rect;->right:I

    if-gt v2, v3, :cond_2

    iget v2, p0, Landroid/graphics/Rect;->right:I

    goto :goto_1

    :cond_2
    iget v2, p1, Landroid/graphics/Rect;->right:I

    .line 183
    :goto_1
    iget v3, p0, Landroid/graphics/Rect;->top:I

    iget v4, p1, Landroid/graphics/Rect;->top:I

    if-lt v3, v4, :cond_3

    iget v3, p0, Landroid/graphics/Rect;->top:I

    goto :goto_2

    :cond_3
    iget v3, p1, Landroid/graphics/Rect;->top:I

    .line 184
    :goto_2
    iget v4, p0, Landroid/graphics/Rect;->bottom:I

    iget v5, p1, Landroid/graphics/Rect;->bottom:I

    if-gt v4, v5, :cond_4

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    goto :goto_3

    :cond_4
    iget p0, p1, Landroid/graphics/Rect;->bottom:I

    :goto_3
    if-lt v2, v1, :cond_5

    if-lt p0, v3, :cond_5

    const/4 v0, 0x1

    :cond_5
    :goto_4
    return v0
.end method

.method public static isValid(Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;)Z
    .locals 3

    .line 233
    iget v0, p1, Landroid/graphics/Point;->x:I

    iget v1, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr v0, v1

    iget v1, p3, Landroid/graphics/Point;->x:I

    iget v2, p2, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v2

    mul-int/2addr v0, v1

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget p0, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr p1, p0

    iget p0, p3, Landroid/graphics/Point;->y:I

    iget p2, p2, Landroid/graphics/Point;->y:I

    sub-int/2addr p0, p2

    mul-int/2addr p1, p0

    add-int/2addr v0, p1

    if-lez v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static scaleRect(Landroid/graphics/Rect;I)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 66
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    mul-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x64

    .line 67
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v1

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    const/4 p1, 0x1

    if-gtz v0, :cond_1

    move v0, p1

    :cond_1
    if-gtz v1, :cond_2

    move v1, p1

    .line 71
    :cond_2
    iget p1, p0, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v2

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x2

    add-int/2addr p1, v2

    iput p1, p0, Landroid/graphics/Rect;->left:I

    .line 72
    iget p1, p0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v2

    sub-int/2addr v2, v1

    div-int/lit8 v2, v2, 0x2

    add-int/2addr p1, v2

    iput p1, p0, Landroid/graphics/Rect;->top:I

    .line 73
    iget p1, p0, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x0

    if-gez p1, :cond_3

    move p1, v2

    goto :goto_0

    :cond_3
    iget p1, p0, Landroid/graphics/Rect;->left:I

    :goto_0
    iput p1, p0, Landroid/graphics/Rect;->left:I

    .line 74
    iget p1, p0, Landroid/graphics/Rect;->top:I

    if-gez p1, :cond_4

    goto :goto_1

    :cond_4
    iget v2, p0, Landroid/graphics/Rect;->top:I

    :goto_1
    iput v2, p0, Landroid/graphics/Rect;->top:I

    .line 75
    iget p1, p0, Landroid/graphics/Rect;->left:I

    add-int/2addr p1, v0

    iput p1, p0, Landroid/graphics/Rect;->right:I

    .line 76
    iget p1, p0, Landroid/graphics/Rect;->top:I

    add-int/2addr p1, v1

    iput p1, p0, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method public static setExternMargin(Landroid/graphics/Rect;Landroid/graphics/Rect;I)V
    .locals 1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 200
    :cond_0
    iget v0, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, p2

    iput v0, p0, Landroid/graphics/Rect;->left:I

    .line 201
    iget v0, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, p2

    iput v0, p0, Landroid/graphics/Rect;->top:I

    .line 202
    iget v0, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, p2

    iput v0, p0, Landroid/graphics/Rect;->right:I

    .line 203
    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, p2

    iput p1, p0, Landroid/graphics/Rect;->bottom:I

    :cond_1
    :goto_0
    return-void
.end method
