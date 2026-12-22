.class public Lcom/arcsoft/camera/ui/indicator/AnimationImageView;
.super Landroid/widget/ImageView;
.source "AnimationImageView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/indicator/AnimationImageView$ProcessHandler;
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

    .line 68
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 21
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameIndex:I

    const/16 p2, 0x1388

    .line 22
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDuration:I

    const/16 p2, 0xa

    .line 23
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameCount:I

    .line 24
    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipPath:Landroid/graphics/Path;

    .line 25
    new-instance p2, Landroid/graphics/RectF;

    const/4 v0, 0x0

    const/high16 v1, 0x42c80000    # 100.0f

    invoke-direct {p2, v0, v0, v1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    .line 28
    new-instance p2, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    .line 29
    new-instance p2, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v0, 0x3

    invoke-direct {p2, p1, v0}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mPaintFlagsDrawFilter:Landroid/graphics/PaintFlagsDrawFilter;

    .line 66
    new-instance p1, Lcom/arcsoft/camera/ui/indicator/AnimationImageView$ProcessHandler;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView$ProcessHandler;-><init>(Lcom/arcsoft/camera/ui/indicator/AnimationImageView;)V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/indicator/AnimationImageView;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameIndex:I

    return p0
.end method

.method static synthetic access$008(Lcom/arcsoft/camera/ui/indicator/AnimationImageView;)I
    .locals 2

    .line 19
    iget v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameIndex:I

    return v0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/ui/indicator/AnimationImageView;I)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->doLeftToRightAnimations(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/ui/indicator/AnimationImageView;I)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->doRightToLeftAnimations(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/ui/indicator/AnimationImageView;I)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->doTopToBottomAnimations(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/ui/indicator/AnimationImageView;I)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->doBottomToTopAnimations(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/ui/indicator/AnimationImageView;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameCount:I

    return p0
.end method

.method static synthetic access$600(Lcom/arcsoft/camera/ui/indicator/AnimationImageView;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDuration:I

    return p0
.end method

.method private doBottomToTopAnimations(I)V
    .locals 3

    .line 151
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    add-int/lit8 p1, p1, 0x1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameCount:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    .line 153
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDistance:F

    mul-float/2addr v2, p1

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 154
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->invalidate()V

    return-void
.end method

.method private doLeftToRightAnimations(I)V
    .locals 3

    .line 137
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    add-int/lit8 p1, p1, 0x1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameCount:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    .line 139
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDistance:F

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 140
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->invalidate()V

    return-void
.end method

.method private doRightToLeftAnimations(I)V
    .locals 3

    .line 130
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    add-int/lit8 p1, p1, 0x1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameCount:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    .line 132
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDistance:F

    mul-float/2addr v2, p1

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 133
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->invalidate()V

    return-void
.end method

.method private doTopToBottomAnimations(I)V
    .locals 3

    .line 144
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

    add-int/lit8 p1, p1, 0x1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameCount:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p1

    .line 146
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->top:F

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDistance:F

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 147
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->invalidate()V

    return-void
.end method


# virtual methods
.method public cancelAnimation()V
    .locals 4

    .line 121
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 122
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 123
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 124
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 125
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {v2}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 126
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 160
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 161
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 162
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipPath:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 163
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mPaintFlagsDrawFilter:Landroid/graphics/PaintFlagsDrawFilter;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    .line 164
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setImageResource(I)V
    .locals 2

    .line 72
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 73
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 74
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 75
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1, p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 76
    new-instance p1, Lcom/arcsoft/camera/utils/Size;

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-direct {p1, v1, v0}, Lcom/arcsoft/camera/utils/Size;-><init>(II)V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mSize:Lcom/arcsoft/camera/utils/Size;

    .line 77
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result p0

    int-to-float p0, p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, p1, p0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public startBottomToTopAnimations(III)V
    .locals 1

    const/4 v0, 0x0

    .line 111
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameIndex:I

    .line 112
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameCount:I

    .line 113
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDuration:I

    .line 114
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDistance:F

    .line 115
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    iput p2, p1, Landroid/graphics/RectF;->top:F

    .line 116
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->invalidate()V

    .line 117
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mHandler:Landroid/os/Handler;

    int-to-long p1, p3

    const/16 p3, 0xd

    invoke-virtual {p0, p3, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public startLeftToRightAnimations(III)V
    .locals 1

    const/4 v0, 0x0

    .line 81
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameIndex:I

    .line 82
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameCount:I

    .line 83
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDuration:I

    .line 84
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDistance:F

    .line 85
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->left:F

    iput p2, p1, Landroid/graphics/RectF;->right:F

    .line 86
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->invalidate()V

    .line 87
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mHandler:Landroid/os/Handler;

    int-to-long p1, p3

    const/16 p3, 0xa

    invoke-virtual {p0, p3, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public startRightToLeftAnimations(III)V
    .locals 1

    const/4 v0, 0x0

    .line 91
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameIndex:I

    .line 92
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameCount:I

    .line 93
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDuration:I

    .line 94
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDistance:F

    .line 95
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->right:F

    iput p2, p1, Landroid/graphics/RectF;->left:F

    .line 96
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->invalidate()V

    .line 97
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mHandler:Landroid/os/Handler;

    int-to-long p1, p3

    const/16 p3, 0xb

    invoke-virtual {p0, p3, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public startTopToBottomAnimations(III)V
    .locals 1

    const/4 v0, 0x0

    .line 101
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameIndex:I

    .line 102
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mFrameCount:I

    .line 103
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDuration:I

    .line 104
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mSize:Lcom/arcsoft/camera/utils/Size;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mDistance:F

    .line 105
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mClipRect:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->top:F

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    .line 106
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->invalidate()V

    .line 107
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationImageView;->mHandler:Landroid/os/Handler;

    int-to-long p1, p3

    const/16 p3, 0xc

    invoke-virtual {p0, p3, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method
