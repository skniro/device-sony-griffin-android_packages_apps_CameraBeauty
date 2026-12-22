.class public Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;
.super Landroid/widget/ImageView;
.source "AnimationProgressBarView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;
    }
.end annotation


# static fields
.field private static final MSG_HORIZONTAL_ANIMATION:I = 0x7

.field private static final MSG_VERTICAL_ANIMATION:I = 0x8


# instance fields
.field private final mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

.field private mAnimationOffset:F

.field private final mClipPath:Landroid/graphics/Path;

.field private final mClipRect1:Landroid/graphics/RectF;

.field private final mClipRect2:Landroid/graphics/RectF;

.field private final mContext:Landroid/content/Context;

.field private mDistance1:F

.field private mDistance2:F

.field private mDuration:I

.field private mFrameCount:I

.field private mFrameIndex:I

.field private final mHandler:Landroid/os/Handler;

.field private final mPaintFlagsDrawFilter:Landroid/graphics/PaintFlagsDrawFilter;

.field private mSize:Lcom/arcsoft/camera/utils/Size;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 68
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 23
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameIndex:I

    const/16 v0, 0x1f4

    .line 24
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDuration:I

    const/16 v0, 0xa

    .line 25
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameCount:I

    .line 26
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipPath:Landroid/graphics/Path;

    .line 27
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/high16 v2, 0x42c80000    # 100.0f

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    .line 28
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    .line 32
    iput v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mAnimationOffset:F

    .line 33
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    .line 34
    new-instance v0, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v1, 0x3

    invoke-direct {v0, p2, v1}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mPaintFlagsDrawFilter:Landroid/graphics/PaintFlagsDrawFilter;

    .line 66
    new-instance p2, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;

    invoke-direct {p2, p0}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;-><init>(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mHandler:Landroid/os/Handler;

    .line 69
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameIndex:I

    return p0
.end method

.method static synthetic access$008(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I
    .locals 2

    .line 21
    iget v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameIndex:I

    return v0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameCount:I

    return p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDuration:I

    return p0
.end method


# virtual methods
.method public cancelAnimation()V
    .locals 4

    .line 161
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 162
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 163
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v2}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 164
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v2}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 165
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->invalidate()V

    return-void
.end method

.method public doHorizontalAnimations(I)V
    .locals 3

    .line 145
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    add-int/lit8 p1, p1, 0x1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameCount:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    .line 147
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDistance1:F

    mul-float/2addr v2, p1

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 148
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDistance2:F

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 149
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->invalidate()V

    return-void
.end method

.method public doVerticalAnimations(I)V
    .locals 3

    .line 153
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    add-int/lit8 p1, p1, 0x1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameCount:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    .line 155
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDistance1:F

    mul-float/2addr v2, p1

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 156
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->top:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDistance2:F

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 157
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 172
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 173
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 174
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 175
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipPath:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 176
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mPaintFlagsDrawFilter:Landroid/graphics/PaintFlagsDrawFilter;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    .line 177
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setHorizontalThumbPos(II)V
    .locals 4

    .line 93
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    int-to-float p1, p1

    mul-float/2addr v1, p1

    int-to-float p2, p2

    div-float/2addr v1, p2

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mAnimationOffset:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 94
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    div-float/2addr v1, p2

    iget p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mAnimationOffset:F

    div-float/2addr p1, v3

    add-float/2addr v1, p1

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 98
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    iget-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p2}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_1

    .line 99
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p2}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result p2

    int-to-float p2, p2

    iput p2, p1, Landroid/graphics/RectF;->left:F

    .line 101
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->invalidate()V

    return-void
.end method

.method public setImageResource(I)V
    .locals 4

    .line 74
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 75
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 76
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 77
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1, p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 78
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mContext:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-static {p1}, Lcom/arcsoft/camera/utils/ScaleUtils;->getDeviceDensity(Landroid/app/Activity;)F

    move-result p1

    const/high16 v1, 0x40400000    # 3.0f

    cmpl-float v1, p1, v1

    if-lez v1, :cond_0

    const/high16 v1, 0x40800000    # 4.0f

    cmpg-float v2, p1, v1

    if-gez v2, :cond_0

    .line 80
    new-instance v2, Lcom/arcsoft/camera/utils/Size;

    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-float v3, v3

    mul-float/2addr v3, p1

    div-float/2addr v3, v1

    float-to-int v3, v3

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-float v0, v0

    mul-float/2addr v0, p1

    div-float/2addr v0, v1

    float-to-int p1, v0

    invoke-direct {v2, v3, p1}, Lcom/arcsoft/camera/utils/Size;-><init>(II)V

    iput-object v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    goto :goto_0

    .line 82
    :cond_0
    new-instance p1, Lcom/arcsoft/camera/utils/Size;

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-direct {p1, v1, v0}, Lcom/arcsoft/camera/utils/Size;-><init>(II)V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    .line 84
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 85
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, v2, v2, v0, p0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public setProgressOffset(F)V
    .locals 0

    .line 89
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mAnimationOffset:F

    return-void
.end method

.method public setVerticalThumbPos(II)V
    .locals 4

    .line 105
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v1

    int-to-float v1, v1

    int-to-float p1, p1

    mul-float/2addr v1, p1

    int-to-float p2, p2

    div-float/2addr v1, p2

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mAnimationOffset:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 106
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 107
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    div-float/2addr v1, p2

    iget p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mAnimationOffset:F

    div-float/2addr p1, v3

    add-float/2addr v1, p1

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 110
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    iget-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p2}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_1

    .line 111
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p2}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result p2

    int-to-float p2, p2

    iput p2, p1, Landroid/graphics/RectF;->top:F

    .line 113
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->invalidate()V

    return-void
.end method

.method public startHorizontalAnimations(II)V
    .locals 2

    .line 117
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameCount:I

    .line 118
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDuration:I

    const/4 p1, 0x0

    .line 119
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameIndex:I

    .line 121
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDistance1:F

    .line 122
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDistance2:F

    .line 123
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->right:F

    iput p2, p1, Landroid/graphics/RectF;->left:F

    .line 124
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->left:F

    iput p2, p1, Landroid/graphics/RectF;->right:F

    .line 126
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mHandler:Landroid/os/Handler;

    iget p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDuration:I

    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameCount:I

    div-int/2addr p2, p0

    int-to-long v0, p2

    const/4 p0, 0x7

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public startVerticalAnimations(II)V
    .locals 2

    .line 131
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameCount:I

    .line 132
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDuration:I

    const/4 p1, 0x0

    .line 133
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameIndex:I

    .line 135
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDistance1:F

    .line 136
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDistance2:F

    .line 137
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect1:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    iput p2, p1, Landroid/graphics/RectF;->top:F

    .line 138
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mClipRect2:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->top:F

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    .line 140
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mHandler:Landroid/os/Handler;

    iget p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mDuration:I

    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->mFrameCount:I

    div-int/2addr p2, p0

    int-to-long v0, p2

    const/16 p0, 0x8

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method
