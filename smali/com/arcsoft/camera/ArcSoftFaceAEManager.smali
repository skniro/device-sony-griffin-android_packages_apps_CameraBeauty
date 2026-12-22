.class public Lcom/arcsoft/camera/ArcSoftFaceAEManager;
.super Ljava/lang/Object;
.source "ArcSoftFaceAEManager.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static arcsoftFace2UIFace(Landroid/graphics/Rect;IIIZ)V
    .locals 0

    if-eqz p2, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    .line 35
    invoke-static {p0, p1, p2, p4}, Lcom/arcsoft/camera/ArcSoftFaceAEManager;->scaleRect(Landroid/graphics/Rect;IIZ)V

    .line 36
    invoke-static {p0}, Lcom/arcsoft/camera/ArcSoftFaceAEManager;->checkRectMargin(Landroid/graphics/Rect;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static calMargin(III)I
    .locals 1

    add-int v0, p0, p1

    if-gt v0, p2, :cond_0

    goto :goto_0

    :cond_0
    sub-int p0, p2, p1

    :goto_0
    if-ltz p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private static checkRectMargin(Landroid/graphics/Rect;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 114
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 115
    :goto_0
    iget v1, p0, Landroid/graphics/Rect;->left:I

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v2

    iget v2, v2, Lcom/arcsoft/camera/utils/Size;->width:I

    invoke-static {v1, v0, v2}, Lcom/arcsoft/camera/ArcSoftFaceAEManager;->calMargin(III)I

    move-result v1

    iput v1, p0, Landroid/graphics/Rect;->left:I

    .line 116
    iget v1, p0, Landroid/graphics/Rect;->top:I

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v2

    iget v2, v2, Lcom/arcsoft/camera/utils/Size;->height:I

    invoke-static {v1, v0, v2}, Lcom/arcsoft/camera/ArcSoftFaceAEManager;->calMargin(III)I

    move-result v1

    iput v1, p0, Landroid/graphics/Rect;->top:I

    .line 117
    iget v1, p0, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, v0

    iput v1, p0, Landroid/graphics/Rect;->right:I

    .line 118
    iget v1, p0, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v0

    iput v1, p0, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method private static convertFaceRectByDisplayOrient(Landroid/graphics/Rect;IIIZ)Landroid/graphics/Rect;
    .locals 5

    .line 44
    iget v0, p0, Landroid/graphics/Rect;->left:I

    .line 45
    iget v1, p0, Landroid/graphics/Rect;->top:I

    .line 46
    iget v2, p0, Landroid/graphics/Rect;->right:I

    .line 47
    iget v3, p0, Landroid/graphics/Rect;->bottom:I

    const/16 v4, 0x5a

    if-eq p3, v4, :cond_2

    const/16 v4, 0xb4

    if-eq p3, v4, :cond_1

    const/16 v4, 0x10e

    if-eq p3, v4, :cond_0

    goto :goto_0

    :cond_0
    sub-int p3, p2, v2

    .line 63
    iput p3, p0, Landroid/graphics/Rect;->top:I

    .line 64
    iput v1, p0, Landroid/graphics/Rect;->left:I

    .line 65
    iput v3, p0, Landroid/graphics/Rect;->right:I

    sub-int p3, p2, v0

    .line 66
    iput p3, p0, Landroid/graphics/Rect;->bottom:I

    goto :goto_0

    :cond_1
    sub-int p3, p2, v3

    .line 57
    iput p3, p0, Landroid/graphics/Rect;->top:I

    sub-int p3, p1, v2

    .line 58
    iput p3, p0, Landroid/graphics/Rect;->left:I

    sub-int p3, p1, v0

    .line 59
    iput p3, p0, Landroid/graphics/Rect;->right:I

    sub-int p3, p2, v1

    .line 60
    iput p3, p0, Landroid/graphics/Rect;->bottom:I

    goto :goto_0

    .line 51
    :cond_2
    iput v0, p0, Landroid/graphics/Rect;->top:I

    sub-int p3, p1, v3

    .line 52
    iput p3, p0, Landroid/graphics/Rect;->left:I

    sub-int p3, p1, v1

    .line 53
    iput p3, p0, Landroid/graphics/Rect;->right:I

    .line 54
    iput v2, p0, Landroid/graphics/Rect;->bottom:I

    :goto_0
    if-eqz p4, :cond_4

    if-le p1, p2, :cond_3

    .line 74
    iget p2, p0, Landroid/graphics/Rect;->left:I

    .line 75
    iget p3, p0, Landroid/graphics/Rect;->right:I

    sub-int p3, p1, p3

    .line 76
    iput p3, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr p1, p2

    .line 77
    iput p1, p0, Landroid/graphics/Rect;->right:I

    goto :goto_1

    .line 79
    :cond_3
    iget p1, p0, Landroid/graphics/Rect;->top:I

    .line 80
    iget p3, p0, Landroid/graphics/Rect;->bottom:I

    sub-int p3, p2, p3

    .line 81
    iput p3, p0, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, p1

    .line 82
    iput p2, p0, Landroid/graphics/Rect;->bottom:I

    :cond_4
    :goto_1
    return-object p0
.end method

.method public static getSimulatePoint(Landroid/graphics/Rect;IIIIIZ)Landroid/graphics/Point;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 18
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 20
    invoke-static {v0, p1, p3, p4, p6}, Lcom/arcsoft/camera/ArcSoftFaceAEManager;->arcsoftFace2UIFace(Landroid/graphics/Rect;IIIZ)V

    .line 22
    invoke-static {v0, p1, p2, p5, p6}, Lcom/arcsoft/camera/ArcSoftFaceAEManager;->convertFaceRectByDisplayOrient(Landroid/graphics/Rect;IIIZ)Landroid/graphics/Rect;

    .line 24
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0}, Landroid/graphics/Point;-><init>()V

    .line 25
    iget p1, v0, Landroid/graphics/Rect;->left:I

    iget p2, v0, Landroid/graphics/Rect;->right:I

    iget p3, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr p2, p3

    div-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    iput p1, p0, Landroid/graphics/Point;->x:I

    .line 26
    iget p1, v0, Landroid/graphics/Rect;->top:I

    iget p2, v0, Landroid/graphics/Rect;->bottom:I

    iget p3, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, p3

    div-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    iput p1, p0, Landroid/graphics/Point;->y:I

    return-object p0
.end method

.method private static scaleRect(Landroid/graphics/Rect;IIZ)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p3, :cond_1

    .line 95
    iget p3, p0, Landroid/graphics/Rect;->right:I

    mul-int/2addr p3, p1

    div-int/2addr p3, p2

    sub-int p3, p1, p3

    .line 96
    iget v0, p0, Landroid/graphics/Rect;->left:I

    mul-int/2addr v0, p1

    div-int/2addr v0, p2

    sub-int v0, p1, v0

    goto :goto_0

    .line 98
    :cond_1
    iget p3, p0, Landroid/graphics/Rect;->left:I

    mul-int/2addr p3, p1

    div-int/2addr p3, p2

    .line 99
    iget v0, p0, Landroid/graphics/Rect;->right:I

    mul-int/2addr v0, p1

    div-int/2addr v0, p2

    .line 101
    :goto_0
    iget v1, p0, Landroid/graphics/Rect;->top:I

    mul-int/2addr v1, p1

    div-int/2addr v1, p2

    .line 102
    iget v2, p0, Landroid/graphics/Rect;->bottom:I

    mul-int/2addr v2, p1

    div-int/2addr v2, p2

    .line 104
    iput p3, p0, Landroid/graphics/Rect;->left:I

    .line 105
    iput v0, p0, Landroid/graphics/Rect;->right:I

    .line 106
    iput v1, p0, Landroid/graphics/Rect;->top:I

    .line 107
    iput v2, p0, Landroid/graphics/Rect;->bottom:I

    return-void
.end method
