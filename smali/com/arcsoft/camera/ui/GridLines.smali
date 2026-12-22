.class public Lcom/arcsoft/camera/ui/GridLines;
.super Landroid/view/View;
.source "GridLines.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;


# instance fields
.field private final DEFAULT_DPI:I

.field private mDensityDpi:I

.field private mDrawBoundsRectF:Landroid/graphics/RectF;

.field mPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 26
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/GridLines;->mPaint:Landroid/graphics/Paint;

    const/16 p2, 0x1a4

    .line 21
    iput p2, p0, Lcom/arcsoft/camera/ui/GridLines;->mDensityDpi:I

    .line 22
    iput p2, p0, Lcom/arcsoft/camera/ui/GridLines;->DEFAULT_DPI:I

    .line 28
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    iput p1, p0, Lcom/arcsoft/camera/ui/GridLines;->mDensityDpi:I

    .line 29
    iget-object p1, p0, Lcom/arcsoft/camera/ui/GridLines;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/GridLines;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f07011e

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 30
    iget-object p1, p0, Lcom/arcsoft/camera/ui/GridLines;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/GridLines;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f060077

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 31
    new-instance p1, Landroid/graphics/RectF;

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object p2

    iget p2, p2, Lcom/arcsoft/camera/utils/Size;->width:I

    int-to-float p2, p2

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v0

    iget v0, v0, Lcom/arcsoft/camera/utils/Size;->height:I

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-direct {p1, v1, v1, p2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    return-void
.end method

.method private setDrawBounds(Landroid/graphics/RectF;)V
    .locals 5

    .line 68
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    .line 70
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    float-to-int v1, v1

    const v2, 0x7f0703f4

    const v3, 0x7f0703f3

    if-ne v0, v1, :cond_2

    .line 72
    iget-object p1, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/GridLines;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f0703b8

    goto :goto_0

    :cond_0
    const v1, 0x7f0703ba

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 74
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/GridLines;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v4

    if-eqz v4, :cond_1

    move v2, v3

    :cond_1
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    add-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p1, Landroid/graphics/RectF;->top:F

    goto :goto_2

    .line 77
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    float-to-int p1, p1

    invoke-static {v0, p1}, Lcom/arcsoft/camera/utils/CameraUtils;->isRatio4x3(II)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 79
    iget-object p1, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/GridLines;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    const v3, 0x7f0703bc

    :goto_1
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p1, Landroid/graphics/RectF;->top:F

    goto :goto_2

    .line 84
    :cond_4
    iget-object p1, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/GridLines;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v1

    if-eqz v1, :cond_5

    move v2, v3

    :cond_5
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p1, Landroid/graphics/RectF;->top:F

    .line 88
    :goto_2
    iget-object p1, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    iget-object v1, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    .line 89
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/GridLines;->invalidate()V

    return-void
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 37
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 38
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    if-eqz v0, :cond_1

    .line 40
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr v0, v1

    .line 41
    iget-object v2, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v1

    .line 42
    iget v1, p0, Lcom/arcsoft/camera/ui/GridLines;->mDensityDpi:I

    add-int/lit16 v1, v1, -0x1a4

    div-int/lit8 v1, v1, 0x14

    int-to-float v1, v1

    iget-object v3, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/high16 v4, 0x43d20000    # 420.0f

    div-float/2addr v3, v4

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 43
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x20

    if-lt v3, v4, :cond_0

    const/4 v1, 0x0

    :cond_0
    const/4 v3, 0x1

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_1

    int-to-float v4, v3

    mul-float v5, v2, v4

    .line 50
    iget-object v6, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    add-float v8, v6, v5

    iget-object v6, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    iget v9, v6, Landroid/graphics/RectF;->top:F

    iget-object v6, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    add-float v10, v6, v5

    iget-object v5, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    int-to-float v6, v1

    sub-float v11, v5, v6

    iget-object v12, p0, Lcom/arcsoft/camera/ui/GridLines;->mPaint:Landroid/graphics/Paint;

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float/2addr v4, v0

    .line 54
    iget-object v5, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    iget v7, v5, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    add-float v8, v5, v4

    iget-object v5, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    iget v9, v5, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Lcom/arcsoft/camera/ui/GridLines;->mDrawBoundsRectF:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    add-float v10, v5, v4

    iget-object v11, p0, Lcom/arcsoft/camera/ui/GridLines;->mPaint:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onPreviewAreaChanged(Landroid/graphics/RectF;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/GridLines;->setDrawBounds(Landroid/graphics/RectF;)V

    return-void
.end method
