.class public Lcom/arcsoft/camera/ui/indicator/AnimationTextView;
.super Landroid/widget/TextView;
.source "AnimationTextView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;
    }
.end annotation


# static fields
.field private static final MSG_BOTTOM_TO_TOP_ANIMATION:I = 0xd

.field private static final MSG_LEFT_TO_RIGHT_ANIMATION:I = 0xa

.field private static final MSG_RIGHT_TO_LEFT_ANIMATION:I = 0xb

.field private static final MSG_TOP_TO_BOTTOM_ANIMATION:I = 0xc


# instance fields
.field private mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

.field private mClipPath:Landroid/graphics/Path;

.field private mClipRect:Landroid/graphics/RectF;

.field private mDistance:F

.field private mDuration:I

.field private mFrameCount:I

.field private mFrameIndex:I

.field private mHandler:Landroid/os/Handler;

.field private mPaintFlagsDrawFilter:Landroid/graphics/PaintFlagsDrawFilter;

.field private mSize:Lcom/arcsoft/camera/utils/Size;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 69
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 22
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameIndex:I

    const/16 p2, 0x1f4

    .line 23
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDuration:I

    const/16 p2, 0xa

    .line 24
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameCount:I

    .line 25
    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipPath:Landroid/graphics/Path;

    .line 26
    new-instance p2, Landroid/graphics/RectF;

    const/4 v0, 0x0

    const/high16 v1, 0x42c80000    # 100.0f

    invoke-direct {p2, v0, v0, v1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    .line 29
    new-instance p2, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    .line 30
    new-instance p2, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v0, 0x3

    invoke-direct {p2, p1, v0}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mPaintFlagsDrawFilter:Landroid/graphics/PaintFlagsDrawFilter;

    .line 67
    new-instance p1, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;-><init>(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameIndex:I

    return p0
.end method

.method static synthetic access$008(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I
    .locals 2

    .line 21
    iget v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameIndex:I

    return v0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;I)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->doLeftToRightAnimations(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;I)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->doRightToLeftAnimations(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;I)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->doTopToBottomAnimations(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;I)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->doBottomToTopAnimations(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameCount:I

    return p0
.end method

.method static synthetic access$600(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDuration:I

    return p0
.end method

.method private doBottomToTopAnimations(I)V
    .locals 3

    .line 155
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    add-int/lit8 p1, p1, 0x1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameCount:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    .line 157
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDistance:F

    mul-float/2addr v2, p1

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 158
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->invalidate()V

    return-void
.end method

.method private doLeftToRightAnimations(I)V
    .locals 3

    .line 141
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    add-int/lit8 p1, p1, 0x1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameCount:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    .line 143
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDistance:F

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 144
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->invalidate()V

    return-void
.end method

.method private doRightToLeftAnimations(I)V
    .locals 3

    .line 134
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    add-int/lit8 p1, p1, 0x1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameCount:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    .line 136
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDistance:F

    mul-float/2addr v2, p1

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 137
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->invalidate()V

    return-void
.end method

.method private doTopToBottomAnimations(I)V
    .locals 3

    .line 148
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    add-int/lit8 p1, p1, 0x1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameCount:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    .line 150
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->top:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDistance:F

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 151
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->invalidate()V

    return-void
.end method


# virtual methods
.method public cancelAnimation()V
    .locals 4

    .line 125
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 126
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 127
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 128
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 129
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v2}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 130
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 163
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 164
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 165
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipPath:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 166
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mPaintFlagsDrawFilter:Landroid/graphics/PaintFlagsDrawFilter;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    .line 167
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 5

    .line 73
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 74
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->getTextSize()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 75
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070158

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    .line 76
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    add-float/2addr v2, v1

    .line 77
    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 78
    new-instance v1, Lcom/arcsoft/camera/utils/Size;

    float-to-int v2, v2

    iget v3, v0, Landroid/graphics/Paint$FontMetrics;->bottom:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr v3, v0

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v0, v3

    invoke-direct {v1, v2, v0}, Lcom/arcsoft/camera/utils/Size;-><init>(II)V

    iput-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mSize:Lcom/arcsoft/camera/utils/Size;

    .line 79
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v2}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v1, -0x1000000

    .line 80
    invoke-virtual {p0, v0, v0, v0, v1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->setShadowLayer(FFFI)V

    .line 81
    invoke-super {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public startBottomToTopAnimations(III)V
    .locals 1

    const/4 v0, 0x0

    .line 115
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameIndex:I

    .line 116
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameCount:I

    .line 117
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDuration:I

    .line 118
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDistance:F

    .line 119
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    iput p2, p1, Landroid/graphics/RectF;->top:F

    .line 120
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->invalidate()V

    .line 121
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mHandler:Landroid/os/Handler;

    int-to-long p1, p3

    const/16 p3, 0xd

    invoke-virtual {p0, p3, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public startLeftToRightAnimations(III)V
    .locals 1

    const/4 v0, 0x0

    .line 85
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameIndex:I

    .line 86
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameCount:I

    .line 87
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDuration:I

    .line 88
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDistance:F

    .line 89
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->left:F

    iput p2, p1, Landroid/graphics/RectF;->right:F

    .line 90
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->invalidate()V

    .line 91
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mHandler:Landroid/os/Handler;

    int-to-long p1, p3

    const/16 p3, 0xa

    invoke-virtual {p0, p3, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public startRightToLeftAnimations(III)V
    .locals 1

    const/4 v0, 0x0

    .line 95
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameIndex:I

    .line 96
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameCount:I

    .line 97
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDuration:I

    .line 98
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDistance:F

    .line 99
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->right:F

    iput p2, p1, Landroid/graphics/RectF;->left:F

    .line 100
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->invalidate()V

    .line 101
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mHandler:Landroid/os/Handler;

    int-to-long p1, p3

    const/16 p3, 0xb

    invoke-virtual {p0, p3, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public startTopToBottomAnimations(III)V
    .locals 1

    const/4 v0, 0x0

    .line 105
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameIndex:I

    .line 106
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mFrameCount:I

    .line 107
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDuration:I

    .line 108
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mDistance:F

    .line 109
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mClipRect:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->top:F

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    .line 110
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->invalidate()V

    .line 111
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->mHandler:Landroid/os/Handler;

    int-to-long p1, p3

    const/16 p3, 0xc

    invoke-virtual {p0, p3, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method
