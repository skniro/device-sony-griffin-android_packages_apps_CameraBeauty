.class public Lcom/arcsoft/camera/ui/RotateLayout;
.super Landroid/view/ViewGroup;
.source "RotateLayout.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/Rotatable;


# instance fields
.field protected mChildView:Landroid/view/View;

.field private mOrientation:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 9
    iput p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mOrientation:I

    const/4 p1, 0x0

    .line 10
    iput-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    const p1, 0x106000d

    .line 14
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/RotateLayout;->setBackgroundResource(I)V

    return-void
.end method


# virtual methods
.method public getOrientation()I
    .locals 0

    .line 93
    iget p0, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mOrientation:I

    return p0
.end method

.method protected onFinishInflate()V
    .locals 2

    const/4 v0, 0x0

    .line 36
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/RotateLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 38
    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setPivotX(F)V

    :cond_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 21
    iget p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mOrientation:I

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    const/16 p3, 0x5a

    if-eq p1, p3, :cond_0

    const/16 p3, 0xb4

    if-eq p1, p3, :cond_1

    const/16 p3, 0x10e

    if-eq p1, p3, :cond_0

    goto :goto_0

    .line 28
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p0, p2, p2, p5, p4}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    .line 24
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p0, p2, p2, p4, p5}, Landroid/view/View;->layout(IIII)V

    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 5

    .line 47
    iget v0, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mOrientation:I

    const/16 v1, 0x10e

    const/16 v2, 0xb4

    const/16 v3, 0x5a

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    if-eq v0, v3, :cond_0

    if-eq v0, v2, :cond_1

    if-eq v0, v1, :cond_0

    move p1, v4

    goto :goto_0

    .line 56
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p0, v0, p2, p1}, Lcom/arcsoft/camera/ui/RotateLayout;->measureChild(Landroid/view/View;II)V

    .line 57
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    .line 58
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    goto :goto_0

    .line 50
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p0, v0, p1, p2}, Lcom/arcsoft/camera/ui/RotateLayout;->measureChild(Landroid/view/View;II)V

    .line 51
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    .line 52
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    .line 62
    :goto_0
    invoke-virtual {p0, v4, p1}, Lcom/arcsoft/camera/ui/RotateLayout;->setMeasuredDimension(II)V

    .line 64
    iget p2, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mOrientation:I

    const/4 v0, 0x0

    if-eqz p2, :cond_5

    if-eq p2, v3, :cond_4

    if-eq p2, v2, :cond_3

    if-eq p2, v1, :cond_2

    goto :goto_1

    .line 78
    :cond_2
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 79
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    int-to-float p2, v4

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_1

    .line 74
    :cond_3
    iget-object p2, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setTranslationY(F)V

    .line 75
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    int-to-float p2, v4

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_1

    .line 70
    :cond_4
    iget-object p2, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setTranslationY(F)V

    .line 71
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_1

    .line 66
    :cond_5
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 67
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 84
    :goto_1
    iget-object p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mChildView:Landroid/view/View;

    iget p0, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mOrientation:I

    neg-int p0, p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setRotation(F)V

    return-void
.end method

.method public setOrientation(IZ)V
    .locals 0

    .line 98
    rem-int/lit16 p1, p1, 0x168

    .line 99
    iget p2, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mOrientation:I

    if-ne p2, p1, :cond_0

    return-void

    .line 101
    :cond_0
    iput p1, p0, Lcom/arcsoft/camera/ui/RotateLayout;->mOrientation:I

    .line 102
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/RotateLayout;->requestLayout()V

    return-void
.end method

.method public shouldDelayChildPressedState()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
