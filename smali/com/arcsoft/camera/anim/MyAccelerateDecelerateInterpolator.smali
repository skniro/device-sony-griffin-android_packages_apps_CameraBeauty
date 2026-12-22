.class public Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;
.super Ljava/lang/Object;
.source "MyAccelerateDecelerateInterpolator.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;
    }
.end annotation


# static fields
.field private static final mArray_X1:[I

.field private static final mArray_X2:[I

.field private static final mArray_Y1:[I

.field private static final mArray_Y2:[I


# instance fields
.field private final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private mAccelerateDecelerateType:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

.field private final mArrayFactor:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x11

    new-array v1, v0, [I

    .line 32
    fill-array-data v1, :array_0

    sput-object v1, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArray_X1:[I

    new-array v0, v0, [I

    .line 33
    fill-array-data v0, :array_1

    sput-object v0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArray_Y1:[I

    const/16 v0, 0x10

    new-array v1, v0, [I

    .line 45
    fill-array-data v1, :array_2

    sput-object v1, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArray_X2:[I

    new-array v0, v0, [I

    .line 46
    fill-array-data v0, :array_3

    sput-object v0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArray_Y2:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x21
        0x42
        0x63
        0x84
        0xa5
        0xc6
        0xe7
        0x108
        0x129
        0x14a
        0x16b
        0x18c
        0x1ad
        0x1ce
        0x1ef
        0x210
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x46
        0xaf
        0x12c
        0x190
        0x17c
        0x13b
        0xfa
        0xbe
        0x94
        0x73
        0x55
        0x3e
        0x2b
        0x1a
        0xc
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x21
        0x63
        0x84
        0xa5
        0xc6
        0xe7
        0x108
        0x129
        0x14a
        0x16b
        0x18c
        0x1ad
        0x1ce
        0x1ef
        0x210
    .end array-data

    :array_3
    .array-data 4
        0x0
        0xa
        0x17
        0x25
        0x37
        0x4c
        0x66
        0x85
        0xb0
        0xec
        0x1b6
        0x230
        0x1de
        0xff
        0x5a
        0x0
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 16
    sget-object v0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;->TYPE1:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    iput-object v0, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mAccelerateDecelerateType:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 20
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArrayFactor:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3745be88
        0x373d502b
    .end array-data
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance p1, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 16
    sget-object p1, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;->TYPE1:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    iput-object p1, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mAccelerateDecelerateType:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    const/4 p1, 0x2

    new-array p1, p1, [F

    .line 20
    fill-array-data p1, :array_0

    iput-object p1, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArrayFactor:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3745be88
        0x373d502b
    .end array-data
.end method

.method public constructor <init>(Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;)V
    .locals 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 16
    sget-object v0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;->TYPE1:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 20
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArrayFactor:[F

    .line 58
    iput-object p1, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mAccelerateDecelerateType:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    return-void

    nop

    :array_0
    .array-data 4
        0x3745be88
        0x373d502b
    .end array-data
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 13

    .line 63
    sget-object v0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArray_X1:[I

    .line 64
    sget-object v1, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArray_Y1:[I

    .line 65
    iget-object v2, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArrayFactor:[F

    iget-object v3, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mAccelerateDecelerateType:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    invoke-virtual {v3}, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;->ordinal()I

    move-result v3

    aget v2, v2, v3

    .line 66
    iget-object v3, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mAccelerateDecelerateType:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    sget-object v4, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;->TYPE2:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    if-ne v3, v4, :cond_0

    .line 67
    sget-object v0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArray_X2:[I

    .line 68
    sget-object v1, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArray_Y2:[I

    .line 71
    :cond_0
    array-length v3, v0

    array-length v4, v1

    if-eq v3, v4, :cond_1

    .line 72
    iget-object v3, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getInterpolation sizeX = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    array-length v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", sizeY = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    array-length v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 76
    :cond_1
    array-length v3, v0

    array-length v4, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .line 77
    aget v4, v0, v3

    float-to-double v5, v2

    const-wide/16 v7, 0x0

    sub-double/2addr v5, v7

    .line 78
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    const-wide v7, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v5, v5, v7

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x40000000    # 2.0f

    const/high16 v9, 0x3f800000    # 1.0f

    if-gez v5, :cond_3

    move v5, v6

    move v2, v7

    :goto_0
    if-ge v2, v3, :cond_2

    .line 80
    aget v10, v1, v2

    add-int/lit8 v11, v2, 0x1

    aget v12, v1, v11

    add-int/2addr v10, v12

    int-to-float v10, v10

    mul-float/2addr v10, v9

    aget v12, v0, v11

    aget v2, v0, v2

    sub-int/2addr v12, v2

    int-to-float v2, v12

    mul-float/2addr v10, v2

    div-float/2addr v10, v8

    add-float/2addr v5, v10

    move v2, v11

    goto :goto_0

    :cond_2
    div-float v2, v9, v5

    .line 83
    iget-object v5, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getInterpolation factor = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 84
    iget-object v5, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mArrayFactor:[F

    iget-object p0, p0, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;->mAccelerateDecelerateType:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    invoke-virtual {p0}, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;->ordinal()I

    move-result p0

    aput v2, v5, p0

    :cond_3
    :goto_1
    if-ge v7, v3, :cond_5

    .line 87
    aget p0, v0, v7

    int-to-float p0, p0

    int-to-float v5, v4

    mul-float/2addr v5, p1

    cmpg-float p0, p0, v5

    if-gtz p0, :cond_4

    add-int/lit8 p0, v7, 0x1

    aget p0, v0, p0

    int-to-float p0, p0

    cmpl-float p0, p0, v5

    if-lez p0, :cond_4

    goto :goto_2

    .line 90
    :cond_4
    aget p0, v1, v7

    add-int/lit8 v5, v7, 0x1

    aget v10, v1, v5

    add-int/2addr p0, v10

    int-to-float p0, p0

    mul-float/2addr p0, v9

    aget v10, v0, v5

    aget v7, v0, v7

    sub-int/2addr v10, v7

    int-to-float v7, v10

    mul-float/2addr p0, v7

    div-float/2addr p0, v8

    add-float/2addr v6, p0

    move v7, v5

    goto :goto_1

    :cond_5
    :goto_2
    if-ge v7, v3, :cond_6

    add-int/lit8 p0, v7, 0x1

    .line 94
    aget v3, v1, p0

    aget v5, v1, v7

    sub-int/2addr v3, v5

    int-to-float v3, v3

    mul-float/2addr v3, v9

    aget p0, v0, p0

    aget v5, v0, v7

    sub-int/2addr p0, v5

    int-to-float p0, p0

    div-float/2addr v3, p0

    .line 95
    aget p0, v1, v7

    int-to-float p0, p0

    int-to-float v4, v4

    mul-float/2addr p1, v4

    aget v4, v0, v7

    int-to-float v4, v4

    sub-float v4, p1, v4

    mul-float/2addr v3, v4

    add-float/2addr p0, v3

    .line 96
    aget v1, v1, v7

    int-to-float v1, v1

    add-float/2addr v1, p0

    mul-float/2addr v1, v9

    aget p0, v0, v7

    int-to-float p0, p0

    sub-float/2addr p1, p0

    mul-float/2addr v1, p1

    div-float/2addr v1, v8

    add-float/2addr v6, v1

    goto :goto_3

    .line 98
    :cond_6
    aget p0, v1, v3

    :goto_3
    mul-float/2addr v6, v2

    return v6
.end method
