.class public Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;
.super Landroid/widget/RelativeLayout;
.source "IndicatorWarningLayout.java"


# instance fields
.field private batteryImageView:Landroid/widget/ImageView;

.field private batteryTextView:Landroid/widget/TextView;

.field private indicatorLayout:Landroid/widget/RelativeLayout;

.field private mContext:Landroid/content/Context;

.field private mCurrentOrientation:I

.field private memoryInternal:Landroid/widget/ImageView;

.field private memorySdView:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/FrameLayout;)V
    .locals 1

    .line 25
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->mCurrentOrientation:I

    .line 26
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->mContext:Landroid/content/Context;

    const v0, 0x7f0c0038

    .line 28
    invoke-static {p1, v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f090100

    .line 29
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->indicatorLayout:Landroid/widget/RelativeLayout;

    const v0, 0x7f09005c

    .line 30
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryTextView:Landroid/widget/TextView;

    const v0, 0x7f09005b

    .line 31
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryImageView:Landroid/widget/ImageView;

    const v0, 0x7f090131

    .line 32
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->memorySdView:Landroid/widget/ImageView;

    const v0, 0x7f090130

    .line 33
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->memoryInternal:Landroid/widget/ImageView;

    .line 34
    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public rotateUI(I)V
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    const/4 v2, 0x1

    if-eq p1, v2, :cond_0

    if-eq p1, v0, :cond_0

    const/4 v2, 0x3

    if-eq p1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x5a

    .line 69
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryTextView:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    .line 70
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryImageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getMeasuredWidth()I

    move-result p1

    .line 71
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryTextView:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v2

    .line 72
    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryTextView:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v3

    if-ge v2, v3, :cond_2

    move v2, v3

    .line 75
    :cond_2
    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryTextView:Landroid/widget/TextView;

    div-int/2addr p1, v0

    add-int/2addr v2, p1

    int-to-float v0, v2

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setPivotX(F)V

    .line 76
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryTextView:Landroid/widget/TextView;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setPivotY(F)V

    .line 77
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryTextView:Landroid/widget/TextView;

    int-to-float v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setRotation(F)V

    .line 79
    :cond_3
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryImageView:Landroid/widget/ImageView;

    if-eqz p1, :cond_4

    int-to-float v0, v1

    .line 80
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setRotation(F)V

    .line 82
    :cond_4
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->memorySdView:Landroid/widget/ImageView;

    if-eqz p1, :cond_5

    int-to-float v0, v1

    .line 83
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setRotation(F)V

    .line 85
    :cond_5
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->memoryInternal:Landroid/widget/ImageView;

    if-eqz p1, :cond_6

    int-to-float v0, v1

    .line 86
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setRotation(F)V

    .line 89
    :cond_6
    iput v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->mCurrentOrientation:I

    return-void
.end method

.method public showBatteryView(ZI)V
    .locals 4

    .line 39
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryImageView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 40
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryTextView:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 41
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->batteryTextView:Landroid/widget/TextView;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "%"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public showInternalMemoryView(Z)V
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->memoryInternal:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public showSDCardMemoryView(Z)V
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->memorySdView:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public showView(Z)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x4

    .line 96
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 100
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method
