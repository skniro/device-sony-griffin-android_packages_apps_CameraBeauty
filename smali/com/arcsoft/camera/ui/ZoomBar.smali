.class public Lcom/arcsoft/camera/ui/ZoomBar;
.super Landroid/widget/RelativeLayout;
.source "ZoomBar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;
    }
.end annotation


# static fields
.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mAnimationProgressBar:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

.field private mContext:Landroid/content/Context;

.field private mCurrentOrientation:I

.field private mListener:Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;

.field private mMax:I

.field private mMin:I

.field private mSeekBar:Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

.field private mZoomIn:Landroid/view/View;

.field private mZoomOut:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 22
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "ZoomBar"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/ui/ZoomBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 32
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 29
    iput v0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->onCreate(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 29
    iput p2, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    .line 38
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->onCreate(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 29
    iput p2, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    .line 43
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->onCreate(Landroid/content/Context;)V

    return-void
.end method

.method private float2Int(F)I
    .locals 0

    const/high16 p0, 0x41200000    # 10.0f

    mul-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private int2Float(I)F
    .locals 0

    int-to-float p0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    mul-float/2addr p0, p1

    const/high16 p1, 0x41200000    # 10.0f

    div-float/2addr p0, p1

    return p0
.end method

.method private onCreate(Landroid/content/Context;)V
    .locals 1

    .line 47
    iput-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mContext:Landroid/content/Context;

    const v0, 0x7f0c0076

    .line 48
    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f09023e

    .line 49
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mSeekBar:Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

    .line 51
    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 52
    iget-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mSeekBar:Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->setSelected(Z)V

    const p1, 0x7f09023d

    .line 53
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mAnimationProgressBar:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    if-eqz p1, :cond_0

    const v0, 0x7f08012e

    .line 55
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->setImageResource(I)V

    .line 56
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/ZoomBar;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070155

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    .line 57
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mAnimationProgressBar:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->setProgressOffset(F)V

    :cond_0
    const p1, 0x7f09006e

    .line 60
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mZoomIn:Landroid/view/View;

    .line 61
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09006f

    .line 63
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mZoomOut:Landroid/view/View;

    .line 64
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public init(FF)V
    .locals 2

    .line 83
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->float2Int(F)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mMin:I

    .line 84
    invoke-direct {p0, p2}, Lcom/arcsoft/camera/ui/ZoomBar;->float2Int(F)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mMax:I

    .line 85
    sget-object p0, Lcom/arcsoft/camera/ui/ZoomBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "min: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", max: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 69
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 74
    :pswitch_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/ZoomBar;->zoomOutOnce()V

    goto :goto_0

    .line 71
    :pswitch_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/ZoomBar;->zoomInOnce()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x7f09006e
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 130
    iget-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mListener:Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;

    if-eqz p1, :cond_0

    .line 131
    iget p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mMin:I

    add-int/2addr p1, p2

    .line 132
    sget-object p3, Lcom/arcsoft/camera/ui/ZoomBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onProgressChanged value: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->int2Float(I)F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 133
    iget-object p3, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mListener:Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->int2Float(I)F

    move-result p1

    invoke-interface {p3, p1}, Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;->onValueChange(F)V

    .line 135
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mAnimationProgressBar:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    if-eqz p1, :cond_1

    .line 136
    iget-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mSeekBar:Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getMax()I

    move-result p1

    .line 137
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 138
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mAnimationProgressBar:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    sub-int p2, p1, p2

    invoke-virtual {p0, p2, p1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->setVerticalThumbPos(II)V

    :cond_1
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public rotateUI(IZ)V
    .locals 11

    const/16 v0, -0x5a

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/16 v3, 0xb4

    const/16 v4, -0xb4

    const/4 v5, 0x0

    if-eqz p1, :cond_5

    if-eq p1, v2, :cond_4

    if-eq p1, v1, :cond_2

    const/4 v6, 0x3

    if-eq p1, v6, :cond_1

    :cond_0
    :goto_0
    move v0, v5

    goto :goto_1

    .line 167
    :cond_1
    iget p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    if-ne p1, v3, :cond_6

    .line 168
    iput v4, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    goto :goto_1

    .line 155
    :cond_2
    iget p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    if-ne p1, v0, :cond_3

    move v0, v4

    goto :goto_1

    :cond_3
    move v0, v3

    goto :goto_1

    :cond_4
    const/16 v0, 0x5a

    .line 162
    iget p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    if-ne p1, v4, :cond_6

    .line 163
    iput v3, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    goto :goto_1

    .line 151
    :cond_5
    iget p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    if-ne p1, v4, :cond_0

    .line 152
    iput v3, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    goto :goto_0

    .line 172
    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mZoomIn:Landroid/view/View;

    const-wide/16 v3, 0x12c

    const-wide/16 v6, 0x0

    const-string v8, "rotation"

    if-eqz p1, :cond_8

    new-array v9, v1, [F

    .line 173
    iget v10, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    int-to-float v10, v10

    aput v10, v9, v5

    int-to-float v10, v0

    aput v10, v9, v2

    invoke-static {p1, v8, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    if-eqz p2, :cond_7

    move-wide v9, v3

    goto :goto_2

    :cond_7
    move-wide v9, v6

    .line 174
    :goto_2
    invoke-virtual {p1, v9, v10}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 175
    new-instance v9, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v9}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v9}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 176
    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    .line 179
    :cond_8
    iget-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mZoomOut:Landroid/view/View;

    if-eqz p1, :cond_a

    new-array v1, v1, [F

    .line 180
    iget v9, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    int-to-float v9, v9

    aput v9, v1, v5

    int-to-float v5, v0

    aput v5, v1, v2

    invoke-static {p1, v8, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    if-eqz p2, :cond_9

    goto :goto_3

    :cond_9
    move-wide v3, v6

    .line 181
    :goto_3
    invoke-virtual {p1, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 182
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 183
    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    .line 186
    :cond_a
    iput v0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mCurrentOrientation:I

    return-void
.end method

.method public setCurrentValue(F)V
    .locals 3

    .line 89
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mSeekBar:Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

    iget v1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mMax:I

    iget v2, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mMin:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->setMax(I)V

    .line 90
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mSeekBar:Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->float2Int(F)I

    move-result v1

    iget p0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mMin:I

    sub-int/2addr v1, p0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->setProgress(I)V

    .line 91
    sget-object p0, Lcom/arcsoft/camera/ui/ZoomBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setCurrentValue: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public setOnValueChangeListener(Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mListener:Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;

    return-void
.end method

.method public zoomInOnce()V
    .locals 2

    .line 95
    sget-object v0, Lcom/arcsoft/camera/ui/ZoomBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onClick btn_zoom_in"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 96
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mSeekBar:Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getProgress()I

    move-result v0

    .line 97
    iget-object v1, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mSeekBar:Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

    invoke-virtual {v1}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getMax()I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 98
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mSeekBar:Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->setProgress(I)V

    return-void
.end method

.method public zoomOutOnce()V
    .locals 2

    .line 102
    sget-object v0, Lcom/arcsoft/camera/ui/ZoomBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onClick btn_zoom_out"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 103
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mSeekBar:Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getProgress()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    .line 104
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 105
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ZoomBar;->mSeekBar:Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->setProgress(I)V

    return-void
.end method
