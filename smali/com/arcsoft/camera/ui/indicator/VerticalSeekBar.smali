.class public Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;
.super Landroid/widget/SeekBar;
.source "VerticalSeekBar.java"


# instance fields
.field private mSeekBarChangedListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mbDragging:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 10
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mSeekBarChangedListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    const/4 p1, 0x0

    .line 11
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mbDragging:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1, p2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 10
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mSeekBarChangedListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    const/4 p1, 0x0

    .line 11
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mbDragging:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 10
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mSeekBarChangedListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    const/4 p1, 0x0

    .line 11
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mbDragging:Z

    return-void
.end method


# virtual methods
.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    monitor-enter p0

    const/high16 v0, -0x3d4c0000    # -90.0f

    .line 44
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    .line 45
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 46
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->onDraw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected declared-synchronized onMeasure(II)V
    .locals 0

    monitor-enter p0

    .line 32
    :try_start_0
    invoke-super {p0, p2, p1}, Landroid/widget/SeekBar;->onMeasure(II)V

    .line 33
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->setMeasuredDimension(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 27
    invoke-super {p0, p2, p1, p4, p3}, Landroid/widget/SeekBar;->onSizeChanged(IIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 51
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 55
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 p1, 0x3

    if-eq v0, p1, :cond_1

    goto :goto_0

    .line 73
    :cond_1
    iget-boolean p1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mbDragging:Z

    if-eqz p1, :cond_5

    .line 74
    iput-boolean v1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mbDragging:Z

    .line 75
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mSeekBarChangedListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_5

    .line 76
    invoke-interface {p1, p0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStopTrackingTouch(Landroid/widget/SeekBar;)V

    goto :goto_0

    .line 69
    :cond_2
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getMax()I

    move-result v0

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getMax()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    mul-float/2addr v1, p1

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v1, p1

    float-to-int p1, v1

    sub-int/2addr v0, p1

    .line 70
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->setProgress(I)V

    goto :goto_0

    .line 63
    :cond_3
    iput-boolean v1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mbDragging:Z

    .line 64
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mSeekBarChangedListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_5

    .line 65
    invoke-interface {p1, p0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStopTrackingTouch(Landroid/widget/SeekBar;)V

    goto :goto_0

    .line 57
    :cond_4
    iput-boolean v2, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mbDragging:Z

    .line 58
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mSeekBarChangedListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_5

    .line 59
    invoke-interface {p1, p0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Landroid/widget/SeekBar;)V

    :cond_5
    :goto_0
    return v2
.end method

.method public setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->mSeekBarChangedListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 39
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method public declared-synchronized setProgress(I)V
    .locals 2

    monitor-enter p0

    .line 88
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 89
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->getHeight()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/arcsoft/camera/ui/indicator/VerticalSeekBar;->onSizeChanged(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 90
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
