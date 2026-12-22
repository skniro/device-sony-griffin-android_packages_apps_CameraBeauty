.class public Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;
.super Landroid/widget/RelativeLayout;
.source "IndicatorSeekBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$SeekbarListener;,
        Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCurrentOrientation:I

.field private mOnSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mOnValueChangedListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

.field private mSeekBar:Landroid/widget/SeekBar;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 46
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    .line 27
    iput v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mCurrentOrientation:I

    .line 29
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mOnValueChangedListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    .line 44
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$SeekbarListener;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$SeekbarListener;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mOnSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 47
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;)Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mOnValueChangedListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    return-object p0
.end method


# virtual methods
.method public init(IILcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;)V
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mContext:Landroid/content/Context;

    const v1, 0x7f0c0037

    invoke-static {v0, v1, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 54
    iput-object p3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mOnValueChangedListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    const p3, 0x7f0900ff

    .line 56
    invoke-virtual {p0, p3}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/SeekBar;

    iput-object p3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mSeekBar:Landroid/widget/SeekBar;

    const/4 v0, 0x1

    .line 57
    invoke-virtual {p3, v0}, Landroid/widget/SeekBar;->setSelected(Z)V

    .line 58
    iget-object p3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mContext:Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f070156

    goto :goto_0

    :cond_0
    const v0, 0x7f070157

    :goto_0
    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    .line 60
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mSeekBar:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, p3, v1, p3, v1}, Landroid/widget/SeekBar;->setPaddingRelative(IIII)V

    .line 62
    iget-object p3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {p3, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 63
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 64
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mSeekBar:Landroid/widget/SeekBar;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mOnSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {p1, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 2

    .line 69
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getMax()I

    move-result p1

    .line 70
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    .line 71
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->removeAllViews()V

    .line 73
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mOnValueChangedListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    invoke-virtual {p0, p1, v0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->init(IILcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;)V

    return-void
.end method

.method public rotateUI(IZ)V
    .locals 4

    const/16 p2, -0x5a

    const/4 v0, 0x0

    const/16 v1, -0xb4

    const/16 v2, 0xb4

    if-eqz p1, :cond_5

    const/4 v3, 0x1

    if-eq p1, v3, :cond_4

    const/4 v3, 0x2

    if-eq p1, v3, :cond_2

    const/4 v3, 0x3

    if-eq p1, v3, :cond_1

    :cond_0
    :goto_0
    move p2, v0

    goto :goto_1

    .line 107
    :cond_1
    iget p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mCurrentOrientation:I

    if-ne p1, v2, :cond_6

    .line 108
    iput v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mCurrentOrientation:I

    goto :goto_1

    .line 95
    :cond_2
    iget p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mCurrentOrientation:I

    if-ne p1, p2, :cond_3

    move p2, v1

    goto :goto_1

    :cond_3
    move p2, v2

    goto :goto_1

    :cond_4
    const/16 p2, 0x5a

    .line 102
    iget p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mCurrentOrientation:I

    if-ne p1, v1, :cond_6

    .line 103
    iput v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mCurrentOrientation:I

    goto :goto_1

    .line 91
    :cond_5
    iget p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mCurrentOrientation:I

    if-ne p1, v1, :cond_0

    .line 92
    iput v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mCurrentOrientation:I

    goto :goto_0

    :cond_6
    :goto_1
    if-eqz p2, :cond_8

    if-ne p2, v2, :cond_7

    goto :goto_2

    .line 115
    :cond_7
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mSeekBar:Landroid/widget/SeekBar;

    const v0, 0x7f0800b3

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setBackgroundResource(I)V

    goto :goto_3

    .line 113
    :cond_8
    :goto_2
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mSeekBar:Landroid/widget/SeekBar;

    const v0, 0x7f0800b4

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setBackgroundResource(I)V

    .line 117
    :goto_3
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mCurrentOrientation:I

    return-void
.end method

.method public setVisibility(I)V
    .locals 0

    .line 82
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method public updateProgress(I)V
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method
