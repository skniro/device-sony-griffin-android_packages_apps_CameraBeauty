.class public Lcom/arcsoft/camera/ui/CountDownCircleView;
.super Landroid/view/View;
.source "CountDownCircleView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/CountDownCircleView$ValueAnimationUpdater;,
        Lcom/arcsoft/camera/ui/CountDownCircleView$CircleDecelerateInterpolator;
    }
.end annotation


# instance fields
.field private final COUNTDOWN_CIRCLE_RADIUS:I

.field private final COUNTDOWN_CIRCLE_STROKE_WIDTH:I

.field private mPaint:Landroid/graphics/Paint;

.field private mValueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 29
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 17
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070450

    .line 18
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->COUNTDOWN_CIRCLE_RADIUS:I

    .line 20
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 21
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 22
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07044f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->COUNTDOWN_CIRCLE_STROKE_WIDTH:I

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 30
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/CountDownCircleView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 35
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 17
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f070450

    .line 18
    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    iput p2, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->COUNTDOWN_CIRCLE_RADIUS:I

    .line 20
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 21
    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    .line 22
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07044f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sub-int/2addr p2, v0

    div-int/lit8 p2, p2, 0x2

    iput p2, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->COUNTDOWN_CIRCLE_STROKE_WIDTH:I

    const/4 p2, 0x0

    .line 25
    iput-object p2, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 36
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/CountDownCircleView;->init(Landroid/content/Context;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 41
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 17
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f070450

    .line 18
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    iput p2, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->COUNTDOWN_CIRCLE_RADIUS:I

    .line 20
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 21
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    .line 22
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f07044f

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    sub-int/2addr p2, p3

    div-int/lit8 p2, p2, 0x2

    iput p2, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->COUNTDOWN_CIRCLE_STROKE_WIDTH:I

    const/4 p2, 0x0

    .line 25
    iput-object p2, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 42
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/CountDownCircleView;->init(Landroid/content/Context;)V

    return-void
.end method

.method private drawArc(Landroid/graphics/Canvas;)V
    .locals 10

    .line 47
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 49
    iget v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->COUNTDOWN_CIRCLE_RADIUS:I

    int-to-float v0, v0

    iget v1, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->COUNTDOWN_CIRCLE_STROKE_WIDTH:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 50
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    .line 51
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    .line 52
    new-instance v5, Landroid/graphics/RectF;

    sub-float v2, v1, v0

    sub-float v4, v3, v0

    add-float/2addr v1, v0

    add-float/2addr v3, v0

    invoke-direct {v5, v2, v4, v1, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v6, -0x3d4c0000    # -90.0f

    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 53
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v7

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mPaint:Landroid/graphics/Paint;

    move-object v4, p1

    .line 52
    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 1

    .line 59
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mPaint:Landroid/graphics/Paint;

    .line 60
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 61
    iget-object p1, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mPaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->COUNTDOWN_CIRCLE_STROKE_WIDTH:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 62
    iget-object p1, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 63
    iget-object p1, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0602c1

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public cancelSelfTimerAnimation()V
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->end()V

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 91
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 92
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/CountDownCircleView;->drawArc(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setAnimator(I)V
    .locals 5

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 68
    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 69
    new-instance v1, Lcom/arcsoft/camera/ui/CountDownCircleView$CircleDecelerateInterpolator;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/ui/CountDownCircleView$CircleDecelerateInterpolator;-><init>(Lcom/arcsoft/camera/ui/CountDownCircleView$1;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 70
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 71
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v0, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 72
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    sub-int/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 73
    iget-object p1, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/arcsoft/camera/ui/CountDownCircleView$ValueAnimationUpdater;

    invoke-direct {v0, p0, v2}, Lcom/arcsoft/camera/ui/CountDownCircleView$ValueAnimationUpdater;-><init>(Lcom/arcsoft/camera/ui/CountDownCircleView;Lcom/arcsoft/camera/ui/CountDownCircleView$1;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data
.end method

.method public startAnimation()V
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 99
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    :cond_0
    return-void
.end method
