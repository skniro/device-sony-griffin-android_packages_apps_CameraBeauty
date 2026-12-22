.class public Lcom/arcsoft/camera/ui/RotatableView;
.super Landroid/widget/ImageView;
.source "RotatableView.java"


# static fields
.field public static final ORIENTATION_LANDSCAPE:I = 0x0

.field public static final ORIENTATION_LAND_REV:I = 0x2

.field public static final ORIENTATION_PORTRAIT:I = 0x1

.field public static final ORIENTATION_PORT_REV:I = 0x3

.field public static final ORIENTATION_UNKNOWN:I = -0x1

.field public static final PMK_DIRECTION_DOWMTOUP:I = 0x8

.field public static final PMK_DIRECTION_LEFTTORIGHT:I = 0x1

.field public static final PMK_DIRECTION_RIGHTTOLEFT:I = 0x2

.field public static final PMK_DIRECTION_UNKNOW:I = 0x0

.field public static final PMK_DIRECTION_UPTODOWN:I = 0x4


# instance fields
.field private mCaptureOrientation:I

.field private mContext:Landroid/content/Context;

.field private mDeviceOrientation:I

.field private mRect:Landroid/graphics/Rect;

.field private mRotation:F

.field private mUIRotation:D

.field private mbCaptureFailed:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 44
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mContext:Landroid/content/Context;

    const/4 v0, -0x1

    .line 38
    iput v0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mDeviceOrientation:I

    const/4 v0, 0x0

    .line 39
    iput v0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mCaptureOrientation:I

    .line 41
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mbCaptureFailed:Z

    .line 42
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v0, v0, v0, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, p0, Lcom/arcsoft/camera/ui/RotatableView;->mRect:Landroid/graphics/Rect;

    .line 45
    iput-object p1, p0, Lcom/arcsoft/camera/ui/RotatableView;->mContext:Landroid/content/Context;

    .line 46
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    int-to-double v0, p1

    const-wide v2, 0x3ff921fb54442d18L    # 1.5707963267948966

    mul-double/2addr v0, v2

    .line 47
    iput-wide v0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mUIRotation:D

    return-void
.end method

.method private getA(D)D
    .locals 4

    .line 96
    iget v0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mDeviceOrientation:I

    const-wide v1, 0x3ff921fb54442d18L    # 1.5707963267948966

    if-eqz v0, :cond_1

    const/4 v3, 0x1

    if-eq v0, v3, :cond_0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 v3, 0x3

    if-eq v0, v3, :cond_0

    goto :goto_0

    .line 105
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/RotatableView;->isLeftRight()Z

    move-result p0

    if-eqz p0, :cond_2

    sub-double/2addr p1, v1

    return-wide p1

    .line 99
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/RotatableView;->isUpDown()Z

    move-result p0

    if-eqz p0, :cond_2

    sub-double/2addr p1, v1

    :cond_2
    :goto_0
    return-wide p1
.end method

.method private isLeftRight()Z
    .locals 2

    .line 119
    iget p0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mCaptureOrientation:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v1, 0x2

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method private isUpDown()Z
    .locals 1

    .line 115
    iget p0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mCaptureOrientation:I

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method public getRotation()F
    .locals 0

    .line 145
    iget p0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mRotation:F

    return p0
.end method

.method public onCaptureFailed()V
    .locals 1

    const/4 v0, 0x1

    .line 61
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mbCaptureFailed:Z

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 124
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/RotatableView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 128
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 129
    iget v2, v1, Landroid/graphics/Rect;->right:I

    iget v3, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    if-nez v2, :cond_1

    return-void

    .line 131
    :cond_1
    iget v2, v1, Landroid/graphics/Rect;->bottom:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v3

    if-nez v2, :cond_2

    return-void

    .line 134
    :cond_2
    iget-object v2, p0, Lcom/arcsoft/camera/ui/RotatableView;->mRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/RotatableView;->getPaddingLeft()I

    move-result v3

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/RotatableView;->getPaddingTop()I

    move-result v4

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/RotatableView;->getPaddingRight()I

    move-result v5

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/RotatableView;->getPaddingBottom()I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/Rect;->set(IIII)V

    .line 135
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getSaveCount()I

    move-result v2

    .line 136
    iget-object v3, p0, Lcom/arcsoft/camera/ui/RotatableView;->mRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/RotatableView;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/arcsoft/camera/ui/RotatableView;->mRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->left:I

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcom/arcsoft/camera/ui/RotatableView;->mRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/arcsoft/camera/ui/RotatableView;->mRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/RotatableView;->getHeight()I

    move-result v5

    iget-object v6, p0, Lcom/arcsoft/camera/ui/RotatableView;->mRect:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v6

    iget-object v6, p0, Lcom/arcsoft/camera/ui/RotatableView;->mRect:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 137
    iget p0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mRotation:F

    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->rotate(F)V

    .line 138
    iget p0, v1, Landroid/graphics/Rect;->left:I

    iget v3, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr p0, v3

    div-int/lit8 p0, p0, 0x2

    int-to-float p0, p0

    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v3, v1

    div-int/lit8 v3, v3, 0x2

    int-to-float v1, v3

    invoke-virtual {p1, p0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 139
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 140
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 7

    .line 72
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/RotatableView;->mbCaptureFailed:Z

    if-eqz v0, :cond_0

    return-void

    .line 75
    :cond_0
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v0, 0x0

    .line 76
    aget v0, p1, v0

    const/4 v1, 0x1

    .line 77
    aget p1, p1, v1

    mul-float v1, v0, v0

    mul-float v2, p1, p1

    add-float/2addr v1, v2

    float-to-double v1, v1

    .line 78
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    float-to-double v3, p1

    div-double/2addr v3, v1

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    cmpl-double p1, v3, v1

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    if-lez p1, :cond_1

    move-wide v3, v1

    goto :goto_0

    :cond_1
    cmpg-double p1, v3, v5

    if-gez p1, :cond_2

    move-wide v3, v5

    .line 85
    :cond_2
    :goto_0
    invoke-static {v3, v4}, Ljava/lang/Math;->acos(D)D

    move-result-wide v1

    const/4 p1, 0x0

    cmpg-float p1, v0, p1

    if-gez p1, :cond_3

    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    sub-double v1, v3, v1

    .line 89
    :cond_3
    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera/ui/RotatableView;->getA(D)D

    move-result-wide v0

    const-wide v2, 0x4066800000000000L    # 180.0

    .line 91
    iget-wide v4, p0, Lcom/arcsoft/camera/ui/RotatableView;->mUIRotation:D

    sub-double/2addr v4, v0

    mul-double/2addr v4, v2

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v4, v0

    double-to-float p1, v4

    iput p1, p0, Lcom/arcsoft/camera/ui/RotatableView;->mRotation:F

    .line 92
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/RotatableView;->invalidate()V

    return-void
.end method

.method public setOrientation(II)V
    .locals 2

    .line 51
    iput p1, p0, Lcom/arcsoft/camera/ui/RotatableView;->mDeviceOrientation:I

    .line 52
    iput p2, p0, Lcom/arcsoft/camera/ui/RotatableView;->mCaptureOrientation:I

    const/4 p1, 0x0

    .line 53
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/RotatableView;->mbCaptureFailed:Z

    .line 56
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotatableView;->mContext:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    int-to-double p1, p1

    const-wide v0, 0x3ff921fb54442d18L    # 1.5707963267948966

    mul-double/2addr p1, v0

    .line 57
    iput-wide p1, p0, Lcom/arcsoft/camera/ui/RotatableView;->mUIRotation:D

    return-void
.end method
